# models.py
from bankaccounts.models import AccountHolder
from django.db import models
from datetime import datetime
from django.utils import timezone
from datetime import timedelta
from django.conf import settings
from django.db.models import Sum

class LoanApplication(models.Model):
    loan_status = (
        ('pending', 'Pending'),
        ('approved', 'Approved'),
        ('rejected', 'Rejected'),
        ('closed','Closed')
    )
    loan_id = models.CharField(max_length=10, unique=True,null=True, blank=True)  # Unique ID for the loan application
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE, related_name='loan_applications',null=True, blank=True)
    customer_name = models.CharField(max_length=100,null=True, blank=True)
    scheme = models.CharField(max_length=10)
    amount = models.DecimalField(max_digits=10, decimal_places=2,null=True, blank=True)
    security_type = models.CharField(max_length=50,null=True, blank=True)
    created_at = models.DateTimeField(null=True, blank=True)
    status = models.CharField(max_length=20, default='pending',choices=loan_status,null=True, blank=True)  
    tenure = models.PositiveIntegerField(null=True, blank=True)
    emi = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    balance = models.DecimalField(max_digits=10, decimal_places=2, default=0,null=True, blank=True) 
    security_details = models.TextField(null=True, blank=True)
    loan_closed_date = models.DateTimeField(null=True, blank=True)

    def __str__(self):
        return self.loan_id
    def remaining_amount(self):
        paid = sum([r.amount_paid for r in self.loanrepayment_set.all()])
        return self.amount - paid
    
    def save(self, *args, **kwargs):
        """Override save method to update the balance."""
        if self.status == 'approved' and self.balance == 0:
            self.balance = self.amount  # Set balance to loan amount when approved
        super().save(*args, **kwargs)

    

class LoanSchedule(models.Model):
    STATUS_CHOICES = (
        ('pending', 'Pending'),
        ('partially_paid', 'Partially Paid'),
        ('paid', 'Paid'),
        ('delayed', 'Delayed'),
         ('overdue', 'Overdue'),
    )

    loan = models.ForeignKey(LoanApplication, on_delete=models.CASCADE, related_name='schedule')
    due_date = models.DateField()
    amount_due = models.DecimalField(max_digits=10, decimal_places=2)
    status = models.CharField(max_length=60, choices=STATUS_CHOICES, default='pending')

    def __str__(self):
        return f"{self.loan.loan_id} - {self.due_date} - {self.status}"
    def total_paid(self):
        return self.loanrepayment_set.aggregate(total=Sum('amount_paid'))['total'] or 0

    # def update_status(self):
    #     total_paid = self.total_paid()
    #     today = timezone.now().date()

    #     if total_paid >= self.amount_due:
    #         self.status = 'paid'
    #     elif 0 < total_paid < self.amount_due:
    #         if today > self.due_date:
    #             self.status = 'delayed'
    #         else:
    #             self.status = 'partially_paid'
    #     elif total_paid == 0 and today > self.due_date:
    #         self.status = 'delayed'
    #     else:
    #         self.status = 'pending'
    #     self.save()
        
    def update_status(self):
        total_paid = self.total_paid()
        today = timezone.now().date()

        if total_paid >= self.amount_due:
            self.status = 'paid'
        elif 0 < total_paid < self.amount_due:
            if today > self.due_date:
                self.status = 'delayed'
            else:
                self.status = 'partially_paid'
        elif total_paid == 0:
            if today > self.due_date:
                self.status = 'overdue'  # unpaid and past due
            else:
                self.status = 'pending'
        self.save()


class LoanRepayment(models.Model):
    loan = models.ForeignKey(LoanApplication, on_delete=models.CASCADE)
    schedule = models.ForeignKey(LoanSchedule, on_delete=models.CASCADE)
    repayment_date = models.DateTimeField(null=True, blank=True)
    amount_paid = models.DecimalField(max_digits=10, decimal_places=2)
    receipt_number = models.CharField(max_length=50, unique=True,null=True, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    def status(self):
        if self.amount_paid >= self.schedule.amount_due:
            return 'Paid'
        elif self.repayment_date > self.schedule.due_date:
            return 'Delayed'
        else:
            return 'Pending'
    def save(self, *args, **kwargs):
        super().save(*args, **kwargs)
        self.schedule.update_status()
        total_paid = sum([r.amount_paid for r in self.loan.loanrepayment_set.all()])
        if total_paid >= self.loan.amount and self.loan.loan_closed_date is None:
            self.loan.loan_closed_date = self.repayment_date
            # self.loan.save(update_fields=['loan_closed_date'])
            
            self.loan.status = 'closed'
            self.loan.save(update_fields=['loan_closed_date', 'status'])  
            # ✅ Set AccountHolder.loan = False
            if self.loan.account:
                self.loan.account.loan = False
                self.loan.account.save(update_fields=['loan'])


from django.contrib.contenttypes.models import ContentType
from django.contrib.contenttypes.fields import GenericForeignKey
from django.conf import settings
from django.db import models

class LoanSecurity(models.Model):
    loan = models.ForeignKey('LoanApplication', on_delete=models.CASCADE)
    loan_security_id = models.CharField(max_length=20, unique=True,null=True,blank=True)  # Unique ID for the security
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE, related_name='loan_securities',null=True, blank=True)

    SECURITY_TYPES = (
        ('gold', 'Gold'),
        ('property', 'Property'),
        ('vehicle', 'Vehicle'),
        ('other', 'Other'),
      
        # Add more types as needed
    )
    security_type = models.CharField(max_length=50, choices=SECURITY_TYPES)
    admin = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True)

    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.loan.loan_id} - {self.security_type}"
    
class GoldSecurity(models.Model):
    loan_security = models.ForeignKey(LoanSecurity, on_delete=models.CASCADE, related_name='gold_details')
    
    GOLD_TYPES = (
        ('ring', 'Ring'),
        ('bangle', 'Bangle'),
        ('chain', 'Chain'),
        ('earing', 'Earing'),
        ('bracelet', 'Bracelet'),
        ('other', 'Other'),
    )
    item_type = models.CharField(max_length=50, choices=GOLD_TYPES,blank=True, null=True)
    custom_item_name = models.CharField(max_length=100, blank=True, null=True)  # only if 'other'
    quantity = models.PositiveIntegerField(blank=True, null=True)
    total_weight = models.DecimalField(max_digits=6, decimal_places=2,blank=True, null=True)  # e.g., grams
    created_at = models.DateTimeField(auto_now_add=True,blank=True, null=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    custodian = models.CharField(max_length=100,blank=True, null=True)  # Person or entity keeping the security

   
class VehicleSecurity(models.Model):
    loan_security = models.ForeignKey(LoanSecurity, on_delete=models.CASCADE, related_name='vehicle_details',blank=True, null=True)
    rc_number = models.CharField(max_length=100,blank=True, null=True)
    registration_number = models.CharField(max_length=100,blank=True, null=True)
    model = models.CharField(max_length=100,blank=True, null=True)
    manufacture_year = models.PositiveIntegerField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True,blank=True, null=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    custodian = models.CharField(max_length=100,blank=True, null=True)  # Person or entity keeping the security


class PropertySecurity(models.Model):
    loan_security = models.ForeignKey(LoanSecurity, on_delete=models.CASCADE, related_name='property_details',blank=True, null=True)
    document_name = models.CharField(max_length=100,blank=True, null=True)
    document_number = models.CharField(max_length=100,blank=True, null=True)
    land_details = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True,blank=True, null=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    custodian = models.CharField(max_length=100,blank=True, null=True)  # Person or entity keeping the security




class OtherSecurity(models.Model):
    loan_security = models.ForeignKey(LoanSecurity, on_delete=models.CASCADE, related_name='other_details',blank=True, null=True)
    description = models.TextField(blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True,blank=True, null=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    custodian = models.CharField(max_length=100,blank=True, null=True)  # Person or entity keeping the security



class LoanRepaymentRecord(models.Model):
    loan = models.ForeignKey(LoanApplication, on_delete=models.CASCADE,null=True, blank=True)
    schedule = models.ForeignKey(LoanSchedule, on_delete=models.CASCADE,null=True, blank=True)
    total_amount_paid = models.DecimalField(max_digits=10, decimal_places=2,null=True, blank=True)
    receipt_number = models.CharField(max_length=100, unique=True,null=True, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    timestamp = models.DateTimeField(null=True, blank=True)

    def __str__(self):
        return f"{self.loan.loan_id} - ₹{self.total_amount_paid} on {self.timestamp}"

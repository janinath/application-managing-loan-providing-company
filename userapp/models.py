from django.contrib.auth.models import AbstractUser
from django.db import models
from bankaccounts.models import AccountHolder
from django.conf import settings

class CustomUser(AbstractUser):
    first_name = models.CharField(max_length=20,null=True, blank=True)
    last_name = models.CharField(max_length=20,null=True, blank=True)
    dob = models.DateField(null=True, blank=True)
    first_login = models.BooleanField(default=True)
    failed_attempts = models.IntegerField(default=0)
    is_locked = models.BooleanField(default=False)
    wapp_number = models.CharField(max_length=20, null=True, blank=True)
    account_number = models.CharField(max_length=20, null=True, blank=True)
    dob = models.DateField(null=True, blank=True)
    last_logout = models.DateTimeField(null=True, blank=True)
    
    def is_active_now(self):
        if self.last_login and self.last_logout:
            return self.last_login > self.last_logout
        elif self.last_login:
            return True
        return False
    
    def __str__(self):
          return f"{self.first_name} {self.last_name}" if self.first_name and self.last_name else f"{self.username}"
  
class SalarySuspenseAccount(models.Model):
    total_amount = models.DecimalField(max_digits=12, decimal_places=2, default=0.00)
    last_updated = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"Salary Suspense Balance: ₹{self.total_amount}"  

class ReferenceCounter(models.Model):
    name = models.CharField(max_length=50, unique=True)  # e.g. 'salary_allocation'
    last_number = models.PositiveIntegerField(default=0)

    def __str__(self):
        return f"{self.name} - {self.last_number}"

class ActivityLog(models.Model):
    ACTION_TYPES = [
        ('LOGIN', 'Login'),
        ('LOCKED', 'Account Locked'),
        ('LOAN_APPROVED', 'Loan Approved'),
        ('LOAN_REJECTED', 'Loan Rejected'),
        ('WHATSAPP', 'WhatsApp Log'),
        ('OTHER', 'Other'),
    ]
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    action = models.TextField()
    model_name = models.CharField(max_length=100, blank=True, null=True)
    object_id = models.CharField(max_length=100, blank=True, null=True)
    ip_address = models.GenericIPAddressField(blank=True, null=True)
    timestamp = models.DateTimeField(auto_now_add=True)
    action_type = models.CharField(max_length=20, choices=ACTION_TYPES, default='OTHER',null=True, blank=True)
    description = models.TextField(blank=True, null=True)
    def __str__(self):
        return f"{self.user} - {self.action} at {self.timestamp}"

class Employee(models.Model):
    user = models.ForeignKey(CustomUser, on_delete=models.CASCADE,null=True,blank=True)
    name = models.CharField(max_length=100,null=True,blank=True)
    designation = models.CharField(max_length=100,null=True,blank=True)
    monthly_salary = models.DecimalField(max_digits=10, decimal_places=2,null=True,blank=True)
    whatsapp_number = models.CharField(max_length=15,null=True,blank=True)
    thanal_account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE,null=True,blank=True)
    employee_id = models.CharField(max_length=10, unique=True, editable=False,null=True,blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    
    job_started_date = models.DateField(null=True,blank=True)
    job_ended_date = models.DateField(null=True, blank=True)
    reason_for_leaving = models.TextField(null=True, blank=True)

    def save(self, *args, **kwargs):
        if not self.employee_id:
            last_id = Employee.objects.order_by('-id').first()
            if last_id:
                last_num = int(last_id.employee_id.replace('EMP', ''))
                self.employee_id = f'EMP{last_num + 1:03d}'
            else:
                self.employee_id = 'EMP001'
        super().save(*args, **kwargs)

    def __str__(self):
        return f'{self.name} ({self.employee_id})'
    
class SalaryTransaction(models.Model):
    TRANSACTION_TYPES = [
        ('allocation', 'Monthly Allocation'),
        ('advance', 'Advance Salary Deduction'),
        ('disbursement', 'Salary Disbursement'),
    ]

    date = models.DateTimeField(auto_now_add=True,null=True, blank=True)
    transaction_type = models.CharField(max_length=20, choices=TRANSACTION_TYPES,null=True, blank=True)
    amount = models.DecimalField(max_digits=12, decimal_places=2,null=True, blank=True)
    reference_no = models.CharField(max_length=50, unique=True,null=True, blank=True)
    description = models.TextField(null=True, blank=True)
    status = models.CharField(max_length=20, default='Success',null=True, blank=True)
    employee = models.ForeignKey(Employee, on_delete=models.CASCADE, related_name='salary_transactions',null=True, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    
class EmployeeSalaryPayment(models.Model):
    employee = models.ForeignKey(Employee, on_delete=models.CASCADE,null=True, blank=True)
    salary_month = models.DateField(null=True, blank=True)  # e.g., 2025-07-01
    amount_paid = models.DecimalField(max_digits=10, decimal_places=2,null=True, blank=True)
    payment_mode = models.CharField(max_length=10, choices=[('cash', 'Cash'), ('transfer', 'Bank Transfer')],null=True, blank=True)
    reference_no = models.CharField(max_length=50, unique=True,null=True, blank=True)
    status = models.CharField(max_length=100, default='Paid',null=True, blank=True)
    receipt_file = models.FileField(upload_to='salary_receipts/', null=True, blank=True)
    created_at = models.DateTimeField(auto_now_add=True,null=True, blank=True)
    remark = models.TextField(null=True, blank=True)
    def __str__(self):
        return f"{self.employee.name} - {self.salary_month.strftime('%B %Y')} - ₹{self.amount_paid}"
    
class AdvanceSalaryRequest(models.Model):
    employee = models.ForeignKey(Employee, on_delete=models.CASCADE)
    salary = models.DecimalField(max_digits=10, decimal_places=2)
    requested_amount = models.DecimalField(max_digits=10, decimal_places=2)
    reason = models.TextField()
    auto_deduct_next_month = models.BooleanField(default=False)
    reference_number = models.CharField(max_length=50, unique=True)
    remarks = models.TextField(blank=True, null=True)
    date = models.DateField(auto_now_add=True)
    approved = models.BooleanField(default=False)

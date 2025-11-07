from django.db import models
from django.conf import settings
from django.utils import timezone
from auditlog.registry import auditlog
from auditlog.models import AuditlogHistoryField
class AccountHolder(models.Model):
    full_name = models.CharField(max_length=100)
    name_of_guardian = models.CharField(max_length=100, null=True, blank=True)
    guardian_relationship_with_applicant = models.CharField(max_length=50, null=True, blank=True)
    date_of_birth = models.DateField(null=True, blank=True)
    email = models.EmailField(null=True, blank=True)
    mobile_number = models.CharField(max_length=15) #for whatsapp and 
    contact_number = models.CharField(max_length=15, null=True, blank=True)  # Optional contact number
    aadhar_number = models.CharField(max_length=12)
    name_of_nominee = models.CharField(max_length=100, null=True, blank=True)
    nominee_relationship_with_applicant = models.CharField(max_length=50, null=True, blank=True)
    address = models.TextField()
    aadhar_document = models.FileField(upload_to='aadhar_documents/', null=True, blank=True)
    photo = models.ImageField(upload_to='account_photos/', null=True, blank=True)
    scheme = models.CharField(max_length=20, choices=[('thanal', 'Thanal'), ('suraksha', 'Suraksha')], default='thanal')
    
    account_number = models.CharField(max_length=20, unique=True)
    balance = models.DecimalField(max_digits=10, decimal_places=2, default=0.00)
    created_at = models.DateTimeField(auto_now_add=True)
    date_of_account_opening = models.DateTimeField(null=True, blank=True)
    loan = models.BooleanField(default=False)
    membership_fee_paid = models.BooleanField(default=False,null=True, blank=True)
    passbook_fee_paid = models.BooleanField(default=False,  null=True, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    status = models.CharField(max_length=20, choices=[('active', 'Active'), ('inactive', 'Inactive')], default='active')
    is_active = models.BooleanField(default=True)
    deactivated_at = models.DateTimeField(null=True, blank=True)
    
    pdf_file = models.FileField(upload_to='pdfs/', null=True, blank=True)
    
    parent_account = models.OneToOneField('self',  on_delete=models.SET_NULL,null=True,blank=True,related_name='thanal_owner') 



    def save(self, *args, **kwargs):
        if not self.date_of_account_opening:
            self.date_of_account_opening = timezone.now().date()  # ✅ Only date part

        if self.pk:
            original = AccountHolder.objects.get(pk=self.pk)
            if original.is_active and not self.is_active:
                self.deactivated_at = timezone.now()

        super().save(*args, **kwargs)

    def __str__(self):
        return f"{self.full_name} - {self.account_number}"

class MembershipFeePayment(models.Model):
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE, related_name='membership_payments', null=True, blank=True)
    amount_paid = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    date_paid = models.DateTimeField(null=True, blank=True)
    paid_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    def save(self, *args, **kwargs):
        # if not self.date_paid:
        #     self.date_paid = timezone.now()
        super().save(*args, **kwargs)
    def __str__(self):
        return f"Membership ₹{self.amount_paid} - {self.account.account_number} on {self.date_paid.date()}"

class PassbookFeePayment(models.Model):
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE, related_name='passbook_payments', null=True, blank=True)
    amount_paid = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    date_paid = models.DateTimeField(null=True, blank=True)
    paid_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    remarks = models.TextField(null=True, blank=True)

    @classmethod
    def times_paid(cls, account):
        return cls.objects.filter(account=account).count()
    def save(self, *args, **kwargs):
        if not self.date_paid:
            self.date_paid = timezone.now()
        super().save(*args, **kwargs)
    def __str__(self):
        return f"Passbook ₹{self.amount_paid} - {self.account.account_number}"
auditlog.register(PassbookFeePayment)
class AccountNumberTracker(models.Model):
    prefix = models.CharField(max_length=5, unique=True)
    last_number = models.PositiveIntegerField(default=10000)

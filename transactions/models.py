from django.db import models
from bankaccounts.models import AccountHolder,PassbookFeePayment
from django.contrib.contenttypes.models import ContentType
from django.contrib.contenttypes.fields import GenericForeignKey
from loan.models import LoanApplication
from django.utils import timezone
import uuid
from django.contrib.auth.models import User
from decimal import Decimal
from userapp.models import CustomUser
from django.conf import settings
from django.utils.text import slugify
from django.db import models
from django.conf import settings
from django.utils import timezone
from decimal import Decimal

# Make sure this helper is available
def get_financial_year_string(date=None):
    if not date:
        date = timezone.now().date()
    year = date.year
    if date.month < 4:
        start = year - 1
        end = year
    else:
        start = year
        end = year + 1
    return f"{str(start)[-2:]}-{str(end)[-2:]}"

# Create your models here.
class Deposit(models.Model):
    auto_id = models.AutoField(primary_key=True)
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE, null=True, blank=True)
    amount = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    date = models.DateTimeField(null=True, blank=True)
    deposit_recipt_number = models.CharField(max_length=50, null=True, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)
    is_loan_disbursement = models.BooleanField(default=False, null=True, blank=True)

    def save(self, *args, **kwargs):
        is_new = self._state.adding  # only set number for new entries
        if not self.date:
            self.date = timezone.now()

        super().save(*args, **kwargs)  # Save once to get auto_id

        if is_new and not self.deposit_recipt_number:
            scheme_code = 'SD' if self.account and self.account.scheme == 'suraksha' else 'TD'
            year_code = get_financial_year_string(self.date)
            serial = str(self.auto_id).zfill(5)
            self.deposit_recipt_number = f"{scheme_code}/{year_code}/{serial}"
            super().save(update_fields=['deposit_recipt_number'])

             # ✅ Now create the transaction
        try:
            Transaction.objects.create(
                deposit=self, 
                account_number=self.account.account_number if self.account else 'N/A',
                
                transaction_type='deposit',
                amount=self.amount,
                timestamp=self.date,
                transaction_number=self.deposit_recipt_number,
                user=self.created_by,
                is_loan_disbursement=self.is_loan_disbursement
            )
        except Exception as e:
            print("Transaction creation failed:", e)

    def __str__(self):
        return f"Deposit of ₹{self.amount} to {self.account} on {self.date} ({self.deposit_recipt_number})"


class Withdrawal(models.Model):
    auto_id = models.AutoField(primary_key=True)
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE, null=True, blank=True)
    amount = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    date = models.DateTimeField(null=True, blank=True)
    withdrawal_recipt_number = models.CharField(max_length=50, null=True, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)

    def save(self, *args, **kwargs):
        is_new = self._state.adding
        if not self.date:
            self.date = timezone.now()

        super().save(*args, **kwargs)

        if is_new and not self.withdrawal_recipt_number:
            scheme_code = 'SW' if self.account and self.account.scheme == 'suraksha' else 'TW'
            year_code = get_financial_year_string(self.date)
            serial = str(self.auto_id).zfill(5)
            self.withdrawal_recipt_number = f"{scheme_code}/{year_code}/{serial}"
            super().save(update_fields=['withdrawal_recipt_number'])

            # ✅ Create the corresponding transaction
            Transaction.objects.create(
                account_number=self.account.account_number if self.account else 'N/A',
                transaction_type='withdrawal',
                amount=self.amount,
                timestamp=self.date,
                transaction_number=self.withdrawal_recipt_number,
                user=self.created_by
            )
    def __str__(self):
        return f"Withdrawal of ₹{self.amount} from {self.account} on {self.date} ({self.withdrawal_recipt_number})"


class Transaction(models.Model):
    TRANSACTION_TYPES = [
        ('deposit', 'Deposit'),
        ('withdrawal', 'Withdrawal'),
        ('loan_repayment', 'Loan Repayment'),
        ('membership_fee', 'Membership Fee'),
        ('passbook_fee', 'Passbook Fee'),
        ('Donation', 'Donation'),
        ('miscellaneous_income', 'Miscellaneous Income'),
        ('miscellaneous_payment', 'Miscellaneous Payment'),
        ('Salary', 'Salary'),
        ('office_expense', 'Office Expense'),
        ('system_maintenance', 'System Maintenance'),
        
    ]
    deposit = models.ForeignKey(Deposit, on_delete=models.CASCADE, null=True, blank=True)
    loan = models.ForeignKey(LoanApplication, on_delete=models.CASCADE, null=True, blank=True)
    account_number = models.CharField(max_length=20)
    transaction_type = models.CharField(max_length=50, choices=TRANSACTION_TYPES)
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    timestamp = models.DateTimeField(null=True, blank=True)
    transaction_number = models.CharField(max_length=100, unique=True, default=uuid.uuid4, null=True, blank=True)
    description = models.TextField(blank=True, null=True)
    user = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)  # 👈 Cash Holder
    is_loan_disbursement = models.BooleanField(default=False,null=True,blank=True)
    passbook_fee_payment = models.ForeignKey(PassbookFeePayment, on_delete=models.CASCADE, null=True, blank=True, related_name='transactions')
    def save(self, *args, **kwargs):
        # Define income and expense transaction types
        income_types = {
            'deposit', 'loan_repayment', 'membership_fee', 'passbook_fee',
            'Donation', 'Miscellaneous Income'
        }
        expense_types = {
            'withdrawal', 'Miscellaneous Payment', 'Office Expense', 'System Maintenance', 'Salary'
        }

        # Set description based on type
        if self.transaction_type in income_types:
            self.description = 'Income'
        elif self.transaction_type in expense_types:
            self.description = 'Expense'
        else:
            pass  # Optional: fallback for future types

        super().save(*args, **kwargs)
    def __str__(self):
        return f"{self.transaction_type.capitalize()} ₹{self.amount} - {self.account_number} on {self.timestamp}"




class CashHolder(models.Model):
    name = models.CharField(max_length=100)
    contact = models.CharField(max_length=20, blank=True, null=True)
    email = models.EmailField(blank=True, null=True)

    def __str__(self):
        return self.name


class CashFlow(models.Model):
    TRANSACTION_TYPE_CHOICES = [
        ('IN', 'Cash In'),
        ('OUT', 'Cash Out'),
    ]

    transaction = models.OneToOneField(Transaction, on_delete=models.CASCADE, related_name='cash_flow')
    cash_holder = models.ForeignKey(CashHolder, on_delete=models.CASCADE, related_name='transactions')
    transaction_type = models.CharField(max_length=3, choices=TRANSACTION_TYPE_CHOICES)
    amount = models.DecimalField(max_digits=12, decimal_places=2)
    timestamp = models.DateTimeField()
    performed_by = models.ForeignKey(CustomUser, on_delete=models.SET_NULL, null=True, related_name='cash_transactions')
    description = models.TextField(blank=True, null=True)

    opening_balance = models.DecimalField(max_digits=12, decimal_places=2, editable=False)
    closing_balance = models.DecimalField(max_digits=12, decimal_places=2, editable=False)

    def save(self, *args, **kwargs):
        # Get the last transaction for the same cash_holder
        last_transaction = CashFlow.objects.filter(cash_holder=self.cash_holder).order_by('-timestamp').first()

        # Determine opening balance
        if last_transaction and last_transaction != self:
            self.opening_balance = last_transaction.closing_balance
        else:
            self.opening_balance = Decimal('0.00')

        # Set timestamp and amount from transaction (if not set)
        if self.transaction:
            self.timestamp = self.transaction.timestamp
            self.amount = self.transaction.amount

        # Determine IN or OUT based on transaction type
        if self.transaction.transaction_type in ['deposit', 'repayment']:
            self.transaction_type = 'IN'
            self.closing_balance = self.opening_balance + self.amount
        else:
            self.transaction_type = 'OUT'
            self.closing_balance = self.opening_balance - self.amount

        super().save(*args, **kwargs)

    def __str__(self):
        return f"{self.get_transaction_type_display()} of ₹{self.amount} by {self.performed_by} on {self.timestamp.strftime('%Y-%m-%d %H:%M:%S')}"
    
    
    
    
    
    
CATEGORY_CHOICES = [
    ('Donation', 'Donation'),
    ('Office Expense', 'Office Expense'),
    ('Salary', 'Salary'),
    ('System Maintenance', 'System Maintenance'),
    ('Miscellaneous Income', 'Miscellaneous Income'),
    ('Miscellaneous Payment', 'Miscellaneous Payment'),
]

class Expense(models.Model):
    date = models.DateField(null=True, blank=True)
    expense_category = models.CharField(max_length=50, choices=CATEGORY_CHOICES)
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    description = models.TextField(blank=True)
    account_number = models.CharField(max_length=50, blank=True, null=True)
    account_holder = models.CharField(max_length=100, blank=True, null=True)
    reference = models.CharField(max_length=50, unique=True, blank=True)
    type = models.CharField(max_length=20, blank=True)
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.SET_NULL, null=True, blank=True)

    def save(self, *args, **kwargs):
        # Auto-set 'type'
        if self.expense_category in ['Miscellaneous Income', 'Donation']:
            self.type = 'Income'
        else:
            self.type = 'Expense'

       

        # Clear account fields if not donation
        if self.expense_category != 'Donation':
            self.account_number = None
            self.account_holder = None

        super().save(*args, **kwargs)

    def __str__(self):
        return f"{self.reference} - {self.expense_category}"
    
    
    
class DailyCashStatus(models.Model):
    date = models.DateField(unique=True)
    opening_balance = models.DecimalField(max_digits=12, decimal_places=2)
    closing_balance = models.DecimalField(max_digits=12, decimal_places=2)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.date} - Opening: ₹{self.opening_balance}, Closing: ₹{self.closing_balance}"
    
class BankBalance(models.Model):
    current_balance = models.DecimalField(max_digits=12, decimal_places=2, default=0.00)

    def __str__(self):
        return f"Current Balance: ₹{self.current_balance}"

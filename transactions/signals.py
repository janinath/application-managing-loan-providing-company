# signals.py
from django.db.models.signals import post_save
from django.dispatch import receiver
from .models import Deposit, Withdrawal, Transaction,Expense,BankBalance
from django.utils import timezone
from decimal import Decimal
from django.utils.timezone import make_aware
        
        
@receiver(post_save, sender=Expense)
def create_transaction_for_expense(sender, instance, created, **kwargs):
    print("Signal triggered")
    if created:
        # Determine transaction type based on category
        if instance.date:
            try:
                # If already aware, this does nothing; if naive, makes it aware
                timestamp = make_aware(instance.date)
            except Exception:
                timestamp = timezone.now()
        else:
            timestamp = timezone.now()
        
        Transaction.objects.create(
            account_number=instance.account_number if instance.account_number else 'N/A',
            transaction_type=instance.expense_category if instance.expense_category else 'No Category provided',
            amount=instance.amount if instance.amount else 0,
            description=instance.expense_category if instance.expense_category else 'No description provided',
            timestamp=timestamp,
            transaction_number=instance.reference if instance.reference else 'N/A',
            user=instance.created_by if instance.created_by else None,
        )
        
        print(f"Transaction created for expense: {instance.expense_category} - Amount: {instance.amount}")
    else:
        pass


@receiver(post_save, sender=Transaction)
def update_current_balance(sender, instance, created, **kwargs):
    if not created:
        return
    #Skip if it's a loan disbursement
    if getattr(instance, 'is_loan_disbursement', False):
        return
    # Get or create the single BankBalance instance
    balance_obj, _ = BankBalance.objects.get_or_create(pk=1)

    income_types = {
         'deposit','Deposit' ,'loan_repayment','Loan Repayment', 'membership_fee', 'Membership Fee','passbook_fee','Passbook Fee',
            'Donation','donation', 'miscellaneous_income','Miscellaneous Income'
    }
    expense_types = {
            'withdrawal', 'Withdrawal','miscellaneous_payment', 'Miscellaneous Payment','office_expense','Office Expense', 'system_maintenance','System Maintenance', 'Salary','salary'
    }
    current = Decimal(str(balance_obj.current_balance))  # Convert to Decimal safely
    amount = Decimal(instance.amount)

    if instance.transaction_type in income_types:
        balance_obj.current_balance = current + amount
    elif instance.transaction_type in expense_types:
        balance_obj.current_balance = current - amount

    balance_obj.save()




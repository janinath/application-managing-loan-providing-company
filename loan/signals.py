
from django.db.models.signals import post_save
from django.dispatch import receiver
from .models import LoanRepayment, LoanRepaymentRecord
from transactions.models import Transaction
from decimal import Decimal
from django.utils import timezone
@receiver(post_save, sender=LoanRepayment)
def update_loan_balance(sender, instance, created, **kwargs):
    if created:
        loan = instance.loan
        repayment_amount = Decimal(str(instance.amount_paid))  # Convert to Decimal safely
        loan.balance -= repayment_amount  # Now both are Decimal
        loan.save()# Save the updated loan balance

@receiver(post_save, sender=LoanRepaymentRecord)
def create_transaction_on_repayment(sender, instance, created, **kwargs):
    if created:
        Transaction.objects.create(
            loan=instance.loan,
            amount=instance.total_amount_paid,
            transaction_type='loan_repayment',
            transaction_number=instance.receipt_number,
            account_number=instance.loan.account.account_number,
            user=instance.created_by,
            timestamp=instance.timestamp,
            description=f"Loan Repayment for {instance.loan.loan_id}",
        )
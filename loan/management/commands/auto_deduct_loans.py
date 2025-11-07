from django.core.management.base import BaseCommand
from django.utils import timezone
from loan.models import LoanSchedule, LoanRepayment
from bankaccounts.models import ThanalAccountHolder, SurakshaAccountHolder  # Import your models
from decimal import Decimal
from django.contrib.auth import get_user_model

User = get_user_model()

# Get your superuser — assuming you have only one superuser
superuser = User.objects.filter(is_superuser=True).first()

class Command(BaseCommand):
    help = 'Auto deduct loan EMIs if balance is sufficient'

    def handle(self, *args, **kwargs):
        today = timezone.now().date()
        pending_dues = LoanSchedule.objects.filter(due_date=today, status__in=['pending', 'delayed'])

        for due in pending_dues:
            account_number = due.loan.account_number
            amount_due = due.amount_due

            # Try getting account from Thanal first
            account = ThanalAccountHolder.objects.filter(account_number=account_number).first()

            # If not found, try Suraksha
            if not account:
                account = SurakshaAccountHolder.objects.filter(account_number=account_number).first()

            if not account:
                self.stdout.write(self.style.ERROR(f'No account found for {account_number}'))
                continue

            if account.balance >= amount_due:
                account.balance -= amount_due
                account.save()

                LoanRepayment.objects.create(
                    loan=due.loan,
                    schedule=due,
                    amount_paid=amount_due,
                    created_by=None  # if available
                )

                due.status = 'paid'
                due.auto_debited = True
                due.save()

                self.stdout.write(self.style.SUCCESS(f'Auto-paid ₹{amount_due} for loan {due.loan.loan_id}'))
            else:
                due.status = 'failed'
                due.save()
                self.stdout.write(self.style.WARNING(f'Insufficient balance for {account_number}'))

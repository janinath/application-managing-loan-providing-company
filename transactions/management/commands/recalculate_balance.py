from django.core.management.base import BaseCommand
from transactions.models import Transaction, BankBalance
from django.db import models

class Command(BaseCommand):
    help = 'Recalculate current bank balance from existing transactions'

    def handle(self, *args, **kwargs):
        income_types = {
            'deposit','Deposit' ,'loan_repayment','Loan Repayment', 'membership_fee', 'Membership Fee','passbook_fee','Passbook Fee',
            'Donation','donation', 'miscellaneous_income','Miscellaneous Income'
        }
        expense_types = {
            'withdrawal', 'Withdrawal','miscellaneous_payment', 'Miscellaneous Payment','office_expense','Office Payment', 'system_maintenance','System Maintenance', 'Salary','salary'
        }

        total_income = Transaction.objects.filter(transaction_type__in=income_types).aggregate(total=models.Sum('amount'))['total'] or 0
        total_expense = Transaction.objects.filter(transaction_type__in=expense_types).aggregate(total=models.Sum('amount'))['total'] or 0

        current_balance = total_income - total_expense

        balance_obj, _ = BankBalance.objects.get_or_create(pk=1)
        balance_obj.current_balance = current_balance
        balance_obj.save()

        self.stdout.write(self.style.SUCCESS(f"Bank balance recalculated: ₹{current_balance}"))

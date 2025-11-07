from django.core.management.base import BaseCommand
from collections import defaultdict
from transactions.models import Deposit, Withdrawal
from transactions.views import get_financial_year_string  # Update this import path

class Command(BaseCommand):
    help = 'Update old TRAN- receipt numbers to new format'

    def handle(self, *args, **kwargs):
        deposit_counters = defaultdict(int)
        withdrawal_counters = defaultdict(int)

        # ------------------- Deposits -------------------
        for deposit in Deposit.objects.filter(deposit_recipt_number__startswith='TRAN-').order_by('date', 'id'):
            scheme = deposit.account.scheme.lower()
            date = deposit.date
            year_code = get_financial_year_string(date)
            prefix_map = {'thanal': 'TD', 'suraksha': 'SD'}
            prefix = prefix_map.get(scheme, 'TD')
            key = f"{prefix}/{year_code}"

            deposit_counters[key] += 1
            serial = str(deposit_counters[key]).zfill(5)
            new_number = f"{key}/{serial}"

            deposit.deposit_recipt_number = new_number
            deposit.save()
            self.stdout.write(f"✅ Updated Deposit {deposit.id}: {new_number}")

        # ------------------- Withdrawals -------------------
        for withdrawal in Withdrawal.objects.filter(withdrawal_recipt_number__startswith='TRAN-').order_by('date', 'id'):
            scheme = withdrawal.account.scheme.lower()
            date = withdrawal.date
            year_code = get_financial_year_string(date)
            prefix_map = {'thanal': 'TW', 'suraksha': 'SW'}
            prefix = prefix_map.get(scheme, 'TW')
            key = f"{prefix}/{year_code}"

            withdrawal_counters[key] += 1
            serial = str(withdrawal_counters[key]).zfill(5)
            new_number = f"{key}/{serial}"

            withdrawal.withdrawal_recipt_number = new_number
            withdrawal.save()
            self.stdout.write(f"✅ Updated Withdrawal {withdrawal.id}: {new_number}")

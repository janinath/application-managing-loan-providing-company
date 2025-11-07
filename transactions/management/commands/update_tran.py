# from django.core.management.base import BaseCommand
# from transactions.models import Deposit, Withdrawal, Transaction
# from collections import defaultdict

# class Command(BaseCommand):
#     help = "Update Transaction.transaction_number based on updated Deposit and Withdrawal receipt numbers"

#     def handle(self, *args, **kwargs):
#         updated_count = 0

#         # ------- Update deposit-linked transactions -------
#         for deposit in Deposit.objects.all().order_by('date', 'id'):
#             txn = Transaction.objects.filter(
#                 transaction_type='deposit',
#                 account_number=deposit.account.account_number,
#                 amount=deposit.amount,
#                 timestamp=deposit.date
#             ).first()

#             if txn:
#                 txn.transaction_number = deposit.deposit_recipt_number
#                 txn.save()
#                 updated_count += 1
#                 self.stdout.write(f"✅ Updated Deposit Transaction ID {txn.id} → {txn.transaction_number}")
#             else:
#                 self.stdout.write(f"⚠️ No transaction found for Deposit ID {deposit.id}")

#         # ------- Update withdrawal-linked transactions -------
#         for withdrawal in Withdrawal.objects.all().order_by('date', 'id'):
#             txn = Transaction.objects.filter(
#                 transaction_type='withdrawal',
#                 account_number=withdrawal.account.account_number,
#                 amount=withdrawal.amount,
#                 timestamp=withdrawal.date
#             ).first()

#             if txn:
#                 txn.transaction_number = withdrawal.withdrawal_recipt_number
#                 txn.save()
#                 updated_count += 1
#                 self.stdout.write(f"✅ Updated Withdrawal Transaction ID {txn.id} → {txn.transaction_number}")
#             else:
#                 self.stdout.write(f"⚠️ No transaction found for Withdrawal ID {withdrawal.id}")

#         self.stdout.write(self.style.SUCCESS(f"\n✅ Total Transactions Updated: {updated_count}"))
from django.core.management.base import BaseCommand
from transactions.models import Deposit, Withdrawal, Transaction
from django.db.models.functions import TruncDate

class Command(BaseCommand):
    help = "Update Transaction.transaction_number using formatted Deposit and Withdrawal receipt numbers"

    def add_arguments(self, parser):
        parser.add_argument('--dry-run', action='store_true', help="Preview updates without saving")

    def handle(self, *args, **options):
        dry_run = options['dry_run']
        updated = 0
        unmatched = 0

        self.stdout.write(self.style.MIGRATE_HEADING("🔄 Updating Deposit-linked Transactions..."))

        for deposit in Deposit.objects.all().order_by('date', 'id'):
            txn = Transaction.objects.filter(
                transaction_type='deposit',
                account_number=deposit.account.account_number,
                amount=deposit.amount
            ).annotate(date_only=TruncDate('timestamp')).filter(date_only=deposit.date).first()

            if txn:
                if txn.transaction_number != deposit.deposit_recipt_number:
                    self.stdout.write(f"✅ DepositTxn {txn.id} ← {deposit.deposit_recipt_number}")
                    if not dry_run:
                        txn.transaction_number = deposit.deposit_recipt_number
                        txn.save()
                    updated += 1
            else:
                self.stdout.write(self.style.WARNING(f"⚠️ No Transaction found for Deposit ID {deposit.id}"))
                unmatched += 1

        self.stdout.write(self.style.MIGRATE_HEADING("🔄 Updating Withdrawal-linked Transactions..."))

        for withdrawal in Withdrawal.objects.all().order_by('date', 'id'):
            txn = Transaction.objects.filter(
                transaction_type='withdrawal',
                account_number=withdrawal.account.account_number,
                amount=withdrawal.amount
            ).annotate(date_only=TruncDate('timestamp')).filter(date_only=withdrawal.date).first()

            if txn:
                if txn.transaction_number != withdrawal.withdrawal_recipt_number:
                    self.stdout.write(f"✅ WithdrawalTxn {txn.id} ← {withdrawal.withdrawal_recipt_number}")
                    if not dry_run:
                        txn.transaction_number = withdrawal.withdrawal_recipt_number
                        txn.save()
                    updated += 1
            else:
                self.stdout.write(self.style.WARNING(f"⚠️ No Transaction found for Withdrawal ID {withdrawal.id}"))
                unmatched += 1

        # Final summary
        self.stdout.write(self.style.SUCCESS(f"\n✅ Done: {updated} transactions updated"))
        self.stdout.write(self.style.NOTICE(f"⚠️ Unmatched: {unmatched} deposits/withdrawals had no linked transactions"))

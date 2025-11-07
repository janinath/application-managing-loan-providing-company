from django.shortcuts import render,redirect
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.http import JsonResponse,HttpResponse
from .models import Deposit, Withdrawal, Transaction,Expense,BankBalance
from bankaccounts.models import AccountHolder,MembershipFeePayment,PassbookFeePayment
from django.utils import timezone
from django.contrib.contenttypes.models import ContentType
from decimal import Decimal
from datetime import datetime, timedelta
from django.db.models.functions import TruncDate
from django.utils.text import slugify
from django.db.models import Sum
from django.db.models.functions import TruncDate
from collections import defaultdict
from datetime import datetime
from datetime import datetime
from itertools import accumulate
from .decorators import check_account_active
from userapp.utils import log_activity
from utils.global_utils import paginate_queryset
from django.db.models import Q
# Create your views here.

def get_aware_datetime(date_str_or_dt):
    """Converts a date string or naive datetime to a timezone-aware datetime."""
    if isinstance(date_str_or_dt, str):
        naive = datetime.strptime(date_str_or_dt, '%Y-%m-%d')
        return timezone.make_aware(naive)
    elif isinstance(date_str_or_dt, datetime):
        return timezone.make_aware(date_str_or_dt) if timezone.is_naive(date_str_or_dt) else date_str_or_dt
    return timezone.now()  # fallback

@login_required
@check_account_active
def manage_transaction(request, transaction_type):
    template_name = (
        'transactions/manage_deposits.html'
        if transaction_type == 'deposit'
        else 'transactions/manage_withdrawals.html'
    )

    # if request.method == 'POST':
    #     print("POST request received in manage_deposits")
    #     account_number = request.POST.get('account_number')
    #     amount = request.POST.get('amount')
    #     # Extract date from form and apply default if missing
    #     date_str = request.POST.get('date')
    #     if not date_str:
    #         date_str = timezone.now().date().isoformat()

    #     aware_date = get_aware_datetime(date_str)

    #     try:
    #         amount = float(amount)
    #     except (TypeError, ValueError):
    #         messages.error(request, "Invalid amount.")
    #         return render(request, template_name)



    #     try:
    #         holder = AccountHolder.objects.get(account_number=account_number)
    #         holder_type = holder.scheme
    #         # Malayalam title based on scheme
    #         if holder.scheme == 'thanal':
    #             malayalam_scheme_title = 'തണൽ പലിശ രഹിത നിധി'
    #         elif holder.scheme == 'suraksha':
    #             malayalam_scheme_title = 'സുരക്ഷ സമ്പാദ്യ പദ്ധതി'
    #         else:
    #             malayalam_scheme_title = ''  # fallback


    #     except AccountHolder.DoesNotExist:
    #         messages.error(request, "Invalid Account Number.")
    #         return render(request, template_name)
    #     receipt_number = generate_unique_receipt_number(holder.scheme, transaction_type, aware_date)

    #     context = {
    #         'holder': holder,
    #         'holder_type': holder.scheme,
    #         'account_number': holder.account_number,
    #         'full_name': getattr(holder, 'full_name', None),
    #         'phone': getattr(holder, 'mobile_number', None),
    #         'aadhar_number': getattr(holder, 'aadhar_number', None),
    #         'amount': amount,
    #         'receipt_number': receipt_number,
    #         'malayalam_scheme_title': malayalam_scheme_title,
    #         'date': aware_date,
    #     }

    #     print(aware_date, "before", transaction_type)

    #     if transaction_type == 'deposit':
    #         holder.balance += Decimal(amount)
    #         holder.save()

    #         new_deposit = Deposit.objects.create(
    #             account=holder,
    #             amount=Decimal(amount),
    #             deposit_recipt_number=receipt_number,
    #             date=aware_date,
    #             created_by=request.user,
    #         )
    #         print(aware_date, "after deposit")
            
    #         context['new_balance'] = holder.balance
    #         context['new_deposit'] = new_deposit

    #     elif transaction_type == 'withdrawal':
    #         if holder.balance >= Decimal(amount):
    #             holder.balance -= Decimal(amount)
    #             holder.save()

    #             new_withdrawal = Withdrawal.objects.create(
    #                 account=holder,
    #                 amount=Decimal(amount),
    #                 withdrawal_recipt_number=receipt_number,
    #                 date=aware_date,
    #                 created_by=request.user,
    #             )
    #             print(aware_date, "after withdrawal")
    #             context['new_balance'] = holder.balance
    #             context['new_withdrawal'] = new_withdrawal
    #         else:
    #             messages.error(request, "Insufficient balance for withdrawal.")
    #             return render(request, template_name)

    #     return render(request, template_name, context)
    if request.method == 'POST':
        account_number = request.POST.get('account_number')
        amount = request.POST.get('amount')
        date_str = request.POST.get('date') or timezone.now().date().isoformat()
        aware_date = get_aware_datetime(date_str)

        try:
            amount = float(amount)
        except (TypeError, ValueError):
            messages.error(request, "Invalid amount.")
            return render(request, template_name)

        try:
            holder = AccountHolder.objects.get(account_number=account_number)
        except AccountHolder.DoesNotExist:
            messages.error(request, "Invalid Account Number.")
            return render(request, template_name)

        holder_type = holder.scheme
        malayalam_scheme_title = (
            'തണൽ പലിശ രഹിത നിധി' if holder_type == 'thanal'
            else 'സുരക്ഷ സമ്പാദ്യ പദ്ധതി' if holder_type == 'suraksha'
            else ''
        )

        context = {
            'holder': holder,
            'holder_type': holder_type,
            'account_number': holder.account_number,
            'full_name': holder.full_name,
            'phone': holder.mobile_number,
            'aadhar_number': holder.aadhar_number,
            'amount': amount,
            'malayalam_scheme_title': malayalam_scheme_title,
            'date': aware_date,
        }

        if transaction_type == 'deposit':
            holder.balance += Decimal(amount)
            holder.save()

            new_deposit = Deposit.objects.create(
                account=holder,
                amount=Decimal(amount),
                date=aware_date,
                created_by=request.user,
            )
            context['new_balance'] = holder.balance
            context['new_deposit'] = new_deposit
            context['receipt_number'] = new_deposit.deposit_recipt_number

        elif transaction_type == 'withdrawal':
            if holder.balance >= Decimal(amount):
                holder.balance -= Decimal(amount)
                holder.save()

                new_withdrawal = Withdrawal.objects.create(
                    account=holder,
                    amount=Decimal(amount),
                    date=aware_date,
                    created_by=request.user,
                )
                context['new_balance'] = holder.balance
                context['new_withdrawal'] = new_withdrawal
                context['receipt_number'] = new_withdrawal.withdrawal_recipt_number
            else:
                messages.error(request, "Insufficient balance for withdrawal.")
                return render(request, template_name)

        return render(request, template_name, context)

    return render(request, template_name)


@login_required
@check_account_active
def get_account_details(request):
    account_number = request.GET.get('account_number', '')
    try:
        acc  = AccountHolder.objects.get(account_number=account_number)
        data = {
            'full_name': acc.full_name.title(),
            'scheme': acc.scheme.capitalize(),
            'mobile_number': acc.mobile_number,
            'aadhar_number': acc.aadhar_number if hasattr(acc, 'aadhar_number') else 'N/A',
            'balance': acc.balance
        }
        return JsonResponse(data)
    except AccountHolder.DoesNotExist:
        return JsonResponse({'error': 'Account not found'}, status=404)
 
# import uuid
# def generate_unique_receipt_number():
#     # Generate a UUID4 string, uppercase, without dashes
#     unique_id = uuid.uuid4().hex.upper()
#     # Take only a portion of it to keep receipt short, say first 8 chars
#     unique_part = unique_id[:8]

#     return f"TRAN-{unique_part}"


# A new version of generate_unique_receipt_number() that:

# Determines financial year (25-26)

# Determines prefix (TD, SW, etc.)

# Generates a serial number like 00001, based on count in DB

# Returns the full code like TD/25-26/00001

from django.utils import timezone

def get_financial_year_string(given_date=None):
    # Use current time in the configured timezone if no date is provided
    tz_now = timezone.localtime(given_date) if given_date else timezone.localtime()
    year = tz_now.year

    # Before April = previous FY
    if tz_now.month < 4:
        start_year = year - 1
    else:
        start_year = year

    end_year = start_year + 1
    return f"{str(start_year)[-2:]}-{str(end_year)[-2:]}"  # e.g. "25-26"


def generate_unique_receipt_number(scheme, transaction_type, txn_date=None):
    from transactions.models import Deposit, Withdrawal  # Adjust as per your app
    from django.utils import timezone

    prefix_map = {
        ('thanal', 'deposit'): 'TD',
        ('thanal', 'withdrawal'): 'TW',
        ('suraksha', 'deposit'): 'SD',
        ('suraksha', 'withdrawal'): 'SW',
    }

    prefix = prefix_map.get((scheme.lower(), transaction_type.lower()))
    if not prefix:
        raise ValueError("Invalid scheme or transaction type")

    # Get financial year string using timezone-aware date
    year_code = get_financial_year_string(txn_date)

    # Count existing transactions for same prefix/year
    if transaction_type == 'deposit':
        count = Deposit.objects.filter(
            deposit_recipt_number__startswith=f"{prefix}/{year_code}/"
        ).count()
    else:
        count = Withdrawal.objects.filter(
            withdrawal_recipt_number__startswith=f"{prefix}/{year_code}/"
        ).count()

    serial = str(count + 1).zfill(5)  # Pad serial like 00001
    return f"{prefix}/{year_code}/{serial}"


from django.utils.dateparse import parse_date
from datetime import timedelta

def day_book(request):
    try:
        queryset = Transaction.objects.all().order_by('-timestamp')
        start_date = request.GET.get('start_date')
        end_date = request.GET.get('end_date')

        if start_date and end_date:
            start = parse_date(start_date)
            end = parse_date(end_date)
            if start and end:
                # Include full end date by adding 1 day
                end = end + timedelta(days=1)
                queryset = queryset.filter(timestamp__gte=start, timestamp__lt=end)
        
        for transaction in queryset:
           
            
            if not transaction.transaction_number:
                transaction.transaction_number = "Ref No"
        search_query = request.GET.get('search')

        if search_query:
            queryset = queryset.filter(
            Q(account_number__icontains=search_query) |
            Q(transaction_type__icontains=search_query) |
            Q(transaction_number__icontains=search_query) |
            Q(description__icontains=search_query) |
            Q(user__username__icontains=search_query)  # If you want to search by cash holder
    )
        items, paginator = paginate_queryset(request, queryset)

        context = {
            'items': items,
        'paginator': paginator,            
        }
        return render(request, 'transactions/daybook.html', context)

    except Exception as e:
        print("Error:", e)
        return render(request, 'transactions/daybook.html', {'all_transactions': []})


@login_required
@check_account_active
def transaction_statements(request):
    if request.method == 'POST':
        account_number = request.POST.get('account_number')
        try:
            account = AccountHolder.objects.get(account_number=account_number)
            customer_name = account.full_name
            closed_date = account.deactivated_at or None
        except AccountHolder.DoesNotExist:
            pass
        start_date = request.POST.get('start_date')
        end_date = request.POST.get('end_date')
        end_date_obj = datetime.strptime(end_date, '%Y-%m-%d') + timedelta(days=1)  # add one day

        #000 Fetch transactions based on the provided filters
    #     transactions = Transaction.objects.filter(
    #         account_number=account_number,
    #         timestamp__range=[start_date, end_date_obj]
    #     ).exclude(
    # transaction_type__in=['membership_fee', 'passbook_fee'])
        
    #     context = {
    #         'transactions': transactions,
    #         'account_number': account_number,
    #         'customer_name': customer_name,
    #         'balance': account.balance if hasattr(account, 'balance') else None,
    #         'start_date': start_date,
    #         'end_date': end_date,
    #         'closed_date': closed_date,
    #     }
    
    #above upto 000 was old code -below is new code ot add running balance ec too
        income_types = {
            'deposit','Deposit', 'loan_repayment','Loan Repayment', 'membership_fee', 'passbook_fee',
            'donation', 'miscellaneous_income','Donation','Miscellaneous Income'
        }
        expense_types = {
            'withdrawal','Withdrawal', 'miscellaneous_payment','Miscellaneous Payment', 'office_expense','Office Expense', 'system_maintenance','System Maintenance', 'salary','Salary'
        }

        # Step 1: Calculate opening balance
        previous_txns = Transaction.objects.filter(
            account_number=account_number,
            timestamp__lt=start_date
        ).exclude(transaction_type__in=['membership_fee', 'passbook_fee','loan_repayment','Loan Repayment'])

        opening_balance = Decimal('0.00')
        for txn in previous_txns:
            txn_type = txn.transaction_type.lower()
            if txn_type in income_types:
                opening_balance += txn.amount
            elif txn_type in expense_types:
                opening_balance -= txn.amount

        # Step 2: Get transactions in range
        transactions = Transaction.objects.filter(
            account_number=account_number,
            timestamp__range=[start_date, end_date_obj]
        ).exclude(transaction_type__in=['membership_fee', 'passbook_fee','loan_repayment','Loan Repayment']).order_by('timestamp', 'id')

        # Step 3: Prepare running balance list
        running_balance = opening_balance
        transaction_data = []
        for txn in transactions:
            txn_type = txn.transaction_type.lower()
            if txn_type in income_types:
                running_balance += txn.amount
            elif txn_type in expense_types:
                running_balance -= txn.amount
            transaction_data.append({
                'txn': txn,
                'balance_after': running_balance
            })

        context = {
            'transactions': transaction_data,
            'account_number': account_number,
            'customer_name': customer_name,
            'balance': account.balance,
            'start_date': start_date,
            'end_date': end_date,
            'closed_date': closed_date,
            'opening_balance': opening_balance,
            'account':account
        }
        return render(request, 'transactions/transaction_history.html', context)

    return render(request, 'transactions/transaction_statements.html')


@login_required
def expense_tracking(request):
    queryset = Expense.objects.all().order_by('-date')
    start_date = request.GET.get('start_date')
    end_date = request.GET.get('end_date')
    if start_date and end_date:
        start = parse_date(start_date)
        end = parse_date(end_date)
        if start and end:
            queryset = queryset.filter(date__range=(start, end))
    search_query = request.GET.get('search')

    if search_query:
        queryset = queryset.filter(
        Q(expense_category__icontains=search_query) |
        Q(description__icontains=search_query) |
        Q(account_number__icontains=search_query) |
        Q(account_holder__icontains=search_query) |
        Q(reference__icontains=search_query) |
        Q(type__icontains=search_query)
    )

    items, paginator = paginate_queryset(request, queryset)

    context = {
        'items': items,
        'paginator': paginator,
        'start_date': start_date,
        'end_date': end_date,
    }

    return render(request, 'transactions/expense_tracking.html', context)
@login_required
def add_expense(request):
    if request.method == 'POST':
        category = request.POST.get('expense_category')
        reference = generate_reference_number(category)
        amount = request.POST.get('amount')
        description = request.POST.get('description')
        account_number = request.POST.get('account_number') if category == "Donation" else None
        account_holder = request.POST.get('account_holder') if category == "Donation" else None
        date = request.POST.get('date')
        aware_date = get_aware_datetime(date)

        INCOME_CATEGORIES = {'Miscellaneous Income', 'Donation'}

        # Determine type
        if category in INCOME_CATEGORIES:
            type_value = 'Income'
        else:
            type_value = 'Expense'

        # Create unique reference number
        

        # Create and save expense
        expense = Expense.objects.create(
            expense_category=category,
            amount=amount,
            description=description,
            account_number=account_number,
            account_holder=account_holder,
            reference=reference,
            type=type_value,
            date=aware_date,
            created_by=request.user  # Assuming you have a user field to track who created it
        )
        messages.success(request, "Transaction is recorded successfully.")
        return redirect('transactions:add_expense')
    return render(request, 'transactions/add_expense.html')


# this is new new code with opening and closng balamce
# from collections import defaultdict
# from django.db.models.functions import TruncDate
# from datetime import datetime
# from .models import Transaction  # if not already imported
# from django.utils.timezone import localtime
def cash_status(request):
    start_date = request.GET.get('start_date')
    end_date = request.GET.get('end_date')
    bank_balance = BankBalance.objects.first()

    transactions = Transaction.objects.all()
    transactions = transactions.filter(is_loan_disbursement=False)

    # Apply date filter if both dates are present
    if start_date and end_date:
        start = parse_date(start_date)
        end = parse_date(end_date)
        if start and end:
            # Include the full day for end_date
            end = datetime.combine(end, datetime.max.time())
            transactions = transactions.filter(timestamp__range=(start, end))

    INFLOW_TYPES = [
        'deposit', 'loan_repayment', 'membership_fee', 'passbook_fee',
        'donation', 'rejoining_fee', 'miscellaneous_income','Deposit','Donation',
        'Rejoining Fee','Membership Fee','Passbook Fee','Loan Repayment','Miscellaneous Income'
    ]
    OUTFLOW_TYPES = [
        'withdrawal', 'loan_disbursement', 'expense',
        'salary', 'system_maintenance', 'miscellaneous_payment' , 'office_expense','Expense',
        'Salary', 'System Maintenance', 'Miscellaneous Payment', 'Office Expense',
        'Withdrawal', 'Loan Disbursement'
    ]

    daily_data = defaultdict(lambda: {'inflow': 0, 'outflow': 0, 'transactions': []})
    holder_totals = defaultdict(lambda: {'inflow': 0, 'outflow': 0})

    for t in transactions:
        if t.timestamp:
            # date_str = localtime(t.timestamp).date().strftime('%d-%b-%Y')
            date_obj = localtime(t.timestamp).date()
            date_str = date_obj.isoformat()  # '2017-02-14'
        else:
            continue

        amount = float(t.amount)
        tx_type = t.transaction_type.replace('_', ' ').title()
        # is_inflow = t.transaction_type in INFLOW_TYPES
        # is_outflow = t.transaction_type in OUTFLOW_TYPES
        is_loan_disbursement = t.is_loan_disbursement

        is_inflow = t.transaction_type in INFLOW_TYPES and not is_loan_disbursement
        is_outflow = t.transaction_type in OUTFLOW_TYPES


        if is_inflow:
            daily_data[date_str]['inflow'] += amount
        elif is_outflow:
            daily_data[date_str]['outflow'] += amount

        daily_data[date_str]['transactions'].append({
            'date': date_str,
            'inflow': amount if is_inflow else 0,
            'outflow': amount if is_outflow else 0,
            'references': t.transaction_number,
            'cash_holder': t.user.username if t.user else 'N/A',
            'category': tx_type,
            'timestamp': localtime(t.timestamp),
        })

        if t.user:
            username = t.user.username
            if is_inflow:
                holder_totals[username]['inflow'] += amount
            elif is_outflow:
                holder_totals[username]['outflow'] += amount

    sorted_dates = sorted(daily_data.keys(), key=lambda x: datetime.strptime(x, '%Y-%m-%d'))

    tx_list = []
    # running_balance = 0
    # ✅ Calculate actual opening balance before the first date in sorted_dates
    if sorted_dates:
        first_date = datetime.strptime(sorted_dates[0], '%Y-%m-%d').date()

        prev_tx = Transaction.objects.filter(
            is_loan_disbursement=False,
            timestamp__lt=datetime.combine(first_date, datetime.min.time())
        )

        prev_inflow = prev_tx.filter(transaction_type__in=INFLOW_TYPES).aggregate(total=Sum('amount'))['total'] or 0
        prev_outflow = prev_tx.filter(transaction_type__in=OUTFLOW_TYPES).aggregate(total=Sum('amount'))['total'] or 0

        running_balance = prev_inflow - prev_outflow
    else:
        running_balance = 0
    today_str = datetime.now().strftime('%d-%b-%Y')
    today_opening = today_closing = 0

    for date in sorted_dates:
        inflow = daily_data[date]['inflow']
        outflow = daily_data[date]['outflow']
        opening = running_balance
        closing = opening + inflow - outflow
        running_balance = closing

        if date == today_str:
            today_opening = opening
            today_closing = closing

        for tx in daily_data[date]['transactions']:
            tx['opening_balance'] = opening
            tx['closing_balance'] = closing
            tx_list.append(tx)

    tx_list.sort(key=lambda x: x['timestamp'], reverse=True)
    # 🔍 Search filter
    search_query = request.GET.get('search')
    if search_query:
        search_query_lower = search_query.lower()
        tx_list = [
            tx for tx in tx_list
            if search_query_lower in tx['references'].lower()
            or search_query_lower in tx['cash_holder'].lower()
            or search_query_lower in tx['category'].lower()
        ]

     # ✅ Apply pagination to tx_list
    paginated_tx_list, paginator = paginate_queryset(request, tx_list)
    return render(request, 'transactions/cash_status.html', {
        'transactions': paginated_tx_list,
        'holder_totals': dict(holder_totals),
        'today_opening_balance': today_opening,
        'today_closing_balance': today_closing,
        'start_date': start_date,
        'end_date': end_date,
        'bank_balance':bank_balance,
        'paginator':paginator
    })

from collections import defaultdict
from datetime import datetime
from django.db.models import Sum, Q
from django.utils import timezone, dateparse
localtime = timezone.localtime
from .models import Transaction, BankBalance
from django.core.paginator import Paginator  # using Django's paginator

# def cash_status(request):
#     start_date = request.GET.get('start_date')
#     end_date = request.GET.get('end_date')
#     bank_balance = BankBalance.objects.first()

#     INFLOW_TYPES = [
#         'deposit', 'loan_repayment', 'membership_fee', 'passbook_fee',
#         'donation', 'rejoining_fee', 'miscellaneous_income',
#         'Deposit', 'Donation', 'Rejoining Fee', 'Membership Fee',
#         'Passbook Fee', 'Loan Repayment', 'Miscellaneous Income'
#     ]
#     OUTFLOW_TYPES = [
#         'withdrawal', 'loan_disbursement', 'expense', 'salary',
#         'system_maintenance', 'miscellaneous_payment', 'office_expense',
#         'Expense', 'Salary', 'System Maintenance', 'Miscellaneous Payment',
#         'Office Expense', 'Withdrawal', 'Loan Disbursement'
#     ]

#     transactions = Transaction.objects.filter(is_loan_disbursement=False)

#     # ✅ Fix: calculate correct opening balance
#     if start_date and end_date:
#         start = dateparse.parse_date(start_date)
#         end = dateparse.parse_date(end_date)
#         if start and end:
#             end = datetime.combine(end, datetime.max.time(), tzinfo=timezone.get_current_timezone())
#             transactions = transactions.filter(timestamp__range=(start, end))

#             prev_balance = Transaction.objects.filter(
#                 is_loan_disbursement=False,
#                 timestamp__lt=datetime.combine(start, datetime.min.time(), tzinfo=timezone.get_current_timezone())
#             ).aggregate(
#                 inflow=Sum('amount', filter=Q(transaction_type__in=INFLOW_TYPES)),
#                 outflow=Sum('amount', filter=Q(transaction_type__in=OUTFLOW_TYPES))
#             )
#             running_balance = (prev_balance['inflow'] or 0) - (prev_balance['outflow'] or 0)
#         else:
#             running_balance = 0
#     else:
#         today = timezone.localdate()
#         prev_balance = Transaction.objects.filter(
#             is_loan_disbursement=False,
#             timestamp__lt=datetime.combine(today, datetime.min.time(), tzinfo=timezone.get_current_timezone())
#         ).aggregate(
#             inflow=Sum('amount', filter=Q(transaction_type__in=INFLOW_TYPES)),
#             outflow=Sum('amount', filter=Q(transaction_type__in=OUTFLOW_TYPES))
#         )
#         running_balance = (prev_balance['inflow'] or 0) - (prev_balance['outflow'] or 0)

#     daily_data = defaultdict(lambda: {'inflow': 0, 'outflow': 0, 'transactions': []})
#     holder_totals = defaultdict(lambda: {'inflow': 0, 'outflow': 0})

#     for t in transactions:
#         if not t.timestamp:
#             continue
#         date_str = localtime(t.timestamp).date().strftime('%d-%b-%Y')
#         amount = float(t.amount)
#         tx_type = t.transaction_type.replace('_', ' ').title()
#         is_inflow = t.transaction_type in INFLOW_TYPES and not t.is_loan_disbursement
#         is_outflow = t.transaction_type in OUTFLOW_TYPES

#         if is_inflow:
#             daily_data[date_str]['inflow'] += amount
#         elif is_outflow:
#             daily_data[date_str]['outflow'] += amount

#         daily_data[date_str]['transactions'].append({
#             'date': date_str,
#             'inflow': amount if is_inflow else 0,
#             'outflow': amount if is_outflow else 0,
#             'references': t.transaction_number,
#             'cash_holder': t.user.username if t.user else 'N/A',
#             'category': tx_type,
#             'timestamp': localtime(t.timestamp),
#         })

#         if t.user:
#             username = t.user.username
#             if is_inflow:
#                 holder_totals[username]['inflow'] += amount
#             elif is_outflow:
#                 holder_totals[username]['outflow'] += amount

#     sorted_dates = sorted(daily_data.keys(), key=lambda x: datetime.strptime(x, '%d-%b-%Y'))
#     tx_list = []
#     today_str = timezone.localdate().strftime('%d-%b-%Y')
#     today_opening = today_closing = 0

#     for date in sorted_dates:
#         inflow = daily_data[date]['inflow']
#         outflow = daily_data[date]['outflow']
#         opening = running_balance
#         closing = opening + inflow - outflow
#         running_balance = closing

#         if date == today_str:
#             today_opening = opening
#             today_closing = closing

#         for tx in daily_data[date]['transactions']:
#             tx['opening_balance'] = opening
#             tx['closing_balance'] = closing
#             tx_list.append(tx)

#     tx_list.sort(key=lambda x: x['timestamp'], reverse=True)

#     search_query = request.GET.get('search')
#     if search_query:
#         search_query_lower = search_query.lower()
#         tx_list = [
#             tx for tx in tx_list
#             if search_query_lower in tx['references'].lower()
#             or search_query_lower in tx['cash_holder'].lower()
#             or search_query_lower in tx['category'].lower()
#         ]

#     paginator = Paginator(tx_list, 20)  # 20 per page
#     page_number = request.GET.get('page')
#     paginated_tx_list = paginator.get_page(page_number)

#     return render(request, 'transactions/cash_status.html', {
#         'transactions': paginated_tx_list,
#         'holder_totals': dict(holder_totals),
#         'today_opening_balance': today_opening,
#         'today_closing_balance': today_closing,
#         'start_date': start_date,
#         'end_date': end_date,
#         'bank_balance': bank_balance,
#         'paginator': paginator
#     })


from .models import Expense
from django.db.models import Max
from django.utils.text import slugify

import uuid

def generate_reference_number(category):
    # Extract part of the category after 3 characters, uppercased
    category_code = category[3:].upper()

    # Generate a short unique identifier using UUID
    unique_id = str(uuid.uuid4())[:8].upper()  # You can adjust the length if needed

    # Final reference format: EXP-<CATEGORYCODE>-<UUID>
    return f"EXP-{unique_id}"


def get_account_holder_name(request):
    account_number = request.GET.get('account_number', '').strip()
    print(f"Received account number: {account_number}")
    name = None

    if account_number:
        try:
            thanal_holder = AccountHolder.objects.get(account_number__iexact=account_number)
            
            name = thanal_holder.full_name
        except AccountHolder.DoesNotExist:
            
            print("No match in either model")

    print(f"Sending back name: {name}")
    return JsonResponse({'name': name})

# def delete_transaction(request, transaction_id):
    
#         try:
#             transaction = Transaction.objects.get(id=transaction_id)
#             account_number = transaction.account_number
#             try:
#              account = AccountHolder.objects.get(account_number=account_number)
#             except AccountHolder.DoesNotExist:
#              pass
#             if transaction.transaction_type=="membership_fee":
#                 # Handle membership fee reversal
#                 account.membership_fee_paid = False 
#                 account.save()
#                 MembershipFeePayment.objects.filter(account=account).delete()
#             # Handle passbook fee reversal (only the matching one)
#             elif transaction.transaction_type == "passbook_fee":
#                 try:
#                     # ✅ Try FK if exists (new records)
#                     payment = transaction.passbook_payment
#                 except AttributeError:
#                     # 🔄 Fallback for old records (no FK)
#                     payment = PassbookFeePayment.objects.filter(
#                         account=account,
#                         date_paid=transaction.timestamp
#                     ).first()
#                  # Reduce bank balance
#                     try:
#                         bank_balance = BankBalance.objects.first()  # or get by ID if you manage multiple
#                         if bank_balance:
#                             bank_balance.current_balance -= transaction.amount
#                             bank_balance.save()
#                     except Exception as e:
#                         print(f"Failed to update bank balance: {e}")
                                    

#                 if payment:
#                     payment.delete()

#                 # ✅ Recheck if any payments remain
#                 if PassbookFeePayment.objects.filter(account=account).exists():
#                     account.passbook_fee_paid = True
#                 else:
#                     account.passbook_fee_paid = False

#                 account.save()


#             if transaction.transaction_type in ['deposit', 'withdrawal']:
#                 # Update account balance
#                 if transaction.transaction_type == 'deposit':
#                     account.balance -= transaction.amount
#                 elif transaction.transaction_type == 'withdrawal':
#                     account.balance += transaction.amount
#                 account.save()
#             transaction.delete()
#             messages.success(request, "Transaction deleted successfully.")
#         except Transaction.DoesNotExist:
#             messages.error(request, "Transaction not found.")
#         return redirect('transactions:day_book')


def delete_transaction(request, transaction_id):
    try:
        transaction = Transaction.objects.get(id=transaction_id)
        account_number = transaction.account_number

        # Try to get the AccountHolder
        try:
            account = AccountHolder.objects.get(account_number=account_number)
        except AccountHolder.DoesNotExist:
            account = None

        # Update membership_fee status
        if transaction.transaction_type == "membership_fee" and account:
            account.membership_fee_paid = False
            account.save()
            MembershipFeePayment.objects.filter(account=account).delete()

        # Handle passbook_fee
        elif transaction.transaction_type == "passbook_fee" and account:
            # Try FK
            payment = getattr(transaction, 'passbook_fee_payment', None)
            
            if not payment:
                # Fallback: Try to find payment by amount and timestamp
                payment = PassbookFeePayment.objects.filter(
                    account=account,
                    amount_paid=transaction.amount,
                    date_paid=transaction.timestamp
                ).order_by('-id').first()

            if payment:
                payment.delete()

            # Update passbook fee paid status
            account.passbook_fee_paid = PassbookFeePayment.objects.filter(account=account).exists()
            account.save()

        

        

      
        # Manually delete related source model
        elif transaction.transaction_type == "deposit":
            Deposit.objects.get(deposit_recipt_number=transaction.transaction_number).delete()
        elif transaction.transaction_type == "withdrawal":
            Withdrawal.objects.get(withdrawal_recipt_number=transaction.transaction_number).delete()
        else:
            Expense.objects.get(
                reference=transaction.transaction_number,
                date=transaction.timestamp,
                amount=transaction.amount
            ).delete()
        # Delete the transaction itself
        transaction.delete()
        # Update Bank Balance
        # Adjust account balance for deposit/withdrawal
        if transaction.transaction_type == 'deposit' and account:
            account.balance -= transaction.amount
            account.save()
        elif transaction.transaction_type == 'withdrawal' and account:
            account.balance += transaction.amount
            account.save()
            
        bank_balance = BankBalance.objects.first()
        if bank_balance:
            income_types = {
                'deposit', 'loan_repayment', 'membership_fee', 'passbook_fee',
                'Donation', 'Miscellaneous Income'
            }
            expense_types = {
                'withdrawal', 'Miscellaneous Payment', 'Office Expense', 'System Maintenance', 'Salary'
            }
            if transaction.transaction_type in income_types:
                bank_balance.current_balance -= transaction.amount
            elif transaction.transaction_type in expense_types:
                bank_balance.current_balance += transaction.amount
            bank_balance.save()
       
        messages.success(request, "Transaction deleted successfully.")
    except Transaction.DoesNotExist:
        messages.error(request, "Transaction not found.")
    except Exception as e:
        messages.error(request, f"Error deleting transaction: {e}")
    return redirect('transactions:day_book')

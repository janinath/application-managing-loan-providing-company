from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.http import HttpResponse, JsonResponse
from django.contrib.auth.decorators import login_required
from django.views.decorators.csrf import csrf_exempt

from django.utils import timezone
from datetime import date, datetime, timedelta
from dateutil.relativedelta import relativedelta
from decimal import Decimal
from django.db.models import Sum
from django.db.models.functions import TruncDate
from django.contrib.contenttypes.models import ContentType

from .models import *
from transactions.models import Transaction, Deposit, Withdrawal
from bankaccounts.models import AccountHolder

from .decorators import check_account_active

import uuid
import json
import traceback
from userapp.utils import log_activity

from utils.global_utils import paginate_queryset
from django.db.models import Q

# Create your views here.
@check_account_active
@login_required
def loan_check_eligibility(request):
    context = {}
    eligible = False
    error_message = None
    account = None
    account_type = None

    if request.method == "POST":
        account_number = request.POST.get("account_number")

        try:
            account = AccountHolder.objects.get(account_number=account_number, is_active=True)
            account_type = account.scheme
        except AccountHolder.DoesNotExist:
            context.update({
                "error_message": "Account not found. Please check and try again.",
                "eligible": eligible
            })
            return render(request, 'loan/loan_check_eligibility.html', context)
        closed_loans = LoanApplication.objects.filter(account=account,status='closed')
        existing_application = LoanApplication.objects.filter(account=account, status='pending').first()
          # ✅ Check if there's a pending loan application
        if existing_application:
            error_message = "Loan application already submitted and is awaiting approval."
            eligible = False
        elif closed_loans:
            loan = closed_loans.order_by('-loan_closed_date').first()
            recent_closed_loan = loan.loan_closed_date
            two_weeks_ago = timezone.now() - timedelta(days=14)
            duration = loan.loan_closed_date - loan.created_at
            print('duration : ',duration)
            if recent_closed_loan and recent_closed_loan >= two_weeks_ago:
                eligible = True
                error_message = "Loan not eligible: Account must be on hold for at least 2 weeks after closing a loan"
            elif duration >= timedelta(days=365):  # 12 months or more
                eligible = True
                error_message = "Loan not eligible: No loan for next 2 years"
                
            elif recent_closed_loan and recent_closed_loan < two_weeks_ago:
                eligible = True
                return redirect('loan:loan_issuance', account_number=account.account_number)
            
      
        
        # ✅ Check for active loan (only if no pending application)
        elif account.loan:
        
            error_message = "This account already has an active loan."
            eligible = False

        # ✅ Check account age (only if no pending or active loan)
        else:
            two_months_ago = timezone.now() - timedelta(days=60)
            if account.date_of_account_opening and account.date_of_account_opening <= two_months_ago:
                eligible = True
                return redirect('loan:loan_issuance', account_number=account.account_number)
            else:
                error_message = "Loan not eligible: Account must be at least 2 months old."
                eligible = True

        # ⬇️ Update context if any condition failed
        context.update({
            "account": account,
            "eligible": eligible,
            "error_message": error_message,
            "account_type": account_type
        })

    return render(request, 'loan/loan_check_eligibility.html', context)

from datetime import datetime
from django.utils import timezone
from django.contrib.auth.decorators import login_required
from django.shortcuts import render, redirect

@login_required    
def loan_issuance(request, account_number):
    try:
        account_holder = AccountHolder.objects.get(account_number=account_number)
        account_type = account_holder.scheme
    except AccountHolder.DoesNotExist:
        account_holder = None
        account_type = None

    if request.method == "POST":
        amount = request.POST.get('amount')
        security_type = request.POST.get('security_type') or request.POST.get('basicSelect')
        date_input = request.POST.get('date')
        

        prefix = 'TL' if account_type == 'thanal' else 'SL'
        loan_id = generate_loan_id(prefix)

        # --- FIXED DATE HANDLING ---
        if date_input:
            try:
                # assume input is YYYY-MM-DD
                naive_dt = datetime.strptime(date_input, "%Y-%m-%d")
                date = timezone.make_aware(naive_dt, timezone.get_current_timezone())
            except Exception:
                # fallback if parsing fails
                date = timezone.now()
        else:
            date = timezone.now()
        # --- END FIX ---

        loan = LoanApplication.objects.create(
            loan_id=loan_id,
            account=account_holder,
            customer_name=account_holder.full_name,
            scheme=account_type,
            created_at=date,   # now a timezone-aware datetime
            amount=amount,
            security_type=security_type
        )

        # Create corresponding LoanSecurity
        security_loan = LoanSecurity.objects.create(
            loan=loan,
            loan_security_id=generate_security_id(loan.id, loan.scheme),
            account=account_holder,
            security_type=security_type,
            admin=request.user
        )

        if security_loan:
            return redirect('loan:route_to_add_security', security_loan.loan_security_id)

    security_types = LoanSecurity.SECURITY_TYPES
    context = {
        "account": account_holder,
        "account_type": account_type,
        "security_types": security_types,
    }
    return render(request, "loan/loan_issuance.html", context)

def generate_loan_id(scheme_prefix):
    last_loan = LoanApplication.objects.filter(loan_id__startswith=scheme_prefix).order_by('id').last()
    if last_loan:
        last_id_num = int(last_loan.loan_id.replace(scheme_prefix, ''))
    else:
        last_id_num = 0
    new_id_num = last_id_num + 1
    return f"{scheme_prefix}{str(new_id_num).zfill(5)}"

@login_required
def loan_applications(request):
    queryset = LoanApplication.objects.all().order_by('-created_at')
    search_query = request.GET.get('search')

    if search_query:
        queryset = queryset.filter(
        Q(loan_id__icontains=search_query) |
        Q(customer_name__icontains=search_query) |
        Q(account__account_number__icontains=search_query) |
        Q(scheme__icontains=search_query) |
        Q(security_type__icontains=search_query) |
        Q(status__icontains=search_query)
    )

    items, paginator = paginate_queryset(request, queryset)

    context = {
        'items': items,
        'paginator': paginator,
    }
    return render(request, 'loan/loan_applications.html', context)

@login_required
def loan_detail(request, loan_id):
    loan = get_object_or_404(LoanApplication, loan_id=loan_id)
    try:
        schedule = LoanSchedule.objects.filter(loan=loan).order_by('due_date')
    except LoanSchedule.DoesNotExist:
        schedule = None
    try:
        loan_security = LoanSecurity.objects.get(loan=loan)
        if loan_security.security_type.lower() == 'gold':
            try:
                gold_security = GoldSecurity.objects.filter(loan_security=loan_security)
            except GoldSecurity.DoesNotExist:
                gold_security = None
        elif loan_security.security_type.lower() == 'vehicle':
            try:
                vehicle_security = VehicleSecurity.objects.filter(loan_security=loan_security)
            except VehicleSecurity.DoesNotExist:
                vehicle_security = None
        elif loan_security.security_type.lower() == 'property':
            try:
                land_security = PropertySecurity.objects.filter(loan_security=loan_security)
            except PropertySecurity.DoesNotExist:
                land_security = None       
        elif loan_security.security_type.lower() == 'other':
            try:
                other_security = OtherSecurity.objects.filter(loan_security=loan_security)
            except OtherSecurity.DoesNotExist:
                other_security = None
            
    except LoanSecurity.DoesNotExist:
        loan_security = None
    context = {
        'loan': loan,
        'schedule': schedule,
        'loan_security': loan_security,
        'gold_security': gold_security if 'gold_security' in locals() else None,
        'vehicle_security': vehicle_security if 'vehicle_security' in locals() else None,   
        'land_security': land_security if 'land_security' in locals() else None,
        'other_security': other_security if 'other_security' in locals() else None,}
    return render(request, 'loan/loan_detail.html', context)

@login_required
def loan_repayments(request):
    queryset = LoanRepaymentRecord.objects.all().order_by('timestamp')
    search_query = request.GET.get('search')
    if search_query:
        queryset = queryset.filter(
        Q(receipt_number__icontains=search_query) |
        Q(loan__loan_id__icontains=search_query) |
        Q(loan__customer_name__icontains=search_query) |
        Q(created_by__username__icontains=search_query)
    )
    items, paginator = paginate_queryset(request, queryset)

    context = {
        'items': items,
        'page_title': 'Loan Repayments',
        'paginator': paginator,
    }
    return render(request, 'loan/loan_repayments.html', context)

@login_required
def update_loan_status(request, loan_id):
    loan = LoanApplication.objects.get(loan_id=loan_id)
    holder = loan.account



    if request.method == 'POST':
        try:
            action = request.POST.get('action')

            if action == 'rejected':
                loan.status = 'rejected'
                loan.save()
                holder.loan = False
                return JsonResponse({'success': True, 'new_status': loan.status})
                
            elif action == 'approve':
                tenure = request.POST.get('tenure')
                emi = request.POST.get('emi')

                if not tenure or not emi:
                    return JsonResponse({'success': False, 'error': 'Tenure and EMI are required.'})

                try:
                    tenure = int(tenure)
                    emi = float(emi)
                except ValueError:
                    return JsonResponse({'success': False, 'error': 'Invalid tenure or EMI format.'})

                loan.status = 'approved'
                loan.tenure = tenure
                loan.emi = emi
                loan.save()

                from datetime import date
                from dateutil.relativedelta import relativedelta

                # start_date = timezone.now().date()
                start_date = loan.created_at  # Use created_at or today's date if not set

                for i in range(tenure):
                    due_date = start_date + relativedelta(months=i+1)
                    LoanSchedule.objects.create(
                        loan=loan,
                        due_date=due_date,
                        amount_due=emi,
                        status='pending'
                    )

                
                

                if holder:
                    holder.balance += loan.amount
                    holder.loan = True
                    holder.save()
                    if holder.scheme == 'thanal':
                        project_code = 'TD'
                    else:
                        project_code = 'SD'

                    deposit = Deposit(
                    account=loan.account,
                    amount=loan.amount,
                    deposit_recipt_number=generate_unique_loan_deposit(project_code,Deposit),
                    date=loan.created_at,
                    created_by=request.user,
                    is_loan_disbursement=True
                )
                deposit.save()

            if request.headers.get('x-requested-with') == 'XMLHttpRequest':
                return JsonResponse({'success': True, 'new_status': loan.status})
        except Exception as e:
            print(traceback.format_exc())  # Log detailed error in console
            return JsonResponse({'success': False, 'error': str(e)}, status=500)

    # return redirect('loan:loan_detail', loan_id=loan.loan_id)

@login_required
def view_schedule_for_one_loan(request, loan_id):
    loan = get_object_or_404(LoanApplication, loan_id=loan_id)

    # Get all schedules for this loan
    queryset = LoanSchedule.objects.filter(loan=loan).order_by('due_date')

    # Optional search (e.g., by due_date or EMI amount)
    search_query = request.GET.get('search')
    if search_query:
        queryset = queryset.filter(
            Q(due_date__icontains=search_query) |
            Q(emi__icontains=search_query) |
            Q(principal__icontains=search_query) |
            Q(interest__icontains=search_query) |
            Q(balance__icontains=search_query)
        )

    # Apply pagination
    items, paginator = paginate_queryset(request, queryset)

    context = {
        'loan': loan,
        'items': items,
        'paginator': paginator,
        'search_query': search_query,
    }
    return render(request, 'loan/view_schedule_for_one_loan.html', context)

@login_required
def repayment_detail(request, loan_id):
    loan = get_object_or_404(LoanApplication, id=loan_id)
    schedules = LoanSchedule.objects.filter(loan=loan).order_by('due_date')
    # Create a list of schedule + related repayments
    schedule_data = []
    for schedule in schedules:
        repayments = LoanRepaymentRecord.objects.filter(schedule=schedule)
        schedule_data.append({
            'schedule': schedule,
            'repayments': repayments,
        })
    repays = LoanRepaymentRecord.objects.filter(loan=loan)

    return render(request, 'loan/repayment_detail.html', {
        'loan': loan,
        'schedule_data': schedule_data,
         'repays': repays,
    })

from datetime import datetime, date
from decimal import Decimal
from django.utils import timezone
from django.contrib import messages
from django.shortcuts import redirect, render
from django.db.models import Sum
from django.contrib.auth.decorators import login_required

@login_required
def make_loan_repayment(request):
    if request.method == 'POST':
        loan_id = request.POST.get('loan_id')
        amount = request.POST.get('amount')
        date_input = request.POST.get('date')

        # --- normalize date safely ---
        date = None
        if date_input:
            try:
                # assume input is YYYY-MM-DD string
                naive_dt = datetime.strptime(date_input, "%Y-%m-%d")
                aware_dt = timezone.make_aware(naive_dt, timezone.get_current_timezone())
                date = aware_dt
            except Exception:
                date = timezone.now()
        else:
            date = timezone.now()

        # --- validate amount ---
        try:
            amount = Decimal(str(amount))
        except Exception:
            messages.error(request, "Invalid amount")
            return redirect('loan:make_loan_repayment')

        # --- fetch loan ---
        try:
            loan = LoanApplication.objects.get(loan_id=loan_id)
        except LoanApplication.DoesNotExist:
            messages.error(request, "Loan ID not found.")
            return redirect('loan:make_loan_repayment')

        # --- get schedules ---
        schedules = LoanSchedule.objects.filter(loan=loan).exclude(status='paid').order_by('due_date')
        if not schedules:
            messages.error(request, "No pending schedules for this loan.")
            return redirect('loan:make_loan_repayment')

        # --- allocate repayment across schedules ---
        remaining_amount = amount
        for schedule in schedules:
            if remaining_amount <= 0:
                break

            total_paid = schedule.loanrepayment_set.aggregate(total=Sum('amount_paid'))['total'] or 0
            amount_due = schedule.amount_due - total_paid

            if amount_due <= 0:
                continue

            pay_amount = min(remaining_amount, amount_due)

            # Create repayment record
            LoanRepayment.objects.create(
                loan=loan,
                schedule=schedule,
                repayment_date=date,   # now always a timezone-aware datetime
                amount_paid=pay_amount,
                receipt_number=generate_unique_loan_repay_number(loan),
                created_by=request.user
            )

            remaining_amount -= pay_amount
            schedule.update_status()

        # --- update loan balance ---
        total_paid = LoanRepayment.objects.filter(loan=loan).aggregate(total=Sum('amount_paid'))['total'] or 0
        loan.balance = loan.amount - total_paid
        loan.save()

        # --- record total repayment event ---
        if amount > 0:
            LoanRepaymentRecord.objects.create(
                loan=loan,
                timestamp=date,
                total_amount_paid=amount,
                receipt_number=generate_unique_loan_repay_number(loan),
                created_by=request.user
            )

        messages.success(request, "Loan Repayment Recorded Successfully")
        return redirect('loan:make_loan_repayment')

    return render(request, 'loan/make_loan_repayment.html')

@login_required
def get_loan_details(request):
    loan_id = request.GET.get('loan_id')
    
    try:
        loan = LoanApplication.objects.get(loan_id=loan_id)
        # Calculate balance (custom logic or dummy for now)
        # schedules = LoanSchedule.objects.filter(loan=loan, status__in=['pending', 'delayed'])
        # balance = sum([s.amount_due for s in schedules])
        data = {
            'account_number': loan.account.account_number,
            'account_holder_name': loan.customer_name,
            'loan_amount': float(loan.amount),
            'balance': float(loan.balance),
        }
        return JsonResponse({'success': True, 'data': data})
        
    except LoanApplication.DoesNotExist:
        data = {
            'account_number': '1',
            'account_holder_name': 'Janih',
            'loan_amount': 20.0,
            'balance': 30.0,
        }
        return JsonResponse(data)

@login_required
def loan_securities(request):
    all_securities = LoanSecurity.objects.all().order_by('-created_at')
    context = {
        'all_securities': all_securities,
    }
    return render(request, 'loan/loan_securities.html', context)

def generate_unique_receipt_number():
    today = timezone.now().date()
    date_str = today.strftime('%Y%m%d')

    deposit_count = LoanRepayment.objects.annotate(date_only=TruncDate('repayment_date')).filter(date_only=today).count()

    total_count = deposit_count + 1

    return f"TRAN-{date_str}-{str(total_count).zfill(3)}"

import datetime
from django.db.models import Max, IntegerField
from django.db.models.functions import Cast, Substr, Length

def generate_unique_loan_repay_number(loan):
    """
    Generate a unique repayment number in the format:
    LR-<PROJECT>/YY-YY/00001
    Example: LR-TD/25-26/00001
    """

    # 1. Get project code from loan scheme
    if loan.scheme.lower() == "thanal":
        project_code = "TD"
    else:
        project_code = "SD"

    # 2. Get financial year (April–March)
    today = datetime.date.today()
    if today.month >= 4:  # FY starts in April
        start_year = today.year % 100
        end_year = (today.year + 1) % 100
    else:
        start_year = (today.year - 1) % 100
        end_year = today.year % 100
    fy_code = f"{start_year:02d}-{end_year:02d}"

    # 3. Prefix
    prefix = f"LR-{project_code}/{fy_code}/"

    # 4. Find last sequence number (numeric, not string)
    last_entry = (
        LoanRepayment.objects
        .filter(receipt_number__startswith=prefix)
        .annotate(seq_num=Cast(Substr("receipt_number", Length("receipt_number") - 4, 5), IntegerField()))
        .aggregate(max_seq=Max("seq_num"))
    )

    last_seq = last_entry["max_seq"] or 0

    # 5. Increment and generate new receipt
    new_seq = last_seq + 1
    seq_str = str(new_seq).zfill(5)
    receipt_number = f"{prefix}{seq_str}"
    return receipt_number



import datetime
from django.db.models import Max

import datetime
from django.db.models import Max, IntegerField
from django.db.models.functions import Cast, Substr, Length

def generate_unique_loan_deposit(project_code: str, model_class):
    """
    Generate a guaranteed unique receipt number for a specific project and financial year.
    Format: LD-<PROJECT>/YY-YY/00001
    Example: LD-TD/25-26/00001
    """

    # 1. Get financial year (April–March)
    today = datetime.date.today()
    if today.month >= 4:  # Financial year starts in April
        start_year = today.year % 100
        end_year = (today.year + 1) % 100
    else:
        start_year = (today.year - 1) % 100
        end_year = today.year % 100

    fy_code = f"{start_year:02d}-{end_year:02d}"

    # 2. Prefix
    prefix = f"LD-{project_code}/{fy_code}/"

    # 3. Get numeric max of last 5 chars
    last_entry = (
        model_class.objects
        .filter(deposit_recipt_number__startswith=prefix)
        .annotate(seq_num=Cast(Substr("deposit_recipt_number", Length("deposit_recipt_number") - 4, 5), IntegerField()))
        .aggregate(max_seq=Max("seq_num"))
    )

    last_seq = last_entry["max_seq"] or 0

    # 4. Generate next sequential number
    new_seq = last_seq + 1
    seq_str = str(new_seq).zfill(5)
    receipt_number = f"{prefix}{seq_str}"

    return receipt_number


@login_required
def update_loan_schedule(request, loan_id):
    loan = get_object_or_404(LoanApplication, loan_id=loan_id)
    schedule = LoanSchedule.objects.filter(loan=loan).order_by('due_date')

    if request.method == "POST":
        # Loop over all schedules and update based on POST data
        for sched in schedule:
            due_date_str = request.POST.get(f'due_date_{sched.id}')
            amount_due_str = request.POST.get(f'amount_due_{sched.id}')

            if not due_date_str or not amount_due_str:
                messages.error(request, f"Missing data for schedule {sched.id}")
                return redirect('loan:update_loan_schedule', loan_id=loan_id)

            try:
                due_date = datetime.strptime(due_date_str, "%Y-%m-%d").date()
                amount_due = float(amount_due_str)

                if amount_due <= 0:
                    messages.error(request, "Amount must be greater than zero.")
                    return redirect('loan:update_loan_schedule', loan_id=loan_id)

                # Update the schedule fields
                sched.due_date = due_date
                sched.amount_due = amount_due
                sched.save()

            except ValueError:
                messages.error(request, "Invalid data format.")
                return redirect('loan:update_loan_schedule', loan_id=loan_id)

        messages.success(request, "Loan schedules updated successfully!")
        return redirect('loan:view_schedule_for_one_loan', loan_id=loan_id)

    # GET request, render the page
    context = {
        'loan': loan,
        'schedule': schedule,
    }
    return render(request, 'loan/update_loan_schedule.html', context)

@csrf_exempt
def ajax_update_schedule(request):
    try:
        data = json.loads(request.body)
        schedule_id = data.get("schedule_id")
        amount_due = data.get("amount_due")
        loan_id = data.get("loan_id")

        if not schedule_id or not loan_id:
            return JsonResponse({"status": "error", "message": "Missing required data."})

        if amount_due is None or float(amount_due) <= 0:
            return JsonResponse({"status": "error", "message": "Amount must be greater than 0."})

        loan = get_object_or_404(LoanApplication, loan_id=loan_id)

        if float(amount_due) > float(loan.balance):
            return JsonResponse({
                "status": "error",
                "message": f"Amount cannot be more than remaining balance ({loan.balance})."
            })

        try:
            schedule = LoanSchedule.objects.get(id=schedule_id)
            schedule.amount_due = amount_due
            return JsonResponse({"status": "success"})
        except LoanSchedule.DoesNotExist:
            return JsonResponse({"status": "error", "message": "Schedule not found."})

    except Exception as e:
        return JsonResponse({"status": "error", "message": str(e)})
    
@csrf_exempt
def ajax_update_schedule_date(request):
    if request.method == "POST":
        try:
            data = json.loads(request.body)
            schedule_id = data.get("schedule_id")
            new_date_str = data.get("new_date")  # format: 'YYYY-MM-DD'

            # Convert string to date
            new_date = datetime.strptime(new_date_str, "%Y-%m-%d").date()

            # Update the schedule
            schedule = LoanSchedule.objects.get(id=schedule_id)
            schedule.due_date = new_date

            return JsonResponse({"status": "success", "new_date": new_date_str})
        except LoanSchedule.DoesNotExist:
            return JsonResponse({"status": "error", "message": "Schedule not found"})
        except Exception as e:
            return JsonResponse({"status": "error", "message": str(e)})

    return JsonResponse({"status": "error", "message": "Invalid request"})

@login_required
def security_details(request, loan_id,loan_security_id):
    loan = get_object_or_404(LoanApplication, id=loan_id)
    loan_security = LoanSecurity.objects.get(loan_security_id=loan_security_id, loan=loan)
    loan_security_id=loan_security_id
    security_type = loan_security.security_type.lower()
    
    context = {
        "loan": loan,
        "loan_security": loan_security,
        "loan_security_id": loan_security_id,
        "security_type": security_type,
        'gold_types': GoldSecurity.GOLD_TYPES
    }
    return render(request, "loan/security_details.html", context)

@login_required
def add_gold_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if GoldSecurity.objects.filter(loan_security=security).exists():
        gold_security = GoldSecurity.objects.get(loan_security=security)
        return render(request, 'loan/security_details.html', {
        'gold_types': GoldSecurity.GOLD_TYPES,
        'security_type': 'gold',
        'loan_security_id': loan_security_id,
        'security': security,
        'gold_security': gold_security,
        'edit_mode': True,  # To indicate edit mode
    })
    if request.method == 'POST':
        item_type = request.POST.get('item_type')
        custom_item_name = request.POST.get('description') if item_type == 'other' else None
        quantity = request.POST.get('quantity')
        total_weight = request.POST.get('total_weight')
        custodian = request.POST.get('custodian')
        print(f"Item Type: {item_type}, Custom Name: {custom_item_name}, Quantity: {quantity}, Total Weight: {total_weight}")
        # Validate required fields
        if not item_type or not quantity or not total_weight:
            return render(request, 'loan/security_details.html', {
                'error': 'Please fill in all required fields.',
                'gold_types': GoldSecurity.GOLD_TYPES,
                'security_type': 'Gold',
            })

        # Get the related loan security
        loan_security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)

        # Create and save the object
        gold = GoldSecurity.objects.create(
            loan_security=loan_security,
            item_type=item_type,
            custom_item_name=custom_item_name,
            quantity=int(quantity),
            total_weight=float(total_weight),
            created_by=request.user,
            custodian=custodian
        )
        messages.success(request, "Gold security added successfully!")
        return redirect('loan:loan_applications')

    return render(request, 'loan/security_details.html', {
        'gold_types': GoldSecurity.GOLD_TYPES,
        'security_type': 'gold',
        'loan_security_id': loan_security_id,
        'security': security,
    })

@login_required
def edit_gold_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if GoldSecurity.objects.filter(loan_security=security).exists():
        gold_security = GoldSecurity.objects.get(loan_security=security)
        if request.method == 'POST':
            item_type = request.POST.get('item_type')
            custom_item_name = request.POST.get('description') if item_type == 'other' else None
            quantity = request.POST.get('quantity')
            total_weight = request.POST.get('total_weight')
            custodian = request.POST.get('custodian')

            # Validate required fields
            if not item_type or not quantity or not total_weight:
                return render(request, 'loan/security_details.html', {
                    'error': 'Please fill in all required fields.',
                    'gold_types': GoldSecurity.GOLD_TYPES,
                    'security_type': 'Gold',
                })

            # Update the object
            gold_security.item_type = item_type
            gold_security.custom_item_name = custom_item_name
            gold_security.quantity = int(quantity)
            gold_security.total_weight = float(total_weight)
            gold_security.custodian=custodian
            gold_security.save()

            messages.success(request, "Gold security updated successfully!")
            return redirect('loan:loan_applications')

        return render(request, 'loan/security_details.html', {
            'gold_types': GoldSecurity.GOLD_TYPES,
            'security_type': 'gold',
            'loan_security_id': loan_security_id,
            'security': security,
            'gold_security': gold_security,
            'edit_mode': True,  # To indicate edit mode
        })
    else:
        messages.error(request, "No gold security found for this loan.")
        return redirect('loan:loan_securities')

@login_required
def add_vehicle_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if VehicleSecurity.objects.filter(loan_security=security).exists():
        vehicle_security = VehicleSecurity.objects.get(loan_security=security)
        return render(request, 'loan/security_details.html', {
            'security_type': 'vehicle',
            'loan_security_id': loan_security_id,
            'security': security,
            'vehicle_security': vehicle_security,
            'edit_mode': True,  # To indicate edit mode
        })
    if request.method == 'POST':
        rc_num = request.POST.get('rc_num')
        reg_number = request.POST.get('reg_number')
        model = request.POST.get('model')
        year = request.POST.get('year')
        custodian = request.POST.get('custodian')
        # Validate required fields
        if not rc_num or not reg_number or not model or not year:
            return render(request, 'loan/security_details.html', {
                'error': 'Please fill in all required fields.',
                'security_type': 'Vehicle',
            })

        # Get the related loan security
        loan_security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)

        # Create and save the object
        vehicle = VehicleSecurity.objects.create(
            loan_security=loan_security,
            rc_number=rc_num,
            registration_number=reg_number,
            model=model,
            manufacture_year=year,
            created_at = timezone.now() ,

            created_by=request.user,
            custodian=custodian
        )
        messages.success(request, "Vehicle security added successfully!")
        return redirect('loan:loan_applications')

    return render(request, 'loan/security_details.html', {
        'security_type': 'vehicle',
        'loan_security_id': loan_security_id,
        'security': security,
    })

@login_required
def edit_vehicle_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if VehicleSecurity.objects.filter(loan_security=security).exists():
        vehicle_security = VehicleSecurity.objects.get(loan_security=security)
        if request.method == 'POST':
            rc_num = request.POST.get('rc_num')
            reg_number = request.POST.get('reg_number')
            model = request.POST.get('model')
            year = request.POST.get('year')
            custodian = request.POST.get('custodian')

            # Validate required fields
            if not rc_num or not reg_number or not model or not year:
                return render(request, 'loan/security_details.html', {
                    'error': 'Please fill in all required fields.',
                    'security_type': 'Vehicle',
                })

            # Update the object
            vehicle_security.rc_number = rc_num
            vehicle_security.registration_number = reg_number
            vehicle_security.model = model
            vehicle_security.manufacture_year = year
            vehicle_security.custodian=custodian
            vehicle_security.save()

            messages.success(request, "Vehicle security updated successfully!")
            return redirect('loan:loan_applications')

        return render(request, 'loan/security_details.html', {
            'security_type': 'vehicle',
            'loan_security_id': loan_security_id,
            'security': security,
            'vehicle_security': vehicle_security,
            'edit_mode': True,  # To indicate edit mode
        })
    else:
        messages.error(request, "No vehicle security found for this loan.")
        return redirect('loan:loan_securities')

@login_required
def add_land_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if PropertySecurity.objects.filter(loan_security=security).exists():
        land_security = PropertySecurity.objects.get(loan_security=security)
        return render(request, 'loan/security_details.html', {
            'security_type': 'property',
            'loan_security_id': loan_security_id,
            'security': security,
            'land_security': land_security,
            'edit_mode': True,  # To indicate edit mode
        })
    if request.method == 'POST':
        doc_name = request.POST.get('doc_name')
        doc_number = request.POST.get('doc_number') 
        land_details = request.POST.get('land_details')
        custodian = request.POST.get('custodian')
        # Validate required fields
        if not doc_name or not doc_number or not land_details:
            return render(request, 'loan/security_details.html', {
                'error': 'Please fill in all required fields.',
                'security_type': 'Property',
            })

        # Get the related loan security
        loan_security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)

        # Create and save the object
        gold = PropertySecurity.objects.create(
            loan_security=loan_security,
            document_name=doc_name,
            document_number=doc_number,
            land_details=land_details,
            created_by=request.user,
            custodian=custodian,
            created_at = timezone.now() ,
        )
        messages.success(request, "Land security added successfully!")
        return redirect('loan:loan_applications')

    return render(request, 'loan/security_details.html', {
        'security_type': 'property',
        'loan_security_id': loan_security_id,
        'security': security,
    })

@login_required
def edit_land_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if PropertySecurity.objects.filter(loan_security=security).exists():
        land_security = PropertySecurity.objects.get(loan_security=security)
        if request.method == 'POST':
            doc_name = request.POST.get('doc_name')
            doc_number = request.POST.get('doc_number') 
            land_details = request.POST.get('land_details')
            custodian = request.POST.get('custodian')

            # Validate required fields
            if not doc_name or not doc_number or not land_details:
                return render(request, 'loan/security_details.html', {
                    'error': 'Please fill in all required fields.',
                    'security_type': 'Property',
                })

            # Update the object
            land_security.document_name = doc_name
            land_security.document_number = doc_number
            land_security.land_details = land_details
            land_security.custodian=custodian
            land_security.save()

            messages.success(request, "Land security updated successfully!")
            return redirect('loan:loan_applications')

        return render(request, 'loan/security_details.html', {
            'security_type': 'property',
            'loan_security_id': loan_security_id,
            'security': security,
            'land_security': land_security,
            'edit_mode': True,  # To indicate edit mode
        })
    else:
        messages.error(request, "No land security found for this loan.")
        return redirect('loan:loan_applications')

@login_required
def add_other_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if OtherSecurity.objects.filter(loan_security=security).exists():
        other_security = OtherSecurity.objects.get(loan_security=security)
        return render(request, 'loan/security_details.html', {
            'security_type': 'other',
            'loan_security_id': loan_security_id,
            'security': security,
            'other_security': other_security,
            'edit_mode': True,  # To indicate edit mode
        })
    if request.method == 'POST':
        des = request.POST.get('des')
        custodian = request.POST.get('custodian')
       
        # Validate required fields
        if not des :
            return render(request, 'loan/security_details.html', {
                'error': 'Please fill in all required fields.',
                'security_type': 'Other',
            })

        # Get the related loan security
        loan_security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)

        # Create and save the object
        gold = OtherSecurity.objects.create(
            loan_security=loan_security,
            description=des,
            created_at = timezone.now() ,
            created_by=request.user,
            custodian=custodian
        )
        messages.success(request, "Security added successfully!")
        return redirect('loan:loan_applications')

    return render(request, 'loan/security_details.html', {
        'security_type': 'other',
        'loan_security_id': loan_security_id,
        'security': security,
    })

@login_required
def edit_other_security(request, loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    if OtherSecurity.objects.filter(loan_security=security).exists():
        other_security = OtherSecurity.objects.get(loan_security=security)
        if request.method == 'POST':
            des = request.POST.get('des')
            custodian = request.POST.get('custodian')

            # Validate required fields
            if not des:
                return render(request, 'loan/security_details.html', {
                    'error': 'Please fill in all required fields.',
                    'security_type': 'Other',
                })

            # Update the object
            other_security.description = des
            other_security.custodian = custodian
            other_security.save()

            messages.success(request, "Other security updated successfully!")
            return redirect('loan:loan_applications')

        return render(request, 'loan/security_details.html', {
            'security_type': 'other',
            'loan_security_id': loan_security_id,
            'security': security,
            'other_security': other_security,
            'edit_mode': True,  # To indicate edit mode
        })

@login_required
def route_to_add_security(request, loan_security_id):
    loan_security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    loan = loan_security.loan
    status = loan.status.lower()
    security_type = loan_security.security_type.lower()

    if status == 'rejected':
        messages.error(request, "This security application has been rejected.")
        return redirect('loan:loan_securities')

    elif status == 'approved':
        return redirect('loan:approved_securities', loan_security_id=loan_security_id)

    elif status == 'pending':
        if security_type == 'gold':
            return redirect('loan:add_gold_security', loan_security_id=loan_security_id)
        elif security_type == 'vehicle':
            return redirect('loan:add_vehicle_security', loan_security_id=loan_security_id)
        elif security_type == 'property':
            return redirect('loan:add_land_security', loan_security_id=loan_security_id)
        elif security_type == 'other':
            return redirect('loan:add_other_security', loan_security_id=loan_security_id)
        else:
            messages.error(request, "Unknown security type.")
            return redirect('loan:loan_securities')

    else:
        messages.error(request, "Invalid loan status.")
        return redirect('loan:loan_securities')

def approved_securities(request,loan_security_id):
    loan_security_id = loan_security_id
    security = get_object_or_404(LoanSecurity, loan_security_id=loan_security_id)
    security_type = security.security_type.lower()
    if security_type == 'gold':
        gold_security = GoldSecurity.objects.filter(loan_security=security).first()
        if not gold_security:
            messages.error(request, "No gold security found for this loan.")
            return redirect('loan:loan_securities')
    elif security_type == 'vehicle':
        vehicle_security = VehicleSecurity.objects.filter(loan_security=security).first()
        if not vehicle_security:
            messages.error(request, "No vehicle security found for this loan.")
            return redirect('loan:loan_securities')
    elif security_type == 'property':
        land_security = PropertySecurity.objects.filter(loan_security=security).first()
        if not land_security:
            messages.error(request, "No land security found for this loan.")
            return redirect('loan:loan_securities')
    elif security_type == 'other':
        other_security = OtherSecurity.objects.filter(loan_security=security).first()
        if not other_security:
            messages.error(request, "No other security found for this loan.")
            return redirect('loan:loan_securities')
    return render(request, 'loan/approved_securities.html', {
        'security': security,
        'security_type': security_type,
        'loan_security_id': loan_security_id,
        'gold_security': gold_security if security_type == 'gold' else None,
        'vehicle_security': vehicle_security if security_type == 'vehicle' else None,
        'land_security': land_security if security_type == 'property' else None,
        'other_security': other_security if security_type == 'other' else None,
        
    })

def generate_security_id(loan_id,scheme_name):
    # Map scheme names to prefixes
    scheme_prefix_map = {
        'suraksha': 'SS',
        'thanal': 'TS',
    }

    # Get the prefix for the given scheme name
    scheme_prefix = scheme_prefix_map.get(scheme_name)
    if not scheme_prefix:
        raise ValueError("Unknown scheme name")

    # Query last used security ID with this prefix
    last_security = LoanSecurity.objects.filter(loan_security_id__startswith=scheme_prefix).order_by('id').last()
    
    if last_security:
        last_id_num = int(last_security.loan_security_id.replace(scheme_prefix, ''))
    else:
        last_id_num = 0

    new_id_num = last_id_num + 1
    return f"{scheme_prefix}{str(new_id_num).zfill(5)}"


@login_required
def loan_delete(request, loan_id):
    loan = get_object_or_404(LoanApplication, loan_id=loan_id)

    # Case 1: Pending or Rejected → safe to delete
    if loan.status in ['pending', 'rejected']:
        account_holder = loan.account
        if account_holder:
            account_holder.loan = False
            account_holder.save()
        loan.delete()
        messages.success(request, "Loan deleted successfully.")
        return redirect('loan:loan_applications')

    # Case 2: Approved
    elif loan.status == 'approved':
        has_repayments = loan.loanrepayment_set.exists()

        if has_repayments:
            # If repayments exist → cannot delete
            messages.error(request, "This loan already has repayments, so it cannot be deleted.")
            return redirect('loan:loan_applications')
        else:
            # If no repayments → reverse the credited amount
            account_holder = loan.account
            if account_holder:
                account_holder.balance -= loan.amount  # Deduct credited loan amount
                account_holder.loan = False
                account_holder.save()
                # Delete related deposit(s) created during approval
                deposits = Deposit.objects.filter(account=account_holder, is_loan_disbursement=True, amount=loan.amount)
                deposits.delete()
            loan.delete()
            messages.success(request, "Loan deleted successfully and amount reversed from account.")
            return redirect('loan:loan_applications')

    # Case 3: Closed
    elif loan.status == 'closed':
        messages.error(request, "Closed loans cannot be deleted.")
        return redirect('loan:loan_applications')

    else:
        messages.error(request, "Invalid loan status.")
        return redirect('loan:loan_applications')

@login_required
def security_delete(request, security_id):
    security = LoanSecurity.objects.get(id=security_id)
    security.delete()
    messages.success(request, "Security deleted successfully.")
    return redirect('loan:loan_securities')
@login_required  
def edit_loanapplication(request,loan_id):
    loan = LoanApplication.objects.get(loan_id=loan_id)
    
    amount = request.GET['amount']
    loan.amount=amount
    loan.save()
    messages.success(request,'Updated Loan Application')
    return redirect('loan:loan_applications')
  
# utils inside views.py (you can later move to utils.py)
def parse_input_date(date_input):
    """
    Safely parse date input from forms.
    - If string (YYYY-MM-DD) → returns timezone-aware datetime
    - If already datetime → ensures timezone-aware
    - If None/invalid → fallback to timezone.now()
    """
    from datetime import datetime
    from django.utils import timezone

    if not date_input:
        return timezone.now()

    if isinstance(date_input, str):
        try:
            naive_dt = datetime.strptime(date_input, "%Y-%m-%d")
            return timezone.make_aware(naive_dt, timezone.get_current_timezone())
        except Exception:
            return timezone.now()

    if isinstance(date_input, datetime):
        if timezone.is_naive(date_input):
            return timezone.make_aware(date_input, timezone.get_current_timezone())
        return date_input

    return timezone.now()

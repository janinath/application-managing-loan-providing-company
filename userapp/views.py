from django.shortcuts import render, redirect
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth import get_user_model
from datetime import date,datetime
from django.http import HttpResponse
import json
import random
import string
from django.db import models
from decimal import Decimal,InvalidOperation
from django.contrib import messages
from django.core.paginator import Paginator, EmptyPage, PageNotAnInteger
from loan.models import LoanRepayment,LoanSchedule
from transactions.models import Transaction,Deposit,Withdrawal
from bankaccounts.models import AccountHolder
from django.utils.timezone import now
from django.db.models import Count, Sum
from django.db import IntegrityError
from urllib.parse import quote
from .utils import log_activity
from utils.global_utils import paginate_queryset
from django.db.models import Q
from . models import Employee, SalarySuspenseAccount,EmployeeSalaryPayment,AdvanceSalaryRequest
from django.http import JsonResponse
from django.shortcuts import get_object_or_404
User = get_user_model()
# Create your views here.
def custom_login(request):
    if request.method == "POST":
        username = request.POST["username"]
        password = request.POST["password"]
        try:
            user = User.objects.get(username=username)
        except User.DoesNotExist:
            return render(request, "userapp/login.html", {"error": "Invalid credentials"})

        # Check if user is locked
        if user.is_locked:
            return render(request, "userapp/login.html", {"error": "Account is locked. Contact Super Admin."})

        # Authenticate user
        authenticated_user = authenticate(request, username=username, password=password)

        if authenticated_user:
            # Reset failed attempts
            user.failed_attempts = 0
            user.save()

             # ✅ Log the login event
            ActivityLog.objects.create(
                user=user,
                action="User logged in",
                ip_address=get_client_ip(request)
            )
            
            if user.first_login:
                login(request, user)
                return redirect("userapp:change_password")
            else:
                login(request, user)
                return redirect("userapp:dashboard")
        else:
            # Increment failed attempts
            user.failed_attempts += 1
            if user.failed_attempts >= 3:
                user.is_locked = True  # Lock the account
                user.save()
                return render(request, "userapp/login.html", {
                    "error": "Account locked. Please contact Administrator.",
                })
            else:
                user.save()
                return render(request, "userapp/login.html", {"error": "Invalid credentials"})

    return render(request, "userapp/login.html")

@login_required
def change_password(request):
    if request.method == "POST":
        new_password = request.POST["new_password"]
        request.user.set_password(new_password)
        request.user.first_login = False
        request.user.save()
        logout(request)
        return redirect("userapp:custom_login")

    return render(request, "userapp/change_password.html")

from django.utils import timezone
from django.db.models.functions import TruncMonth
from django.db.models import Count
from dateutil.relativedelta import relativedelta
import json
from . models import ActivityLog
from . utils import get_client_ip
from django.utils.timezone import now
import calendar

@login_required
def dashboard(request):
    
        all_repayments = LoanRepayment.objects.all().order_by('repayment_date')[:10]
        schedules = LoanSchedule.objects.exclude(status='paid').order_by('due_date')[:10]
        for schedule in schedules:  
            if schedule.due_date:
                schedule.due_in_days = (schedule.due_date - date.today()).days
            else:
                schedule.due_in_days = None
        # Filter only schedules that are due in 10 days or fewer (excluding negatives and None)
        # schedules = [s for s in schedules if s.due_in_days is not None and 0 <= s.due_in_days <= 100]
        for schedule in schedules:
            schedule.update_status()
        top_accounts = Transaction.objects.values('account_number') \
        .annotate(
            frequency=Count('id'),
            volume=Sum('amount')
        ).order_by('-volume')[:4]  # top 5 by transaction volume
        for account in top_accounts:
            acc_num = account['account_number']  # Use dict-style access

            try:
                holder = AccountHolder.objects.get(account_number=acc_num)
                account['display_name'] = holder.full_name
         
            except AccountHolder.DoesNotExist:
                    account['display_name'] = "Unknown Account Holder"
        # Counts
        thanal_count = AccountHolder.objects.filter(scheme='thanal').count()
        suraksha_count = AccountHolder.objects.filter(scheme='suraksha').count()
        transactions_count = Transaction.objects.count()
        thanal_trans_count = Transaction.objects.filter(account_number__startswith='TD').count()
        suraksha_trans_count = Transaction.objects.filter(account_number__startswith='SD').count()
        deposit_count = Deposit.objects.count()
        # thanal_depo_count = Deposit.objects.filter(account.scheme='thanal').count()
        # suraksha_depo_count = Deposit.objects.filter(account__scheme__iexact='suraksha').count()
        # withdrawal_count = Withdrawal.objects.count()
        # thanal_withd_count = Withdrawal.objects.filter(account__scheme__iexact='thanal').count()
        # suraksha_withd_count = Withdrawal.objects.filter(account__scheme__iexact='suraksha').count()
        # Deposits
        thanal_depo_count = Deposit.objects.filter(account__scheme__iexact='thanal').count()
        suraksha_depo_count = Deposit.objects.filter(account__scheme__iexact='suraksha').count()

        # Withdrawals
        withdrawal_count = Withdrawal.objects.count()
        thanal_withd_count = Withdrawal.objects.filter(account__scheme__iexact='thanal').count()
        suraksha_withd_count = Withdrawal.objects.filter(account__scheme__iexact='suraksha').count()

        total_accounts = thanal_count + suraksha_count
        
        # for the graph
        now = timezone.now().date()
        start_date = now - relativedelta(months=11)
        # thanal_monthly = [10, 20, 15, 5, 30, 25, 12, 17, 10, 20, 15, 5]
        # thanal_monthly=json.dumps(thanal_monthly)
        # suraksha_monthly = [5, 15, 10, 20, 12, 10, 8, 13, 9, 15, 12, 10]
        # suraksha_monthly=json.dumps(suraksha_monthly)
        
        # Get data in the last 12 months
        account_data = (
            AccountHolder.objects.filter(created_at__gte=start_date)
            .annotate(month=TruncMonth('created_at'))
            .values('month', 'scheme')
            .annotate(total=Count('id'))
            .order_by('month')
        )
         
         
        # Build month labels and initialize counts
        month_labels = []
        thanal_monthly = []
        suraksha_monthly = []

        for i in range(12):
            month = start_date + relativedelta(months=i)
            month_str = month.strftime('%Y-%m-01')
            month_labels.append(calendar.month_abbr[month.month])

            # Find matching records
            thanal_count = 0
            suraksha_count = 0

            for record in account_data:
                if record['month'].strftime('%Y-%m-01') == month_str:
                    if record['scheme'] == 'thanal':
                        thanal_count = record['total']
                    elif record['scheme'] == 'suraksha':
                        suraksha_count = record['total']

            thanal_monthly.append(thanal_count)
            suraksha_monthly.append(suraksha_count) 
        thanal_monthly=json.dumps(thanal_monthly)
        suraksha_monthly=json.dumps(suraksha_monthly)
        
        # Calculate inflow and outflow
        total_inflow = Transaction.objects.filter(transaction_type='deposit').aggregate(total=models.Sum('amount'))['total'] or Decimal('0')
        total_outflow = Transaction.objects.filter(transaction_type='withdrawal').aggregate(total=models.Sum('amount'))['total'] or Decimal('0')
        total = total_inflow + total_outflow

        if total > 0:
            inflow_percentage = round((total_inflow / total) * 100, 2)
            outflow_percentage = round((total_outflow / total) * 100, 2)
        else:
            inflow_percentage = 0
            outflow_percentage = 0
        inflow_data = [310, 800, 600, 430]  # replace with real values
        inflow_data = json.dumps(inflow_data)
        outflow_data = [250, 700, 500, 400 ]
        outflow_data = json.dumps(outflow_data)
        context = {
                'loans': all_repayments,
                'top_accounts': top_accounts,
                'thanal_count': thanal_count,
                'suraksha_count': suraksha_count,
                'transactions_count': transactions_count,
                'deposit_count': deposit_count,
                'withdrawal_count': withdrawal_count,
                'total_accounts': total_accounts,
                'thanal_monthly': thanal_monthly,
                'suraksha_monthly': suraksha_monthly,
                'month_labels': json.dumps(month_labels),
                'inflow_percentage': inflow_percentage,
                'outflow_percentage': outflow_percentage,
                'inflow_data': inflow_data,
                'outflow_data': outflow_data,
                'schedules':schedules,
                'thanal_trans_count':thanal_trans_count,
                'suraksha_trans_count':suraksha_trans_count,
                'thanal_depo_count':thanal_depo_count,
                'suraksha_depo_count':suraksha_depo_count,
                'thanal_withd_count':thanal_withd_count,
                'suraksha_withd_count':suraksha_withd_count
                
                
            }

        return render(request, "userapp/dashboard.html",context)

@login_required
def manage_users(request):
    if not request.user.is_superuser:
        return redirect("userapp:dashboard")
    queryset = User.objects.all()
    search_query = request.GET.get('search')

    if search_query:
        queryset = queryset.filter(
        Q(username__icontains=search_query) |
        Q(first_name__icontains=search_query) |
        Q(last_name__icontains=search_query) |
        Q(wapp_number__icontains=search_query) |
        Q(account_number__icontains=search_query)
    )
    items, paginator = paginate_queryset(request, queryset)

    context={
         'items': items,
        'paginator': paginator,
        }
    return render(request, "userapp/manage_users.html",context)


def calculate_age(dob):
    if dob:
        today = date.today()
        return today.year - dob.year - ((today.month, today.day) < (dob.month, dob.day))
    return None

@login_required
def add_users(request):
    context = {}
    if not request.user.is_superuser:
        return redirect("userapp:dashboard")

    if request.method == "POST":
        first_name = request.POST["first_name"]
        last_name = request.POST["last_name"]
        dob = request.POST["dob"]
        account_number = request.POST["account_number"]
        wapp_number = request.POST["whatsapp_number"]

        if User.objects.filter(wapp_number=wapp_number).exists():
            messages.error(request, "User with this WhatsApp number already exists. Please check.")
            return render(request, "userapp/add_users.html", context)

        dob_year = datetime.strptime(dob, "%Y-%m-%d").strftime("%Y")
        username_base = first_name[:3].upper() + dob_year
        alternatives = [
            last_name[:3].upper() + dob_year,
            first_name[-3:].upper() + dob_year,
            last_name[-3:].upper() + dob_year,
        ]
        
        # Add random suffix as fallback if all others fail
        suffix_attempts = 1
        tried_usernames = [username_base] + alternatives

        for uname in tried_usernames:
            try:
                password = generate_password()
                new_user = User.objects.create_user(
                    username=uname,
                    first_name=first_name,
                    last_name=last_name,
                    password=password,
                    dob=dob,
                    account_number=account_number,
                    wapp_number=wapp_number,
                    is_staff=True
                )
                break  # success
            except IntegrityError:
                continue  # try next alternative

        else:
            # If all tried usernames failed, try adding random suffix
            while True:
                uname = username_base + str(random.randint(100, 999))
                try:
                    password = generate_password()
                    new_user = User.objects.create_user(
                        username=uname,
                        first_name=first_name,
                        last_name=last_name,
                        password=password,
                        dob=dob,
                        account_number=account_number,
                        wapp_number=wapp_number,
                        is_staff=True
                    )

                    break  # success
                except IntegrityError:
                    suffix_attempts += 1
                    if suffix_attempts > 10:
                        messages.error(request, "Failed to generate unique username. Please try again.")
                        return render(request, "userapp/add_users.html", context)
        log_activity(request, f"Added User {uname}", 'User', f"Mob{wapp_number}")

        # Create WhatsApp link
        message = f"Your account has been created!\nUsername: {uname}\nPassword: {password}"
        encoded_message = quote(message)  # Encodes newlines and special chars properly
        whatsapp_link = f"https://wa.me/{wapp_number}?text={encoded_message}"
        context.update({
            "generated_username": uname,
            "generated_password": password,
            "whatsapp_link": whatsapp_link
        })
        
        return render(request, "userapp/add_users.html", context)
    return render(request, "userapp/add_users.html", context)
def generate_password():
    """Generate an 8-character strong password"""
    characters = string.ascii_letters + string.digits + "!@#$%^&*"
    return "".join(random.choice(characters) for _ in range(8))

@login_required
def unlock_user(request, user_id):
    if not request.user.is_superuser:
        return redirect("userapp:dashboard")

    try:
        user = User.objects.get(id=user_id)
        # Generate temp password and send via WhatsApp
        temp_password = generate_password()
        user.set_password(temp_password)
        user.first_login = True
        user.is_locked = False
        user.failed_attempts = 0
        user.save()
        num=user.wapp_number
        username=user.username
        password=temp_password
        wapp_number=user.wapp_number
      
        message = f"Your account has been created!\nUsername: {username}\nPassword: {password}"
        whatsapp_link = f"https://wa.me/{wapp_number}?text={message.replace(' ', '%20')}"

        # Pass details to template
        context={
            "generated_username": username,
            "generated_password": password,
            "whatsapp_link": whatsapp_link
        }

        return render(request, "userapp/add_users.html", context)  # Show credentials
    except User.DoesNotExist:
        messages.error(request, "User not found!")

    return redirect("userapp:manage_users")

def user_update(request,user_id):
    user = User.objects.get(id=user_id)
    if request.method == "POST":
            user = User.objects.get(id=user_id)
            first_name = request.POST["first_name"]
            last_name = request.POST["last_name"]
            dob = request.POST["dob"]
            account_number = request.POST["account_number"]
            wapp_number = request.POST["whatsapp_number"]
            password = generate_password()
            if User.objects.exclude(id=user_id).filter(wapp_number=wapp_number).exists():
                messages.error(request, "User with this WhatsApp number already exists. Please check.")
                return render(request, "userapp/add_users.html")
            first_name = request.POST["first_name"]
            last_name = request.POST["last_name"]
            dob = request.POST["dob"]
            account_number = request.POST["account_number"]
            wapp_number = request.POST["whatsapp_number"]
            password = generate_password()
            user.first_name=first_name
            user.last_name=last_name
            user.dob=dob
            user.account_number=account_number
            user.wapp_number=wapp_number
            user.save()
            messages.success(request, "The details have been updated")
            return redirect('userapp:manage_users')

    return render(request,'userapp/edit_user.html',{'user':user})
    

def user_logout(request):
    if request.user.is_authenticated:
        request.user.last_logout = now()
        request.user.save()
        
          # ✅ Log the logout
        ActivityLog.objects.create(
            user=request.user,
            action="User logged out",
            ip_address=get_client_ip(request)
        )
    logout(request)
    return redirect('userapp:custom_login')

def user_delete(request, user_id):
    if not request.user.is_superuser:
        return redirect("userapp:dashboard")

    try:
        user = User.objects.get(id=user_id)
        user.delete()
        messages.success(request, "User deleted successfully.")
    except User.DoesNotExist:
        messages.error(request, "User not found.")

    return redirect("userapp:manage_users")

@login_required  
def view_activity_logs(request):
    logs = ActivityLog.objects.all().order_by('-timestamp')  # newest first
    # from auditlog.models import LogEntry

    # logs = LogEntry.objects.all()
    return render(request, 'userapp/activity_logs.html', {'logs': logs})

@login_required
def employee(request):
    if not request.user.is_superuser:
        return redirect("userapp:dashboard")
    queryset = Employee.objects.all()
    search_query = request.GET.get('search')

    if search_query:
        queryset = queryset.filter(
        Q(username__icontains=search_query) |
        Q(first_name__icontains=search_query) |
        Q(last_name__icontains=search_query) |
        Q(wapp_number__icontains=search_query) |
        Q(account_number__icontains=search_query)
    )
    items, paginator = paginate_queryset(request, queryset)

    context={
         'items': items,
        'paginator': paginator,
        }
    return render(request, "userapp/employees.html",context)

@login_required
def employee_add(request):
    users = User.objects.all()
    if request.method == "POST":
        # Get data from the form
        try:
            user_id = request.POST["user_id"]
            user = User.objects.get(id=user_id)
        except:
            user = None
        name = request.POST["name"]
        designation = request.POST["designation"].strip()

        # Split by spaces
        words = designation.split()

        if len(words) == 1:
            # Single word → Capitalize only the first letter
            designation = words[0].capitalize()
        else:
            # Two or more words → First word capitalize, others same as user typed
            designation = words[0].capitalize() + " " + " ".join(words[1:])

        monthly_salary = request.POST["monthly_salary"]
        account_number = request.POST["account_number"]
        thanal_account = AccountHolder.objects.get(account_number=account_number)
        job_started_date = request.POST["job_started_date"]
        whatsapp_number = request.POST["whatsapp_number"]

        # Check if user with this WhatsApp number already exists
        if Employee.objects.filter(whatsapp_number=whatsapp_number).exists():
            messages.error(request, "User with this WhatsApp number already exists.")
            return render(request, "userapp/add_employee.html")

        # Create the user
        user = Employee(
            user=user,
            name=name,
            designation=designation,
            monthly_salary=monthly_salary,
            thanal_account=thanal_account,
            whatsapp_number=whatsapp_number,
            job_started_date=job_started_date
        )
        user.save()

        messages.success(request, "User added successfully.")
        return redirect("userapp:employee")
    context = {
        'users': users,
    }
    return render(request, "userapp/add_employee.html", context)

def validate_user_id(request):
    user_id = request.GET.get('user_id')
    if user_id:
        try:
            user = User.objects.get(id=user_id)
            if Employee.objects.filter(user=user).exists():
                return JsonResponse({'valid': False, 'message': 'An employee already exists with this User ID.'})
            return JsonResponse({'valid': True})
        except User.DoesNotExist:
            return JsonResponse({'valid': False, 'message': 'No such user found.'})
    return JsonResponse({'valid': True})  # not required field

# def validate_account_number(request):
#     acc_no = request.GET.get('account_number')
#     if not acc_no:
#         return JsonResponse({'valid': False, 'message': 'Account number is required.'})
#     if acc_no:
    
#         try:
#             acc = AccountHolder.objects.get(account_number=acc_no)
#             if Employee.objects.filter(thanal_account=acc).exists():
#                 return JsonResponse({'valid': False, 'message': 'An employee is already linked to this account.'})
#             return JsonResponse({'valid': True})
#         except AccountHolder.DoesNotExist:
#             return JsonResponse({'valid': False, 'message': 'Account number not found.'})
#     else:
#         # If account number is not provided, show error
#         return JsonResponse({'valid': False, 'message': 'Account number is required.'})
        
#     return JsonResponse({'valid': True})
# def validate_account_number(request):
#     acc_no = request.GET.get('account_number')
#     name = request.GET.get('name', '').strip().lower()

#     if not acc_no:
#         return JsonResponse({'valid': False, 'message': 'Account number is required.'})

#     try:
#         acc = AccountHolder.objects.get(account_number=acc_no)

#         # Check if already linked to an employee
#         if Employee.objects.filter(thanal_account=acc).exists():
#             return JsonResponse({'valid': False, 'message': 'An employee is already linked to this account.'})

#         # Check name match
#         acc_name = (acc.name or '').strip().lower()

#         if name != acc_name :
#             return JsonResponse({'valid': False, 'message': 'Name mismatch. Please check the entered name.'})

#         return JsonResponse({'valid': True})

#     except AccountHolder.DoesNotExist:
#         return JsonResponse({'valid': False, 'message': 'Account number not found.'})

def validate_account_number(request):
    acc_no = request.GET.get('account_number')
    name = request.GET.get('name', '').strip().lower()  # name from frontend

    if not acc_no:
        return JsonResponse({'valid': False, 'message': 'Account number is required.'})

    try:
        acc = AccountHolder.objects.get(account_number=acc_no)

        # Check if already linked to an employee
        if Employee.objects.filter(thanal_account=acc).exists():
            return JsonResponse({'valid': False, 'message': 'An employee is already linked to this account.'})

        # Check name match
        acc_name = (acc.full_name or '').strip().lower()

        if name != acc_name:
            return JsonResponse({'valid': False, 'message': 'Name mismatch. Please check the entered name.'})

        return JsonResponse({'valid': True})

    except AccountHolder.DoesNotExist:
        return JsonResponse({'valid': False, 'message': 'Account number not found.'})

@login_required
def employee_update(request, employee_id):
    employee = get_object_or_404(Employee, id=employee_id)

    if request.method == "POST":
        try:
            user_id = request.POST.get("user_id")
            user = User.objects.get(username=user_id) if user_id else None
        except User.DoesNotExist:
            user = None

        name = request.POST.get("name")
        designation = request.POST.get("designation")
        monthly_salary = request.POST.get("monthly_salary")
        whatsapp_number = request.POST.get("whatsapp_number")
        account_number = request.POST.get("account_number")
        job_started_date = request.POST.get("job_started_date")

        try:
            thanal_account = AccountHolder.objects.get(account_number=account_number) if account_number else None
        except AccountHolder.DoesNotExist:
            messages.error(request, "Invalid Thanal account number.")
            return render(request, "userapp/edit_employee.html", {'employee': employee})

        # Check for duplicate WhatsApp number (excluding current employee)
        if Employee.objects.exclude(id=employee.id).filter(whatsapp_number=whatsapp_number).exists():
            messages.error(request, "Another user with this WhatsApp number already exists.")
            return render(request, "userapp/edit_employee.html", {'employee': employee})

        # Check for duplicate user or thanal account
        if user and Employee.objects.exclude(id=employee.id).filter(user=user).exists():
            messages.error(request, "This user is already assigned to another employee.")
            return render(request, "userapp/edit_employee.html", {'employee': employee})

        if thanal_account and Employee.objects.exclude(id=employee.id).filter(thanal_account=thanal_account).exists():
            messages.error(request, "This Thanal account is already linked to another employee.")
            return render(request, "userapp/edit_employee.html", {'employee': employee})

        # Update fields
        employee.user = user
        employee.name = name
        employee.designation = designation
        employee.monthly_salary = monthly_salary
        employee.whatsapp_number = whatsapp_number
        employee.thanal_account = thanal_account
        employee.job_started_date = job_started_date

        employee.save()

        messages.success(request, "Employee updated successfully.")
        return redirect("userapp:employee")

    return render(request, "userapp/edit_employee.html", {'employee': employee})

def validate_user_id_edit(request):
    user_id = request.GET.get('user_id')
    employee_id = request.GET.get('employee_id')

    if user_id:
        try:
            user = User.objects.get(username=user_id)
            existing_employee = Employee.objects.filter(user=user).first()
            if existing_employee:
                # If it's not the same employee, then it's already used
                if not employee_id or str(existing_employee.id) != str(employee_id):
                    return JsonResponse({'valid': False, 'message': 'An employee already exists with this User ID.'})
            return JsonResponse({'valid': True})
        except User.DoesNotExist:
            return JsonResponse({'valid': False, 'message': 'No such user found.'})
    return JsonResponse({'valid': True})


def validate_account_number_edit(request):
    acc_no = request.GET.get('account_number')
    employee_id = request.GET.get('employee_id')

    if acc_no:
        try:
            acc = AccountHolder.objects.get(account_number=acc_no)
            existing_employee = Employee.objects.filter(thanal_account=acc).first()
            if existing_employee:
                # If it's not the same employee, then it's already linked
                if not employee_id or str(existing_employee.id) != str(employee_id):
                    return JsonResponse({'valid': False, 'message': 'An employee is already linked to this account.'})
            return JsonResponse({'valid': True})
        except AccountHolder.DoesNotExist:
            return JsonResponse({'valid': False, 'message': 'Account number not found.'})
    return JsonResponse({'valid': True})

def employee_detail_view(request, employee_id):
    employee = get_object_or_404(Employee, id=employee_id)
    return render(request, 'userapp/employee_detail.html', {'employee': employee})

def salary_processing_panel(request):
    salary_balance = SalarySuspenseAccount.objects.first()
    bank_balance = BankBalance.objects.first()
    salary_transactions = SalaryTransaction.objects.all().order_by('-date')
    context = {
        'salary_balance': salary_balance,
        'bank_balance': bank_balance,
        'items': salary_transactions,
    }
    return render(request, 'userapp/salary_processing_panel.html',context)
from transactions.models import BankBalance,Expense
from .models import SalarySuspenseAccount,SalaryTransaction
def transfer_to_suspense(request):
    if request.method == 'POST':
        try:
            amount_str = request.POST.get('amount')
            try:
                amount = Decimal(amount_str)
            except (InvalidOperation, TypeError):
                messages.error(request, "Invalid amount entered.")
                return redirect('userapp:salary_processing_panel')
            bank = BankBalance.objects.first()
            suspense, _ = SalarySuspenseAccount.objects.get_or_create(pk=1)

            if amount <= 0:
                messages.error(request, "Please enter a valid amount.")
            elif bank.current_balance >= amount:
                # this code from deducting from bank is not needed because expense transaction and expense object added
                # Deduct from bank
                # bank.current_balance = bank.current_balance
                # bank.save()

                # Add to suspense
                suspense.total_amount += amount
                suspense.save()


                # Inside your transfer_to_suspense view
                reference = get_next_reference()  # This returns something like SAL-ALC-0725-0001

                Expense.objects.create(
                    date=timezone.now().date(),
                    expense_category='Salary',
                    amount=amount,
                    description='Monthly Salary Allocation to Suspense Account',
                    reference=reference,
                    created_by=request.user
                )
                # create salary transaction
                SalaryTransaction.objects.create(
                    transaction_type='allocation',
                    amount=amount,
                    description='Monthly Salary Allocation to Suspense Account',
                    reference_no=reference,
                    created_by=request.user
                )
                messages.success(request, f"₹{amount} transferred to Salary Suspense Account.")
            else:
                messages.error(request, "Insufficient bank balance.")

        except Exception as e:
            messages.error(request, f"Error: {str(e)}")

        return redirect('userapp:salary_processing_panel')

    return HttpResponse("Invalid request method.", status=405)
from django.db import transaction as db_transaction
#for salary allocation -not repeating the reference number
def get_next_reference(prefix='SAL'):
    from .models import ReferenceCounter
    from datetime import datetime

    with db_transaction.atomic():
        counter, _ = ReferenceCounter.objects.select_for_update().get_or_create(name='salary_allocation')
        counter.last_number += 1
        counter.save()

        now = datetime.now()
        month_year = now.strftime('%m%y')  # e.g. 0725 for July 2025
        ref_no = f"{prefix}-{month_year}-{counter.last_number:04d}"  # e.g. SAL-ALC-0725-0001
        return ref_no
from django.utils.timezone import localtime   
@login_required
def monthly_salary_disbursement(request):
    if not request.user.is_superuser:
        return redirect("userapp:dashboard")
    suspense_balance = SalarySuspenseAccount.objects.first()
    # Use Indian timezone-aware date
    today = localtime(now()).date()
    month_start = today.replace(day=1)

    # Filter + Pagination
    queryset = Employee.objects.all()
    search_query = request.GET.get('search')

    if search_query:
        queryset = queryset.filter(
            Q(name__icontains=search_query) |
            Q(designation__icontains=search_query) |
            Q(whatsapp_number__icontains=search_query) |
            Q(thanal_account__account_number__icontains=search_query)
        )

    items, paginator = paginate_queryset(request, queryset)

    # Auto-create salary payment records only for unpaid or non-existing ones
   
    # Create/update salary payment records with advance deductions
    for emp in items:
        base_salary = emp.monthly_salary or Decimal(0)

        # Check for any advance already paid in this month
        advance_paid = AdvanceSalaryRequest.objects.filter(
            employee=emp,
            approved=True,
            date__year=month_start.year,
            date__month=month_start.month
        ).aggregate(total=models.Sum('requested_amount'))['total'] or Decimal(0)
         # Find any existing salary payment record
        existing_payment = EmployeeSalaryPayment.objects.filter(
        employee=emp,
        salary_month=month_start
        ).first()
        # If partially paid exists
        if existing_payment and existing_payment.status == 'Partially_Paid':
            already_paid = existing_payment.amount_paid
            remaining_salary = (base_salary - advance_paid) - already_paid
            remaining_salary = max(remaining_salary, Decimal(0))

            # Update the remaining amount to be paid now
            existing_payment.amount_paid = already_paid + remaining_salary
            existing_payment.remark = f"Partially Paid earlier {already_paid}, Advance ₹{advance_paid}."
            existing_payment.status = 'Pending'  # so that POST will disburse now
            existing_payment.save()
            net_salary = base_salary - advance_paid
            net_salary = max(net_salary, Decimal(0))  # Just in case of over-advance

            existing_payment = EmployeeSalaryPayment.objects.filter(employee=emp, salary_month=month_start).first()
        else:
            # No partial payment exists yet — create or update normally
            net_salary = base_salary - advance_paid
            net_salary = max(net_salary, Decimal(0))
            if not existing_payment:
                EmployeeSalaryPayment.objects.create(
                employee=emp,
                salary_month=month_start,
                amount_paid=net_salary,
                status='Pending',
                remark=f"Advance ₹{advance_paid} already paid." if advance_paid > 0 else ""
            )
            elif existing_payment.status == 'Pending':
                if existing_payment.amount_paid != net_salary:
                    existing_payment.amount_paid = net_salary
                    if advance_paid > 0:
                        existing_payment.remark = f"Advance ₹{advance_paid} already paid."
                existing_payment.save()

    # Get all payments for this page
    payments = EmployeeSalaryPayment.objects.filter(
        salary_month=month_start,
        employee__in=items
    ).order_by('employee__name')

    # Handle salary disbursement
    if request.method == 'POST':
        try:
            with db_transaction.atomic():
                suspense = SalarySuspenseAccount.objects.first()
                unpaid_payments = payments.filter(status='Pending')
                total_amount = unpaid_payments.aggregate(total=models.Sum('amount_paid'))['total'] or Decimal(0)

                if total_amount > suspense.total_amount:
                    messages.error(request, "Not enough balance in Salary Suspense Account.")
                    return redirect('userapp:monthly_salary_disbursement')

                # Deduct from suspense
                suspense.total_amount -= total_amount
                suspense.save()

                # Create SalaryTransaction and update payment statuses
                for payment in unpaid_payments:
                    payment.status = 'Paid'
                    payment.save()
                    
                    # Create a Deposit to the employee's thanal account
                    Deposit.objects.create(
                        account=payment.employee.thanal_account,
                        amount=payment.amount_paid,
                        created_by=request.user,
                        is_loan_disbursement=False  # Since this is salary, not a loan
                    )

                    account_holder = AccountHolder.objects.get(account_number=payment.employee.thanal_account.account_number)
                    account_holder.balance += payment.amount_paid
                    account_holder.save()

                    ref = get_next_reference(prefix='SAL-DIS')
                    SalaryTransaction.objects.create(
                        transaction_type='disbursement',
                        amount=payment.amount_paid,
                        reference_no=ref,
                        description=f'Salary disbursed for {payment.salary_month.strftime("%B %Y")}',
                        employee=payment.employee,
                        created_by=request.user
                    )

                messages.success(request, f"Salaries disbursed successfully for {unpaid_payments.count()} employees.")
        except Exception as e:
            messages.error(request, f"Error during salary disbursement: {str(e)}")
        return redirect('userapp:monthly_salary_disbursement')

    context = {
        'items': items,
        'paginator': paginator,
        'payments': payments,
        'search_query': search_query,
        'suspense_balance': suspense_balance if suspense_balance else None,
    }
    return render(request, "userapp/monthly_salary_disbursement.html", context)

def validate_employee(request):
    emp_id = request.GET.get('employee_id')
    try:
        emp = Employee.objects.get(employee_id=emp_id)
        return JsonResponse({
            'valid': True,
            'designation': emp.designation,
            'salary': float(emp.monthly_salary),
            'account_number': emp.thanal_account.account_number  # Adjust as per your model relation
        })
    except Employee.DoesNotExist:
        return JsonResponse({'valid': False})
    
from decimal import Decimal
from datetime import date
from django.shortcuts import render, get_object_or_404, redirect
from django.contrib import messages
from .models import Employee, EmployeeSalaryPayment, SalarySuspenseAccount, AdvanceSalaryRequest, SalaryTransaction


def add_advance_salary(request):
    if request.method == 'POST':
        try:
            employee_id = request.POST.get('employee_id')
            requested_amount = Decimal(request.POST.get('requested_amount'))
            reason = request.POST.get('reason')
            remarks = request.POST.get('remarks', '')
            auto_deduct = request.POST.get('auto_deduct_next_month') == 'on'

            today = date.today()
            salary_month = today.replace(day=1)

            employee = get_object_or_404(Employee, employee_id=employee_id)
            salary = employee.monthly_salary or Decimal(0)

           
            # 1. Ensure/prepare EmployeeSalaryPayment record
            payment, created = EmployeeSalaryPayment.objects.get_or_create(
                employee=employee,
                salary_month=salary_month,
                defaults={
                    'amount_paid': Decimal('0.00'),
                    'status': 'Partially_Paid',
                    'remark': ''
                }
            )

            # 2. Deduct from SalarySuspenseAccount (i.e., give advance)
            suspense = SalarySuspenseAccount.objects.first()
            if requested_amount > suspense.total_amount:
                messages.error(request, "Not enough funds in Salary Suspense Account.")
                return redirect('userapp:add_advance_salary')

            suspense.total_amount -= requested_amount
            suspense.save()

            # 3. Record this advance inside the salary payment record
            payment.amount_paid += requested_amount     # Track total advance paid
            payment.status = 'Partially_Paid'
            remark_note = f"Advance of ₹{requested_amount} given."
            payment.remark = (payment.remark + "\n" + remark_note).strip()
            payment.save()

            # 4. Create AdvanceSalaryRequest
            ref = get_next_reference(prefix='SAL-ADV')
            AdvanceSalaryRequest.objects.create(
                employee=employee,
                salary=salary,
                requested_amount=requested_amount,
                reason=reason,
                auto_deduct_next_month=auto_deduct,
                reference_number=ref,
                remarks=remarks,
                approved=True  # if you're not using approval workflow
            )
            
            # Also credit the employee's thanal account (Deposit)
            Deposit.objects.create(
                account=employee.thanal_account,
                amount=requested_amount,
                created_by=request.user,
                is_loan_disbursement=False
            )
            account_holder = AccountHolder.objects.get(account_number=employee.thanal_account.account_number)
            account_holder.balance += requested_amount
            account_holder.save()
            # 5. Create SalaryTransaction
            SalaryTransaction.objects.create(
                transaction_type='advance',
                amount=requested_amount,
                reference_no=ref,
                description=f"Advance salary for {employee.name} - {salary_month.strftime('%B %Y')}",
                employee=employee,
                created_by=request.user
            )

            messages.success(
                request,
                f"Advance salary of ₹{requested_amount} processed for {employee.name}."
            )
        except Exception as e:
            messages.error(request, f"Error: {str(e)}")

        return redirect('userapp:add_advance_salary')

    return render(request, "userapp/advance_salary.html")

def pay_slips(request, employee_id):
    employee = get_object_or_404(Employee, id=employee_id)
    salary_payments = EmployeeSalaryPayment.objects.filter(employee=employee).order_by('-salary_month')
    
    # Pagination
    items, paginator = paginate_queryset(request, salary_payments)

    context = {
        'employee': employee,
        'items': items,
        'paginator': paginator,
    }
    return render(request, 'userapp/pay_slips.html', context)

def print_pay_slip(request, payment_id):
    payment = get_object_or_404(EmployeeSalaryPayment, id=payment_id)
    return render(request, 'userapp/print_pay_slip.html', {'payment': payment})

User = get_user_model()

def get_user_details(request):
    user_id = request.GET.get('user_id')
    try:
        user = User.objects.get(id=user_id)
        return JsonResponse({
            'first_name': f"{user.first_name} {user.last_name}".strip(),
            'wapp_number': user.wapp_number,
        })
    except User.DoesNotExist:
        return JsonResponse({'error': 'User not found'}, status=404)


def delete_employee(request, employee_id):
    employee = get_object_or_404(Employee, id=employee_id)
    if request.method == "POST":
        employee.delete()
        messages.success(request, "Employee deleted successfully.")
        return redirect('userapp:employee')
    return HttpResponse("Invalid request", status=400)

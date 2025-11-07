from django.shortcuts import render, redirect,get_object_or_404
from django.contrib import messages
from .models import AccountHolder,MembershipFeePayment, PassbookFeePayment, AccountNumberTracker
from django.contrib.auth.decorators import login_required
import random
from django.http import JsonResponse,HttpResponse
from transactions.models import Transaction
from django.utils import timezone
from django.utils.safestring import mark_safe
from decimal import Decimal
import uuid
from dateutil.relativedelta import relativedelta
from django.apps import apps
from django.http import HttpResponse, Http404
from userapp.utils import log_activity
from django.template.loader import render_to_string
from utils.global_utils import paginate_queryset
from django.db.models import Q
from django.db import IntegrityError
from transactions.views import get_aware_datetime
from loan.models import LoanApplication
# Create your views here.
def handle_add_account(request, scheme_name):
    if request.method == 'POST':
        if scheme_name == 'suraksha':
            thanal_acc_number = request.POST.get('thanal_account_number')
            try:
                parent = AccountHolder.objects.get(account_number=thanal_acc_number, scheme='thanal')
            except AccountHolder.DoesNotExist:
                messages.error(request, "Please Enter a Valid Thanal Account Number")
                return redirect('bankaccounts:add_suraksha')

            if AccountHolder.objects.filter(scheme='suraksha', parent_account=parent).exists():
                messages.error(request, "This Thanal account already has a Suraksha account.")
                return redirect('bankaccounts:add_{scheme_name}')
        account_number = request.POST.get('account_number')
        if account_number:
            if len(account_number) != 7:
                messages.error(request, "Account number should be 7 digits long.")
                return redirect(f'bankaccounts:add_{scheme_name}')
        full_name = request.POST.get('full_name')
        name_of_guardian = request.POST.get('name_of_guardian')
        guardian_relationship_with_applicant = request.POST.get('guardian_relationship_with_applicant')
        dob = request.POST.get('dob')
        email = request.POST.get('email')
        whatsapp_number = request.POST.get('whatsapp_number')
        contact_number = request.POST.get('contact_number', None)  # Optional contact number
        aadhar_number = request.POST.get('aadhar_number')
        date_of_account_opening = request.POST.get('date_of_account_opening')
        if scheme_name == 'thanal':
            account_number_prefix = 'TD'
        elif scheme_name == 'suraksha':
            account_number_prefix = 'SD'
        else:
            messages.error(request, "Invalid scheme name.")
            return redirect(f'bankaccounts:add_{scheme_name}')

        # if len(aadhar_number) != 12 or not aadhar_number.isdigit():
        #     messages.error(request, "Invalid Aadhar number. It should be 12 digits.")
        #     return redirect(f'bankaccounts:add_{scheme_name}')
        if not dob:
            dob = None
        name_of_nominee = request.POST.get('nominee_name')
        nominee_relationship_with_applicant = request.POST.get('relationship_with_applicant')
        address = request.POST.get('address')
        aadhar_document = request.FILES.get('aadhar_document')
        photo = request.FILES.get('photo')
        if not account_number:
            account_number = generate_account_number(account_number_prefix)
        created_by = request.user
        if date_of_account_opening:
            date_of_account_opening = date_of_account_opening
        else :
            date_of_account_opening = timezone.now()
        try:
            new_holder = AccountHolder.objects.create(
            full_name=full_name,
            name_of_guardian=name_of_guardian,
            guardian_relationship_with_applicant=guardian_relationship_with_applicant,
            date_of_birth=dob,
            email=email,
            mobile_number=whatsapp_number,
            contact_number=contact_number,
            aadhar_number=aadhar_number,
            name_of_nominee=name_of_nominee,
            nominee_relationship_with_applicant=nominee_relationship_with_applicant,
            address=address,
            aadhar_document=aadhar_document,
            photo=photo,
            scheme=scheme_name,
            balance=Decimal('0.00'),
            account_number=account_number,
            date_of_account_opening=date_of_account_opening,
            created_by=created_by,
            parent_account=parent if scheme_name == 'suraksha' else None
        )

            whatsapp_message = f"""
        {scheme_name.capitalize()} Account Created Successfully!
        Account Number: {new_holder.account_number}
        Full Name: {new_holder.full_name}
        DOB: {new_holder.date_of_birth}
        Address: {new_holder.address}
        WhatsApp Number: {new_holder.mobile_number}
        Email: {new_holder.email}
        Opening Balance: ₹{new_holder.balance}
        """
            context = {
            'account_holder': new_holder,
            'whatsapp_message': whatsapp_message,
            'scheme_name': scheme_name,
        }
            return render(request, 'bankaccounts/add_account.html', context)
        except IntegrityError as e:
            if 'account_number' in str(e):
                messages.error(request, f"Account number '{account_number}' already exists.")
            else:
                messages.error(request, "An error occurred while creating the account.")
            return redirect(f'bankaccounts:add_{scheme_name}')

    return render(request, 'bankaccounts/add_account.html', {'scheme_name': scheme_name})

@login_required
def add_thanal(request):
    return handle_add_account(request, scheme_name='thanal')

@login_required
def add_suraksha(request):
    return handle_add_account(request, scheme_name='suraksha')

@login_required
def manage_scheme_accounts(request, scheme_name):
    queryset = AccountHolder.objects.filter(scheme=scheme_name).order_by('-created_at')
    # 🔍 Search filter
    search_query = request.GET.get('search')
    if search_query:
        queryset = queryset.filter(
            Q(full_name__icontains=search_query) |
            Q(mobile_number__icontains=search_query) |
            Q(account_number__icontains=search_query) |
            Q(aadhar_number__icontains=search_query) |
            Q(email__icontains=search_query) |
            Q(name_of_nominee__icontains=search_query)
        )


    for account in queryset:
        account.passbook_times_paid = PassbookFeePayment.times_paid(account)
        account.passbook_payment_details = PassbookFeePayment.objects.filter(account=account).order_by('-date_paid')
    items, paginator = paginate_queryset(request, queryset)
    context = {
       
        'items': items,
        'paginator': paginator,
        'scheme_name': scheme_name,
        
    }
    return render(request, 'bankaccounts/scheme_accounts.html', context)

def generate_account_number(prefix):
    tracker, created = AccountNumberTracker.objects.get_or_create(prefix=prefix)
    tracker.last_number += 1
    tracker.save()
    return f"{prefix}{tracker.last_number}"

@login_required
def membership_fee(request):
    # account_id=1
    # try:
    #     # First, check in AccountHolder
    #     account = AccountHolder.objects.get(id=account_id)
    #     account_number = account.account_number
    #     account_holder = account.full_name
    #     account_type = account.scheme.capitalize()    
    # except AccountHolder.DoesNotExist:
    #     messages.error(request, "Account number not found!")
    #     return redirect('bankaccounts:membership_fee')
    if request.method == 'POST':
        account_number = request.POST.get('account_number')
        date_paid = request.POST.get('paid_date')
        try:
        # First, check in AccountHolder
            account = AccountHolder.objects.get(account_number=account_number)
            account_holder = account.full_name
            account_type = account.scheme.capitalize()    
        except AccountHolder.DoesNotExist:
            messages.error(request, "Account number not found!")
            return redirect('bankaccounts:membership_fee')
        if date_paid:
            date_paid = date_paid
        else:
            date_paid = timezone.now()
        membership_fee = request.POST.get('membership_fee')
        # Now check if already paid
        if account.membership_fee_paid:
            messages.error(request, "Membership fee already paid. You cannot pay again.")
            return redirect('bankaccounts:scheme_accounts')
       # If not paid, allow payment
        MembershipFeePayment.objects.create(
            account=account,
            amount_paid=Decimal(membership_fee),
            date_paid=date_paid,
            paid_by=request.user
        )
        account.membership_fee_paid = True
        account.save()
        # Create Transaction
        Transaction.objects.create(
            account_number=account_number,
            transaction_type='membership_fee',
            amount=Decimal(membership_fee),
            transaction_number=f"MEM{uuid.uuid4().hex[:10].upper()}",
            timestamp=date_paid,
            description=f"Membership Fee for {getattr(account, 'full_name', getattr(account, 'business_name', 'Unknown'))}",
            user=request.user
        )
        messages.success(request, "Membership fee paid successfully.")
        return redirect('bankaccounts:membership_fee')
    
    return render(request, 'bankaccounts/membership_fee.html')

@login_required
def passbook_fee(request):
    
    if request.method == 'POST':
        account_number = request.POST.get('account_number')
        try:
            account = AccountHolder.objects.get(account_number=account_number)
            account_holder = account.full_name
            account_type = account.scheme.capitalize()
        except AccountHolder.DoesNotExist:
            messages.error(request, "Account number not found!")
            return redirect('bankaccounts:passbook_fee')

        passbook_fee = request.POST.get('passbook_fee')
        remarks = request.POST.get('remarks')
        pay_again = request.POST.get('pay_again', 'false') == 'true'
        date_paid = request.POST.get('paid_date')
        print(date_paid, "Date Paid")
        if date_paid:
            date_paid = date_paid
        else:
            date_paid = timezone.now()
        # Get last payment date
        last_payment = PassbookFeePayment.objects.filter(account=account).order_by('-date_paid').first()
        if last_payment:
            if last_payment.date_paid > timezone.now() - relativedelta(years=1) and not pay_again:
                messages.warning(request, f"Passbook fee already paid on {last_payment.date_paid.strftime('%d-%b-%Y')}.")
                return render(request, 'bankaccounts/passbook_fee.html', {
                    'account_number': account_number,
                    'passbook_fee': passbook_fee,
                    'remarks': remarks,
                    'last_paid_date': last_payment.date_paid,
                    'pay_again': True,
                    'account_holder': account_holder,
                    'account_type': account_type
                })
        from datetime import datetime
        if isinstance(date_paid, str):
            date_paid = datetime.strptime(date_paid, '%Y-%m-%d').date()
        elif isinstance(date_paid, datetime):
            date_paid = date_paid.date()    
        # Process payment
        passbook_fee_payment = PassbookFeePayment.objects.create(
            account=account,
            amount_paid=Decimal(passbook_fee),
            remarks=remarks.title(),
            date_paid=date_paid,
            paid_by=request.user
        )

        account.passbook_fee_paid = True
        account.save()

        Transaction.objects.create(
            account_number=account_number,
            transaction_type='passbook_fee',
            amount=Decimal(passbook_fee),
            transaction_number=f"PAS{uuid.uuid4().hex[:10].upper()}",
            timestamp=date_paid,
            description=f"Passbook Fee for {getattr(account, 'full_name', getattr(account, 'business_name', 'Unknown'))}",
            user=request.user,
            passbook_fee_payment=passbook_fee_payment,
            
        )

        messages.success(request, "Passbook fee paid successfully.")
        return redirect('bankaccounts:passbook_fee')

  
    return render(request, 'bankaccounts/passbook_fee.html')

@login_required
def view_account(request, account_number):
    account_holder = get_object_or_404(AccountHolder, account_number=account_number)
    # passbook_fee_payment = PassbookFeePayment.objects.filter(account_number=account_number).order_by('-date_paid').first()
    # membership_fee_payment = MembershipFeePayment.objects.filter(account_number=account_number).order_by('-date_paid').first()
    context = {
        'account_holder': account_holder,
        # 'page_title': 'View Thanal Account',
        # 'passbook_fee_payment': passbook_fee_payment,
        # 'membership_fee_payment': membership_fee_payment,
    }
    return render(request, 'bankaccounts/view_account.html', context)

def get_account_details(request):
    account_number = request.GET.get('account_number', '')
    try:
        # First try to find in AccountHolder
        account = AccountHolder.objects.get(account_number=account_number)
        data = {
            'full_name': account.full_name,
            'scheme': 'Thanal',
        }

    except AccountHolder.DoesNotExist:
      
            data = {'error': 'Account not found'}

    return JsonResponse(data)

@login_required
def edit_account(request, account_number):
    account_holder = get_object_or_404(AccountHolder, account_number=account_number)
    scheme = account_holder.scheme
    if request.method == 'POST':
        account_holder.account_number = request.POST.get('account_number', account_holder.account_number)
        account_holder.full_name = request.POST.get('full_name', '').title()
        account_holder.name_of_guardian = request.POST.get('name_of_guardian', '').title()
        account_holder.guardian_relationship_with_applicant = request.POST.get('guardian_relationship', '')
        dob = request.POST.get('date_of_birth')
        if dob:
            account_holder.date_of_birth = dob
        else:
            account_holder.date_of_birth = None
        account_holder.email = request.POST.get('email', '')
        account_holder.mobile_number = request.POST.get('mobile_number', '')
        account_holder.contact_number = request.POST.get('contact_number', None)  # Optional contact number
        account_holder.aadhar_number = request.POST.get('aadhar_number', '')
        account_holder.name_of_nominee = request.POST.get('name_of_nominee', '').title()
        account_holder.nominee_relationship_with_applicant = request.POST.get('nominee_relationship', '')
        account_holder.address = request.POST.get('address', '')
        # date=request.POST.get('date_of_account_opening', account_holder.date_of_account_opening)
        # if date:
        #     aware_date = get_aware_datetime(date)
        #     account_holder.date_of_account_opening = aware_date
        from django.utils.dateparse import parse_date
        from datetime import datetime
        from django.utils import timezone

        date_str = request.POST.get('date_of_account_opening')

        if date_str:
            parsed_date = parse_date(date_str)
            if parsed_date:
                account_holder.date_of_account_opening = parsed_date
            else:
                messages.error(request, "Invalid date format.")
                return redirect(request.path)
        else:
            # If no date is provided, set it to the current date
            account_holder.date_of_account_opening = None

        if request.FILES.get('aadhar_document'):
            account_holder.aadhar_document = request.FILES['aadhar_document']
        if request.FILES.get('photo'):
            account_holder.photo = request.FILES['photo']

        account_holder.save()
        messages.success(request, "Thanal account updated successfully.")
        return redirect('bankaccounts:manage_scheme_accounts', scheme_name=scheme)

    context = {
        'account_holder': account_holder,
        'scheme': scheme,
    }
    return render(request, 'bankaccounts/edit_account.html', context)



def close_account(request, account_number):
    account_number = account_number
    account_holder = get_object_or_404(AccountHolder, account_number=account_number)
    if request.method == 'POST':
        account_holder.is_active = False  # Mark as inactive instead of deleting
        account_holder.save()
        messages.success(request, f"Account No: {account_number} has been Closed Successfully")
        return redirect('bankaccounts:manage_scheme_accounts', scheme_name=account_holder.scheme)


    # Builds a WhatsApp sharing link


# wappshare
from django.views.decorators.csrf import csrf_exempt
from django.http import JsonResponse
from django.core.files.storage import default_storage
from django.shortcuts import get_object_or_404
from .models import AccountHolder

@csrf_exempt
def upload_account_pdf(request):
    if request.method == 'POST' and request.FILES.get('pdf'):
        account_id = request.POST.get('account_id')
        account = get_object_or_404(AccountHolder, pk=account_id)
        account_number = account.account_number

        pdf_file = request.FILES['pdf']
        file_path = f'pdfs/{account_number}.pdf'
        saved_path = default_storage.save(file_path, pdf_file)

        account.pdf_file.name = saved_path
        account.save()

        pdf_url = request.build_absolute_uri(account.pdf_file.url)
        return JsonResponse({'success': True, 'pdf_url': pdf_url})
    return JsonResponse({'success': False}, status=400)

def check_aadhar(request):
    number = request.GET.get('number')
    exists = AccountHolder.objects.filter(aadhar_number=number).exists()
    return JsonResponse({'exists': exists})

def check_aadhar_edit(request):
    number = request.GET.get('number')
    current_id = request.GET.get('id')
    try:
        current_id = int(current_id)  # Convert to integer to match DB ID type
    except (TypeError, ValueError):
        current_id = None

    # If Aadhar is empty or ID is missing, we skip duplicate check
    if not number or current_id is None:
        return JsonResponse({'exists': False})
    
    

    exists = AccountHolder.objects.filter(aadhar_number=number).exclude(id=current_id).exists()
    print("Exists (excluding self):", exists)

    return JsonResponse({'exists': exists})

from django.http import JsonResponse
from django.views.decorators.csrf import csrf_exempt
import json
from .models import AccountHolder  

@csrf_exempt
def check_account_number(request):
    if request.method == 'POST':
        data = json.loads(request.body)
        account_number = data.get('account_number', '').strip()
        current_id = data.get('current_id')

        exists = AccountHolder.objects.filter(
            account_number=account_number
        ).exclude(id=current_id).exists()

        print("EXISTS:", exists)  # ✅ Add this too
        return JsonResponse({'exists': exists})
def delete_account(request, account_number):
    account_holder = get_object_or_404(AccountHolder, account_number=account_number)

    # Check for any transactions linked to this account number
    has_transactions = Transaction.objects.filter(account_number=account_number).exists()

    if has_transactions:
        messages.error(
            request,
            f"Account No: {account_number} cannot be deleted because it has transactions. "
            "Please remove all related transactions first."
        )
        return redirect('bankaccounts:manage_scheme_accounts', scheme_name=account_holder.scheme)

    # If no transactions, delete the account
    account_holder.delete()
    messages.success(request, f"Account No: {account_number} has been deleted successfully.")
    return redirect('bankaccounts:manage_scheme_accounts', scheme_name=account_holder.scheme)


def check_account_number_add(request):
    account_number = request.GET.get('account_number', '')
    exists = AccountHolder.objects.filter(account_number=account_number).exists()
    return JsonResponse({'exists': exists})

#get thanal account data for suraksha account opening
def get_thanal_account_data(request):
    acc_number = request.GET.get('account_number', '').strip()

   
    try:
        account = AccountHolder.objects.get(account_number=acc_number, scheme='thanal')
    except AccountHolder.DoesNotExist:
        return JsonResponse({'status': 'error', 'message': 'Thanal account Not Found'})
    # Check if Suraksha already exists
    if AccountHolder.objects.filter(parent_account=account, scheme='suraksha').exists():
        return JsonResponse({'status': 'error', 'message': 'This Thanal account already has a linked Suraksha account.'})

    return JsonResponse({
        'status': 'success',
        'data': {
            'full_name': account.full_name,
            'name_of_guardian': account.name_of_guardian,
            'guardian_relationship_with_applicant': account.guardian_relationship_with_applicant,
            'dob': account.date_of_birth.strftime('%Y-%m-%d') if account.date_of_birth else '',
            'email': account.email,
            'whatsapp_number': account.mobile_number,
            'contact_number': account.contact_number,
            'aadhar_number': account.aadhar_number,
            'nominee_name': account.name_of_nominee,
            'relationship_with_applicant': account.nominee_relationship_with_applicant,
             'aadhar_document_url': account.aadhar_document.url if account.aadhar_document else '',
            'photo_url': account.photo.url if account.photo else '',
            'address': account.address,
        }
    })
    
def view_suraksha_accounts(request, pk):
    thanal_account = get_object_or_404(AccountHolder, pk=pk, scheme='thanal')
    account = AccountHolder.objects.get(parent_account=thanal_account, scheme='suraksha')
    account_number = account.account_number
    return redirect('bankaccounts:view_account',account_number=account_number)

    return render(request, 'bankaccounts/suraksha.html', {
        'thanal_account': thanal_account,
        'suraksha_accounts': suraksha_accounts
    })
    
def view_thanal_accounts(request,pk):
    suraksha_account = AccountHolder.objects.get(pk=pk,scheme='suraksha')
    thanal_account = suraksha_account.parent_account
    thanal_account_number = thanal_account.account_number
    return redirect('bankaccounts:view_account',account_number=thanal_account_number)
    # thanal_account 
    return render(request,'bankaccounts/thanal.html')

def account_loan_details(request,account_number):
    account = AccountHolder.objects.get(account_number=account_number)
    loan_applications = LoanApplication.objects.filter(account=account)
    loan = loan_applications.last()
    loan_id = loan.loan_id
    return redirect("loan:loan_detail",loan_id=loan_id)
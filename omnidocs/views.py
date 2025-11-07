from django.shortcuts import render,redirect
from .models import DocumentFile, Document
from bankaccounts.models import AccountHolder
from django.http import JsonResponse
from django.contrib import messages
from django.utils.dateparse import parse_date
from datetime import timedelta
from userapp.utils import log_activity
from utils.global_utils import paginate_queryset
from django.db.models import Q
# Create your views here.
def omnidocs_list(request):
    queryset = Document.objects.all()
    start_date = request.GET.get('start_date')
    end_date = request.GET.get('end_date')

    if start_date and end_date:
        start = parse_date(start_date)
        end = parse_date(end_date)
        if start and end:
            queryset = queryset.filter(date_added__range=(start, end))
    search_query = request.GET.get('search')

    if search_query:
        queryset = queryset.filter(
        Q(document_type__icontains=search_query) |
        Q(reference_number__icontains=search_query) |
        Q(account_number__icontains=search_query) |
        Q(remarks__icontains=search_query) |
        Q(account__full_name__icontains=search_query)
    )

    items, paginator = paginate_queryset(request, queryset)

    context = {
        'items': items,
        'start_date': start_date,
        'paginator': paginator,

        'end_date': end_date,
    }
    return render(request, "omnidocs/omnidocs_list.html", context)
def add_doc(request):
    if request.method == 'POST':
        document_type = request.POST.get('document_type')
        reference_number = request.POST.get('reference_number')
        account_number = request.POST.get('account_number')
        remarks = request.POST.get('remarks')
        try:
            account = AccountHolder.objects.get(account_number=account_number)
        except:
            account = None
        document = Document.objects.create(
            document_type=document_type,
            reference_number=reference_number,
            account_number=account_number,
            account=account,
            remarks=remarks
            
            
        )

        for uploaded_file in request.FILES.getlist('files'):
            DocumentFile.objects.create(document=document, file=uploaded_file)
        messages.success(request, "Document Uploaded successfully.")
        return redirect('omnidocs:add_doc')  # or redirect to another page

    return render(request, 'omnidocs/add_doc.html')
def doc_details(request, doc_id):
    doc = Document.objects.get(id=doc_id)
    context = {
        'doc': doc
    }
    return render(request, "omnidocs/doc_details.html", context)

def get_account_holder_name(request):
    account_number = request.GET.get("account_number", "").strip()

    if account_number:
        try:
            account = AccountHolder.objects.get(account_number=account_number)
            return JsonResponse({"success": True, "name": account.full_name})
        except AccountHolder.DoesNotExist:
            return JsonResponse({"success": False, "message": "No  Account Found."})
    
    else:
        return JsonResponse({"success": False, "message": "Invalid account number prefix."})
    
def delete_doc(request,doc_id):
    doc = Document.objects.get(id=doc_id)
    doc.delete()
    return redirect('omnidocs:omnidocs_list')
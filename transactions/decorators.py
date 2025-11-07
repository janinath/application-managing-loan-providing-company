from django.shortcuts import redirect
from django.contrib import messages
from bankaccounts.models import AccountHolder

def check_account_active(view_func):
    def wrapper(request, *args, **kwargs):
        account_number = request.POST.get('account_number') or request.GET.get('account_number')

        if account_number:
            
                holder = AccountHolder.objects.filter(account_number=account_number).first()
            
        else:
                holder = None

        if holder and not holder.is_active:
                messages.error(request, "This account is inactive. No transactions allowed.")
                return redirect(request.META.get('HTTP_REFERER', '/'))

        return view_func(request, *args, **kwargs)
    return wrapper

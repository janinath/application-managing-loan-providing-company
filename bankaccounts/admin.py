from django.contrib import admin
from . models import AccountHolder,MembershipFeePayment,PassbookFeePayment
# Register your models here.

admin.site.register(MembershipFeePayment)
admin.site.register(PassbookFeePayment)
admin.site.register(AccountHolder)

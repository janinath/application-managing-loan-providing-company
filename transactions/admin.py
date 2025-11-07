from django.contrib import admin
from .models import Deposit, Withdrawal, Transaction,Expense,BankBalance,DailyCashStatus
# Register your models here.
admin.site.register(Deposit)
admin.site.register(Withdrawal) 
admin.site.register(Transaction)
admin.site.register(Expense)
admin.site.register(BankBalance)
admin.site.register(DailyCashStatus)
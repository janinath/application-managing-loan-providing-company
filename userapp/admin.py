from django.contrib import admin
from django.contrib.auth.admin import UserAdmin
from .models import CustomUser,Employee, SalaryTransaction,EmployeeSalaryPayment

class CustomUserAdmin(UserAdmin):
    model = CustomUser
    list_display = (
        'username', 'first_name', 'last_name', 'email', 'dob',
        'account_number', 'wapp_number', 'is_staff', 'is_superuser'
    )
    fieldsets = UserAdmin.fieldsets + (
        (None, {'fields': ('dob', 'account_number', 'wapp_number', 'first_login', 'failed_attempts', 'is_locked')}),
    )
    add_fieldsets = UserAdmin.add_fieldsets + (
        (None, {'fields': ('dob', 'account_number', 'wapp_number')}),
    )

admin.site.register(CustomUser, CustomUserAdmin)
admin.site.register(Employee)
admin.site.register(SalaryTransaction)
admin.site.register(EmployeeSalaryPayment)

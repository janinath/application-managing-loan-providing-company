from django.contrib import admin
from . models import LoanApplication,LoanSchedule,LoanRepayment,LoanSecurity,GoldSecurity,VehicleSecurity,PropertySecurity,OtherSecurity,LoanRepaymentRecord
# Register your models here.
admin.site.register(LoanApplication)
admin.site.register(LoanSchedule)
admin.site.register(LoanRepayment)
admin.site.register(LoanSecurity)
admin.site.register(GoldSecurity)
admin.site.register(VehicleSecurity)
admin.site.register(PropertySecurity)   
admin.site.register(OtherSecurity)
admin.site.register(LoanRepaymentRecord)
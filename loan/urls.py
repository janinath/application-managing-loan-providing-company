from django.urls import path
from . import views
app_name = "loan"
urlpatterns = [
    path('loan_check_eligibility/', views.loan_check_eligibility, name='loan_check_eligibility'),
    path('loan_issuance/<str:account_number>', views.loan_issuance, name='loan_issuance'),
    path('loan_applications/', views.loan_applications, name='loan_applications'),
    path('loan/<str:loan_id>/', views.loan_detail, name='loan_detail'),
    path('loan/<str:loan_id>/update/', views.update_loan_status, name='update_loan_status'),
    path('view_schedule_for_one_loan/<str:loan_id>/', views.view_schedule_for_one_loan, name='view_schedule_for_one_loan'),
    path('loan_repayments/', views.loan_repayments, name='loan_repayments'),
    path('make_loan_repayment/', views.make_loan_repayment, name='make_loan_repayment'),
    path('ajax/get-loan-details/', views.get_loan_details, name='get_loan_details'),
    path('repayment_detail/<int:loan_id>/', views.repayment_detail, name='repayment_detail'),
    path('loan_securities/', views.loan_securities, name='loan_securities'),
    path('update-schedule/<str:loan_id>', views.update_loan_schedule, name='update_loan_schedule'),
    path('ajax_update_schedule/', views.ajax_update_schedule, name='ajax_update_schedule'),
    path('ajax/update-schedule-date/', views.ajax_update_schedule_date, name='ajax_update_schedule_date'),
    path('security_details/<int:loan_id>/<str:loan_security_id>', views.security_details, name='security_details'),
    path('gold-security/add/<str:loan_security_id>/', views.add_gold_security, name='add_gold_security'),
    path('vehicle-security/add/<str:loan_security_id>/', views.add_vehicle_security, name='add_vehicle_security'),
    path('land-security/add/<str:loan_security_id>/', views.add_land_security, name='add_land_security'),
    path('other-security/add/<str:loan_security_id>/', views.add_other_security, name='add_other_security'),
    path('add-security/<str:loan_security_id>/', views.route_to_add_security, name='route_to_add_security'),
    path('loan/delete/<str:loan_id>/', views.loan_delete, name='loan_delete'),
    path('security/delete/<int:security_id>/', views.security_delete, name='security_delete'),
    path('edit_gold_security/<str:loan_security_id>/', views.edit_gold_security, name='edit_gold_security'),
    path('edit_vehicle_security/<str:loan_security_id>/', views.edit_vehicle_security, name='edit_vehicle_security'),
    path('edit_land_security/<str:loan_security_id>/', views.edit_land_security, name='edit_land_security'),
    path('edit_other_security/<str:loan_security_id>/', views.edit_other_security, name='edit_other_security'),
    path('approved_securities/<str:loan_security_id>/', views.approved_securities, name='approved_securities'),
    path('edit_loanapplication/<str:loan_id>',views.edit_loanapplication,name='edit_loanapplication')
]
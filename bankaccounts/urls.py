from django.urls import path
from . import views
app_name = 'bankaccounts'
urlpatterns = [
    path('accounts/<str:scheme_name>/', views.manage_scheme_accounts, name='manage_scheme_accounts'),
    path('add_thanal/', views.add_thanal, name='add_thanal'),
    path('add_suraksha/', views.add_suraksha, name='add_suraksha'),
    path('membership_fee/', views.membership_fee, name='membership_fee'),
    path('passbook_fee/', views.passbook_fee, name='passbook_fee'),
    path('get-account-details/', views.get_account_details, name='get_account_details'),
    path('edit_account/<str:account_number>/', views.edit_account, name='edit_account'),
    path('view_account/<str:account_number>/', views.view_account, name='view_account'),
    path('close_account/<str:account_number>/', views.close_account, name='close_account'),
    path('check-account-number/', views.check_account_number, name='check_account_number'),

    path('upload-account-pdf/', views.upload_account_pdf, name='upload_account_pdf'),
    path('check-aadhar/', views.check_aadhar, name='check_aadhar'),

path('check_aadhar_edit/', views.check_aadhar_edit, name='check_aadhar_edit'),
path('delete_account/<str:account_number>/', views.delete_account, name='delete_account'),
path('check-account-number-for-add/', views.check_account_number_add, name='check_account_number_add'),
path('get-thanal-account-data/', views.get_thanal_account_data, name='get_thanal_account_data'),

path('thanal/<int:pk>/suraksha-accounts/', views.view_suraksha_accounts, name='view_suraksha_accounts'),
path('suraksha/<int:pk>/thanal-accounts/', views.view_thanal_accounts, name='view_thanal_accounts'),
path('account-loan-status/<str:account_number>/',views.account_loan_details,name='account_loan_details')



]
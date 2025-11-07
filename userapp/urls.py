from django.urls import path, include
from . import views
app_name = 'userapp'

urlpatterns = [
    path('', views.custom_login, name='custom_login'),
    path("change-password/", views.change_password, name="change_password"),
    path("dashboard/", views.dashboard, name="dashboard"),
    path("manage-users/", views.manage_users, name="manage_users"),
    path("add_users/", views.add_users, name="add_users"),
    path('unlock-user/<int:user_id>/', views.unlock_user, name='unlock_user'),
    path("logout/", views.user_logout, name="logout"),
    path('user_delete/<int:user_id>/', views.user_delete, name='user_delete'),
    path('user_update/<int:user_id>',views.user_update,name='user_update'),
    path('activity-logs/', views.view_activity_logs, name='activity_logs'),
    path('employee/',views.employee,name='employee'),
    path('employee_add/',views.employee_add,name='employee_add'),
    path('validate-user-id/', views.validate_user_id, name='validate_user_id'),
    path('validate-account-number/', views.validate_account_number, name='validate_account_number'),

    path('employee_update/<int:employee_id>/', views.employee_update, name='employee_update'),
    path('validate-user-id-edit/', views.validate_user_id_edit, name='validate_user_id_edit'),
    path('validate-account-number-edit/', views.validate_account_number_edit, name='validate_account_number_edit'),
#     path('employee_delete/<int:employee_id>/', views.employee_delete, name='employee_delete'),
path('employee/<int:employee_id>/details/', views.employee_detail_view, name='employee_detail_view'),
path('salary_processing_panel/', views.salary_processing_panel, name='salary_processing_panel'),
 path('transfer-to-suspense/', views.transfer_to_suspense, name='transfer_to_suspense'),
 path('monthly_salary_disbursement/', views.monthly_salary_disbursement, name='monthly_salary_disbursement'),
 path('add_advance_salary/', views.add_advance_salary, name='add_advance_salary'),
 path('validate-employee/', views.validate_employee, name='validate_employee'),
path('pay_slips/<int:employee_id>/', views.pay_slips, name='pay_slips'),
path('pay_slips/<int:payment_id>/print/', views.print_pay_slip, name='print_pay_slip'),
path('get-user-details/', views.get_user_details, name='get_user_details'),
path('delete_employee/<int:employee_id>/', views.delete_employee, name='delete_employee'),
]
from django.urls import path
from . import views
app_name = 'transactions'
urlpatterns = [
    path('transactions/<str:transaction_type>/', views.manage_transaction, name='manage_transaction'),
    path('get-account-details/', views.get_account_details, name='get_account_details'),
    path('day-book', views.day_book, name='day_book'),
    path('transaction_statements', views.transaction_statements, name='transaction_statements'),
    path('expense_tracking', views.expense_tracking, name='expense_tracking'),
    path('add_expense', views.add_expense, name='add_expense'),
    path('cash_status', views.cash_status, name='cash_status'),
    path('get-account-holder/', views.get_account_holder_name, name='get_account_holder_name'),
    path('delete_transaction/<int:transaction_id>/', views.delete_transaction, name='delete_transaction'),
]
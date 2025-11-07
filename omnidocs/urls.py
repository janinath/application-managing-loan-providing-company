from django.urls import path
from . import views
app_name = "omnidocs"
urlpatterns = [
    path("omnidocs/", views.omnidocs_list, name="omnidocs_list"),
    path('add_doc/', views.add_doc, name='add_doc'),
    path('doc_details/<int:doc_id>/', views.doc_details, name='doc_details'),
    path('get-account-holder-name/', views.get_account_holder_name, name='get_account_holder_name'),
    path('delete_doc/<int:doc_id>',views.delete_doc,name='delete_doc')
]
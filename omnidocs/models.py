from django.db import models
from bankaccounts.models import AccountHolder

# Create your models here.
DOCUMENT_TYPES = [
    ('Transaction', 'Transaction Documents'),
    ('Financial', 'Financial Reports'),
    ('Membership', 'Membership Record'),
    ('Staff', 'Staff Documents'),
    ('Donation', 'Donation Record'),
]

class Document(models.Model):
    date_added = models.DateField(auto_now_add=True)
    document_type = models.CharField(max_length=20, choices=DOCUMENT_TYPES)
    reference_number = models.CharField(max_length=50)
    account_number = models.CharField(max_length=30, blank=True, null=True)
    remarks =models.TextField(max_length=1000,blank=True,null=True)
    account = models.ForeignKey(AccountHolder, on_delete=models.CASCADE,null=True, blank=True)

    def __str__(self):
        return f"{self.document_type} - {self.reference_number}"

class DocumentFile(models.Model):
    document = models.ForeignKey(Document, related_name='files', on_delete=models.CASCADE)
    file = models.FileField(upload_to='Documents/')

    def __str__(self):
        return f"File for {self.document.reference_number}"
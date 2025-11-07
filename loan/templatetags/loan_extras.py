from django import template
from datetime import datetime

register = template.Library()

@register.filter
def days_late(paid_date, due_date):
    if paid_date and due_date:
        delta = paid_date - due_date
        return max(delta.days, 0)
    return "-"

@register.filter
def get_date_paid(repayments, due_date):
    for r in repayments:
        if r.date >= due_date:
            return r.date
    return None


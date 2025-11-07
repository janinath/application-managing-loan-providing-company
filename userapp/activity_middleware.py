# userapp/activity_middleware.py
from datetime import datetime
from django.utils.deprecation import MiddlewareMixin
from .models import ActivityLog

class ActivityLoggingMiddleware(MiddlewareMixin):
    def process_view(self, request, view_func, view_args, view_kwargs):
        if request.user.is_authenticated:
            ActivityLog.objects.create(
                user=request.user,
                action=f"Visited {request.path}",
                ip_address=get_client_ip(request),
                timestamp=datetime.now()
            )
        return None

def get_client_ip(request):
    x_forwarded_for = request.META.get("HTTP_X_FORWARDED_FOR")
    if x_forwarded_for:
        return x_forwarded_for.split(",")[0]
    return request.META.get("REMOTE_ADDR")

from datetime import date

def today_date(request):
    return {'today': date.today().isoformat()}

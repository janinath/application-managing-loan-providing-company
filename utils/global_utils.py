from django.core.paginator import Paginator, EmptyPage, PageNotAnInteger

def paginate_queryset(request, queryset, default_per_page=25):
    per_page = request.GET.get('per_page', default_per_page)
    try:
        per_page = int(per_page)
    except (ValueError, TypeError):
        per_page = default_per_page

    paginator = Paginator(queryset, per_page)
    page_number = request.GET.get('page')
    try:
        page_obj = paginator.page(page_number)
    except (PageNotAnInteger, EmptyPage):
        page_obj = paginator.page(1)

    return page_obj, paginator

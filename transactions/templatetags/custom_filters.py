from django import template

register = template.Library()

@register.filter
def dict_get(d, key):
    if isinstance(d, dict):
        return d.get(key, '')
    return ''

@register.filter
def replace_underscore_with_space(value):
    if isinstance(value, str):
        return value.replace('_', ' ').title()
    return value
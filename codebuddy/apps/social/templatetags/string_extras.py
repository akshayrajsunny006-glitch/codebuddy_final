from django import template

register = template.Library()


@register.filter
def split(value, sep=","):
    if value is None:
        return []
    if isinstance(value, (list, tuple)):
        return list(value)
    return str(value).split(sep)

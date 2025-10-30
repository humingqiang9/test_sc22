from django.shortcuts import render
from django.http import HttpResponse


def my_template_view(request):
    """
    A Django view that renders a template
    """
    # Sample context data to pass to the template
    context = {
        'title': 'My Django Page',
        'message': 'Welcome to my Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)


# Alternative view with additional logic
def another_template_view(request):
    """
    Another example of a Django view that renders a template
    """
    import datetime
    
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Current Time Page',
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
    }
    
    return render(request, 'time_template.html', context)
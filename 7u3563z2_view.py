from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    # Example context data to pass to the template
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view with HttpResponse
def simple_view(request):
    return HttpResponse('<h1>Hello, World!</h1>')

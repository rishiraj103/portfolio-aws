from rest_framework.decorators import api_view
from rest_framework.response import Response
from .models import Profile, Project

@api_view(['GET'])
def home(request):
    profile = Profile.objects.first()
    if not profile:
        return Response({'detail': 'No profile configured.'}, status=404)
    projects = list(Project.objects.values('title', 'description', 'tags', 'url', 'featured'))
    return Response({'name': profile.name, 'headline': profile.headline, 'intro': profile.intro, 'about': profile.about, 'github_url': profile.github_url, 'projects': projects})

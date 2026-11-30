from django.db import models

class Profile(models.Model):
    name = models.CharField(max_length=120)
    headline = models.CharField(max_length=180)
    intro = models.TextField()
    about = models.TextField()
    github_url = models.URLField()
    def __str__(self): return self.name

class Project(models.Model):
    title = models.CharField(max_length=120)
    description = models.TextField()
    tags = models.CharField(max_length=200, help_text='Display text, e.g. React · GraphQL')
    url = models.URLField()
    featured = models.BooleanField(default=True)
    order = models.PositiveIntegerField(default=0)
    class Meta:
        ordering = ['order', 'id']
    def __str__(self): return self.title

from django.db import models


class Client(models.Model):
    email = models.EmailField(unique=True)
    phone = models.CharField(max_length=32, blank=True, null=True)
    full_name = models.CharField(max_length=200, blank=True)
    profile_image = models.URLField(blank=True, null=True)
    auto_login_token = models.CharField(max_length=128, blank=True, null=True)
    created_at = models.DateTimeField(auto_now_add=True)
    last_seen = models.DateTimeField(auto_now=True)
    is_admin = models.BooleanField(default=False)
    admin_role = models.CharField(max_length=64, blank=True, null=True)

    def __str__(self):
        return self.full_name or self.email


class Message(models.Model):
    SENDER_CHOICES = [
        ('user', 'User'),
        ('agent', 'Agent'),
        ('admin', 'Admin'),
    ]
    client = models.ForeignKey(Client, related_name='messages', on_delete=models.CASCADE)
    sender = models.CharField(max_length=16, choices=SENDER_CHOICES, default='user')
    content = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)
    is_offline = models.BooleanField(default=False)
    is_pending = models.BooleanField(default=False)

    def __str__(self):
        return f'Message from {self.sender} at {self.created_at}'


class Order(models.Model):
    STATUS_CHOICES = [
        ('pending', 'Pending'),
        ('processing', 'Processing'),
        ('completed', 'Completed'),
        ('cancelled', 'Cancelled'),
    ]
    client = models.ForeignKey(Client, related_name='orders', on_delete=models.CASCADE)
    reference = models.CharField(max_length=128, blank=True, null=True)
    title = models.CharField(max_length=255)
    details = models.TextField(blank=True)
    total = models.DecimalField(max_digits=12, decimal_places=2, default=0)
    status = models.CharField(max_length=32, choices=STATUS_CHOICES, default='pending')
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f'{self.title} ({self.status})'


class Announcement(models.Model):
    title = models.CharField(max_length=255)
    content = models.TextField()
    is_live = models.BooleanField(default=True)
    created_at = models.DateTimeField(auto_now_add=True)
    author = models.CharField(max_length=128, blank=True, null=True)
    target_all = models.BooleanField(default=True)

    def __str__(self):
        return self.title


class FeedPost(models.Model):
    title = models.CharField(max_length=255)
    body = models.TextField(blank=True)
    image_url = models.URLField(blank=True, null=True)
    is_featured = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    published_by = models.CharField(max_length=128, blank=True, null=True)

    def __str__(self):
        return self.title


class Subscription(models.Model):
    TYPE_CHOICES = [
        ('daily', 'Daily'),
        ('monthly', 'Monthly'),
    ]
    client = models.ForeignKey(Client, related_name='subscriptions', on_delete=models.CASCADE)
    subscription_type = models.CharField(max_length=32, choices=TYPE_CHOICES)
    start_date = models.DateTimeField()
    end_date = models.DateTimeField()
    is_active = models.BooleanField(default=True)

    def __str__(self):
        return f'{self.client.email} - {self.subscription_type}'


class VendorSpace(models.Model):
    client = models.ForeignKey(Client, related_name='vendor_spaces', on_delete=models.CASCADE)
    business_name = models.CharField(max_length=255)
    logo_url = models.URLField(blank=True, null=True)
    description = models.TextField(blank=True)
    is_approved = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.business_name


class AppSetting(models.Model):
    key = models.CharField(max_length=128, unique=True)
    value = models.TextField(blank=True)

    def __str__(self):
        return self.key

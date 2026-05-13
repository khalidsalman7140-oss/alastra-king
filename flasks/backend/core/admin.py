from django.contrib import admin
from .models import Client, Message, Order, Announcement, FeedPost, Subscription, VendorSpace, AppSetting

admin.site.register(Client)
admin.site.register(Message)
admin.site.register(Order)
admin.site.register(Announcement)
admin.site.register(FeedPost)
admin.site.register(Subscription)
admin.site.register(VendorSpace)
admin.site.register(AppSetting)

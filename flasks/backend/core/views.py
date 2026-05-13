from rest_framework import routers, viewsets, status
from rest_framework.decorators import action, api_view
from rest_framework.response import Response
from django.utils.crypto import get_random_string
from .models import Client, Message, Order, Announcement, FeedPost, Subscription, VendorSpace, AppSetting
from .serializers import (
    ClientSerializer,
    MessageSerializer,
    OrderSerializer,
    AnnouncementSerializer,
    FeedPostSerializer,
    SubscriptionSerializer,
    VendorSpaceSerializer,
    AppSettingSerializer,
)


class ClientViewSet(viewsets.ModelViewSet):
    queryset = Client.objects.all().order_by('-last_seen')
    serializer_class = ClientSerializer

    @action(detail=False, methods=['post'])
    def login_code(self, request):
        email = request.data.get('email')
        if not email:
            return Response({'error': 'Email is required'}, status=status.HTTP_400_BAD_REQUEST)

        client, created = Client.objects.get_or_create(email=email)
        client.auto_login_token = get_random_string(64)
        client.save()
        return Response({'email': client.email, 'token': client.auto_login_token})

    @action(detail=False, methods=['post'])
    def auto_login(self, request):
        token = request.data.get('token')
        if not token:
            return Response({'error': 'Token is required'}, status=status.HTTP_400_BAD_REQUEST)
        try:
            client = Client.objects.get(auto_login_token=token)
            serializer = self.get_serializer(client)
            return Response(serializer.data)
        except Client.DoesNotExist:
            return Response({'error': 'Invalid token'}, status=status.HTTP_404_NOT_FOUND)


class MessageViewSet(viewsets.ModelViewSet):
    queryset = Message.objects.all().order_by('created_at')
    serializer_class = MessageSerializer


class OrderViewSet(viewsets.ModelViewSet):
    queryset = Order.objects.all().order_by('-created_at')
    serializer_class = OrderSerializer


class AnnouncementViewSet(viewsets.ModelViewSet):
    queryset = Announcement.objects.all().order_by('-created_at')
    serializer_class = AnnouncementSerializer


class FeedPostViewSet(viewsets.ModelViewSet):
    queryset = FeedPost.objects.all().order_by('-created_at')
    serializer_class = FeedPostSerializer


class SubscriptionViewSet(viewsets.ModelViewSet):
    queryset = Subscription.objects.all().order_by('-start_date')
    serializer_class = SubscriptionSerializer


class VendorSpaceViewSet(viewsets.ModelViewSet):
    queryset = VendorSpace.objects.all().order_by('-created_at')
    serializer_class = VendorSpaceSerializer


class AppSettingViewSet(viewsets.ModelViewSet):
    queryset = AppSetting.objects.all()
    serializer_class = AppSettingSerializer

    @action(detail=False, methods=['get'])
    def by_key(self, request):
        key = request.query_params.get('key')
        if not key:
            return Response({'error': 'Key is required'}, status=status.HTTP_400_BAD_REQUEST)
        setting = AppSetting.objects.filter(key=key).first()
        if not setting:
            return Response({'error': 'not found'}, status=status.HTTP_404_NOT_FOUND)
        return Response({'key': setting.key, 'value': setting.value})


router = routers.DefaultRouter()
router.register(r'clients', ClientViewSet)
router.register(r'messages', MessageViewSet)
router.register(r'orders', OrderViewSet)
router.register(r'announcements', AnnouncementViewSet)
router.register(r'feed-posts', FeedPostViewSet)
router.register(r'subscriptions', SubscriptionViewSet)
router.register(r'vendor-spaces', VendorSpaceViewSet)
router.register(r'app-settings', AppSettingViewSet)


urlpatterns = router.urls

from django.contrib import admin
from .models import LoginLog, Feedback


@admin.register(LoginLog)
class LoginLogAdmin(admin.ModelAdmin):
    list_display = (
        "username",
        "login_time",
        "ip_address",
        "status",
    )


@admin.register(Feedback)
class FeedbackAdmin(admin.ModelAdmin):
    list_display = (
        "name",
        "email",
        "created_at",
    )

    search_fields = (
        "name",
        "email",
        "message",
    )

    list_filter = (
        "created_at",
    )
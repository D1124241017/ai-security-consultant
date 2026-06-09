from django.db import models


class LoginLog(models.Model):

    username = models.CharField(max_length=100)

    login_time = models.DateTimeField(auto_now_add=True)

    ip_address = models.CharField(max_length=50)

    status = models.CharField(max_length=20)

    class Meta:
        db_table = "login_log"

    def __str__(self):
        return self.username


class Feedback(models.Model):

    name = models.CharField(max_length=50)

    email = models.EmailField()

    message = models.TextField()

    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return self.name
    

class AIQueryLog(models.Model):

    username = models.CharField(max_length=100)

    query_type = models.CharField(max_length=100)

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "ai_query_log"

    def __str__(self):
        return self.query_type
    
class AIQueryLog(models.Model):

    username = models.CharField(max_length=100)

    category = models.CharField(
        max_length=50,
        default="AI資安顧問"
    )

    query_type = models.CharField(max_length=100)

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        db_table = "ai_query_log"

    def __str__(self):
        return self.query_type
    
    from django.db import models

class ChatSession(models.Model):

    username = models.CharField(max_length=100)

    title = models.CharField(
        max_length=200,
        default="新聊天"
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    class Meta:
        db_table = "chat_session"

    def __str__(self):
        return self.title


class ChatMessage(models.Model):

    session = models.ForeignKey(
        ChatSession,
        on_delete=models.CASCADE
    )

    role = models.CharField(
        max_length=20
    )

    content = models.TextField()

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    class Meta:
        db_table = "chat_message"
from django.shortcuts import render, redirect
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.models import User
from django.contrib.auth.decorators import login_required
from django.shortcuts import render
from ai_engine import ask_ai
from django.shortcuts import render
from django.contrib import messages
from django.contrib.auth import update_session_auth_hash
from .models import LoginLog, Feedback, ChatSession, ChatMessage
from django.utils import timezone
from datetime import timedelta
from django.db.models import Count
from .models import AIQueryLog

# 登入
def login_view(request):
    error = None

    if request.method == "POST":

        username = request.POST.get("username")
        password = request.POST.get("password")

        user = authenticate(
            request,
            username=username,
            password=password
        )

        if user:

            login(request,user)

            LoginLog.objects.create(
                username=user.username,
                ip_address=request.META.get("REMOTE_ADDR"),
                status="成功"
            )

            return redirect("/dashboard")

        else:

            LoginLog.objects.create(
                username=username,
                ip_address=request.META.get("REMOTE_ADDR"),
                status="失敗"
            )

            error = "帳號或密碼錯誤"

    return render(
        request,
        "login.html",
        {"error":error}
    )



# 登出
def logout_view(request):
    logout(request)
    return redirect("/login")

# 註冊
def register_view(request):
    error = None

    if request.method == "POST":
        username = request.POST.get("username")
        password = request.POST.get("password")

        if User.objects.filter(username=username).exists():
            error = "帳號已存在"
        else:
            User.objects.create_user(
                username=username,
                password=password
            )
            return redirect("/login")

    return render(request, "register.html", {"error": error})

# 登入後首頁
@login_required
def dashboard_view(request):
    return render(request, "dashboard.html", {"user": request.user})

# 建立首頁View
@login_required
def home_view(request):

    session_id = request.session.get("chat_session_id")

    current_session = None

    if session_id:

        try:

            current_session = ChatSession.objects.get(
                id=session_id,
                username=request.user.username
            )

        except ChatSession.DoesNotExist:

            request.session.pop(
                "chat_session_id",
                None
            )

            current_session = None

    if current_session:

        messages = ChatMessage.objects.filter(
            session=current_session
        ).order_by("created_at")

    else:

        messages = []

    if request.method == "POST":

        user_message = request.POST.get("message")

        if not current_session:

            current_session = ChatSession.objects.create(
                username=request.user.username,
                title="新聊天"
            )

            request.session["chat_session_id"] = current_session.id

        AIQueryLog.objects.create(
            username=request.user.username,
            category="AI資安顧問",
            query_type=user_message
        )

        ai_response = ask_ai(user_message)

        ChatMessage.objects.create(
            session=current_session,
            role="user",
            content=user_message
        )

        ChatMessage.objects.create(
            session=current_session,
            role="assistant",
            content=ai_response
        )

        if current_session.title == "新聊天":

            current_session.title = user_message[:15]
            current_session.save()

        return redirect("home")

    chat_messages = []

    for msg in messages:

        chat_messages.append({
            "role": msg.role,
            "message": msg.content
        })

    sessions = ChatSession.objects.filter(
        username=request.user.username
    ).order_by("-created_at")
    sidebar_closed = request.session.get(
        "sidebar_closed",
        False
    )

    return render(
    request,
    "index.html",
    {
        "messages": chat_messages,
        "sessions": sessions,
        "sidebar_closed": sidebar_closed,
    }
)

@login_required
def chat_session_view(request, session_id):

    request.session["chat_session_id"] = session_id

    # 切換聊天後自動收起選單
    request.session["sidebar_closed"] = True

    return redirect("home")

@login_required
def delete_chat_view(request, session_id):

    ChatSession.objects.filter(
        id=session_id,
        username=request.user.username
    ).delete()

    if request.session.get("chat_session_id") == session_id:

        request.session.pop(
            "chat_session_id",
            None
        )

    request.session["sidebar_closed"] = False

    return redirect("home")

@login_required
def new_chat_view(request):

    session = ChatSession.objects.create(
        username=request.user.username,
        title="新聊天"
    )

    request.session["chat_session_id"] = session.id

    return redirect("home")

# AI使用統計
@login_required
def ai_statistics_view(request):
    return render(request, "ai_statistics.html")
##
@login_required
def knowledge_view(request):
    return render(request, "knowledge.html")


@login_required
def ai_stats_view(request):
    return render(request, "ai_stats.html")






@login_required
def vulnerability_view(request):
    return render(request, 'vulnerability.html')


@login_required
def attack_view(request):
    return render(request, 'attack.html')


@login_required
def terms_view(request):
    return render(request, 'terms.html')


@login_required
def iso27001_view(request):
    return render(request, 'iso27001.html')


@login_required
def law_view(request):
    return render(request, 'law.html')

@login_required
def cve20244577_view(request):
    return render(request,"cve20244577.html")

@login_required
def log4shell_view(request):
    return render(request,"log4shell.html")

@login_required
def eternalblue_view(request):
    return render(request,"eternalblue.html")

@login_required
def outlook_view(request):
    return render(request,"outlook.html")

@login_required
def cve20244577_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="漏洞分析",
            query_type="CVE-2024-4577分析"
        )

        prompt = """
        請分析 CVE-2024-4577 漏洞，
        說明：

        1. 漏洞原理
        2. 風險等級
        3. 可能影響
        4. 修補建議

        請用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "cve20244577.html",
        {
            "ai_result": ai_result
        }
    )
@login_required
def log4shell_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="漏洞分析",
            query_type="Log4Shell分析"
        )

        prompt = """
        請分析 CVE-2021-44228 (Log4Shell) 漏洞。

        請說明：

        1. 漏洞原理
        2. 風險等級
        3. 可能影響
        4. 攻擊方式
        5. 修補建議

        請以繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "log4shell.html",
        {
            "ai_result": ai_result
        }
    )
@login_required
def eternalblue_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="漏洞分析",
            query_type="EternalBlue分析"
        )

        prompt = """
        請分析 CVE-2017-0144 (EternalBlue) 漏洞。

        請說明：

        1. 漏洞原理
        2. 風險等級
        3. 影響系統
        4. 攻擊方式
        5. WannaCry 的關聯
        6. 修補建議

        請使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "eternalblue.html",
        {
            "ai_result": ai_result
        }
    )
@login_required
def incident_analysis_view(request):

    ai_result = None

    if request.method == "POST":

        event_name = request.POST.get("event_name")
        description = request.POST.get("description")
        symptom = request.POST.get("symptom")
        scope = request.POST.get("scope")
        action = request.POST.get("action")

        prompt = f"""
        你是一位專業企業資安顧問。

        請分析以下資安事件：

        事件名稱：
        {event_name}

        事件描述：
        {description}

        異常現象：
        {symptom}

        影響範圍：
        {scope}

        已採取措施：
        {action}

        請提供：

        1. 可能攻擊類型
        2. 風險等級
        3. 可能影響
        4. 建議立即處置
        5. 後續改善建議

        使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "incident_analysis.html",
        {
            "ai_result": ai_result
        }
    )

from datetime import datetime

@login_required
def system_status_view(request):

    return render(
        request,
        "system_status.html",
        {
            "update_time": datetime.now()
        }
    )
@login_required
def ai_queries_view(request):
    topic_stats = (
    AIQueryLog.objects
    .values("category")
    .annotate(total=Count("id"))
    .order_by("-total")
)
    total_topics = AIQueryLog.objects.count()

    topic_percentages = []

    for topic in topic_stats:

        if total_topics > 0:

            percent = round(
                topic["total"] / total_topics * 100
            )

        else:

            percent = 0

        topic_percentages.append({

            "category": topic["category"],

            "percent": percent

        })
    today_queries = AIQueryLog.objects.filter(
        created_at__date=timezone.now().date()
    ).count()

    week_queries = AIQueryLog.objects.filter(
        created_at__gte=timezone.now() - timedelta(days=7)
    ).count()

    month_queries = AIQueryLog.objects.filter(
        created_at__year=timezone.now().year,
        created_at__month=timezone.now().month
    ).count()

    hot_topics = (
    AIQueryLog.objects
    .values("query_type")
    .annotate(total=Count("id"))
    .order_by("-total")[:5]
)
    today_hot_questions = (
            AIQueryLog.objects
            .filter(
                created_at__date=timezone.now().date()
            )
            .values("query_type")
            .annotate(total=Count("id"))
            .order_by("-total")[:5]
        )


    if timezone.now().day > 0:
        daily_avg = round(
            month_queries / timezone.now().day
        )
    else:
        daily_avg = 0

    context = {

        "today_queries": today_queries,
        "week_queries": week_queries,
        "month_queries": month_queries,
        "daily_avg": daily_avg,

        "topic_percentages": topic_percentages,
        
        "hot_topics": hot_topics,
        "today_hot_questions": today_hot_questions,
        
        "response_time":"1.2 秒",
        "success_rate":"99.8%",
    }

    return render(
        request,
        "ai_queries.html",
        context
    )

@login_required
def sqli_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="攻擊手法",
            query_type="SQL Injection"
        )

        prompt = """
        請分析 SQL Injection 攻擊手法

        說明：

        1. 攻擊原理
        2. 風險等級
        3. 常見攻擊方式
        4. 影響範圍
        5. 防禦措施

        使用繁體中文回答
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "sqli.html",
        {
            "ai_result": ai_result
        }
    )


@login_required
def xss_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="攻擊手法",
            query_type="XSS"
        )

        prompt = """
        請分析 XSS (Cross Site Scripting) 攻擊

        說明：

        1. 攻擊原理
        2. 常見類型
        3. 風險等級
        4. 可能影響
        5. 防禦措施

        使用繁體中文回答
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "xss.html",
        {
            "ai_result": ai_result
        }
    )


@login_required
def ddos_view(request):

    ai_result = None

    if request.method == "POST":

        prompt = """
        請分析 DDoS Attack

        說明：

        1. 攻擊原理
        2. 常見類型
        3. 風險等級
        4. 可能影響
        5. 防禦措施

        使用繁體中文回答
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "ddos.html",
        {
            "ai_result": ai_result
        }
    )
@login_required
def xss_view(request):

    ai_result = None

    if request.method == "POST":

        prompt = """
        請分析 Cross Site Scripting(XSS) 攻擊。

        說明：

        1. 攻擊原理
        2. 常見類型
        3. 可能影響
        4. 真實案例
        5. 防禦措施

        請使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "xss.html",
        {
            "ai_result": ai_result
        }
    )
@login_required
def ddos_view(request):

    ai_result = None

    if request.method == "POST":

        prompt = """
        請分析 DDoS 攻擊。

        說明：

        1. 攻擊原理
        2. 常見類型
        3. 可能影響
        4. 真實案例
        5. 防禦措施

        使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "ddos.html",
        {
            "ai_result": ai_result
        }
    )
@login_required
def waf_view(request):

    ai_result = None

    if request.method == "POST":

        AIQueryLog.objects.create(
            username=request.user.username,
            category="資安術語",
            query_type="WAF分析"
        )

        prompt = """
        請介紹WAF(Web Application Firewall)

        說明：
        1. 功能介紹
        2. 工作原理
        3. 可防護攻擊
        4. 導入優點
        5. 企業建議

        使用繁體中文回答
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "waf.html",
        {
            "ai_result": ai_result
        }
    )

@login_required
def ids_view(request):
    return render(request, "ids.html")

@login_required
def ids_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="資安術語",
            query_type="IDS分析"
        )

        prompt = """
        請介紹 IDS（入侵偵測系統）

        說明：

        1. 功能介紹
        2. 工作原理
        3. 可偵測攻擊
        4. 導入優點
        5. 建議部署方式

        使用繁體中文回答
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "ids.html",
        {
            "ai_result": ai_result
        }
    )


@login_required
def ips_view(request):

    print("IPS進入")

    ai_result = None

    if request.method == "POST":

        print("IPS POST成功")

        AIQueryLog.objects.create(
            username=request.user.username,
            category="資安術語",
            query_type="IPS分析"
        )

        prompt = """
        請介紹 IPS（入侵防禦系統）

        說明：

        1. 功能介紹
        2. 工作原理
        3. 可阻擋攻擊
        4. 與 IDS 的差異
        5. 建議部署方式

        使用繁體中文回答
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "ips.html",
        {
            "ai_result": ai_result
        }
    )

@login_required
def iso27001_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="ISO27001",
            query_type="ISO27001分析"
)

        prompt = """
        請完整分析 ISO27001:2022

        說明：

        1. ISO27001是什麼
        2. 導入目的
        3. 核心控制項
        4. 企業導入效益
        5. 驗證流程
        6. 導入建議

        請使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "iso27001.html",
        {
            "ai_result": ai_result
        }
    )

@login_required
def pdpa_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="法規標準",
            query_type="PDPA分析"
)

        prompt = """
        請分析台灣個人資料保護法(PDPA)

        說明：
        1. 法律目的
        2. 適用範圍
        3. 個資定義
        4. 違規處罰
        5. 企業遵循建議

        請使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "pdpa.html",
        {"ai_result": ai_result}
    )


@login_required
def gdpr_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="法規標準",
            query_type="GDPR分析"
)

        prompt = """
        請分析 GDPR

        說明：
        1. GDPR介紹
        2. 適用範圍
        3. 資料主體權利
        4. 罰則
        5. 企業遵循建議

        請使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "gdpr.html",
        {"ai_result": ai_result}
    )


@login_required
def nist_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="法規標準",
            query_type="NIST分析"
)

        prompt = """
        請分析 NIST Cybersecurity Framework

        說明：
        1. Identify
        2. Protect
        3. Detect
        4. Respond
        5. Recover

        請使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "nist.html",
        {"ai_result": ai_result}
    )

@login_required
def gdpr_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="法規標準",
            query_type="GDPR分析"
        )

        prompt = """
        請分析 GDPR（歐盟一般資料保護規則）。

        請說明：

        1. GDPR 目的
        2. 適用範圍
        3. 重要權利
        4. 企業義務
        5. 違規風險

        使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "gdpr.html",
        {
            "ai_result": ai_result
        }
    )

@login_required
def nist_view(request):

    ai_result = None

    if request.method == "POST":
        AIQueryLog.objects.create(
            username=request.user.username,
            category="法規標準",
            query_type="NIST分析"
        )

        prompt = """
        請分析 NIST Cybersecurity Framework (NIST CSF)。

        請說明：

        1. NIST CSF 是什麼
        2. 五大核心功能
        3. 適用企業
        4. 導入效益
        5. 與 ISO27001 差異

        使用繁體中文回答。
        """

        ai_result = ask_ai(prompt)

    return render(
        request,
        "nist.html",
        {
            "ai_result": ai_result
        }
    )


@login_required
def account_settings_view(request):

    if request.method == "POST":

        action = request.POST.get("action")

        # 修改 Email
        if action == "email":

            email = request.POST.get("email")

            request.user.email = email
            request.user.save()

            messages.success(
                request,
                "Email 更新成功"
            )

        # 修改密碼
        elif action == "password":

            old_password = request.POST.get("old_password")
            new_password = request.POST.get("new_password")
            confirm_password = request.POST.get("confirm_password")

            if not request.user.check_password(old_password):

                messages.error(
                    request,
                    "舊密碼錯誤"
                )

            elif new_password != confirm_password:

                messages.error(
                    request,
                    "兩次密碼不一致"
                )

            else:

                request.user.set_password(
                    new_password
                )

                request.user.save()

                update_session_auth_hash(
                    request,
                    request.user
                )

                messages.success(
                    request,
                    "密碼修改成功"
                )

    return render(
        request,
        "account_settings.html"
    )

@login_required
def feedback_view(request):

    if request.method == "POST":

        email = request.POST.get("email")
        message = request.POST.get("message")

        Feedback.objects.create(
            name=request.user.username,
            email=email,
            message=message
        )

        messages.success(
            request,
            "留言已送出，我們會盡快處理。"
        )

    return render(
        request,
        "feedback.html"
    )

def save_ai_log(request, category, query_type):

    AIQueryLog.objects.create(
        username=request.user.username,
        category=category,
        query_type=query_type
    )

def about(request):
    return render(
        request,
        "about.html"
    )

@login_required
def login_logs_view(request):

    logs = LoginLog.objects.all().order_by("-login_time")

    return render(
        request,
        "login_logs.html",
        {
            "logs": logs
        }
    )
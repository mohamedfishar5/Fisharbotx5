import json

# دالة لتحميل البيانات من ملف JSON
def load_data(filename, key):
    try:
        with open(filename, "r", encoding="utf-8") as f:
            content = f.read().strip()
            if not content:
                return []
            data = json.loads(content)
            return data.get(key, [])
    except FileNotFoundError:
        print(f"⚠️ الملف {filename} مش موجود")
        return []
    except json.JSONDecodeError:
        print(f"⚠️ الملف {filename} فيه خطأ في صيغة JSON")
        return []

# دالة لحفظ تقرير
def save_report(filename, report):
    with open(filename, "w", encoding="utf-8") as f:
        json.dump(report, f, ensure_ascii=False, indent=2)

# دالة للتعامل مع الأوامر
def handle_command(command):
    if "بحث عن رقم" in command:
        number = input("📞 اكتب الرقم: ")
        numbers = load_data("phones.json", "phones")
        if number in numbers:
            report = {"نوع": "رقم", "القيمة": number, "الحالة": "✅ موجود"}
            print(f"📞 الرقم {number} موجود... يا خراااابي 🚨")
        else:
            report = {"نوع": "رقم", "القيمة": number, "الحالة": "❌ مش موجود"}
            print(f"📞 الرقم {number} مش موجود ❌")
        save_report("phone_report.json", report)

    elif "بحث عن آي بي" in command:
        ip = input("🌍 اكتب الـ IP: ")
        ips = load_data("ips.json", "ips")
        if ip in ips:
            report = {"نوع": "IP", "القيمة": ip, "الحالة": "✅ موجود"}
            print(f"🌍 الـ IP {ip} موجود... يالهوى ⚠️")
        else:
            report = {"نوع": "IP", "القيمة": ip, "الحالة": "❌ مش موجود"}
            print(f"🌍 الـ IP {ip} مش موجود ❌")
        save_report("ip_report.json", report)

    elif "بحث عن بريد" in command:
        email = input("📧 اكتب البريد: ")
        emails = load_data("emails.json", "emails")
        if email in emails:
            report = {"نوع": "بريد", "القيمة": email, "الحالة": "✅ موجود"}
            print(f"📧 البريد {email} موجود... يا خراااابي 🚨")
        else:
            report = {"نوع": "بريد", "القيمة": email, "الحالة": "❌ مش موجود"}
            print(f"📧 البريد {email} مش موجود ❌")
        save_report("email_report.json", report)

    elif "تنبؤ بالخطر" in command:
        # مثال بسيط للتنبؤ: لو الرقم أو البريد اتكرر كتير
        numbers = load_data("phones.json", "phones")
        emails = load_data("emails.json", "emails")
        if len(numbers) > 2 or len(emails) > 2:
            result = "🚨 تنبؤ بالخطر: بيانات مشبوهة متكررة"
        else:
            result = "✅ الوضع آمن حالياً"
        print(result)
        save_report("predict_report.json", {"نتيجة": result})

    elif "خروج" in command:
        print("🕶️ FisharBotX بيختفي دلوقتي")
        exit()

    else:
        print("مش فاهم الأمر ده يا محمد، جرب تاني 🎬")

# حلقة التشغيل
while True:
    command = input("🎙️ اكتب الأمر هنا: ")
    handle_command(command)


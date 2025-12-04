#!/data/data/com.termux/files/usr/bin/bash

echo "╔════════════════════════════╗"
echo "║ 🧰 FisharBotX: لوحة الصيانة ║"
echo "╚════════════════════════════╝"

echo ""
echo "1️⃣ إصلاح مشكلة apt lock"
echo "2️⃣ تنظيف الكاش"
echo "3️⃣ فحص الشبكة"
echo "4️⃣ تحديث FisharBotX"
echo "5️⃣ خروج"
echo ""

read -p "🎯 اختر أداة (1-5): " choice

fix_apt_lock() {
    LOCK_FILE="/data/data/com.termux/files/usr/var/lib/dpkg/lock-frontend"
    APT_PIDS=$(ps aux | grep apt | grep -v grep | awk '{print $2}')
    SELF_PID=$$

    echo "🔍 فحص حالة مدير الحزم..."

    if [ ! -z "$APT_PIDS" ]; then
        echo "⚠️ فيه عمليات apt شغالة بالأرقام:"
        echo "$APT_PIDS"
        read -p "❓ تحب توقفهم؟ (y/n): " choice1
        if [ "$choice1" = "y" ]; then
            for pid in $APT_PIDS; do
                if [ "$pid" != "$SELF_PID" ]; then
                    kill -9 $pid
                    echo "✅ تم إيقاف العملية رقم $pid"
                fi
            done
        fi
    else
        echo "✅ مفيش عمليات apt شغالة."
    fi

    if [ -f "$LOCK_FILE" ]; then
        echo "🔒 ملف lock موجود."
        read -p "❓ تحب تمسحه؟ (y/n): " choice2
        if [ "$choice2" = "y" ]; then
            rm -f "$LOCK_FILE"
            echo "🧹 تم حذف ملف lock."
        fi
    else
        echo "✅ ملف lock مش موجود."
    fi

    read -p "🚀 تحب تشغل apt update؟ (y/n): " choice3
    if [ "$choice3" = "y" ]; then
        apt update
    fi

    LOG_FILE="$HOME/fix_apt_lock_report.txt"
    {
        echo "📅 التاريخ: $(date)"
        echo "🔍 العمليات اللي كانت شغالة: $APT_PIDS"
        echo "🧹 ملف lock كان موجود: $( [ -f "$LOCK_FILE" ] && echo نعم || echo لا )"
        echo "✅ تم تنفيذ apt update: $choice3"
        echo "-----------------------------"
    } >> "$LOG_FILE"

    echo "📁 تم حفظ تقرير في: $LOG_FILE"
}

case $choice in
    1)
        fix_apt_lock
        ;;
    2)
        echo "🧹 جاري تنظيف الكاش..."
        apt clean
        echo "✅ تم التنظيف."
        ;;
    3)
        echo "🌐 فحص الاتصال بالإنترنت..."
        ping -c 4 google.com
        ;;
    4)
        echo "🔄 جاري تحديث FisharBotX..."
        # ضع هنا أمر التحديث الخاص بمشروعك
        echo "✅ تم التحديث."
        ;;
    5)
        echo "👋 تم الخروج من لوحة الصيانة."
        exit
        ;;
    *)
        echo "❌ اختيار غير صالح."
        ;;
esac

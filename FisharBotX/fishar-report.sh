#!/data/data/com.termux/files/usr/bin/bash

LOGFILE=~/FisharBotX/reports/fishar-log.csv

# لو الملف مش موجود، أنشئه مع الأعمدة
if [ ! -f "$LOGFILE" ]; then
  echo "date,check,result,notes" > "$LOGFILE"
fi

# تقرير البطارية
BATTERY=$(termux-battery-status | jq -r '.percentage')
echo "$(date),Battery,$BATTERY,OK" >> "$LOGFILE"

# تقرير الشبكة
NET=$(ping -c 1 google.com >/dev/null && echo UP || echo DOWN)
echo "$(date),Network,$NET,Checked" >> "$LOGFILE"

# تقرير CPU (استخدام المعالج)
CPU=$(top -bn1 | grep "CPU" | awk '{print $2}')
echo "$(date),CPU,$CPU,Usage" >> "$LOGFILE"

# تقرير RAM (الذاكرة)
RAM=$(free -m | awk '/Mem:/ {print $3 "/" $2 " MB"}')
echo "$(date),RAM,$RAM,Usage" >> "$LOGFILE"

# تقرير التخزين (المساحة)
STORAGE=$(df -h /data | awk 'NR==2 {print $3 "/" $2}')
echo "$(date),Storage,$STORAGE,Usage" >> "$LOGFILE"

# تقرير درجة الحرارة (لو مدعوم)
TEMP=$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null | awk '{print $1/1000 "°C"}')
if [ -n "$TEMP" ]; then
  echo "$(date),Temperature,$TEMP,Device" >> "$LOGFILE"
fi

# إشعار للمستخدم
termux-toast "✅ تم تسجيل تقرير شامل (Battery + Network + CPU + RAM + Storage + Temp)"
termux-vibrate -d 300

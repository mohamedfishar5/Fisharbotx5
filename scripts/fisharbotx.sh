#!/bin/bash

echo "💀 Fisharbot_x بيبدأ التشغيل..."
sleep 1
echo "⚡ تحميل الوحدات الذكية..."
sleep 1
echo "🧠 تفعيل التحليل اللحظي..."
sleep 1
echo "🎯 النظام جاهز للتنفيذ!"

RED=$(tput setaf 1); GREEN=$(tput setaf 2); RESET=$(tput sgr0)

# 🧠 دوال التحليل المحلي
analyze_link() {
  link=$1
  echo "❓ هل الرابط ده آمن؟"
  if [[ $link == http* ]]; then
    echo "${GREEN}✅ Fisharbot_x: الرابط آمن${RESET}"
    python fisharbotx_cloud.py "Link" "$link" "Safe"
  else
    echo "${RED}❌ Fisharbot_x: الرابط مشبوه${RESET}"
    termux-vibrate -d 500; termux-toast "⚠️ رابط مشبوه!"
    python fisharbotx_cloud.py "Link" "$link" "Suspicious"
  fi
}

analyze_number() {
  number=$1
  echo "❓ هل الرقم صالح؟"
  if [[ $number =~ ^[0-9]{11}$ ]]; then
    echo "${GREEN}✅ Fisharbot_x: رقم مصري صالح${RESET}"
    python fisharbotx_cloud.py "Number" "$number" "Valid Egyptian Number"
  else
    echo "${RED}❌ Fisharbot_x: رقم مشبوه${RESET}"
    termux-vibrate -d 500; termux-toast "⚠️ رقم مشبوه!"
    python fisharbotx_cloud.py "Number" "$number" "Suspicious"
  fi
}

analyze_email() {
  email=$1
  echo "❓ هل الإيميل صالح؟"
  if [[ $email == *"@"* && $email == *"."* ]]; then
    echo "${GREEN}✅ Fisharbot_x: إيميل صالح${RESET}"
    python fisharbotx_cloud.py "Email" "$email" "Valid"
  else
    echo "${RED}❌ Fisharbot_x: إيميل غير صالح${RESET}"
    termux-vibrate -d 500; termux-toast "⚠️ إيميل مشبوه!"
    python fisharbotx_cloud.py "Email" "$email" "Invalid"
  fi
}

analyze_text() {
  text=$1
  echo "❓ هل النص يحتوي كلمات خطيرة؟"
  if [[ $text == *"اختراق"* || $text == *"سري"* || $text == *"خطر"* ]]; then
    echo "${RED}⚠️ Fisharbot_x: النص مشبوه${RESET}"
    termux-vibrate -d 1000; termux-toast "⚠️ نص مشبوه!"
    python fisharbotx_cloud.py "Text" "$text" "Suspicious"
  else
    echo "${GREEN}✅ Fisharbot_x: النص عادي${RESET}"
    python fisharbotx_cloud.py "Text" "$text" "Normal"
  fi
}

check_network() {
  ping -c 1 google.com > /dev/null && echo "🌐 Fisharbot_x: الشبكة تحت السيطرة" || echo "❌ Fisharbot_x: انقطاع في الشبكة!"
}

check_battery() {
  echo "🔋 حالة البطارية:"; termux-battery-status
}

# 🎬 أمثلة تشغيل
echo "🔍 اختبار الوظائف..."
analyze_link "http://example.com"
analyze_number "01012345678"
analyze_email "test@example.com"
analyze_text "هذا نص سري جدا"
check_network
check_battery

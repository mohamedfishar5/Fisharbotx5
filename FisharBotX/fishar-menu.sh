
#!/data/data/com.termux/files/usr/bin/bash

# شعار ASCII
echo -e "\e[1;34m
███████╗██╗███████╗██╗  ██╗ █████╗ ██████╗ ██████╗  ██████╗ ██╗  ██╗
██╔════╝██║██╔════╝██║  ██║██╔══██╗██╔══██╗██╔═══██╗██╔═══██╗██║ ██╔╝
███████╗██║███████╗███████║███████║██████╔╝██║   ██║██║   ██║█████╔╝ 
╚════██║██║╚════██║██╔══██║██╔══██║██╔═══╝ ██║   ██║██║   ██║██╔═██╗ 
███████║██║███████║██║  ██║██║  ██║██║     ╚██████╔╝╚██████╔╝██║  ██╗
╚══════╝╚═╝╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝      ╚═════╝  ╚═════╝ ╚═╝  ╚═╝
\e[0m"

while true; do
  echo -e "\e[1;33m==============================\e[0m"
  echo -e "🎬 \e[1;32mFisharBotX Control Panel\e[0m"
  echo -e "\e[1;33m==============================\e[0m"
  echo "1) 🛠️ أدوات ويندوز (Installers)"
  echo "2) 🌐 PWAs (FirefoxPWA)"
  echo "3) 🖥️ سطح المكتب (LXQt / XFCE)"
  echo "4) 🐍 بايثون وحزم (pip / uv)"
  echo "5) 📱 تكامل أندرويد (Termux API)"
  echo "6) 📚 تقارير (LaTeX / Logs)"
  echo "7) ❌ خروج"
  echo "-------------------------------"
  read -p "اختر القسم: " choice

  case $choice in
    1) termux-vibrate -d 200
       termux-toast "🔧 فتح أدوات Installers"
       ls ~/FisharBotX/installers ;;
    2) termux-vibrate -d 200
       termux-toast "🌐 تشغيل FirefoxPWA"
       echo "اكتب: firefoxpwa" ;;
    3) termux-vibrate -d 200
       termux-toast "🖥️ اختر LXQt أو XFCE"
       echo "LXQt: startlxqt"
       echo "XFCE: startxfce4" ;;
    4) termux-vibrate -d 200
       termux-toast "🐍 إدارة الحزم"
       pip --version
       uv --version ;;
    5) termux-vibrate -d 200
       termux-toast "📱 أوامر Termux API"
       echo "مثال: termux-battery-status" ;;
    6) termux-vibrate -d 200
       termux-toast "📚 فتح التقارير"
       ls ~/FisharBotX/reports ;;
    7) termux-vibrate -d 500
       termux-toast "🎬 خروج من لوحة التحكم"
       break ;;
    *) termux-vibrate -d 100
       termux-toast "❌ اختيار غير صحيح" ;;
  esac

  read -p "اضغط Enter للعودة للقائمة..."
done

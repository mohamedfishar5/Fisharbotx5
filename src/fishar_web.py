from flask import Flask, render_template_string
import os

app = Flask(__name__)

HTML = """
<!DOCTYPE html>
<html lang="ar">
<head>
<meta charset="UTF-8">
<title>🧰 FisharBotX: لوحة الصيانة</title>
<style>
  body { font-family: Tahoma; background: #111; color: #eee; text-align: center; }
  button { font-size: 20px; margin: 10px; padding: 15px; border-radius: 10px; cursor: pointer; }
  .fix { background: #e74c3c; color: white; }
  .clean { background: #27ae60; color: white; }
  .net { background: #2980b9; color: white; }
  .update { background: #f39c12; color: white; }
</style>
</head>
<body>
  <h1>🧰 FisharBotX: لوحة الصيانة</h1>
  <form method="post" action="/fix"><button class="fix">🔒 إصلاح apt lock</button></form>
  <form method="post" action="/clean"><button class="clean">🧹 تنظيف الكاش</button></form>
  <form method="post" action="/net"><button class="net">🌐 فحص الشبكة</button></form>
  <form method="post" action="/update"><button class="update">🔄 تحديث FisharBotX</button></form>
</body>
</html>
"""

@app.route("/")
def index():
    return render_template_string(HTML)

@app.route("/fix", methods=["POST"])
def fix():
    os.system("./fix_apt_lock.sh")
    return "✅ تم إصلاح apt lock"

@app.route("/clean", methods=["POST"])
def clean():
    os.system("apt clean")
    return "🧹 تم تنظيف الكاش"

@app.route("/net", methods=["POST"])
def net():
    os.system("ping -c 4 google.com")
    return "🌐 تم فحص الشبكة"

@app.route("/update", methods=["POST"])
def update():
    # ضع هنا أمر التحديث الخاص بـ FisharBotX
    return "🔄 تم تحديث FisharBotX"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

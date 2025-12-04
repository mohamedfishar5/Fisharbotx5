import tkinter as tk
from tkinter import messagebox
import subprocess
import os

# دالة لتشغيل أي سكربت
def run_script(script_name):
    try:
        subprocess.run(["python", script_name], check=True)
        messagebox.showinfo("تشغيل ناجح ✅", f"{script_name} اشتغل بنجاح")
    except Exception as e:
        messagebox.showerror("خطأ ❌", f"حصل خطأ: {e}")

# إنشاء الواجهة
root = tk.Tk()
root.title("FisharBotX GUI")
root.geometry("400x600")

# قائمة الأزرار
modules = [
    ("URL Scanner", "url_scanner.py"),
    ("Deep URL Scanner", "deep_url.py"),
    ("Email Scanner", "email_scanner.py"),
    ("Advanced Email Analyzer", "email_advanced.py"),
    ("IP Checker", "ip_checker.py"),
    ("GeoIP Locator", "geoip_locator.py"),
    ("Network Analyzer", "network_analyzer.py"),
    ("Traffic Monitor", "traffic_monitor.py"),
    ("Child Safety", "child_safety.py"),
    ("Threat Unmasker", "threat_unmasker.py"),
    ("Phishing Detector", "phishing_detector.py"),
    ("Malware Detector", "malware_detector.py"),
    ("APK Scanner", "apk_scanner.py"),
    ("Visual Report Generator", "visual_report.py"),
    ("AI Threat Predictor", "ai_predictor.py"),
    ("PDF Generator", "pdf_generator.py"),
]

# إنشاء الأزرار في الواجهة
for module_name, script_file in modules:
    btn = tk.Button(root, text=module_name, width=30,
                    command=lambda sf=script_file: run_script(sf))
    btn.pack(pady=5)

root.mainloop()
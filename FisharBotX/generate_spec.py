spec_content = """
[app]
title = FisharBotX
package.name = fisharbotx
package.domain = org.fisharbotx
source.dir = .
source.include_exts = py,png,jpg,kv,atlas
icon.filename = icons/fishar.png
version = 1.0
requirements = python3,kivy
orientation = portrait
fullscreen = 1
android.permissions = INTERNET, READ_EXTERNAL_STORAGE, WRITE_EXTERNAL_STORAGE

[buildozer]
log_level = 2
warn_on_root = 1
"""

with open("buildozer.spec", "w") as f:
    f.write(spec_content)

print("✅ ملف buildozer.spec اتكتب جاهز!")

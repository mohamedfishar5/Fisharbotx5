[app]

# (str) Title of your application
title = FisharBotX

# (str) Package name
package.name = fisharbotx

# (str) Package domain (needed for android)
package.domain = org.fisharbotx

# (str) Source code where the main.py live
source.dir = .

# (list) Source files to include
source.include_exts = py,png,jpg,kv,atlas,xml,json,txt,md,csv

# (list) Permissions your app needs
android.permissions = INTERNET, WRITE_EXTERNAL_STORAGE, READ_EXTERNAL_STORAGE, VIBRATE, ACCESS_NETWORK_STATE

# (str) Application versioning
version = 0.1

# (str) Application icon
icon.filename = %(source.dir)s/icon.png

# (str) Supported orientation (portrait or landscape only)
orientation = portrait

# (list) Requirements
requirements = python3,kivy,requests,pandas,matplotlib,openpyxl,google-api-python-client,oauth2client,pyjwt,cryptography,plyer

# (list) Garden requirements
garden_requirements = graph, matplotlib

# (str) Presplash image
presplash.filename = %(source.dir)s/presplash.png

# (str) Supported Android API
android.api = 33

# (str) Minimum API your APK will support
android.minapi = 21

# (str) Target Android NDK
android.ndk = 25b

# (str) Android SDK version
android.sdk = 35

# (str) Android entry point
android.entrypoint = main.py

# (str) Full name including domain
package.full_name = org.fisharbotx.fisharbotx

# (str) Application category
category = utility

# (str) Description
description = FisharBotX - Cinematic Security & Dashboard Assistant

# (str) Author
author = Mohamed

# (str) Email
author.email = example@email.com

# (str) License
license = MIT

# (str) Screenshots
screenshots = screenshot1.png,screenshot2.png

# (str) Supported languages
android.manifest.intent_filters = ar,en

# (bool) Indicate if the application should be fullscreen
fullscreen = 1
	


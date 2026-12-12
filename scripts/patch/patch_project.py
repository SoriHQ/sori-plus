#!/usr/bin/env python3
"""Manifest / apktool.yml / authority patches for the ported app. Idempotent.

Usage: patch_project.py <apktool_project_dir>
"""
import os, re, sys

NEW_PKG = 'com.sori.music'
OLD_AUTH = 'com.samsung.musicplus'
NEW_AUTH = 'com.sori.music.library'
MIN_SDK, TARGET_SDK = 24, 24

root = sys.argv[1]
mf_path = os.path.join(root, 'AndroidManifest.xml')
mf = open(mf_path, encoding='utf-8').read()

# 1. Drop system-only / Samsung-only / undeclared permissions.
for perm in ['android.permission.FORCE_STOP_PACKAGES', 'android.permission.DUMP',
             'android.permission.READ_LOGS',
             'com.samsung.android.providers.context.permission.WRITE_USE_APP_FEATURE_SURVEY',
             'com.samsung.musicplus.provider.permission.READ_MUSICPROVIDER',
             'com.samsung.musicplus.provider.permission.WRITE_MUSICPROVIDER']:
    mf = re.sub(r'\s*<uses-permission android:name="%s"/>' % re.escape(perm), '', mf)
mf = re.sub(r'\s*<uses-permission android:name="android.permission.WRITE_MEDIA_STORAGE">.*?</uses-permission>',
            '', mf, flags=re.S)

# 2. Add the permissions a modern device needs.
add = ['android.permission.BROADCAST_STICKY', 'android.permission.READ_EXTERNAL_STORAGE', 'android.permission.POST_NOTIFICATIONS',
       'android.permission.FOREGROUND_SERVICE']
for perm in add:
    tag = '<uses-permission android:name="%s"/>' % perm
    if tag not in mf:
        mf = mf.replace('<application ', tag + '\n    <application ', 1)

# 3. The Samsung library is now merged into the APK.
mf = re.sub(r'\s*<uses-library android:name="samsung_library_music_ess"[^>]*/>', '', mf)

# 4. Own content provider: private to the app (its read/write permissions were never declared).
mf = re.sub(r'(<provider android:authorities="[^"]*" )android:exported="true"( android:name="com.samsung.musicplus.provider.MusicPlusProvider" android:process=":provider") '
            r'android:readPermission="[^"]*" android:writePermission="[^"]*"/>',
            r'\1android:exported="false"\2/>', mf)
# Search provider: drop the undeclared custom permissions, keep the GLOBAL_SEARCH path permissions.
mf = re.sub(r'(android:name="com.samsung.musicplus.provider.MusicSearchProvider" android:process=":provider") '
            r'android:readPermission="[^"]*" android:writePermission="[^"]*"', r'\1', mf)

# 5. Rename provider authorities so the port can coexist with a newer Samsung Music.
mf = re.sub(r'android:authorities="([^"]*)"',
            lambda m: 'android:authorities="%s"' % ';'.join(
                NEW_AUTH + a[len(OLD_AUTH):] if a.startswith(OLD_AUTH) else a for a in m.group(1).split(';')),
            mf)

# 6. Launcher shim: requests runtime permissions, then opens MusicMainActivity.
mf = mf.replace('''                <category android:name="android.intent.category.DEFAULT"/>
                <category android:name="android.intent.category.LAUNCHER"/>''',
                '''                <category android:name="android.intent.category.DEFAULT"/>''')
if 'android:exported="true" android:launchMode="singleTop" android:name="com.samsung.musicplus.MusicMainActivity"' not in mf:
    mf = mf.replace('android:launchMode="singleTop" android:name="com.samsung.musicplus.MusicMainActivity"',
                    'android:exported="true" android:launchMode="singleTop" android:name="com.samsung.musicplus.MusicMainActivity"')
if 'com.sori.shim.LauncherActivity' not in mf:
    mf = mf.replace('        <activity android:label="@string/app_name" android:exported="true" android:launchMode="singleTop" android:name="com.samsung.musicplus.MusicMainActivity"',
                    '''        <activity android:exported="true" android:label="@string/app_name" android:name="com.sori.shim.LauncherActivity" android:taskAffinity="samsung.task.music" android:theme="@android:style/Theme.Translucent.NoTitleBar">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        <activity android:label="@string/app_name" android:exported="true" android:launchMode="singleTop" android:name="com.samsung.musicplus.MusicMainActivity"''')
assert 'com.sori.shim.LauncherActivity' in mf, 'launcher insertion failed'
# No noHistory: the launcher may wait for a system dialog's result (it finishes itself anyway).
mf = mf.replace('android:name="com.sori.shim.LauncherActivity" android:noHistory="true" ',
                'android:name="com.sori.shim.LauncherActivity" ')

# 7. Components with intent filters but no explicit android:exported (required on newer targets).
def add_exported(m):
    tag = m.group(0)
    return tag if 'android:exported' in tag else tag.replace(' android:name=', ' android:exported="true" android:name=', 1)
mf = re.sub(r'<(receiver|activity)(?=[^>]*android:name="(com.samsung.musicplus.provider.MusicSyncReceiver|'
            r'com.samsung.musicplus.contents.search.QueryBrowserActivity)")[^>]*>', add_exported, mf)

# Optional debuggable build for inspecting the app's databases (SORI_DEBUG=1 ./build.sh).
if os.environ.get('SORI_DEBUG') == '1':
    if 'android:debuggable=' not in mf:
        mf = mf.replace('<application ', '<application android:debuggable="true" ', 1)
else:
    mf = mf.replace('<application android:debuggable="true" ', '<application ', 1)

open(mf_path, 'w', encoding='utf-8').write(mf)

# 8. apktool.yml: package rename + SDK levels.
yml_path = os.path.join(root, 'apktool.yml')
yml = open(yml_path, encoding='utf-8').read()
yml = re.sub(r'renameManifestPackage: .*', 'renameManifestPackage: ' + NEW_PKG, yml)
yml = re.sub(r"minSdkVersion: .*", "minSdkVersion: '%d'" % MIN_SDK, yml)
yml = re.sub(r"targetSdkVersion: .*", "targetSdkVersion: '%d'" % TARGET_SDK, yml)
open(yml_path, 'w', encoding='utf-8').write(yml)

# 9. Authority strings in resources and smali.
def fix_authority_strings(text):
    # exact authority strings, content:// URIs, and dotted sub-authorities used as providers
    text = re.sub(r'"(content://)?com\.samsung\.musicplus(\.albumart|\.MusicSearchProvider|\.store)?(/[^"]*)?"',
                  lambda m: '"%s%s%s%s"' % (m.group(1) or '', NEW_AUTH, m.group(2) or '', m.group(3) or ''), text)
    return text

n = 0
for d in [os.path.join(root, 'res', 'xml'), os.path.join(root, 'smali')]:
    for dp, _, files in os.walk(d):
        for f in files:
            if not (f.endswith('.smali') or f.endswith('.xml')):
                continue
            p = os.path.join(dp, f)
            s = open(p, encoding='utf-8').read()
            t = fix_authority_strings(s)
            if t != s:
                open(p, 'w', encoding='utf-8').write(t)
                n += 1
# 10. App name: "Sori" in every language (the launcher label and the main screen title).
APP_NAME = 'Sori'
for d in os.listdir(os.path.join(root, 'res')):
    p = os.path.join(root, 'res', d, 'strings.xml')
    if d.startswith('values') and os.path.isfile(p):
        s = open(p, encoding='utf-8').read()
        t = re.sub(r'<string name="app_name">[^<]*</string>', '<string name="app_name">%s</string>' % APP_NAME, s)
        if t != s:
            open(p, 'w', encoding='utf-8').write(t)

print('manifest + apktool.yml patched; authority strings fixed in %d files' % n)

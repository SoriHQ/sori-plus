#!/usr/bin/env python3
"""Redirect TouchWiz-only / removed / hidden framework references in smali to com.musicport.shim.

Usage: rewrite_smali.py <smali_dir>     (idempotent: re-running changes nothing)
"""
import os, re, sys

SHIM = 'Lcom/musicport/shim/S;'

# Whole-class renames (Samsung classes that don't exist on stock Android).
CLASS_MAP = {
    'Lcom/samsung/android/feature/FloatingFeature;': 'Lcom/musicport/shim/FloatingFeature;',
    'Lcom/sec/android/app/CscFeature;': 'Lcom/musicport/shim/CscFeature;',
    'Landroid/media/RemoteControlClient$OnCommandSetListener;':
        'Lcom/musicport/shim/RemoteControlClient_OnCommandSetListener;',
}

# Static calls to classes that are missing/hidden: owner;->name(args)ret -> S;->Simple_name(args)ret
STATIC_OWNERS = {
    'Landroid/os/SystemProperties;': 'SystemProperties',
    'Landroid/media/MediaFile;': 'MediaFile',
    'Landroid/util/GateConfig;': 'GateConfig',
    'Lcom/sec/android/hardware/SecHardwareInterface;': 'SecHardwareInterface',
}
STATIC_MEMBERS = {
    ('Landroid/os/Debug;', 'isProductShip'): 'Debug',
    ('Landroid/os/UserHandle;', 'myUserId'): 'UserHandle',
    ('Landroid/provider/MediaStore$Audio$Playlists$Members;', 'moveItem'): 'Members',
    # "Set as" ringtone: needs the special WRITE_SETTINGS grant on Android 6+.
    ('Landroid/media/RingtoneManager;', 'setActualDefaultRingtoneUri'): 'RingtoneManager',
    ('Landroid/provider/Settings$System;', 'putString'): 'System',
}

# Instance methods: (owner, name, sig) -> (shim prefix, receiver type used in shim signature)
INSTANCE = {
    ('Landroid/app/Notification;', 'setLatestEventInfo',
     '(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V'):
        ('Notification', 'Landroid/app/Notification;'),
    ('Landroid/graphics/Canvas;', 'save', '(I)I'): ('Canvas', 'Landroid/graphics/Canvas;'),
    ('Landroid/media/AudioManager;', 'dismissVolumePanel', '()V'): ('AudioManager', 'Landroid/media/AudioManager;'),
    ('Landroid/media/AudioManager;', 'isExtraSpeakerDockOn', '()Z'): ('AudioManager', 'Landroid/media/AudioManager;'),
    ('Landroid/media/AudioManager;', 'isFMActive', '()Z'): ('AudioManager', 'Landroid/media/AudioManager;'),
    ('Landroid/media/AudioManager;', 'isMediaSilentMode', '()Z'): ('AudioManager', 'Landroid/media/AudioManager;'),
    ('Landroid/media/AudioManager;', 'isRecordActive', '()Z'): ('AudioManager', 'Landroid/media/AudioManager;'),
    ('Landroid/media/AudioManager;', 'setMediaSilentMode', '(Z)V'): ('AudioManager', 'Landroid/media/AudioManager;'),
    ('Landroid/media/MediaRouter;', 'getA2dpRoute', '()Landroid/media/MediaRouter$RouteInfo;'):
        ('MediaRouter', 'Landroid/media/MediaRouter;'),
    ('Landroid/media/RemoteControlClient;', 'setCommandSetListener',
     '(Lcom/musicport/shim/RemoteControlClient_OnCommandSetListener;)V'):
        ('RemoteControlClient', 'Landroid/media/RemoteControlClient;'),
    ('Landroid/media/RemoteControlClient;', 'setCommandToDisplay', '(II)V'):
        ('RemoteControlClient', 'Landroid/media/RemoteControlClient;'),
    ('Landroid/os/PowerManager;', 'userActivity', '(JZ)V'): ('PowerManager', 'Landroid/os/PowerManager;'),
    ('Landroid/os/storage/StorageManager;', 'getVolumePaths', '()[Ljava/lang/String;'):
        ('StorageManager', 'Landroid/os/storage/StorageManager;'),
    ('Landroid/os/storage/StorageManager;', 'getVolumeState', '(Ljava/lang/String;)Ljava/lang/String;'):
        ('StorageManager', 'Landroid/os/storage/StorageManager;'),
    ('Landroid/widget/ProgressBar;', 'setDualProgressDrawable', '(Landroid/graphics/drawable/Drawable;)V'):
        ('ProgressBar', 'Landroid/widget/ProgressBar;'),
    ('Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;', 'setUseDualColorProgressBar', '(Z)V'):
        ('ProgressBar', 'Landroid/widget/ProgressBar;'),
    ('Lcom/samsung/musicplus/widget/progress/VerticalSeekBar;', 'setDualColorProgress', '(I)Z'):
        ('ProgressBar', 'Landroid/widget/ProgressBar;'),
    ('Landroid/widget/RemoteViews;', 'setLaunchPendingIntent', '(ILandroid/app/PendingIntent;)V'):
        ('RemoteViews', 'Landroid/widget/RemoteViews;'),
    ('Landroid/widget/RemoteViews;', 'setOnLongClickPendingIntent',
     '(Landroid/os/IBinder;ILandroid/app/PendingIntent;Landroid/app/PendingIntent;)V'):
        ('RemoteViews', 'Landroid/widget/RemoteViews;'),
}
# RemoteControlClient / media-button plumbing -> MediaBridge (real MediaSession).
_AM, _RCC, _ED = 'Landroid/media/AudioManager;', 'Landroid/media/RemoteControlClient;', 'Landroid/media/RemoteControlClient$MetadataEditor;'
for _name, _sig in [('registerRemoteControlClient', '(Landroid/media/RemoteControlClient;)V'),
                    ('unregisterRemoteControlClient', '(Landroid/media/RemoteControlClient;)V'),
                    ('registerMediaButtonEventReceiver', '(Landroid/content/ComponentName;)V'),
                    ('unregisterMediaButtonEventReceiver', '(Landroid/content/ComponentName;)V')]:
    INSTANCE[(_AM, _name, _sig)] = ('AudioManager', _AM)
for _name, _sig in [('setPlaybackState', '(I)V'), ('setPlaybackState', '(IJF)V'),
                    ('setTransportControlFlags', '(I)V'), ('editMetadata', '(Z)' + _ED)]:
    INSTANCE[(_RCC, _name, _sig)] = ('RemoteControlClient', _RCC)
for _name, _sig in [('putString', '(ILjava/lang/String;)' + _ED), ('putLong', '(IJ)' + _ED),
                    ('putBitmap', '(ILandroid/graphics/Bitmap;)' + _ED), ('apply', '()V')]:
    INSTANCE[(_ED, _name, _sig)] = ('MetadataEditor', _ED)

# Writes to MediaStore playlists: stock MediaStore doesn't notify the app's list loaders.
_CR = 'Landroid/content/ContentResolver;'
for _name, _sig in [('insert', '(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;'),
                    ('bulkInsert', '(Landroid/net/Uri;[Landroid/content/ContentValues;)I'),
                    ('delete', '(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I'),
                    ('update', '(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I')]:
    INSTANCE[(_CR, _name, _sig)] = ('ContentResolver', _CR)

STATIC_INSTANCE_LIKE = {  # static methods on existing classes
    ('Landroid/text/TextUtils;', 'getPrefixCharForIndian',
     '(Landroid/text/TextPaint;Ljava/lang/CharSequence;[C)[C'): 'TextUtils',
}

# Field accesses: (owner, field, type) -> shim prefix
FIELDS = {
    ('Landroid/app/Notification;', 'twQuickPanelEvent', 'I'): 'Notification',
    ('Landroid/view/WindowManager$LayoutParams;', 'privateFlags', 'I'): 'LayoutParams',
}

INVOKE_RE = re.compile(r'^(\s*)invoke-(virtual|super|direct|static|interface)(/range)? \{([^}]*)\}, '
                       r'(L[\w$/]+;)->([\w$<>]+)(\([^)]*\))(\S+)\s*$')
FIELD_RE = re.compile(r'^(\s*)(iget|iput)(-\w+)? (\w+), (\w+), (L[\w$/]+;)->(\w+):(\S+)\s*$')
LOG_RE = re.compile(r'Landroid/util/Log;->sec([DEIVW])\(')

stats = {}


def bump(k):
    stats[k] = stats.get(k, 0) + 1


def rewrite_line(line):
    for old, new in CLASS_MAP.items():
        if old in line:
            line = line.replace(old, new)
            bump('class:' + old)
    if LOG_RE.search(line):
        line = LOG_RE.sub(lambda m: 'Landroid/util/Log;->' + m.group(1).lower() + '(', line)
        bump('Log.secX')
    m = INVOKE_RE.match(line)
    if m:
        ind, kind, rng, regs, owner, name, args, ret = m.groups()
        rng = rng or ''
        if kind == 'static' and owner in STATIC_OWNERS:
            bump(f'{owner}->{name}')
            return f'{ind}invoke-static{rng} {{{regs}}}, {SHIM}->{STATIC_OWNERS[owner]}_{name}{args}{ret}\n'
        if kind == 'static' and (owner, name) in STATIC_MEMBERS:
            bump(f'{owner}->{name}')
            return f'{ind}invoke-static{rng} {{{regs}}}, {SHIM}->{STATIC_MEMBERS[(owner, name)]}_{name}{args}{ret}\n'
        if kind == 'static' and (owner, name, args + ret) in STATIC_INSTANCE_LIKE:
            bump(f'{owner}->{name}')
            return (f'{ind}invoke-static{rng} {{{regs}}}, {SHIM}->'
                    f'{STATIC_INSTANCE_LIKE[(owner, name, args + ret)]}_{name}{args}{ret}\n')
        key = (owner, name, args + ret)
        if kind != 'static' and key in INSTANCE:
            prefix, recv = INSTANCE[key]
            bump(f'{owner}->{name}')
            return f'{ind}invoke-static{rng} {{{regs}}}, {SHIM}->{prefix}_{name}({recv}{args[1:]}{ret}\n'
        return line
    m = FIELD_RE.match(line)
    if m:
        ind, op, suf, a, b, owner, fname, ftype = m.groups()
        key = (owner, fname, ftype)
        if key in FIELDS:
            prefix = FIELDS[key]
            bump(f'{owner}->{fname}')
            if op == 'iget':
                return (f'{ind}invoke-static {{{b}}}, {SHIM}->{prefix}_get_{fname}({owner}){ftype}\n\n'
                        f'{ind}move-result {a}\n')
            return f'{ind}invoke-static {{{a}, {b}}}, {SHIM}->{prefix}_put_{fname}({ftype}{owner})V\n'
    return line


def main(root):
    changed = 0
    for d, _, files in os.walk(root):
        if os.sep + os.path.join('com', 'musicport') in d:
            continue
        for f in files:
            if not f.endswith('.smali'):
                continue
            p = os.path.join(d, f)
            with open(p, encoding='utf-8') as fh:
                lines = fh.readlines()
            new = [rewrite_line(l) for l in lines]
            if new != lines:
                with open(p, 'w', encoding='utf-8') as fh:
                    fh.writelines(new)
                changed += 1
    print(f'files changed: {changed}')
    for k, v in sorted(stats.items()):
        print(f'  {v:4d}  {k}')


if __name__ == '__main__':
    main(sys.argv[1])

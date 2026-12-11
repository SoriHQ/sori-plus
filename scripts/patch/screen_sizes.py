#!/usr/bin/env python3
"""Size the full player's album art to the screen.

The original layout was made for the Grand Prime (about 360x615dp): the album art has a fixed
size (225-268dp) and sits at the top, which leaves a big gap on today's taller, wider phones.
Android picks these dimensions by density only, so add portrait resource sets keyed on screen
width/height (wNNNdp-hNNNdp) that make the art as large as the screen allows and centre it in
the space above the title. Lyrics start just below the top of the art, as in the original. Landscape and small screens keep the original values.

Usage: screen_sizes.py <apktool project dir>   (idempotent: rewrites its own folders)
"""
import os
import shutil
import sys

WIDTHS = [360, 384, 400, 411, 432, 480, 540, 600, 720, 840]
HEIGHTS = [640, 680, 720, 760, 800, 840, 880, 920, 1000, 1100, 1240]

# Space for the album box inside the player, above the title: the screen height the app gets
# (the h qualifier) minus header/title/options/controls. Measured 605dp at h851 on a phone.
CHROME = 250
SIDE = 48        # keep 24dp each side of the art
SHADE = 115      # the GL gallery box is this much taller than the art (original hdpi values)
PREFIX = 'values-sw320dp-'  # sw comes before w/h in resource matching: must match the
                            # Grand Prime's values-sw320dp-hdpi-v13 to override it


def dims(w, h):
    area = h - CHROME
    art = min(w - SIDE, area - 40)
    box = min(w, art + SHADE, area)
    top = max(6, (area - box) // 2)
    return art, box, top


def main(app):
    res = os.path.join(app, 'res')
    for d in os.listdir(res):
        if d.startswith(PREFIX) and d.endswith('-port-v13') and '-h' in d:
            shutil.rmtree(os.path.join(res, d))
    for w in WIDTHS:
        for h in HEIGHTS:
            art, box, top = dims(w, h)
            if art <= 268:  # not bigger than the original layout: leave it alone
                continue
            d = os.path.join(res, f'{PREFIX}w{w}dp-h{h}dp-port-v13')
            os.makedirs(d)
            with open(os.path.join(d, 'dimens.xml'), 'w') as f:
                f.write(f'''<?xml version="1.0" encoding="utf-8"?>
<resources>
    <dimen name="music_player_album_height">{art}.0dip</dimen>
    <dimen name="music_player_not_selected_album_height">{art // 2}.0dip</dimen>
    <dimen name="music_player_album_height_with_shade">{box}.0dip</dimen>
    <dimen name="music_player_album_maring_top_with_shade">{top}.0dip</dimen>
    <dimen name="music_player_view_lyric_view_padding_top">{top + (box - art) // 2 + 10}.0dip</dimen>
</resources>
''')


if __name__ == '__main__':
    main(sys.argv[1])

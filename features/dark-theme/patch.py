"""Dark theme: switch the app's light DeviceDefault themes to the dark ones and remap the
light-theme colours the layouts use (text, list headers, dialogs, settings)."""

# Light-theme colour -> dark-theme colour, by resource name (res/values/colors.xml).
TEXT = '#fff5f5f5'
TEXT_SUB = '#ff9eabb5'
ACCENT = '#ff6fa8dc'       # the original blue (#2469ab), lightened for dark backgrounds
ACCENT_BRIGHT = '#ff33b5e5'
HEADER_BG = '#ff1f2a33'

COLORS = {
    'background': '#ff121212',
    'default_text': TEXT,
    'dialog_main_text': TEXT,
    'dialog_sub_text': TEXT_SUB,
    'list_subtitle': ACCENT,
    'list_subtitle_left': ACCENT,
    'list_subtitle_right': '#ff8fb8e0',
    'list_subtitle_divider': '#ff2f4558',
    'list_item_line1': TEXT,
    'list_item_line2': ACCENT,
    'list_item_playing': ACCENT_BRIGHT,
    'list_item_duration': TEXT_SUB,
    'list_item_disable': '#ff6e6e6e',
    'list_item_selected': '#ff4fc3d9',
    'list_artist_track_subtitle_bg': HEADER_BG,
    'list_artist_track_subtitle_text': TEXT,
    'list_shuffle_item_text': ACCENT_BRIGHT,
    'list_shuffle_item_text_press': '#ffffffff',
    'music_player_volume_text': TEXT,
    'add_to_playlist_header': HEADER_BG,
    'add_to_playlist_count': '#ff8fb8e0',
    'equalizer_disabled_text_color': '#4dffffff',
    'equalizer_default_text_color': TEXT,
    'no_item_text': '#ffbdbdbd',
    'media_info_sub_text': TEXT_SUB,
    'media_info_main_text': TEXT,
    'media_info_edit_description': TEXT,
    'media_info_header_title_text': TEXT,
    'media_info_list_subtitle': '#ff6fb7c7',
    'set_as_text1': TEXT,
    'set_as_text2': TEXT_SUB,
    'settings_title_enable': TEXT,
    'settings_title_disable': '#66ffffff',
}


def apply(lib):
    # Theme parents: Theme.DeviceDefault.Light* -> Theme.DeviceDefault*, same for widgets.
    lib.replace_all('res/values*/styles.xml', '@android:style/Theme.DeviceDefault.Light', '@android:style/Theme.DeviceDefault')
    lib.replace_all('res/values*/styles.xml', '@android:style/Widget.DeviceDefault.Light.', '@android:style/Widget.DeviceDefault.')
    for name, value in COLORS.items():
        lib.set_resource('color', name, value)
    # "Open with" chooser rows hard-code black text.
    lib.replace_once('res/layout/resolver_list_item.xml', 'android:textColor="#ff000000"', 'android:textColor="@color/default_text"')

# dark-theme

Dark look for the library, settings and dialogs. The full player was already dark.

- Switches the app's `Theme.DeviceDefault.Light` themes to `Theme.DeviceDefault`, which is dark
  on current Android.
- Remaps the light-theme colours in `res/values/colors.xml`: list text, headers, dialogs and
  settings. The original blue accent is lightened so it stays readable on dark backgrounds.

All colour choices are in the `COLORS` table in `patch.py`.

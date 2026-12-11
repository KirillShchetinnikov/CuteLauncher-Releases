# CuteLauncher: feature guide

[Русский](USER_GUIDE_RU.md) · [English](USER_GUIDE_EN.md) · [All documentation](README_EN.md)

CuteLauncher is a remote-controlled home screen for Android TV / Google TV.
Requires Android 9 or later, with ARMv7, ARM64, and x86_64
builds. System features
depend on permissions, available menus, and manufacturer firmware.

This guide describes CuteLauncher features. Install the corresponding APK
update to get new features. Requirements and limitations appear beside each feature.

## Contents

- [Controls and settings](#controls-and-settings)
- [Home screen and categories](#home-screen-and-categories)
- [Apps](#apps)
- [Appearance and backgrounds](#appearance-and-backgrounds)
- [Continue Watching](#continue-watching)
- [App feeds](#app-feeds)
- [Top panel and widgets](#top-panel-and-widgets)
- [Weather](#weather)
- [Notifications and playback](#notifications-and-playback)
- [TV inputs](#tv-inputs)
- [Night mode and brightness](#night-mode-and-brightness)
- [Clock and screensaver](#clock-and-screensaver)
- [Sleep timer](#sleep-timer)
- [Launcher and device controls](#launcher-and-device-controls)
- [Remote remapper and quick settings panel](#remote-remapper-and-quick-settings-panel)
- [Open apps](#open-apps)
- [App disabling manager](#app-disabling-manager)
- [Backups and synchronization](#backups-and-synchronization)
- [Updates and app information](#updates-and-app-information)
- [Memory and resource saving](#memory-and-resource-saving)
- [Compatible graphics output](#compatible-graphics-output)
- [Diagnostics](#diagnostics)
- [Device data and reports](#device-data-and-reports)
- [Permissions and limitations](#permissions-and-limitations)

## Controls and settings

Use the directional pad to move focus and OK to activate the selected item.
Hold an app tile to open its actions. Back returns from a nested screen;
its home-screen behavior is configurable. Home returns to the launcher when
the default home app or Home interception is configured correctly.
With **Do nothing** selected, Back leaves the home screen open regardless of
which launcher Android uses as its default home app.
Under **Home screen → Home screen behavior → Back button action**, choose
**First card in current section** to return focus and scrolling to the first
card in the section you are in. This works for app sections in row and grid
layouts, recommendation feeds, and Continue Watching.

**First card, then up one section at a time** also returns to the start of the
current section. When the first card already has focus, each Back press moves
to the first card of the nearest section above. Each recommendation feed counts
as a separate step. Focus stays on the first card of the topmost section.

You can choose the focus target after Home. Key sounds have separate switches: for Home,
go to **Home screen → Home screen behavior**; for settings, go to
**Launcher settings → Settings style**. Both switches are off by default.
On return, the launcher also checks for changes to installed apps so it can
update tiles even if a system change notification was missed.

Click an app tile to launch it with a mouse. The wheel scrolls app rows
horizontally and grids with a limited number of visible rows vertically.
At either end of an app row, the wheel scrolls the home page.

When settings move, appear, or disappear on a page, the directional pad follows
their new order.

The root menu has three groups: Home screen and Widgets and panels; Launcher
features, Default launcher and ADB, and Applications; Launcher settings and Diagnostics.
Android settings open separately. Individual widgets are configured under
Widgets and panels → Widget settings. Each panel combines visibility and order:
OK toggles an item, Left/Right starts moving, Up/Down changes its position, and
OK/Back finishes. The home panel settings button and information block have no
visibility switch; clock, date and weather placement remains on their shared page. Help is collapsed under a topic title with an information
icon. Current errors and unavailable-state reasons remain visible. Choose an
app language in Launcher settings independently of Android, or follow the system language. Reopening the list focuses the current language.
Back returns to the previous settings page. Expanding help should not replace
the selected item's normal action.
When moving down with the remote, settings start scrolling as the selected
item passes slightly below the middle of the window. Moving up uses a point
slightly above the middle. At either end of the list, focus can reach the edge.
Enable **Launcher settings → Settings style → Wrap settings navigation** to move
from the first item to the last with ↑ or from the last to the first with ↓.
This switch is off by default and applies within the current settings page.

Under **Launcher settings → Settings style → Scrollbar**, choose **Hide completely**,
**Show while scrolling**, or **Always show** (the default). This applies to
settings, menus, and dialogs. Scrolling works in all three modes. If you previously
turned off persistent scrollbars, they still appear only while scrolling after the update.

Under **Launcher settings → Settings style → Group appearance**, choose
**Accent strip** or **Shared surface** (the default). One choice applies to groups
across settings pages. Long pages for appearance, weather, night mode,
brightness, notifications, KVN, startup, Continue watching, the file browser,
button mappings, and backups are divided by purpose. Short menus and app
lists keep their simple layout. In the section list, panel object ordering, and
the app disabling manager’s app list, headings have a divider that starts after the text.
Visible and hidden sleep timer presets use the same separation.
Remote instructions stay pinned to the bottom of the settings panel while
the list scrolls. Compact guides take at most three lines and highlight button names.
Sizes, counts, and dates have labels; states and errors appear as separate
messages beside the relevant setting. Empty lists have an icon and a short
message. Detailed explanations remain in collapsed help.
Under **Widgets and panels → Top panel → Appearance**, groups
separate background, text, and additional options.
The row material and focus color stay the same. Your group appearance choice
is included in appearance backups. Resetting the settings style restores
**Shared surface** and turns off menu key sounds.

Clean installations start with Standard style, Medeo Sans, an orange accent,
and an adaptive landscape. Settings open on the left in an opaque dark grey panel.
Tile labels are off; section titles and icons are on. Tile spacing is 6, and
focused tiles grow by 20% with a pulsing glow coloured from the image.
The grid shows up to three visible rows of six apps. All Apps and nonempty feeds
are visible. The clock and date work immediately; weather needs a selected city.
The timer shows 10, 30, 60, 90, and 120 minutes. Updating does not apply this
profile over your settings, including earlier defaults you never selected manually.
An explicit appearance reset restores the starting style, shows section titles
again, and turns off menu key sounds.
Appearance, category, and timer resets
affect only their own scope; resetting local appearance restores shared values.

## Home screen and categories

At startup, the home screen uses the saved app list and refreshes it in the
background. Installing, removing, or disabling an app updates the list
automatically. When returning from an app or waking the TV, remote control
remains available while weather, posters, and statistics refresh.

Use ↑/↓ to move between sections, including Continue Watching.
An empty app section has a focusable “This category is empty.” tile.
Moving to it uses the same scroll animation as moving to other sections.
Press OK on it to open section settings. Navigation skips spacers.
Moving above the first available section
reaches the top panel.

Path: **Home screen → Sections and order**. To style all sections, use **Home screen → Section appearance**. An individual section editor shows the section name.

In **Home screen → Home screen behavior**, remote controls are grouped under **Buttons and focus**. The launcher and Android settings shortcuts are under **System tiles**.

Use Up/Down to select a row, OK to edit it and Left/Right to start moving it. During a move, Up/Down changes its position. The first Back ends the move on the same row; the next Back returns to the parent menu. The controls hint changes with the mode.
General information about sections opens separately in collapsed help.
When you edit a visible section, the settings panel temporarily moves to the right
and Home scrolls to its cards. Appearance changes are visible beside the panel as
you make them, while the arrow buttons and OK continue to control settings. For a
hidden section, the panel opens on your chosen side. The visibility switch shows
or hides the section on Home immediately and updates the preview. Leaving the
editor restores the panel's chosen side and the previous position on Home, and
returns focus to the item that opened the editor.

Create, rename, and delete categories; add apps; reorder apps and categories;
deleting a category requires confirmation and keeps installed apps;
hide categories and restore them. Standard categories (All Apps, TV Apps,
Non-TV Apps, Favorites, Continue Watching, and App feeds) cannot be deleted;
they can be hidden and moved. The four standard app categories can be renamed:
their names do not change their purpose or membership. App feeds and Continue Watching
keep their names. Favorites app membership is edited manually.
When you create an app section, choose its name, visibility, sort order, and layout
(Horizontal row or Grid). When you edit a section, its name stays in the header as
you scroll. To rename it, press OK on the pencil beside the name and choose a
preset or enter your own name.
Turn off Show category to create a hidden section. Choose Save to add the section.
Open Category appearance to adjust tile sizes, spacing, and the number of rows.
Left and Right update the number in the settings row immediately. When you
release the arrow, CuteLauncher applies the selected value to the home screen.
Automatic app lists are built from installed apps. Enable and move Continue
Watching in the same editor.
Moving a category across the list boundary places it first among hidden categories;
restoring it places it last among visible ones. Other categories keep their order.

The App menu button in FastInstaller and other apps that use Android's standard
app list action can open All apps in CuteLauncher. A hidden section appears
temporarily with its saved sort order and appearance. Press Back to restore the
usual layout. When multiple apps handle the action, Android decides which app
receives it.

Each standard category has its own icon. To change it for a standard or custom
category, open **Category appearance → Headings → Section heading icon**.
In **Home screen → Sections and order**, each category button shows the same icon, including hidden categories. If you haven't chosen an icon, the button shows the default.
The picker has 22 icons, including Weather, Reading, Kids, Smart home, Travel,
and Podcasts. “Default” restores
the original icon. Hiding headings or icons keeps your selection. For App feeds,
one selection applies to all feed headings.

Choose rows or grids, sorting, column and visible-row counts, scrolling, active
category pinning, sizes, spacing, headings, backgrounds, and margins. To bring
sections closer, lower **Space between sections** under **Home screen → Section appearance → Layout**. The gap between backgrounds is the same for
app sections, the feed group, and Continue Watching. The scale starts at 0.
On the new scale, the old 0 maps to 32 and the old default of 24 maps to 56. Some
appearance settings are shared, while others can be overridden per category.
Shared settings can be changed even if all categories use their own values.
Settings incompatible with the current mode remain disabled, such as blur
with an opaque tile background. Category overrides take priority and are
preserved when shared settings change.
A link icon marks shared values; changes to shared settings apply immediately,
including to existing categories. Choosing a value that matches the shared one
restores inheritance. In Tiles and labels, one Restore common settings button
restores all settings on that screen. Titles, icons, padding and background are
available directly in the category appearance editor. Find **Align section titles
with tiles** under **Home screen → Section appearance** and in the appearance
settings for an individual section. When enabled, the title starts at the tile
edge and moves with the tiles when you adjust padding. Titles use edge alignment
by default. **Section title size** in the same settings lets you choose a size
from 12 to 40 (default 24), shared across sections or overridden for an individual
section, including App feeds and Continue Watching. When
titles are hidden, the control is disabled and the saved size is kept.
Under **Headings**, **Space below title** brings the tiles closer to the
section title. At 0, regular sections use the same compact spacing as Continue
Watching and App feeds. The focused tile's full glow stays visible. Set the
spacing for all sections or for an individual section.
Colored category backgrounds
have Background transparency (0–100%) and Corner radius (0–64) sliders. Adjust them
for all categories in the home appearance settings or for one category, including
App feeds. At 0% the background is fully visible. At 100% it is transparent.
Icons and text keep their brightness.
Choosing a transparent background preserves the slider values. Reset category layout also
restores its shared appearance and clears padding, keeping apps and their order.
CuteLauncher and system settings tiles can be hidden.

The grid row limit sets the number of complete rows in the category area,
including labels and gaps. If this area is taller than the screen, the page
scrolls to the selected tile together with the heading. Additional rows scroll
inside the area; All places the whole grid on the home page. Tile size and
corner rounding do not reduce the selected row count.

When the home screen shows just one app category in a single row, the mouse
wheel scrolls apps horizontally without moving the category vertically.
Vertical scrolling remains available with multiple categories, multiple rows,
a grid, or additional content cards.

## App feeds

Live broadcasts have a red dot and a **LIVE** badge in the top corner of the cover
when the app provides live status. The badge updates when the feed refreshes.

To read a long card label, turn on **Scroll long labels in content rows** under
**Home screen → Sections and order → App feeds → Category appearance**.
The same switch is available under Continue Watching's category appearance
and applies to both sections. Scrolling is off by default. Enabling it reveals
**Label scrolling mode**. In **Loop**, the default mode, the start of each
line follows its end after a short gap. In **Restart**, scrolling pauses at
the end and returns to the start after two seconds. Labels scroll while the
card is focused.

At startup, static card placeholders reserve space for each selected feed and
Continue Watching. Content fills those positions; you can immediately use the
arrow keys to move to another section. Loading does not pull focus back.
Existing cards stay visible during refreshes, and empty feeds disappear after
the source responds.
If a cover fails to load or is damaged, the launcher automatically retries with
an increasing delay between attempts. This also applies to Continue Watching;
retries pause while the launcher is in the background.

Path: **Home screen → Sections and order → App feeds**.

In the editor for an individual feed, **Show feed** changes that feed’s visibility. **Show category** on the parent page controls the entire group.
To rename a feed, select the pencil next to its name. The text field opens
with the current name filled in. Enter and save the new name. It appears in
the feed list and in the heading on the Home screen.

To hide app names in feed headings on the Home screen, open **Section settings**
and turn off **App name in feed title**. To change a single feed, open its editor
from **Feeds and order**, then choose **Show**, **Hide**, or **Use global settings**
under **App name in feed title**.

Select up to 16 feeds published by installed apps. One app may offer several
feeds, such as new releases and saved items. Selected nonempty feeds appear
as one standard category. Move the entire group or move it between visible
and hidden categories. Open **Feeds and order** and press ◄/► on a feed.
Use ↑/↓ to reorder feeds or move them across the boundary between visible and
hidden feeds. Unavailable feeds stay in the list while they are set to show.
Turning off an unavailable feed removes it from the list until it is available
again. Press OK or Back to finish moving. Press Back again to return. Names,
visibility, and order are saved on this TV.
Press OK on the App feeds row. Under the name, you'll find the Show category switch,
followed by Feeds and order, Section settings, and Category appearance.
Appearance controls include preview size, corner radius,
horizontal spacing, label size and color, feed titles, padding,
and background. With **Custom appearance**, the arrow buttons adjust preview
size in 4 dp steps in both App feeds and Continue Watching.
In **Appearance source**, choose **Custom appearance** (the
default), **Shared appearance**, or an app section such as All Apps. Shared
appearance uses the common tile size, proportions, and style. A selected app
section supplies its tile style and calculated size, including sizing by
column count. Headings, padding, and backgrounds have their own settings.
Custom appearance restores your saved preview settings. If the selected app
section is deleted, shared appearance is used.
When using shared appearance or another section, **Use labels from the selected
appearance** is on by default. Turn it off to set label visibility, position,
size, and color separately. The selected source still controls tile size and
other styling.
While selected feeds load for the first time, the home screen
shows one empty card and the App feeds heading if headings are enabled.
After loading, individual feed names are used.
When a feed refreshes, a visible card still opens the previous item while its
replacement artwork loads. The artwork, title and OK action change together.
Individual feed titles can be enabled here independently
of the shared section-title setting. Previews always use a single horizontal
row with a uniform format within each feed and titles below the artwork; there is no grid.
Below the title, a card can show a movie's year, rating, and genre, or a
video's duration and channel name. The line depends on what the app publishes
in its feed. A short description can serve as the second line when it is the only
detail available. The line is visible when labels are shown below the artwork.
In **Section settings**, **Show genre** controls genre labels across all feeds
and is on by default. In **Rating format**, choose `7.4/10` (the default),
`★ 7.4`, or `7.4`. Five-point ratings, including those from NUM and KinoTrend,
are converted to a ten-point scale. Percentage ratings and the share of
positive votes display with a `%` sign. Numeric ratings with an unknown scale
are shown as supplied.
On the feed selection page, each enabled feed has an **Artwork format** choice:
**Auto**, **Landscape** (16:9), or **Portrait** (2:3). Auto uses app metadata or,
when absent, the first three loaded covers. Ties use landscape. The result is
remembered on this TV; manual selection takes priority. Artwork fills each card
without distortion, with excess edges cropped around the center. Feed formats are excluded from backups and synchronization.
Feeds use compact vertical spacing, with side margins that accommodate enlarged
edge cards when focused.
Restoring common appearance settings keeps the name and feed selection.
Artwork resolution accounts for the enlarged selected card.
The quality of the source image depends on the app publishing the feed.
Each feed shows up to 20 cards in the source order by default. In **Section
settings**, the **Maximum Items** slider sets the same limit from 20 to 50
for each feed. The value is saved on this TV. Your feed selection survives restarts on this TV and is
excluded from backups and synchronization. The whole group’s name, order,
visibility and appearance are included in category and appearance backups. Hiding the group
keeps your feed selection.

Below the card limit, open **Limits and caches** to set the **Poster cache in RAM** (4, 8, 16, 32, 64,
or 128 MiB) and **Poster cache on disk** (Off, 8, 16, 32, 64, or 128 MiB) separately.
The defaults are 4 MiB in RAM and 32 MiB on disk. The disk cache lets posters
return faster when you scroll back. In memory saving mode, the RAM limit is
1 MiB per section and your disk limits stay in effect. Limits are saved on this TV.

Use ←/→ to select content, ↑/↓ to move between sections, and OK to open the
selected item in its app. At the edge of the screen, ←/→ smoothly scrolls the
feed to the selected card. In **Settings → Home screen → Highlight and animation → Motion**,
you can turn smooth row scrolling and smooth scrolling between sections on or off
independently. The row setting covers regular app rows, app feeds and Continue watching.
Choose ×0.5, ×1, ×1.5 or ×2 below each switch. Both default to on at ×1.
When system animations are disabled, scrolling is immediate. Back keeps your configured home-screen behavior;
returning to the launcher follows your chosen Home focus mode.
If the main artwork is unavailable, the launcher tries the feed's fallback image.
A card shows a placeholder when no image is available. Empty feeds are hidden
from the chooser and home screen. Feeds follow their own visibility settings,
including feeds from apps with hidden tiles. Saved feeds that disappear can
still be deselected while their app is installed. Uninstalling the app removes
its feeds from the list and the saved selection.
A feed is hidden from the chooser and home screen if its cards have no
available artwork or thumbnails because resources are broken or providers
are missing. When artwork is available again, the feed reappears with its previous setting.

The list refreshes every time you open **Feeds and order**, when system channels
change, and when you return to the launcher. Existing cards
and artwork remain visible until their replacements are ready. Unchanged data
preserves focus and scroll position.
If a refresh temporarily fails, the last successfully loaded feed remains visible.
TV listings access is required. Without it, the page
shows an access error, a permission request, and a grant through the configured
built-in ADB instead of reporting that no feeds are available.
Available feeds depend on the app, account, and Android TV / Google TV firmware.
If an app does not publish system channels, CuteLauncher cannot retrieve its
recommendations. Artwork with network URLs downloads from the app's source.

## Apps

The **All**, **System** and **Hidden** tabs have visible labels. When adding an app to a hidden section, look for **Hidden** beside its name.

Path: **Apps**, or the selected tile's actions.

Lists include All apps, System apps, and Hidden apps. Hidden apps also includes
CuteLauncher and Android settings when their tiles are hidden by the dedicated
switches. Show restores the tile and turns off its hide switch. App details show its name,
package, and version. **App sections** shows the section count and expands to list
their names in launcher order, including hidden sections with a hidden icon.
The list updates when membership changes and explicitly states when no sections apply.
Launch an available app, open Android app information,
request uninstall where Android allows it, hide or restore it, add it to a
category, and change its tile. Actions are grouped by purpose by default.
Set a custom tile banner or restore the default.

In Favorites and custom sections, hold **OK** on a tile, choose **Replace in
section** next to the removal action, and select an installed app. Both apps
stay on the device. In manual order, the selected tile takes the previous
tile's position. Other sort modes follow the section's usual order. If the
selected tile is already in the section, it appears only once.

To replace an installed app with a file, hold **OK** on its tile, choose
**Replace from APK** and select an APK
in the file browser. Check both app names and package IDs before confirming.
Local ADB then removes the old app and its data and installs the selected APK.
The new app takes the old positions in manually ordered sections. Other sections
apply their usual sorting rules.

To hide or reorder buttons, go to **Settings → Home screen → App info settings**
or select the gear in the app details panel. **OK** toggles visibility.
**◄ / ►** starts moving, **▲ / ▼** changes the position, and **OK** or **Back**
finishes. Hidden buttons keep their place in the list. **Reset settings**
restores the original values.

**Check status on opening** is off by default. Turn it on to check once each
time the panel opens. **Check status** runs a manual check. Both use local
ADB on the TV. Android may ask you to authorize debugging. The panel shows
the last check result or an access error. **Stop** appears when an app process
is detected; it force-stops the app and displays the verified command result.
If the app can be opened, **Restart** also becomes available. Once the
stop is verified, the launcher opens the app on screen. If the app fails
to open, the panel stays open and reports the error.
CuteLauncher itself cannot be stopped from this menu.

To change a tile label, hold **OK** on the tile and select **App name on Home**.
The saved name applies across all sections, is used for alphabetical sorting,
and is included in backups and sync. Choose **Restore system name** in the
same editor to switch back. The system name updates after an app update or
a change to the Android system language.

Hiding an app removes it from automatic launcher lists; it does not disable
the app in Android. The normal system-app list belongs to the launcher catalog.
For the complete installed-package list, including background system components,
use the [app disabling manager](#app-disabling-manager).

## Appearance and backgrounds

Paths: **Home screen**, **Launcher settings**, **Widgets and panels → Top panel → Appearance**.

Customize tiles and labels, sizes and spacing, shapes and backgrounds, focus
outlines, zoom and animations, accent color, categories, and the top panel.
Menus and notifications have background, transparency, color, and text-scale
settings. Menus can open on either side. Reset individual groups or all appearance.

**New Year decorations** turn on by default every year from December 1 through
January 10, using the TV's local time. To turn them off, select the tree next to
the gear in the top panel and set **When to enable** to **Off**. During the season,
you can also open this page from **Settings → Launcher settings → Appearance → New Year decorations**.

**Inactive section transparency** applies to app categories, the app feeds group,
and Continue watching. The last selected section stays fully opaque when
you move to the top panel or settings.
Under **Home screen → Section appearance**, turn on **Also fade inactive feeds**
to apply the same percentage to the other app feeds in the group while one feed
is selected. The selected feed stays fully visible.

To apply icons across all sections, install an ADW, Apex or Nova icon pack APK
on the TV. Open **App icon pack** in the **Tile image** group of the global **Tiles and labels** settings
and select the pack. Apps with a matching icon use it on their tiles. Other apps
keep their usual artwork. An image you chose manually for a tile takes priority.

In **Tiles and labels**, **Apps with a banner** and **Apps without a banner**
are independent choices next to tile proportions. Apps with a banner have four modes:

1. **Fit whole image** — shows the entire image inside the tile shape.
2. **Fill with cropping** — enlarges with central cropping, preserving proportions.
3. **Fit with edge color** — shows the whole image and fills the free area
   with the color of the nearest image edge.
4. **Icon with edge color** — replaces the banner with the app icon,
   shows the whole icon and fills the free area with its edge colors.

The mode applies when the original image is cropped by the tile shape or leaves
empty margins. An image that already fits stays unchanged, including in the fourth
mode. Circles and rounded corners are taken into account. Apps without banners
have the first three modes, applied to their icons; **Icon with edge color** is
not offered. A replacement icon in the fourth mode follows the setting for apps
with a banner. Icons retain their separate size setting. Each choice supports
a common value and category overrides. The default is **Fill with cropping** for
apps with a banner and **Fit whole image** for apps without a banner.
After an update the default applies when no mode was previously saved;
explicitly selected modes are preserved. If a replacement icon is unavailable, the banner stays with its edge
colors; if no usable color is found, the normal tile background is used.
Margins within the image file itself are not removed.

With labels below tiles, zoom grows upward and sideways while preserving the
gap above the text. This applies to app tiles and content feed cards.
Side margins accommodate enlarged edge cards in rows and grids.
While scrolling vertically or horizontally, the focus pulse pauses at its
current brightness. The outline or glow remains visible; once scrolling stops,
the pulse resumes if enabled.

Resetting the ordinary wallpaper keeps the day and night images. Resetting the
scheduled wallpaper keeps the ordinary wallpaper.

**Launcher settings** offers Standard, Glass, Soft,
Outline, and Calm. Each row shows its own style. Use the arrow keys to compare
the options and press OK to apply the focused style. Calm removes persistent outlines from ordinary rows and marks
the focused row with an accent-coloured outline and tint. Selection marks,
active switches and sliders also use the chosen accent; the existing styles keep
their surfaces and accent-coloured focus. They change panel materials, buttons, focus, switches and sliders
while preserving placement, dimensions and remote control. Custom colours and
transparency remain. Clean installations start with Standard style and Medeo Sans; updates preserve existing appearance. Choose fonts separately
for the interface, top panel and clock: Medeo Sans, Medeo Mono, Medeo Serif, Google Sans, Onest, Manrope, Outfit or
the system font; the panel and clock also retain their earlier families.
Only fonts supporting the current interface language are listed. For example,
Outfit is unavailable for Russian. New styles default to Outfit for compatible
languages and Manrope for Cyrillic. Switching languages temporarily substitutes
Manrope or the system font if the saved font is incompatible; switching back
restores the previous choice. All fonts are bundled and work offline.
Choose the font family and style directly in their settings rows:
**Font ‹ font name ›**, **Font style ‹ value ›**. Use ◀ / ▶ on the remote
or tap the arrows; changes apply immediately. Switching is disabled when only
one font supports the current language.

Other value selection dialogs open with the selected row visible, even at the
end of a long list. The scrollbar stays separate from the selection buttons.

In **Launcher settings → Settings style**, **Show tooltips in all panels** enables
button and icon hints when focused with the remote or hovered with a mouse.
This single setting applies to all panels and is off by default. Changes apply
immediately; on-screen control instructions remain visible.

Background sources:

- A gradient with your chosen colors. The palette opens on the saved swatch. A check marks the applied gradient and the outline follows the remote focus.
- A local image or video, plus a separate Day/Night image source.
- Photos and videos from a selected folder: subfolders, sorting by name, modification date or random order, photo interval and next-file controls. Use the shared folder picker or enter a path manually. For manual input, enter an absolute path such as `/storage/emulated/0/Pictures`, or `/storage/VOLUME_NAME/Wallpapers` for a USB drive. Wallpaper files are not modified.

  The slideshow pauses while you watch a film or TV. If the change interval has
  elapsed, the next image loads when you return to the home screen. Otherwise,
  the countdown continues for the remaining time.
  When the slide changes, the previous wallpaper stays visible until the next
  image is ready to display.

- Bing, Wallhaven, NASA APOD, Aerial Views videos, or an image URL with available update options. On failure, settings show the source, loading stage and cause, including the HTTP status when available; the diagnostic report also includes these details. Previously downloaded wallpapers are preserved.
- Selected app colors: a soft background derived from the focused tile's banner or icon.
- Adaptive landscape: an illustrated valley or realistic nature with four seasons. Spring has fresh light greenery and a flowering meadow, plus blossoming trees in the illustrated valley; summer has deep greenery and warm golden grasses.

For online wallpapers, day and night images, slideshows, and photos in a folder,
the previous picture fades out as the next one fades in. In memory saver mode or
when system animations are disabled, the picture switches as soon as it loads.

Under **Home screen → Background → Wallpaper display**, turn on **Animate weather** to show rain, snow or sleet over photos and gradients. Thunderstorms include lightning, and shooting stars appear on clear nights. The intensity follows the current weather. This switch is off by default and works independently of the weather widget. Precipitation pauses during videos, in memory saver mode and when system animations are disabled.

In the realistic landscape, clouds drift over the mountains with the wind. Gaps reveal the sky in light cloud cover, while downpours and thunderstorms bring denser, darker clouds. Six-armed snowflakes of different sizes fall at different speeds. Sleet mixes the flakes with raindrops.

For videos, open **Home screen → Background**, select **Online wallpaper**, then open **Source settings → Source → Aerial Views**. Under **Collection**, choose Apple Aerial, Amazon, Robin Fourcade or **Shuffle all collections**. Each clip downloads in full (up to 256 MiB), loops silently and pauses when you leave Home. Choose a rotation interval of 1, 6, 12 or 24 hours. After a temporary network failure, the launcher reconnects and retries the request once. If the new clip cannot be downloaded or played, your previous online wallpaper is kept.

In online wallpaper settings, **Freeze wallpaper** keeps the current image or clip
and stops automatic rotation even after a restart. **Unfreeze wallpaper**
starts a new update interval. **Refresh wallpaper** in Quick Actions can
replace the wallpaper manually and keeps rotation frozen.
**Download wallpaper** saves the current file to **Downloads**, even offline.
Android 9 may ask for storage permission before saving.

For a local file, choose **Local image or video → Source settings → Choose file**.
The collapsed help lists formats and limits: JPEG, PNG, WebP, GIF, BMP — up to
8 MiB, 48 megapixels and 16,384 pixels per side; MP4/M4V, WebM, MKV — up to
256 MiB and 3840×2160.
Video loops silently, pauses outside Home and does not prevent system sleep.
The video file is excluded from backups; choose it again after moving devices.
Cancellation or an error preserves the previous background. Messages distinguish
unsupported formats, size/resolution limits, codec errors and inaccessible files;
a successful selection is confirmed separately.

CuteLauncher is a launcher for Android TV and Google TV. Video wallpaper
playback, whether you select a single file or a folder, depends on the device's
firmware, available decoders, and how video frames are displayed. A clip can
meet the format and size limits and play in a separate player yet fail as a
wallpaper. Playback of every clip as a video wallpaper is not guaranteed.
For better compatibility, MP4 with H.264 is preferred.

While a video starts or if playback fails, the launcher shows a still frame
from the clip when one is available.

Go to **Home screen → Background → Wallpaper display → Video player** to
choose **ExoPlayer** (the default), **MediaPlayer**, or **MediaCodec**. The last
two use Android `TextureView` for video output so you can test playback on your
TV. The choice is saved on this device. The launcher reopens Home if the
change requires a different rendering mode.

If video initialization or playback fails, the launcher automatically tries a compatible output mode when available on the TV. It retries once; if that also fails, an error message appears. This does not add support for a missing codec.

For a folder containing photos and videos, choose **Photos or videos from a folder → Source settings**. Photos advance after the selected interval. By default, videos advance at the end of playback. Turn on **Video rotation** to loop each video until the shared **Change interval** expires. The queue repeats silently. File changes and video playback pause outside Home. Subfolders, sorting by name or modification date, random order, and Next file are available. Unsupported or damaged files are skipped. Photos are limited to 8 MiB and 48 megapixels; MP4/M4V, WebM and MKV to 256 MiB and 3840×2160. Previously active slideshow and video-folder sources automatically become mixed queues while keeping the folder, sorting and photo settings. Select the folder again after moving settings to another device.

The **Day/Night image** source accepts images only: the day image is used from
06:00 to 18:00, and the night image at other times.
The file name appears below each selection; an empty slot and an unavailable file
are distinct. Images selected before this update or restored from a backup may
display the launcher’s internal file name.

Resetting the **Background** page restores the adaptive landscape. You can reset
the single file and the day and night images independently under **Source settings**.

After selecting this source, open **Home screen → Background → Source settings**.
Time of day, seasons, clouds, rain/snow, fog and weather animation have independent
switches. Disabling time of day keeps daylight; disabling seasons keeps summer.
The **Sun and moon** switch shows or hides both bodies together in the illustrated
and realistic landscapes, including the preview. The sun moves across the sky
and disappears completely behind the horizon; the moon appears at night.
Stars are scattered irregularly across the sky, with occasional tailed meteors that move and fade away.
The separate **Star rotation** switch enables slow rotation of the night sky,
and is off by default. The preview always shows rotation according to its simulated time.
Choose **Schedule type** below **Time of day**. By default, **Auto** calculates
sunrise and sunset on the device using saved weather or Night mode coordinates.
When sun times are unavailable, the settings show that the landscape is using
your custom times, initially 08:00 and 20:00. **Night mode** follows that
feature’s saved schedule. **Custom schedule** always uses the hours you set.
The first visible solar pixels emerge above the mountains at sunrise, and the last disappear at sunset. Ambient lighting transitions from 40 minutes before sunrise to 40 minutes after it. Evenings pass through sunset and a separate violet twilight before night, 80 minutes after sunset. Transitions shorten on days with little daylight.
The **Demonstrate changes** button in landscape settings starts at the current time and previews a full day at variable speed: a steady hour passes in about a third of a second, while an hour within the glow takes four seconds. Fast time resumes as soon as the glow ends. Dawn and sunset slow down so the color changes remain visible. The glow spreads across the sky in soft waves from the sunrise or sunset point, strongest near the sun and much weaker on mountains and forest. It starts 10 minutes before sunrise or an hour before sunset and fades out an hour after sunrise or 10 minutes after sunset; the sun already emerges from behind the mountains red-orange and becomes lighter after sunrise. In the evening, it starts turning red 40 minutes before the local sunset and stays red as it disappears behind the mountains. In the preview, rain falls down and slightly left along its streaks. After the daily cycle, each season starts with two seconds of clear scenery. Each weather scene then plays for three seconds. Summer brings a downpour, a thunderstorm with lightning, and a rainbow. In autumn, cloudy skies turn overcast, followed by wind, drizzle, and rain. Winter progresses from mixed rain and snow to light snowfall, steady snowfall, and a blizzard. In spring, fog gives way to scattered clouds. The caption shows the season, weather, and time. The preview ends automatically after spring. You can also stop it by pressing **Stop**, leaving the screen, or moving the app to the background. The preview enables weather movement and star rotation even when the normal switches are off, without changing saved settings; sun and moon visibility follows their switch. During the preview, settings are completely hidden. At the top center of the screen, a progress bar without numbers shows the full run, followed by the current effect and simulated time, and a **Stop** button to the right of the caption. Stop or Back cancels the preview and restores the same settings page; Home cancels it and returns to the home screen.

Sky colors and landscape lighting change gradually throughout sunrise and sunset. Seasons follow the month and hemisphere: automatic
selection uses weather coordinates, then Night mode coordinates, then Northern.
You can explicitly choose Northern or Southern Hemisphere.

Weather effects use current data from your selected weather source without extra
requests; missing or stale data shows clear skies. Motion is off by default,
stops outside Home, and is disabled in memory-saving mode or with system reduced
motion. Clouds of different sizes and shapes drift slowly in one direction,
randomly chosen as left or right when the scene is created. Their speeds vary
slightly; clouds move off-screen and enter from the opposite side.
Realistic scenes are bundled; time changes their lighting and weather
is drawn over them.

Scattered clouds leave patches of open sky. Overcast skies dim the light above
the mountains. Drizzle appears as sparse, short streaks, downpours as dense,
long streaks, and sleet mixes raindrops with snowflakes. When the source reports
wind speed, it changes cloud speed and the angle of precipitation. Strong winds
carry snow sideways. Thunderstorms darken the sky, with occasional lightning
above the mountains when weather motion is enabled. If the sky clears after rain
while the sun is low, a rainbow appears opposite the sun and fades over ten
minutes. Enable **Time of day** and **Rain and snow** to see it.

Wallpaper placement, brightness, saturation, and dimming depend on the source
and memory-saving mode.
With **Animate weather** enabled for the adaptive landscape, wallpaper brightness
is limited to 100%. If you previously chose a higher value, turning the animation
off or switching wallpapers restores it unless you changed the brightness yourself.

In online wallpaper settings, select **Wallhaven** and a theme: **Mixed**, **Nature**,
**Space**, **Cities**, or **Minimalism**. No account or API key is needed.
Random SFW images are downloaded in 16:9 at Full HD or higher.
Choose an interval of 1, 6, 12, or 24 hours; **Refresh wallpaper** immediately
selects another image. Automatic updates run while the launcher is open and resume
when you return. The last wallpaper is available offline and remains on download
failure. Service availability depends on your network and provider.

**NASA APOD — astronomy picture of the day** downloads images directly from NASA
without an API key or a separate app. New publications are checked hourly while
the launcher is open; an unchanged image is not downloaded again. On video days,
the latest suitable image among seven publications is used. **Refresh wallpaper**
retries the download immediately. On failure, the last successful wallpaper remains.
Sizes and aspect ratios vary; 16:9 and 4K are not guaranteed. Collapsed help shows
the date, title, author credits and publication link. Images belong to their
respective rights holders.

Reddit is currently disabled and cannot be selected.

## Continue Watching

Path: **Home screen → Sections and order → Continue Watching**.

This category shows programs apps have submitted to Android Watch Next. A card
resumes playback through the action supplied by its app. Like App feeds, it uses
one row of cards with cover art and captions below. If the app supplied only a
description, the card uses it as the title. Entries that have neither a title
nor a description are hidden. The app icon and name appear at the top of the
cover. When the app reports playback progress, a bar appears along the bottom
of the cover. The **Continue Watching** editor shows its name in the header, followed by **Show
category**, **Apps with Continue Watching**, **Limits per app**, **Section
settings**, and **Category appearance**. Watch Next access is available in
the same menu. In **Section settings**, set the total card limit, choose whether to show progress
and episode details, or restore hidden cards. Hold OK to view program details
or hide a card. Open **Limits and caches** for this section’s **Poster cache in
RAM** and **Poster cache on disk**, with the same options as
[App feeds](#app-feeds). **Show category** changes visibility immediately and
keeps the saved position. To reorder the category, open **Sections and order**.
While this category loads at launcher startup, it shows one empty card
and the heading if headings are enabled. When the category is first and startup
focus is set to cards, the placeholder receives focus. Use the arrow buttons
to move away. If the placeholder still has focus when loading finishes, focus
moves to the first available card. An empty response hides the category.

**Category appearance** offers the same controls as App feeds. Cover size and
corners, spacing, captions, heading, padding, and background inherit the shared
appearance. Set overrides for this category or reset them to the shared
values. A previously customized card size is kept until reset.
The appearance source and label settings are saved independently for this section.
The source badge and progress bar stay on the covers.

Apps appear in one alphabetical list; toggling an app keeps its row in place.
An enabled switch allows cards; a disabled switch blocks them. Each row shows
its state or card count. Saved blocks for missing apps can still be removed.
The limits list puts current card sources and apps with saved limits first,
followed by other apps.

The launcher does not read viewing history directly from every video service.
Card availability, freshness, and resuming at the right position depend on the
source app and Android's Watch Next data.

## Top panel and widgets

Text and icons are vertically centered within widgets in both the top panel and
the quick settings panel. In the combined widget, the date and weather are
centered together.

Under **Widgets and panels → Top panel → Appearance → Panel height**, you can
extend the top panel downward. Its icons and text stay centered at the same size.

Top panel objects set to display continuously appear alongside the clock and date.
While data loads, they show a neutral icon or “—” and update in place. Objects
that depend on a connection, permission, or active-only mode appear once their
condition is confirmed. Disabled objects stay hidden from the first frame.

**Network storage and USB.** Under **Widgets and panels → Top panel → Items and order**, you can turn
**Network storage** and **USB drives** off independently. An icon appears once
the launcher detects a mounted volume. The USB icon does not represent a keyboard,
remote or other USB peripheral. NAS appears only on compatible firmware with
an accessible Formuler network storage screen. Selecting NAS opens that screen;
USB opens the system storage settings. If the firmware does not provide these
settings, an unavailable message appears. The NAS icon indicates a mounted share,
not a check that the server's files can be reached. Firmware that hides volume
or disk type information may prevent the corresponding icon from appearing.
Quick settings has separate visibility switches; both icons can be moved
using their panel's object order settings.
On incompatible firmware, the network storage switch is disabled in both panels.
On compatible firmware, you can turn it on before mounting a network share.


Path: **Widgets and panels → Top panel → Items and order**. The CuteLauncher and Android settings buttons have distinct tooltips and spoken labels. The top panel remains visible when editing widget placement.

**Quick actions.** Turn on the lightning button under **Widgets and panels → Top panel → Items and order**.
It is hidden by default. Use **Quick action settings** or the gear in the menu to
choose and reorder the visible commands. In the order editor, press OK to select
a command, move it with ↑/↓, then press OK again. Hidden commands keep their place.

The lightning button appears in the **Quick settings panel** by default. You can
hide or move it under **Widgets and panels → Quick settings panel → Items and order**.
Both panels share the command settings. Refresh wallpaper is available from the home screen.

**Sleep** puts the device on standby using CuteLauncher's accessibility service
or local ADB. **Turn off device** requests a full shutdown. Shutdown and restart
require local ADB. All three power commands ask for confirmation. **Show screensaver**
starts the screensaver selected in Android if it is enabled and the firmware
supports manual launch. **Refresh wallpaper** advances the slideshow or video
folder, or fetches the online wallpaper immediately. An online source may return
the same image. Other background types do not support manual changes.

Nested settings windows, including value and color selection, open below
the top panel. Long lists scroll within the window bounds.

The **Network** group offers a separate **Network speed** widget.
It is off by default and shows **↓ receive** and **↑ send** in B/s, KiB/s,
MiB/s or GiB/s. In **Network speed settings**, choose an update interval
from **1 to 10 seconds** in one-second steps; the default is 3 seconds.
Selecting the widget opens a readings menu with a gear for these settings.

This is average current traffic across the device’s network interfaces,
not an internet bandwidth test. Usage statistics access and ADB are not required.
Readings show “—” until the first rate is calculated or when counters are
unavailable. When sampling resumes, the last reading stays visible while the
widget collects a new pair of samples. Zero traffic appears as 0 B/s.
Sampling pauses when the widget is hidden, another app is opened or the screen is off.
Visibility on the quick settings panel is separate; the interval is shared.
Use **Object order** to change its position.

Enable the **System** widget in **Widgets and panels → Top panel → Items and order**; it is off by default.
In **System widget settings**, you can choose which readings appear on the panel
(CPU load, RAM, and CPU temperature), keep just the icon, and set an **Update interval** from 1 to 10 seconds
(5 by default). The interval applies to CPU, RAM and the other widget readings
on both panels. Select the widget to see overall CPU load, used and
available RAM, free/total internal storage, device uptime since boot
(hours:minutes), and one-hour CPU/RAM charts. If the device reports CPU
temperature, the menu shows the hottest reading in °C. Turn on **Show CPU
temperature in panel** to display it on the panel. The switch defaults to off.
When there is no temperature reading, it appears off and is disabled until
a reading becomes available. When direct access is
unavailable, the widget can use a previously configured and verified built-in
local ADB connection for both CPU temperature and load. Missing temperatures
are hidden, while missing load readings appear as “—” or **Unavailable**.
After a pause, the last CPU load reading stays visible while the widget
collects a new pair of samples.

Readings refresh at the selected interval while the widget or its menu is visible.
Charts show minute averages and peak markers on a 0–100% scale. Other apps,
hiding the widget, turning the screen off, and read failures leave gaps;
history is not filled retrospectively. The last hour stays in memory and
resets when the launcher process restarts. RAM refers to device memory;
“used” means “total − available”. Sizes use binary MiB/GiB units.
Visibility on the quick settings panel is separate; CPU/RAM display options
are shared with the top panel.

For USB and network storage, open **Storage devices** in Widget settings. The storage page shows its status alongside separate visibility switches for the top panel and quick settings panel.

In **Sound and inputs**, open **Remote battery**. Under **Display**, select **Placement**
and enable the widget on the panels where you want it to appear. The widget is off
by default. Under **Source**, select **Device to display** to open the choices.
**Auto** looks for a readable battery level
on a remote first, then on a keyboard. You can also pin a connected device.
Press **OK** on the battery icon to see the charge and a graph of readings
from the last eight weeks. At first, the menu shows how long the current charge
has held. After the first drop, it shows the total loss over the observation
period. After at least two weeks and drops on two different days, it shows
average weekly drain and estimated time until empty. The TV stores a separate
history for each remote. A confirmed rise after charging or replacing the
batteries starts a new estimate. The menu also shows the device name, its
Bluetooth address when available, and the device picker button.
The gear opens the widget settings. An X appears if the pinned device disconnects.
When you return to the home screen, the widget shows the last reading while
the battery level updates in the background. The widget shows
“—” when a percentage is unavailable. The icon fills to match the charge.
Under **Display**, turn off **Show battery percentage** to show only the icon.
Under **Low battery**, set the **Low battery threshold**. The icon and
percentage turn red below that threshold. The default is 10%.
Choose any whole percentage from 1% to 30%. Turn off **Color widget when
battery is low** to disable the warning and keep your threshold.
On Android 12 or later, under **Source**, select
**Bluetooth access** and allow **Nearby devices**. This lets the widget
identify the paired Bluetooth device and use its standard Battery Service
when Android does not report a battery percentage.

In **Sound and inputs**, open **Volume and audio output**. Under placement, choose the panels that should show this widget.
It is enabled by default; visibility and position persist after a restart.
Under **Widget settings → Widget content**, select **Volume and output**,
**Volume only**, or **Output only**. Both parts are shown by default. The
selection takes effect immediately on both panels and persists after a restart.
In the same group, **Update interval** sets the polling interval from 1 to
10 seconds; the default is 3 seconds. The setting is available in both panels'
object lists, is shared between them, and takes effect immediately.
The block can show a speaker icon, a percentage and the current output, such as
**Speakers**, **ARC**, **HDMI** or **Bluetooth**. The widget shows “—” when it
cannot identify the output. When muted, a crossed-out speaker replaces the
percentage. No remote action is needed: the block cannot receive focus and
refreshes at the selected interval while the panel is visible.
Its visibility on the quick settings panel is configured separately.

In **Over other apps**, turn on **Show volume over apps** to display just the
percentage in a fixed-width badge when media volume changes in another app. It
disappears two seconds after the last change. The switch is off by default.
Enable the CuteLauncher service under **Over other apps → Advanced → Accessibility** to use it.
The readout depends on the device firmware reporting Android media volume changes.

Under **Over other apps → Advanced → Where to show**, choose the widget’s position in the top panel or any
of the four TV corners. Volume appears in the top-right corner by default.
When the widget is hidden, the readout uses its last visible position. It
uses the top-right corner until that position is saved. If volume and the
sleep timer overlap, the timer moves aside until the volume readout disappears.

In the same submenu, the default **Same as the top panel** under **Appearance over apps** uses the
panel’s item colors, font and shape. Select **Dark** to use the original dark badge.

The percentage represents Android media volume. The level of an external audio
system over ARC/CEC may differ or be unavailable, depending on firmware.
Fixed or unavailable volume is shown as “—”. On Android 9–12, the widget identifies
Bluetooth when the system reports it as the selected route. On Android 11–12,
it also shows ARC, and on Android 12 it can show eARC, when the system reports HDMI
as selected and the output type can be identified unambiguously. On Android 13 and
later, it can distinguish other outputs when the firmware exposes their type.
An unknown route appears as a neutral TV icon and “—”.
**Multiple** indicates several outputs.
After waking, the output updates as the connection to the audio system recovers.

Enable, hide, and rearrange the clock, date, weather, network status, traffic,
TV inputs, notifications, sleep timer, night mode, and launcher/Android settings
buttons. Time and date have display and style settings; selecting the date opens
a calendar. Network status shows the available connection type. Traffic shows
usage for a day, week, or month.
Select the traffic counter to see usage for **the day, week and month** together.
Each period has a compact card showing **Received**, **Sent** and **Total**.
Received and sent usage appear side by side, or vertically with large text.
Use the remote to scroll when needed.
The gear and **Widgets and panels → Widget settings → Traffic** open usage access and
the period for the counter on the panel. The open menu always shows all three periods. The counter reads Android history from the start
of the selected day, week or month,
including usage before the widget was enabled. Android may update history with a delay.
If data for the selected period is unavailable, the counter shows “—”. When firmware
does not expose Ethernet usage through the normal Android API, the launcher reads
system history using an already configured local ADB connection. Set up and verify
that connection under Default launcher and ADB → ADB connection. History refreshes
at most once every five minutes; Android's hourly history buckets may appear later.
If history cannot be read through either method, the counter shows “—”.
Calendar, night mode, sleep timer, inputs, notifications and network menus inherit
settings appearance and open below their buttons. Back or clicking outside closes
the menu. The calendar gear opens the shared Clock, date and weather settings.

**Widgets and panels → Widget settings → Network** shows the connection type and internet
availability. You can enable the indicator independently for the top panel and quick settings.

Selecting the network icon opens a compact menu below the button, using settings
appearance. The gear at the top right opens Android network settings; Back or
clicking outside closes the menu. It shows internet availability, connection
type, Wi-Fi name, signal, link speed, frequency and channel number (when it can
be determined), separate IPv4 and IPv6 address groups (IPv4 first), and current
device receive and send rates.
Wi-Fi link speed is the rate of the connection between the device and the access
point. Data unavailable from Android is marked explicitly;
no additional location permission is requested. The summary refreshes every three
seconds only while open and the app is active. It includes a system network
settings button.

**KVN** is a separate object in the **Network** group. You can
independently show, hide and reorder it on the top panel and the quick settings
panel. Pressing it opens a menu with KVN status, app, profile and available actions.
The menu can open the KVN app or Android KVN settings; its gear opens **KVN settings**,
shared by both panels. Options include showing only when connected (the default),
the app name, connection color and notifications about manual command results.

With **KVN app → Automatic**, the launcher adopts a manually connected KVN and
remembers the app and available profile name for reconnection. Connecting another
KVN updates this choice. Explicit selection keeps the widget bound to that client.
Identifying the owner and profile requires an already configured local TCP ADB connection (not TLS).
If identification is unavailable, connection status is shown and unverified control
is unavailable. The last client is never substituted for an unknown active KVN.

Direct connect and disconnect commands support **AmneziaWG** and **WireGuard**.
Grant control permission in the launcher's KVN settings and enable remote control
in the client. Grant the permission from the main launcher, not the overlay panel.
The profile name is detected during a manual connection when available; otherwise
enter it exactly as in the client. **Happ**, **MantaRay** and **Incy** also support connect
and disconnect. Configure and test a connection in the client first; the profile
is selected there, so no profile name is required in the launcher.
For MantaRay, confirm the command in its own window. For unattended startup
after boot, use Android always-on mode.
Incy commands may open its screen. For automatic connection, select Incy under
**Autostart → KVN on TV startup**; to start without opening the client, use
**Android always-on KVN** after configuring and approving the first connection.
**Background autostart** requires a compatible app activity; Incy's main activity
uses an incompatible launch mode, so that switch is unavailable.
Other clients can be opened. Sending a command
alone does not count as connecting: the launcher waits for the resulting state.

**Clock, date and weather on the wallpaper.** Open **Widgets and panels → Widget settings →
Clock, date and weather**. Choose **Disabled**, **Top panel** or **On wallpaper** separately
for the time, date and weather. For example, move the clock to the wallpaper and
keep the date and weather in the panel, grouped or separate. In **Wallpaper appearance → Position and size**,
set **Block position** to left, center or right. On the **Horizontal offset** slider,
press ◀ / ▶ to move the whole block within the selected zone. Changing the position
returns the block to its default point in that zone.
Set **Alignment within block** separately. It stays the same when the position
changes. **Vertical offset** starts at 0 below the top panel. Increase it to move
the entire block down; decrease it to move up. The maximum depends on the block
size: its bottom edge cannot go below the middle of the screen. Changing the
season or horizontal position does not adjust the height automatically.
Both offset sliders and the overall size slider use the same track without tick marks.
**Block size** grows the block downward while keeping its top point fixed.
The maximum depends on its contents, font and available space: growth stops at
the middle of the screen or side boundaries. All values transfer with backups and appearance sync.
Font, colors and glow are in the corresponding appearance sections.
**Reset all settings on this screen** is at the end of the scrolling list. After confirmation, it
restores the default position, alignment, both offsets, size, object order and layers.
Formats, fonts, colors and object placement are kept.
In **Wallpaper appearance → Position and size → Object order**, reorder the date, weather and clock
from top to bottom: OK starts moving, ▲ / ▼ change the order, and OK or Back
finishes. The order is retained for hidden elements too. By default, the date
and weather sit above the large clock.
Open **Clock, date and weather → Object formats → Weather text format**
and insert `{WARN}` at the desired position in the shared template.
Warnings are hidden when weather data is stale. This decorative block has no dimming
background, cannot receive focus or presses, and does not open widgets. Tile positions
and the scrolling viewport stay unchanged; tiles can overlap the clock.
In the adaptive landscape, the mountain outline can overlap the clock, date and weather in both
illustrated and realistic variants. You adjust the block height yourself. Clouds, rain, snow and
fog pass over the wallpaper clock, date and weather; tiles and the top panel
remain above the effects. Other wallpapers have no overlap effect.
**Wallpaper appearance → Position and size** offers two independent switches for the entire clock,
date and weather block: **Above landscape** removes mountain overlap, while
**Above weather effects** places the block in front of clouds, rain, snow and fog.
Both are off by default and can be enabled together or separately.
They also work when only the date or weather is shown on the wallpaper without a clock.
Moving the elements hides them from the top panel; choosing
**Top panel** again restores their previous order and grouping mode. Wallpaper
elements are also excluded from the top panel order editor. Quick settings panel
visibility and order remain independent; editing that panel does not hide wallpaper clocks.

In **Widgets and panels → Widget settings**, open **Settings** in the **Clock, date and weather**
group. The **Placement** group lets you choose where each element appears.
The **Appearance** group starts with the shared **Object formats** page, followed
by **Panel appearance** and **Wallpaper appearance**. Both appearance pages
remain available for hidden objects.
**Object formats** contains **Time format**, **Show colon**, **Animate digits**,
**Date format**, **Temperature unit**, **Weather text format** and
**Weather icon size**. When you
update, each object keeps the settings from where it was displayed. Moving an
object between the wallpaper and the panel keeps those settings.
Both appearance pages contain **Font and digits** and **Colors and effects**.
The panel has **Block layout**, and the wallpaper has **Position and size**
with layer settings.
New installations display the date with an abbreviated weekday and month, for example “Tue, 10 Nov”.
When you open the format list, every example uses the TV’s current date.
Colon and animation controls remain available when inheriting the top panel
font. Colors and icons are configured separately for each placement.
When editing the wallpaper block, the menu always temporarily chooses the side
with less overlap. This behavior cannot be disabled. All **Wallpaper appearance**
windows hide the preview. Previews are available in the shared **Weather text format**
and custom date format editors.
Focus and the current page remain,
and leaving restores the usual menu side. **Weather settings** is in the
**Weather** group on the **Clock, date and weather** page.
Date settings include a short weekday format, such as “Вс, 1 Нояб” in Russian
or “Sun, 1 Nov” in English: weekday, comma, day and abbreviated month.
The first choice is **Custom format**: enter a date pattern with validation
and underlined unsupported characters. For both panel and wallpaper appearance,
a labelled **Preview** above the input updates as you type.
The input and preview stay visible while the keyboard is open; only the
help scrolls when space is limited. Without the keyboard, the full legend is visible.
Done on the keyboard focuses OK, or Cancel if the pattern is invalid.
Use Left/Right to select a button, then confirm it with the remote.
The settings panel is hidden while editing. Saving or cancelling restores
the previous page with focus on the date setting.
Back first hides the keyboard. In the editor, Back asks you to confirm
leaving. **Cancel** in the confirmation returns to the draft, and **Close**
leaves without saving.
It explains the library symbols: `d`/`dd` for day, `M`/`MM` for month number, `MMM`/`MMMM` for
month name, `EEE`/`EEEE` for weekday and `yy`/`yyyy` for year.
For example, `EEEE, d. MMMM yyyy`. Enclose literal text in single quotes.
Cancel keeps the previous value; the existing format remains selected until you save.

**Panel appearance → Block layout** can group the visible elements.
A grouped block places the date above weather, using two rows in total.
A weather template line break becomes a space here without changing the saved
template; weather can use two lines again when the date is hidden. Grouping is unavailable when
only one or no elements remain. Quick settings has independent visibility and grouping.
Shared size (10–24), font, style, weight and glow apply to the clock, date and
weather in both panels. Digit animation has its own switch. In panel and wallpaper
appearance, **Clock color mode** lets you choose one color for the whole clock or
separate colors for hours and minutes. Your choices are saved when you switch modes.
**Colors and effects → Date color** sets the date color for the selected profile.
Weather text and icon palettes are here too.
**Colors and effects** is split into **Shared settings** for the whole block’s text glow,
**Clock** for color mode and palettes, **Date** for the date color,
and **Weather** for the icon set and text and icon colors.
**Reset all settings on this screen** is the final list item and scrolls with
the settings. After confirmation,
it restores inherited colors, a single clock color, disabled glow and outline weather
icons for the selected appearance profile. Fonts, formats, colon visibility,
animation, placement, layout, layers and the other appearance profile are kept.
Quick settings uses the top-panel
profile while keeping its own visibility, order and grouping.
Select **Default** to restore the inherited color.
The swatch then shows a chain icon for the whole clock, separate hours and minutes,
date, weather text and weather icons. This applies to panel and wallpaper appearance.
Custom colors appear without the icon.
Turning off **Show colon** preserves the gap
between hours and minutes. A grouped clock with date or weather offers left/right clock
position and spacing (0–32).
In **Panel appearance → Font and digits**, **Inherit top panel appearance** is on
by default. Custom controls are hidden; the panel supplies the size and font,
and the font style is regular.
Turn inheritance off to edit these settings. Turning it back on keeps your custom
values. **Reset settings** is the final list item and scrolls with the settings.
It restores this screen’s defaults after
confirmation and enables inheritance; colors, layout, colon, digit animation and wallpaper appearance stay as set.
When top-panel grouping is off, both layout controls remain
visible but disabled, keeping their saved values. Quick-settings grouping does
not enable them. The background and corner radius always match the other
objects in the corresponding panel, including when only one element remains.

Panel clock and date buttons always open the calendar; weather opens the forecast.
A combined block opens the calendar, forecast or both according to its visible members.
Both parts fit in one window without scrolling. Returning from settings updates the
contents according to the current composition. Saturday and Sunday dates are red,
including today.

**Font style** sits below the font selector in panel and wallpaper appearance. It
offers only **Standard** and **Italic**. It changes only the slant, preserving
family, size, weight, color, glow and background. **Font weight** is an inline
arrow control offering only distinct weights for the selected font: Manrope
200–800, Roboto Mono 100–700, Google Sans 400/500/700, Medeo Serif 400, other bundled families
100–900, and system 400/700. Ranges use steps of 100. Out-of-range values
display as the nearest supported weight. Separate clock and combined block
appearance remain independent. Toggling digit animation preserves clock geometry.

**Widgets and panels → Top panel → Appearance → Wrap panel navigation** is off by default. When enabled,
pressing an arrow at an outermost available button moves focus to the opposite
edge. Holding an arrow keeps moving across both sides without stopping at the
boundary. Navigation follows physical button positions, skipping hidden or
unavailable objects. This setting is shared by home and quick settings panels.

In **Object order** for either panel, the combined block occupies one row and
moves as a unit, including hidden items. Its initial position is the first
information slot in the stored order. Disabling grouping restores individual
positions until you edit the order. After moving the group, its members occupy
adjacent slots at the new position. Hidden items stay hidden. Enabled weather
without data shows a cloud icon that opens its menu; panel height stays unchanged.
Widget settings, grouping, block appearance and the press action are shared by both panels
and edited in the main top panel settings. The quick settings panel’s **Items and order** page lets you independently show, hide and reorder its items.

Widgets open their own menus and settings. Availability depends on Android data:
traffic needs usage access, and inputs need support for the relevant TV API.

## Weather

Path: **Widgets and panels → Widget settings → Clock, date and weather → Weather settings**.

When you return to Home, including after wake or restart, it immediately shows the
last weather the launcher received if it is less than 12 hours old. The weather
widget and adaptive landscape keep showing those conditions during a refresh.
Once the data is 12 hours old or a refresh fails, the widget hides weather and the
landscape shows clear skies until the next successful update.

**Auto** is the default source. Choose a city or get the coordinates.
The launcher requests the forecast from MET Norway, falling back to Open-Meteo
and then Gismeteo. This mode needs no API key or server address. The forecast
shows which provider supplied the displayed data.

Manual sources include Breezy Weather, Open-Meteo, MET Norway, OpenWeather,
Yandex, Gismeteo, wttr.in, and Custom server (Open-Meteo). Choose a city
or coordinates, detect location with the required permission, refresh data, and
configure the forecast. Units are in the shared **Object formats** page.
Warnings are inserted as a token in the weather editor.

[wttr.in](https://wttr.in/) provides current conditions and a three-day forecast
including today, with no API key. The launcher sends the coordinates to wttr.in
and uses the TV's time zone to display forecast days.

Under **Location → Enter manually**, choose **City** or **Coordinates**
as the input method. Enter latitude and longitude separated by a comma,
using decimal points, for example 55.75, 37.62. The city, manually entered
coordinates, and automatically detected coordinates are saved separately.

City search checks the bundled offline catalog first. If there are no matches,
the app sends the name to GeoNames. Use the region and country to tell cities
with the same name apart. Results in Crimea, Sevastopol, and the Donetsk,
Luhansk, Zaporizhzhia, and Kherson regions show the city and region only.

Gismeteo retrieves current weather and up to seven days of forecasts from
its experimental XML feed without a key.

For a custom server, enter a base HTTPS address such as
`https://weather.example.test/home`. The launcher adds `/v1/forecast`.
Enter the address manually or select **Import address from file** below the
**Server HTTPS address** button. Choose a UTF-8 TXT file up to 4 KB containing
a single base HTTPS address. A valid address is saved as soon as you select the file.
The built-in browser opens in the same panel; cancellation or an error keeps
the previous address.
The server determines the location: city entry, coordinates, and location
detection are hidden for this source. The launcher sends no `latitude` or
`longitude`; the forecast uses the coordinates and time zone returned by the server.
Selecting public Open-Meteo directly still requires a location.
If the server requires authentication, enter a Bearer token and select **Check connection**.
Below manual entry for the Bearer token, OpenWeather key, and Yandex API key,
select **Import token from file**. Choose a UTF-8 TXT file up to 4 KB containing
a single token or key. The built-in browser opens in the same panel.
A valid value is saved after selecting the file; cancellation or an error keeps
the previous secret. Manual entry still opens a masked field and saves with **OK**.
Saving or importing a token/key does not check the connection. After changing it,
select **Check connection** for a custom server or **Refresh weather** for another
source. File reading, UTF-8 encoding, size, format, and value-saving errors are
reported separately from weather server access errors.
The token is tied to the address you entered. Transfer it through protected
synchronization with a data encryption password or enter it on another TV manually.
During a temporary outage, the open forecast shows
the last available data from that server and when it was updated.

Press OK or click the weather to open **Weather forecast**. **Widget settings** offer
**3, 5, or 7 days**, including today (5 by default), and a choice of
**Compact cards** with the date, icon and minimum/maximum temperatures or a
**Detailed list** with conditions. Both views show precipitation probability
when the source provides it. Current wind appears above the forecast, with an
arrow showing where it is blowing. Units follow
the panel's °C/°F setting. If the source returns fewer days, their number is
shown; unavailable values use “—” and stale data is marked. The menu shows
the location, source and update time. If the source provides a feels-like
temperature, the menu displays it in the selected °C/°F unit.
Cached forecasts retain their dates;
sources without time zone information are identified as using TV time.

In the selected profile, open **Colors and effects → Weather icon set**, preview seven sets:
Standard, Outline, Filled, Two-tone, Pixel, Geometric, and Circled.
Geometric uses angular silhouettes; Circled places weather symbols inside a round frame.
Under **Object formats → Weather → Weather icon size**, choose ×1.0 to ×2.0
in increments of 0.1. At ×1.0, the main part of an icon matches the height of a
capital letter. The cloud stays the same size in cloudy and rainy weather, with
raindrops below the text baseline. The multiplier applies to all icons in the weather
format, including the wind arrow, on the top panel, in quick settings and on the
wallpaper.
Outline icons are used by default. Your previously selected set is kept.
The wallpaper set is independent; the forecast
and quick settings use the top-panel set. The selected set is visible and focused
as soon as the dialog opens; remote arrows scroll the list. **Weather text color** and
**Weather icon color** can be set separately. Select **Match weather text** in
the icon palette to inherit the weather text color.

In **Object formats → Weather text format**, edit the shared template in one
field. The preview uses the line limit of the weather’s current placement.
The **City only** switch is next to the editor in the **Weather** group.
It shortens the location in the `{CITY}` field and the forecast menu. By default,
the full label from the weather source appears, including the district or region when available.
Type your own text with the keyboard
or use the compact buttons below to insert tokens at the cursor. Buttons show
short names without braces in a single row; they insert tokens with curly braces.
A separate legend below the buttons keeps all token descriptions visible in two
columns of six items, each token and its description on its own line.
The expandable help at the bottom contains the detailed editing rules.
The preview appears larger in a taller frame with small padding around its
contents. The **Preview:** label is to its left, vertically centered.
OK or pressing the field opens the keyboard;
after dismissing it, arrow keys move focus between controls.
In Gboard, use the globe key to switch languages when multiple layouts are enabled.
The title, input field and preview stay above the keyboard when it opens;
the preview becomes shorter.
On insertion buttons, ◄ / ► select a function in the row, ▲ returns to the
field, and ▼ goes straight to the reference in one press. Returning upward from
the reference or downward from the field restores the last selected button.
The cursor position and selection are preserved when moving to buttons, returning
to the field and reopening the keyboard. A static insertion marker remains visible
while the field is unfocused and follows the cursor after inserting a token.
Save applies the template. Cancel in the editor closes it without saving.
Back first dismisses the keyboard if it is open. Back in the editor asks for
confirmation. Close exits without saving, and Cancel returns to the template.
**Reset format**, next to Cancel, restores the default template with an icon,
temperature and warning. Select **Save** to apply it; the temperature unit is kept.
Choose °C/°F separately in **Object formats → Temperature unit**.

Tokens are case-insensitive: `{TEMP}` is temperature, `{FEELS}` is feels-like temperature,
`{MAX}` and `{MIN}` are today’s high and low, `{WARN}` is a warning,
`{CITY}` is the city, `{COND}` is the weather description with an icon, `{DESC}` is
the description without an icon, `{ICON}` is just the icon, `{WIND}` is wind speed,
`{WDIR}` is the direction arrow, `{HUM}` is humidity, and `{POP}` is today's
precipitation probability. `{BR}` inserts the single allowed line break; in a combined
panel with the date, it appears as a space while staying saved in the template.
A regular keyboard line break also works. Russian token aliases are supported too. For example:

```text
My weather: {TEMP} / {MAX} / {MIN} ({WARN}){BR}{CITY} {COND}
```

You can type letters, numbers, spaces and any printable symbols, including
`() [] / : ; + − ° % ·`. Use `{{` and `}}` for literal curly braces.
Parentheses around a single value, such as `({WARN})`, disappear with that value
when its data is unavailable and dashes are disabled.
**Object format** provides **Dashes for missing data** and **Top panel weather line
alignment** (left, center, right) outside the editor. Dashes retain the labels and
parentheses of missing values; the absence of a precipitation warning is not replaced
with a dash. Background weather lines inherit the background information block's
alignment. These options survive template edits and temperature unit changes.
The editor highlights unavailable fields and lists the reason below:
**Not supported by this source** or **No data in the current response**.
You can still insert these fields. Missing data is not diagnosed before a response
arrives, and switching sources does not remove tokens from the template.
Every update requests all source measurements supported by the app, regardless of
the template. Newly added fields immediately use the downloaded data.
City, location and update interval are shared by sources. Switching sources retains
API keys, the custom server token and its address.
An unknown token or extra line break is highlighted in red, with the reason below
the field. Saving becomes available after fixing the error.
Templates allow up to 2048 characters and 64 elements,
and must include at least one weather token.

All selected forecast days fit in one window without scrolling. The detailed list
uses compact rows and two columns when space permits. The combined window gives
the calendar and weather matching surfaces; when space is limited, the content
scales down as a whole, keeping every day visible. Back closes the menu and returns
focus to the widget. The gear opens shared block settings. Settings remain accessible
without weather data, and the calendar keeps working in the combined view.
New combined blocks show weather and calendar together; an explicitly saved
calendar enable/disable choice is respected until a new block action is selected.

Breezy Weather requires a compatible installed app with a configured provider.
MET Norway needs no key. Forecast days use the TV time zone, and min/max cover
the available periods. MET Norway provides precipitation probability for the
Nordic region. Data is adapted from [MET Norway](https://api.met.no/) under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). OpenWeather and Yandex
require their respective personal keys. Cached data helps during temporary
outages, but does not make an old forecast current.
OpenWeather's minimum and maximum for today cover the current observation and
available three-hour forecasts, not a full day's history. Late in the day, when no
forecast periods remain for today, both bounds may equal the current temperature.

## Notifications and playback

In the notification blocking list, an enabled switch means the app's notifications
are blocked. Each app appears once; changing a switch keeps the list order.

Path: **Widgets and panels → Widget settings → Notifications**.

After granting notification access, view the notification list, inspect and
dismiss supported notifications, and enable a counter and popups. Customize
appearance, block selected apps, and control which notification types appear.

Details open beside the list without overlapping panels. The open button runs
the notification's own action; if no action exists, it launches the app when
launching is supported. System messages without an action or a launchable app
have no open button. An unavailable action displays a message.
The dimming cutout follows the widget button's current size, including its counter.

In **Launcher settings → Notification style → Notification position**, choose any of
the four screen corners. Launcher messages and app notifications share one stack
and slide in from the nearest side of the screen, sliding back off-screen when
they close. The stack grows downwards in
the top corners and upwards in the bottom corners. When a settings panel or
widget menu occupies the selected side, the stack temporarily moves to the other
side and returns after the panel closes. Over other apps, notifications always
use the selected corner.

The separate Now Playing switch shows the active player's title, artist, and
supported play/pause/next controls. It uses the same notification access. The
card appears only when a media session is available; the player determines its actions.

## TV inputs

Path: **Widgets and panels → Widget settings → Inputs**.

Use **Display** to set placement for the whole widget and **HDMI-CEC** to choose how device names and states are detected. Open a port in **Input Sources** to edit its name and icon.
To switch inputs from the home screen, enable the **Inputs** widget on the top
panel. You can also assign an available HDMI input or live TV to a remote
button in the **TV** category of the action picker.

The launcher lists available system inputs and switches to the selected input.
The menu opens immediately with the last known list and refreshes it in the background.
Each input button has a connection indicator: a green dot means connected,
a yellow pause icon means connected in standby, an empty circle means disconnected,
and a question mark means the TV does not report its state. Indicators update when
connections change. They show source connectivity, not the input selected for viewing.
HDMI ports follow their physical numbering, with custom Android labels and
CEC-device information taken into account. Enable CEC names or assign your own
name and icon. Port numbers determine order.
On Philips TVs, metadata suffixes such as `&GAME_CONSOLE` are removed from
Android's custom HDMI names. A `null` name falls back to the system input name.
Names you enter in CuteLauncher are kept exactly as entered.

Input availability, labels, and switching depend on firmware. A TV box's HDMI
connection is not equivalent to the television's own input list.
When system inputs are unavailable, their settings are also unavailable.
Saved names, icons, and the CEC option are preserved.

If firmware confuses port states, enable Use only CEC for HDMI state in input
settings. The indicator then uses CEC-device data; without it, the state is
unknown. This option is off by default. All inputs, names, and icons remain.
Turning it off restores the states reported by firmware.

If standard input opening fails, the launcher tries fallback routes.
Special YaOS and XGIMI handlers are supported; MiTV-NSOP0 opens Xiaomi's
source picker. If firmware blocks every route, the launcher reports failure.
An accepted launch does not guarantee a signal.

## Night mode and brightness

Under **Launcher features → Automation and comfort**, open **Night mode** or **Scheduled brightness**. The night-mode widget also provides quick filter controls.

In the night mode settings, **Accent color for the moon** applies the theme's
accent color to the moon icon while night mode is active. It is on by default.

The night filter controls dimming, warmth, and color strength. Enable it manually,
at scheduled times, or from sunset to sunrise for a chosen location, with offsets
and smooth transitions. In manual location mode, choose a city or enter
coordinates [as you would for weather](#weather).
Sunrise and sunset times refresh in the background through [Sunrise-Sunset.org](https://sunrise-sunset.org/),
with GeoNames as a fallback. The TV uses saved events immediately and calculates
missing times from the coordinates and date. The solar schedule works offline
as soon as you set a location.
Skip the current night, enable until morning, or resume
the schedule. The temporary mode ends automatically at the next applicable
schedule boundary: manual activation ends when the night starts, and skipping
the current night ends when it finishes. The “Resume schedule” button then
disappears. Turning the night filter off with the main switch prevents the
schedule from enabling it.

With overlay access, the filter can cover other apps; otherwise only the local
launcher filter is available. Exceptions cover apps, HDMI inputs, and supported
picture modes. Detecting the active app requires usage access. Picture-mode
detection depends on the manufacturer.

A separate brightness scheduler controls supported system backlights. For time
intervals or night boundaries, you can set levels from 0 to 100% in 10% steps
and adjust the transition duration. Disabling it restores the saved level.
Backlight control and the color filter are different features; backlight writes
depend on firmware and system-settings permission.

Automatic sound-profile and picture-mode changes on the night schedule are
planned and are not currently available features.

## Clock and screensaver

Path: **Launcher features → Screensaver**, when Android
provides a working system selector.

There is a home-screen clock mode and a dedicated clock screensaver. Show clock
and Show screensaver can be assigned to Back in **Home screen → Home screen behavior**.
Clock appearance is configurable. Select the screensaver through Android;
Android controls that menu's availability and automatic startup conditions.
Top-panel clock settings are separate.

## Sleep timer

Path: the top panel's **Sleep timer** widget.
Settings are available through the widget gear and
**Widgets and panels → Widget settings → Sleep timer settings**.
The menu opens immediately with the timer's last known state and refreshes it
in the background.

In the timer settings, choose time remaining, shutdown time or both, whether to show
seconds, and whether to close the widget after selecting a timer. By default,
it shows time remaining with seconds and closes after a successful selection.

Turn on **Show timer over apps** to see the active timer in other apps. When
you return to CuteLauncher, the countdown continues and appears in the top
panel widget if it is enabled. The overlay uses the timer's display and
seconds settings.
Under **Where to show**, choose the widget’s position in the top panel or any
TV corner. A hidden widget uses its last visible position. The timer uses the
top-left corner by default and until the widget’s position is saved.
The switch is off by default. Enable the CuteLauncher accessibility service
under **Accessibility** to use it.

Under **Appearance over apps**, the timer offers **Same as the top panel** (the
default) and **Dark**. Its appearance is saved separately from the volume readout.
The top panel style expands the badge to fit the timer label and icon
on one line.

**Timer intervals** contains **Visible** and **Hidden** intervals. Press Left/Right or
hold OK to start moving; Up/Down changes the order and moves a timer across the
boundary between the lists. OK finishes moving. Select an interval to edit its
hours, minutes and seconds. Add custom intervals or delete any, including defaults.
**Reset timers** restores the default set and order. Editing the list and resetting
it do not change a countdown already running.

Set, replace, or cancel a standby deadline. The timer cancels when the TV enters
standby before the countdown ends. The menu shows remaining time and
the result. Android stores the deadline; exact firing needs exact-alarm access,
and standby requires a supported system action or configured ADB. On compatible
TCL TVs with local ADB configured, the timer can also enter standby from Audio
Only mode. Behavior depends on the TV. The app does not disconnect electrical power.

## Launcher and device controls

When choosing an autostart app or HDMI input, the list focuses the saved target. If that target is no longer available, it focuses the first available entry.
After three crashes within five minutes, CuteLauncher opens a recovery screen without loading the main interface. On Android 9–10, this counts failures reported by Flutter itself; system crash history is available from Android 11. Settings are preserved. Use the remote to retry, open another TV app or Android settings, and choose a home screen. If local ADB was configured, the restore button returns the previous HOME after confirmation. Without ADB, enable a disabled stock launcher in Android app settings first.

App permissions, power management, and autostart are under **Launcher features**.
ADB connection, home app selection, and Home interception are under
**Default launcher and ADB**.

- **Maintenance → App permissions**: select a user-installed app and its accessibility service.
  System apps, including updated system apps, are excluded from the list,
  permission granting and automatic recovery. Previously saved recovery for
  them is removed without revoking their permissions.
  “Grant permissions and enable” checks accessibility access, autostart and
  background activity through local ADB, grants permissions supported by the
  firmware and enables the selected service after confirmation.
  “Restore when disabled” is on by default but starts only after granting access
  in this section. Recovery restores permissions and service activation, including
  after disabling them in Android settings. To keep it disabled, turn recovery off
  or choose “Disable service and recovery”. The latter keeps the granted autostart
  and background permissions. “Reconnect service” disables and re-enables only the
  selected service; it does not guarantee fixing app bugs. Autostart here does not
  open the app screen when the TV starts. Configured local ADB and the primary
  Android user are required. Android may delay checks; force-stopping CuteLauncher
  pauses recovery until the next launch. Grant access again after reinstalling
  the app or changing its signing identity. Permission statuses reflect the latest
  check; unsupported operations are marked separately. Errors may leave partial
  changes: check the connection and refresh the status.
- **Power management** offers **Sleep**, **Turn off device**, and **Restart
  device**. Each command requires confirmation. Sleep requires CuteLauncher's
  accessibility service or local ADB. Full shutdown and restart require local
  ADB. On a TV box, the command controls the box itself. The TV's response
  depends on HDMI-CEC and firmware.
- Open **Default launcher and ADB → ADB connection** to set the port, check
  the local TCP/RSA connection, and authorize CuteLauncher on the TV.
  If developer options are hidden, go to **System → About** or
  **Device Preferences → About**, then press OK seven times on **Android TV OS
  build** or **Build number**. In **Developer options**, turn on **USB debugging**
  and, if your firmware has a separate **Network debugging** or **ADB over TCP**
  switch, turn it on as well. Check that the device has a TCP port available for
  ADB. CuteLauncher uses `5555` by default.
  **Persistent session for background commands** and **Persistent session for manual actions**
  can be set independently. For example, the recent apps panel and the Stop action
  in an app’s details use the manual connection. Both switches are on by default.
  After an update, each inherits your previous shared setting. Turn off either
  switch to open a fresh connection for each operation of that type. Remote buttons
  use their own fast session.
  After a full app data reset, select **Check connection** and approve the Android
  prompt if it appears. The check retries automatically if the connection drops briefly.
  The device firmware controls whether ADB requires key authentication. The first
  time CuteLauncher connects as root, it warns that leaving root ADB debugging enabled is unsafe.
- **Default launcher and ADB → Set via ADB** opens the
  **Default launcher** page, which shows the current home app. If the ADB connection is unverified,
  select **Open ADB connection settings → Check connection**. Press Back to
  return with the updated status. The assignment button
  sets CuteLauncher as default through ADB and disables the built-in launcher
  if it is enabled. The same button then restores the previous home app and
  brings back the built-in launcher. CuteLauncher checks Android's actual
  selection. Select **Default launcher and ADB → Choose launcher in Android** to open Android’s default launcher picker.
  Disabling the built-in launcher may cause some remote buttons and
  manufacturer-specific TV menus to stop working. For example, on some TCL TVs
  the picture and sound panel disappears or the channel button stops working.
  Use the ADB restore action to see whether these controls return.
  On some Google TV devices, the **Accounts & Sign In** page depends on the
  stock launcher. If it is empty after disabling the launcher, restore the
  previous launcher via ADB and choose the profile from the Google TV home
  screen. If you switch profiles often, you can leave the stock launcher
  enabled and use the Home override.
  On TCL Smart TV Pro G10 with Android 14, the system app menu has no Disable
  button after Google TV is re-enabled. Returning to CuteLauncher by disabling
  Google TV requires a working ADB connection.
  Service screens, factory screens and setup wizards are excluded from recovery
  home choices. Recovery is unavailable if no suitable launcher remains.
  Before disabling stock HOME, known remote-button and Live TV service dependencies
  are checked, including additional Android profiles. Google Cast presence alone
  does not block disabling the launcher. A dependency or unavailable
  check blocks disabling; diagnostics include the reason. No profiles are removed.
- Open **Default launcher and ADB → Home button and startup**. Select **Accessibility** to enable the CuteLauncher service. Return and turn on **Override the Home button**.
  Home can open CuteLauncher with the stock launcher still enabled if the firmware
  passes the button press to the service.
  Home override is off by default. The accessibility service requests ongoing
  key filtering when the remapper or Home override is on. Button learning and
  remote button recording request the filter for the duration of the session.
- **Accessibility** lets you open Android’s accessibility settings or enable the CuteLauncher service through an authorized ADB connection. Choose **Open Android settings** in the explanation to continue, or press Back to dismiss it. Features that need the service or local ADB link to **Accessibility** or **ADB connection** and return you to the original setting.
  If Android opens the main settings menu, find **Accessibility** there. On Formuler Z10 Pro MAX, go to **Device Preferences → Accessibility**.
- Launch an app or switch once to HDMI after TV boot or wake, with event and delay settings.
  To start after sleep, CuteLauncher needs to receive the Android wake event
  and gain focus within one minute of its delivery.
  For apps, **Wait for internet** waits up to 60 seconds after the delay, then makes
  one launch attempt. Remote input or leaving Home cancels it. It is off by default
  and does not delay HDMI switching.

**Autostart** includes a separate **KVN on TV startup** choice:
**Not selected** disables KVN startup; selecting an installed KVN client enables
it in addition to the existing app/HDMI target. Direct connection requires a
supported client, a configured profile and control permissions. Selecting an app
does not immediately connect it. A separate 0–60 second delay and an optional
wake trigger (off by default) are available.
Boot schedules one attempt after a network becomes available, with a network wait
bounded to one minute after the delay and connection confirmation bounded to 15 seconds.
Android's scheduler may defer execution. An active KVN is not replaced.
The client or firmware may restrict background connections; such an attempt is
not reported as successful.
Wake is detected only while the launcher process is alive. The latest attempt's
result appears in autostart settings. KVN client, profile and startup settings
are local to the TV and excluded from backups; object visibility is backed up.

Under **Startup method**, choose **Android always-on KVN** instead of a client
command. Select a compatible app after configuring it and approving its first
connection. The launcher's local ADB connection must be enabled.
The change is saved in Android; **restart the TV** to apply it. Android starts
the KVN after boot. Delay and wake settings are unused in this mode.
Blocking traffic without KVN is not enabled; changes are rejected if this
protection is already active. Leaving the mode restores the previous system
selection unless you changed it separately, and also requires a restart.
The widget cannot temporarily disconnect an always-on KVN: change the system
mode in autostart or Android settings first.
Once the system selection is cleared, connection control returns to the widget
immediately. The restart notice remains in autostart settings; the widget menu
hides it while autostart is disabled.

In **Autostart → Background apps**, check user apps to launch once behind Home
after TV boot. CuteLauncher must open within one minute: set it as Home or
enable launcher startup on boot. Checking an app saves the selection without
launching it immediately. Apps start one by one; remote input or leaving the
launcher cancels remaining launches. Waking from sleep does not repeat them.
Apps incompatible with this mode are marked unavailable; a previously selected
unavailable app can still be unchecked. Launching does not enable features inside
an app or guarantee continuous operation: configure permissions and background
operation in the app itself. Android and the TV firmware may stop it.
Selections can be transferred through synchronization; ordinary backups do not include them.
The subsection includes collapsed help explaining how it works.
The same choice is available in each app's context menu as **Background autostart**.
It shares its state with the list: switching it in either place immediately updates
the other. A failed save keeps the previous value. Incompatible apps cannot be
enabled, but a previously saved selection can still be disabled.

Normal app/HDMI autostart acts when Android hands control to the launcher; choosing a target does
not launch it immediately. Firmware determines whether HOME can be changed.
Consequences and confirmation appear before changes. Disabling setupwraith also
checks ownership of saved Wi-Fi networks: network-loss risk or an inconclusive
check blocks the action by default. If ownership by the setup wizard is confirmed, CuteLauncher
opens a separate dialog: check that you know the password, forget the network and
reconnect through regular Android network settings, then check ADB and retry.
If the message returns, keeping the built-in launcher enabled is safer.
“Disable anyway…” lets you proceed after a separate warning and the red
“Disable” button; “Cancel” is selected by default. Android may delete saved
networks, making Wi-Fi and wireless ADB unavailable. Re-enabling the wizard
will not automatically restore networks: reconnect and enter the password.
Confirmation applies to one operation only. An inconclusive ownership check
cannot be overridden and does not require forgetting the network.
Restoring the original state requires working ADB and saved recovery data.

## Remote remapper and quick settings panel

**Ignore button** consumes the selected press without opening an app or sending
a command. It is available for assignable remapper buttons; essential controls
remain protected. Disabling the assignment restores the button's normal action.

Path: **Launcher features → Remote button remapper**.

In “Button assignments”, “Enable remapping” is the first control. Open “Button
assignments” below it to edit your remote actions. The last row, “Accessibility”,
shows the permission status and opens the access settings.

If the gear button on a TCL TV stops opening the TV’s quick settings and the
remapper can capture it, assign it to open system settings. Create a short-press
assignment and choose **Add action → Applications → Settings**. If the system
entry is missing or fails to open, connect local ADB, choose **Add action →
Automation → ADB command**, and enter `am start -a android.settings.SETTINGS`.
If the remapper cannot capture the gear button, assign the action to another
button.

**Separate ADB session for each action** is off by default. Turn it on to open
a connection for the duration of each ADB action triggered by a button. Fast
media keys use the remapper connection. Custom shell commands assigned to buttons
use the manual connection, so another button can still send Play/Pause.

In button diagnostics, the start/stop instructions and the report path, when known,
are visible without expanding help. Help explains copying the report and limitations.
Button diagnostics records events Android sends to the service and saves the
latest text report. Assignments pause during an active test and while you add
or edit an assignment. Opening the assignment list or diagnostics screen
alone does not pause them. Assign an action to a short
press or hold in the editor. The “Action” row opens a wide picker with sections
on the left and actions on the right. Under “Applications”, press OK on the app
you want the button to launch. Use the arrows to move between rows and columns.
OK marks the action and moves focus to Save beside Cancel in the footer.
Choose Save to apply the selection to the step, or Cancel to keep the previous
action. An ADB badge beside a name means the action requires an ADB connection.
“Ignore button” can only be the sole action for a short press or hold.
To add more actions, first replace it with another action.

Choose “Launcher features → All applications” to open the app list from settings
over the current app. Press Back from the list to return to the current app.
An Android request to open all apps (`android.intent.action.ALL_APPS`) sent to
CuteLauncher opens the same menu.

Use “Add action” to append a step. A short press and a hold can each have up to
10 steps. Select a row to edit it. “Delete” beside “Cancel” removes that step.
Save the assignment to apply your changes.

For example, choose an app as step 1, select “Automation → Pause” and choose
“10 s” on the right as step 2, then choose “Remote buttons (keycode) → OK” as step 3.
The pause durations are 0.1, 0.3 and 0.5 seconds, every whole second from 1 to 15,
and 20 to 120 seconds in 10-second increments. Back returns to “Pause”.
The remote buttons
group includes Up, Down, Left, and Right. On Android 13 and newer the
accessibility service sends these actions to the active app. Earlier versions
and devices where the system action is unavailable require a local ADB connection.

For example, select the TCL screen-off action, then add a preset from “Power and timer →
Sleep timer”. You can also assign a sleep timer on its own. If you change the widget
preset from 30 to 45 minutes, the button starts a 45-minute timer. If you delete
the preset, choose another one in the assignment. A failed action stops the sequence.

In “TV”, select a specific HDMI input or open live TV. The choices
depend on the device's inputs and system TV app.

“Remote buttons (keycode)” includes the media mute toggle, channel controls
and player controls. “Channel −” switches down one channel. “Last channel”
returns to the channel you were watching before. “Play / pause” toggles
playback. “Play” starts or resumes playback. “Pause” pauses playback.
Choose “Automation → Pause” to add a delay between steps.

A local ADB connection is required for Settings, Menu, Information, Page up, Page down,
Copy, Paste, Channel +, Channel −, Last channel, Audio track, Captions and the
four color buttons Green, Red, Blue and Yellow.
“Play / pause”, “Play”, “Pause”, “Stop”, track changes, rewind, fast-forward
and record each have two options. The standard option sends the command
to the Android media session.
The “(ADB)” option sends a remote key press through local ADB. For TiviMate,
choose “Play / pause (ADB)”. The response depends on the firmware and app.

“System” opens network, Bluetooth, display or sound settings, app management,
storage, accessibility or caption appearance settings. A shortcut appears when
the firmware provides a suitable system screen. To toggle captions during
playback, choose “Remote buttons (keycode) → Captions”.

On compatible TCL TVs, “TCL TV guide” appears under “TV”. Assign it to TV/CH
if CuteLauncher can capture that button, or choose another remote button.
The action opens the full programme guide through your configured local ADB connection.

**Sleep** puts the device in standby. Existing “Turn off device” mappings are
shown as **Sleep** and still put the device in standby. The **Turn off device**
option in the action picker requests a full shutdown through local ADB and always
requires confirmation. **Restart device** also requires ADB.
Sleep and restart have variants with and without confirmation. The confirmation
variant opens a dialog over the current app. Cancel or Back closes it without
sending the command. The variant without confirmation sends the command immediately.
On a TV box, the command controls the box, and the TV’s response depends on
HDMI-CEC and firmware. There are global and per-mapping switches and reset.

Under “Launcher features”, choose “Toggle night mode”. Press the assigned button
to flip the main night mode switch, and press it again to flip it back. The
schedule and filter settings are kept. If scheduling is enabled, the filter
still follows the schedule.

“Black screen” covers the current app with a black layer. Repeat the same press
or press Back to show the picture. This action uses CuteLauncher’s enabled
accessibility service.

On compatible TCL TVs, “Turn off TCL screen” starts the TV’s Audio Only countdown.
After the countdown, the TV turns off the picture and keeps the sound playing.
If Android blocks the background service start, set up local ADB. Use the
remote to restore the picture as supported by the TCL firmware.

After updating, previous “Toggle Black Screen” assignments free up their buttons.
You can assign the built-in “Black screen” action to display the overlay.

If an assigned action fails, a short message explains why. For example,
the assigned app or HDMI input is unavailable, or a webhook times out.

An empty name field shows “Button name”. Below it, select “Assign button”,
then “Capture” in the separate dialog and press the remote button. The dialog
shows the captured button; capture another or select OK to accept. Cancel and
Back keep the previous selection. Then save the assignment in the editor.
There is no list of preset buttons.
Under “Automation → Webhook (POST)”, the parameters appear on the right. Press
OK on the URL field to edit it, or import a UTF-8 text file up to 64 KB containing
only the request URL, without commands or explanations. Line breaks are removed.
HTTPS or local HTTP is required. Import errors and cancellation preserve the
previous URL; the editor masks the address.

Under “Launcher features”, assign “Take screenshot” to a short or long press. Screenshots require a configured local ADB connection.

Open “Settings → Launcher features → Take screenshot” and press **Take screenshot**. On the same page, choose a folder in the built-in file browser or enter the absolute path to a folder in shared storage. Screenshots go to Downloads by default. The delay for either method can be 0, 1, 2, 3, 5, 10, 15 or 30 seconds. Choose 0 seconds to capture immediately. A notification shows the full PNG path after saving. The filename includes the local date and time, for example `CuteLauncher_2026-11-24_19-42-08-135.png`.

Under “Automation”, choose “ADB command”. A multiline field appears on the right.
Save applies the parameters to the draft step. Back returns to the action list.
Type a command or import a UTF-8
`.txt` or `.sh` file up to 64 KB. You can paste a line beginning with `adb shell`
or enter several shell lines without the prefix. Commands are limited to 4,096
characters and time out after 8 seconds. After saving the assignment, press its
button to run the command with standard Android shell permissions through your
configured local ADB connection. Custom commands stay on the device and are
excluded from backups and sync.
Save errors explain what to fix: assign a button, select an app, enter a valid
URL, or retry saving.
Deleting an assignment requires confirmation. Cancel and Back keep the assignment.
Home supports a hold assignment only; a short press returns to CuteLauncher.
The list of apps to open shows their icons beside their names; an Android icon
is used when an app icon is unavailable.
Assignments also work over other apps when the firmware delivers the button to the service.

The quick settings panel has its own item selection and order. It appears over the current app and closes with Back. In **Widgets and panels → Quick settings panel → Assign a button to open the panel**, choose a button and press type. The panel action is selected for you. If a mapping already exists, this shortcut opens its editor. While CuteLauncher is visible, pressing the
assigned button only shows a notice that opening the panel is disabled.
Accessibility and the relevant special access are required to operate over apps.
Not every physical button reaches the service:
Power is excluded; voice and some branded buttons may be handled by Android.
Double press is not supported.

### Holding volume buttons

“Hold volume buttons” offers “Auto: while the panel is visible”, “Timed pause”,
“Custom repeat” and “Disabled”. An enabled remapper initially uses Auto; your
explicit choice is preserved. The pause can be 3, 5, 10, 15 or 30 seconds.
Auto extends it while the system window is visible, up to one minute; an
unavailable window falls back to the timer. Assignments and Home interception
are unavailable during a pause. Custom repeat requires volume keys to reach
the service. The first hold sometimes changes the volume by one step. Release
the button and hold it again while the system volume indicator is still visible.
If Auto is unreliable, try Timed pause. If Custom repeat changes the volume in
double steps, switch modes. If the service stops detecting the system volume
window after an update, try turning the service off and back on in Android’s
accessibility settings.


## Open apps

Path: **Launcher features → Open apps**. Assign the “Open apps panel” action
in the remapper, just like the quick settings panel. This settings page also opens
the panel directly and selects its type: Automatic, CuteLauncher panel, or
Built-in panel. Automatic mode uses the available manufacturer's `com.nes.recents`
panel (for example, on KP1), otherwise CuteLauncher's own panel. The built-in
option depends on the firmware.
When returning from the panel, focus stays on the “Open panel” button.

The CuteLauncher panel checks local ADB and the accessibility service before opening.
If access is missing, a notification tells you what to set up. Both access statuses
and setup links appear on the panel's settings page. The bottom **Controls and access** group links to **ADB connection** and **Accessibility**. Both statuses refresh when you return from the corresponding page.
The panel shows icons and names for CuteLauncher and TV apps with open tasks,
including windows in the background. It filters out other launchers, apps without
a TV launch entry, and background services without tasks.
CuteLauncher appears last.
Above the list, the panel shows used and total RAM, the usage percentage, and
available memory. An estimate of each app's RAM use appears to the right of its
name, for example “≈ 286 MiB”. Measurements update when the panel opens, on
Refresh, after closing apps, and on returning from the background. If Android
keeps the task but has unloaded its process from memory, “Unloaded” appears.
You can open the app as usual; after it starts and the panel refreshes, its RAM
usage appears. Errors or unavailable measurements show “No data”. Overall usage includes the system
and background processes; it is not the sum of the rows or the amount that closing
apps will free. With large text, the memory summary scrolls with the list.
These indicators are available in CuteLauncher's own panel.
OK or clicking an app brings its task to the foreground. The close button beside
it removes its tasks, and its background services may keep running. Select
CuteLauncher to return to it. Its row has no close button. Close all force-stops
user apps in the list, including playback and background work. CuteLauncher and
system apps stay open. Back or the header close button dismisses the panel. Refresh
reloads the list. Actual window images are not used. After an operation, focus
returns to the previous available button; if it disappears or becomes disabled,
focus moves to Refresh. The panel type is stored
only on this device.

## App disabling manager

In the preinstalled apps menu, the list appears first, followed by bulk actions.
Bundled restrictions for specific models and firmware preserve known system
dependencies. They apply only when the specified device metadata matches exactly
and also protect restoration. Observations from another TV do not authorize
disabling packages on yours.

Path: **Launcher features → App disabling manager**.

After a change or restoration, Last operation result shows each package as
changed, unchanged, skipped, failed, or not attempted. Failures identify the
stage: reading, saving the recovery journal, issuing the command, or verifying
the state. Refreshing the list preserves this result until another operation
or leaving the page.

The main page contains the refresh action and four groups: All applications,
Disable lists, App state backups, and Reports. Before first use, select Refresh applications:
the groups remain unavailable until the list is read successfully. The last list
and its states persist between visits and launcher restarts. Opening all
applications automatically refreshes the list with a notification; the page opens
only after a successful refresh. Current data is also read before applying changes,
recovery, and export. A failed refresh stops the action and preserves the last
successful list.

Applications are grouped into user, preinstalled, and system applications.
User-installed apps and known ordinary preinstalled apps (such as Prime Video)
show minimal risk and a note that they are not system applications, without
individual descriptions or disabling consequences. Android and manufacturer
system components show their descriptions and risks; unknown system packages
are labeled Application not identified. Each application card shows its version,
state, and an enable or disable action. Protection of important components and
active services applies in every group.
Apps that open system settings and TV inputs are also protected. If their handlers
cannot be identified, cleanup stops before changing packages.
Low-level HDMI/AV services and packages requesting hardware-input access are also
protected, even when their input is not currently published. This does not hide
inputs or change how they are displayed.
It also prevents disabling core Android modules and known critical MediaTek/CLTV
services even when the firmware does not mark them as persistent services.

The first successful refresh automatically creates the **baseline original state**
for the current firmware. App state backups shows its creation date and a restore
button. The launcher cannot delete or overwrite the baseline. Updating from an older
version preserves the previous original state. More details at the bottom explains
the copies.

Opening App state backups or the manual states list does not refresh applications.
The current state is read when saving a copy.

Manage manual states saves the current state with a custom name or the date and
time as its name. Previous saves appear below the button. Selecting one opens
restore, delete, and file export through the file manager. Deletion and restoration
require confirmation. Copies contain enabled/disabled application modes, not APKs
or app data; recovery needs local ADB. Apps installed after the copy remain unchanged.
Missing apps and attempts to disable protected components are skipped.

When repeated-crash protection activates, the launcher automatically attempts to
restore baseline app states without starting Flutter. The recovery screen shows
the result and provides a retry button if ADB is unavailable. System settings and
other apps remain accessible. Clearing launcher data or uninstalling it removes
its internal copies; root access cannot be prevented. A separate baseline applies
after a firmware change.

In Disable lists, the verified-applications button uses saved lists of system
applications observed as disabled. It does not change user-installed or ordinary
preinstalled apps; missing and protected packages are skipped. The Preinstalled
applications group can disable or enable all such apps, or open their list with
current states and individual actions.
Entering the group does not refresh the list; it refreshes when you open the
application list or prepare to change application states.

Before confirmed list-based disabling, a separate snapshot of only the selected
applications is saved automatically. It appears in manual states with a
Before applying list label and the source name. Restoring it leaves other apps
unchanged. If saving fails, disabling does not start. The limit is 100 manual
and automatic snapshots; remove unnecessary saves in manual state management.

TXT/JSON import remains available. In the project catalog and CleanYourTV, refresh
from GitHub using the top button first: list entries stay unavailable until a
successful update. Project catalog lists matching the current device and firmware
show a green check mark on their button. Catalogs and application lists support name search. A different
model or firmware is rejected. If everything is already disabled, the manager
says so explicitly; missing applications have a separate message.
The manager does not delete applications or app data.

In Reports, the export button saves device information and disabled applications
to a file. You can submit this report to the project Git manually for inclusion.
Nothing is uploaded automatically. The bundled catalog works without GitHub;
you can also import a suitable local list.

A package appearing in a disable list does not guarantee that disabling it
is safe on your firmware. Choose lists for your model and save the original states.

## Choosing files and folders

In **Launcher settings → Files → How to choose files**, choose the preferred method for all file, folder,
and document-save actions:

- **Ask every time** — the default: when an external picker is available, choose
  between the external file browser and the built-in browser.
- **Built-in** — open the CuteLauncher browser directly.
- **External** — open a compatible system or installed picker directly.

If no compatible external handler is available, or it becomes unavailable before
launch, the built-in browser opens. Cancelling the external picker ends selection.
The preference persists between launches and is included in backups and synchronization.
If the system picker opens but does not let you select a file or folder, set
**How to choose files** to **Built-in** and try again.

**Launcher settings → Files → Built-in file browser options** provides:

- a starting folder: device storage, Downloads, or the last opened folder;
- sorting by name, modification date, or size, in ascending or descending order;
- keeping folders at the top;
- showing hidden files and folders;
- showing file sizes and dates.

By default, the last folder for that action opens, names are sorted in ascending
order, folders come first, hidden items are excluded, and sizes and dates are shown.
An already selected folder takes priority over the starting folder. The original
folder is remembered separately for the wallpaper, day and night images, and each
application's banner when selected in the built-in browser. Select an older image
again if its original folder was not saved. Cancelling keeps the selected file or
folder unchanged but remembers the last visited folder. If a folder was removed
or a drive disconnected, device storage or the selected Downloads folder opens;
unavailable Downloads falls back to device storage. Folder history stays on this device,
while browser options are included in backups and synchronization.

The built-in browser shows folders and matching files only: JSON for settings
imports, TXT/JSON for links and cleaner lists, images for banners and icons,
and images or videos for wallpapers. When details are enabled, each file shows its size and one available
date, either creation or modification. Missing details are shown as “Unavailable”.

The built-in browser shows the current path at the top. The up-arrow button
and Back move to the parent folder; Back at the storage root closes the picker.
The close button exits from any level. Returning upward restores the scroll
position and focus of the folder you left. Up from the first item moves focus to
the top buttons; Left/Right move between them. Down past the end of the list moves
focus to the confirmation button. For a folder, press “Use this folder”;
for a file, select its name. To export, choose a folder and press “Save”. A numeric
suffix is added when a name is already taken; existing files are not overwritten.
The export success message shows the actual path and name of the created file.
Cancellation preserves your previous selection.


The path is labelled “Current folder”; the export “File name” stays visible while
scrolling. Press OK on a long path or export name to expand it, use the arrows to
read it, and press OK again or move focus away to collapse it. Left moves to the
parent folder from the list or the confirmation button. In the list, Right
expands a clipped item name, and pressing Right again collapses it. Re-entering a folder restores its
scroll position and focus. The browser indicates when only part of a folder's
contents is shown.

The built-in browser needs storage access on Android 9–10 (including write access
when saving) or all files access on Android 11 and newer. It works with device storage
and attached drives. The external file browser may offer other sources and does not require
broad file access. Manual path entry is available in the folder background settings.

On Android 11 and newer, all files access is a separate setting that may not
appear in the app’s regular permission list. CuteLauncher opens its page in
system settings. If the firmware does not provide this screen, the app reports
it: use the system file picker or a compatible file manager. Opening settings
does not mean that access has already been granted.

## Backups and synchronization

Path: **Launcher settings → Backups and sync**.

Export settings to a file and import them again; create, restore, delete, and
refresh backups. Manual import replaces the current layout. Missing or invalid settings
may revert to their defaults. Import/export prevents duplicate requests while running. A list
loading error remains visible until a successful refresh and does not mean there
are no backups. A private rollback point is created before restoration. Backups
contain supported launcher settings, categories, and custom appearance; they
do not back up installed apps or the entire TV system.
App launch counts stay on each TV and survive sync, backup restoration and app
reinstallation. A full launcher reset clears them.

Under **Backups and sync**, open Backups or Settings sync. The card shows the last result and starts a backup or exchange. Below it are automatic settings, storage, files and the setup wizard. Backup setup has three steps. Sync setup has four, including the first exchange.

**Storage → Choose an account** lists saved accounts for the selected provider. Under Management, create a new account or highlight an existing one and confirm with **Use this account**. Connection settings let you name the account, check the connection, save or delete it. Saving returns focus to the saved account in the list. When leaving with unsaved changes, choose Stay or Discard changes.
For a one-time transfer, choose **Export to file** or **Import from file** under **Backups and sync**.
Disconnecting WebDAV, Google Drive, Yandex Disk or Samba
requires confirmation; cancelling keeps the connection.

Automatic backups support schedules, frequency, and retention. Storage includes
the internal folder, Downloads / CuteLauncher, a selected folder, WebDAV, and
Google Drive, Yandex Disk and Samba / SMB 2–3 with configured access. Internal storage is removed when app data
is deleted. Choose an external folder using the external file browser or built-in browser. On Android 9,
saving to Downloads requires storage permission; internal storage and the system
document picker do not require it.

A separate card at the top of the Google Drive connection page shows the connection
status. For a configured account, the button reads “Reconnect Google Drive”.
Help is at the bottom of the page.

For a NAS or computer network folder, select “Samba / SMB 2–3”. Enter an
existing directory, such as `smb://192.168.1.10/share/CuteLauncher`. For an
account, enter the username and password. Use `DOMAIN\user` for a domain
account. Enable “Anonymous access” if the server allows access to the folder
without credentials. This hides the SMB username and password fields.
You can specify a port in the address, for example `smb://server:445/share/folder`.
SMB 2.0.2/2.1 and SMB 3.0/3.0.2/3.1.1 are negotiated automatically. Account
sign-in requires SMB message signing. Anonymous sessions use the server's
guest permissions. Checking the connection
confirms login and folder access; creating, restoring and cleaning backups
also requires write, read and delete permissions. The launcher works only
with its backup and synchronization files. The password is stored securely
on the TV and is excluded from backups. Disconnecting keeps server files.
Both TVs must have access to the same network folder for synchronization.

Below the address field, select “Import SMB address from file”. Put one `smb://`
address in a UTF-8 text file up to 8 KiB and open it from the TV or a USB drive.
The import fills in the address field. For account sign-in, enter the credentials
separately. Save the changes or connect to apply them.

For Yandex Disk, select the separate “Yandex Disk” storage option. Enter the
Client ID and Client Secret of your [Yandex OAuth](https://oauth.yandex.ru/) app
with access to its application folder (`cloud_api:disk.app_folder`). Select
“Connect Yandex Disk” and confirm the displayed code on your phone at the address
shown on the connection screen, also available as a QR code. You do not enter
your Yandex account password in the launcher. Backup and synchronization files
are stored in the app folder on Disk. Use the same OAuth client and Yandex account
on all TVs that exchange settings: a different client has a different folder.
Disconnecting removes the connection from this TV while keeping files on Disk.
Google JSON import is not used for Yandex.

In Google Drive connection settings, import Client ID and Client Secret from the
JSON downloaded from Google Cloud for a “TVs and Limited Input devices” client.
Transfer the file to the TV or a USB drive and select “Import Client ID and Secret from JSON”.
Files up to 64 KiB with an `installed` object are supported. Then select “Connect Google Drive”
and confirm the code in your browser. Import fills the fields without connecting the account
automatically. Errors and cancellation preserve the fields; Client Secret stays masked.

In **Settings sync**, “Sync now” starts a manual settings exchange.
“Backup list” in **Automatic backup** creates, lists, restores and deletes
full backups. Sync files are excluded; creating a backup does
not apply settings from other TVs.
New file names and backup labels include the TV manufacturer/model and device ID.
The ID survives a normal reinstall with the same signing key; a factory reset,
a different Android user or signing key may change it. If the firmware provides
no ID, an installation-local ID is used. Older backups remain accessible.
Each backup is marked “This device” or “Another device” using the full device ID rather
than the model name. An older backup with a different installation ID is marked
“Unknown device”: after a reinstall, its origin cannot reliably be determined.
Use an updated CuteLauncher version on other TVs to read the new file names.

Synchronize selected settings groups between TVs while leaving other groups local.
Multiple TVs need a shared accessible folder or cloud storage; their internal
folders are not shared storage.
**Same settings for all TVs** keeps one current synchronization file for the group.
The first successful exchange migrates settings from the previous per-TV files.
Simultaneous uploads can briefly produce multiple files. A successful merge
leaves one. Update CuteLauncher on every TV in the group so that older versions
do not recreate their individual files.

When you change the account, storage type,
local folder, or sync scope, turn synchronization on again in its settings.
CuteLauncher checks the settings in the chosen storage when you turn on
synchronization or select **Sync now** while it is off. If they differ, you can use this TV's settings,
use the settings in storage, or merge the two and give either side priority.
Merging keeps changes from both sides and uses the selected priority to resolve
conflicts. A local restore point is created before the choice is applied.
Cancel and Back cancel the exchange. If there is no synchronization copy in the
selected scope or the settings match, synchronization starts without a prompt.
**Sync now** runs a one-time exchange and preserves the switch state.

In the wizard, Synchronize everything is selected initially. Clear it to reveal
group selection. The ordinary group submenu always displays the list. The final
step shows general information without listing individual differences.
Choose synchronization blocks separately on each TV. The Top panel block also
transfers its order, sizes, fonts, colors and combined information layout.
Tile settings can stay local. Startup, background apps, KVN, recent apps and
Home interception preferences are transferred as well.

In a network account’s settings, the **Connection** section shows its status and the **Check connection** button. If the check fails, the section shows the error and a **Configure connection** button. For Google Drive and Yandex Disk, this button requests a new QR code when the Client ID and Client Secret are filled in.

The optional **Backup password** is the last item in **Client parameters** for Google Drive and Yandex Disk, or **Connection details** for WebDAV and SMB. Backup and sync through that account use the same password. It encrypts the entire file, including portable tokens. Use the same password on another TV to read an encrypted file. Confirm **Remove password** and save the account to turn off encryption for new files. Previous passwords are retained on the device for reading older backups.
WebDAV credentials, OAuth tokens and Google Drive and Yandex Disk client settings always stay
local: synchronization and restoration never replace them. Configure storage
access on each TV separately. Use an updated CuteLauncher on all participants.

**Synchronization files** shows one file and its last update date when you
choose the same settings for all TVs. You can delete the selected file after
confirming. A TV can recreate the file at the next exchange. In a separate
scope you can delete your own file. **Clean up old files** merges remaining shared states or removes
previous states from your own separate scope. It also removes incomplete uploads
older than a day in that scope. Cleanup errors appear separately from the result
of the exchange.

App channel IDs, local paths and folder grants, active connections, caches and
hardware workarounds stay on each TV. Synchronization does not install apps or
copy video wallpapers or the contents of an external slideshow folder.

ADB keys and Android permissions are not transferred as
ordinary settings. A settings backup does not grant permissions or transfer ADB
authorization to another TV.

## Updates and app information

Path: **Launcher settings → Application updates / About CuteLauncher**.

Check for updates manually or automatically, receive update notifications, opt
into test releases, and download APKs for the Android installer. Updates check
package and certificate compatibility and need Android installation permission.
Normal updates preserve user settings. Store-distributed versions have their
own update-channel restrictions.

The remapper action **Launcher functions → Update launcher** checks for an
update. If it finds one, press the button again to start installation.
When a compatible update is already known, the press starts the download
and hands the APK to the Android installer for confirmation.

To receive test builds, turn on **Update to prereleases** and select **Check
now**. When updating manually, install a newer APK of the same app with the same
signature over the existing installation without uninstalling it first.

When a check finds a compatible update, **Update available** appears below
the settings heading with the version number. Press **OK** on the row to open
the updates page directly. The row stays visible after restarting the launcher
while the update is still available and pending installation. The settings gear
in the top panel fills with your accent color. When no update is available,
**Support the developer** appears below the settings heading.

When an update is available, open **What’s new** to read the changes in the
offered release. Loading the notes requires internet access. The notes are in
Russian when the launcher language is Russian and in English for every other
language. Use Up and Down to scroll, and Back or Close to dismiss the dialog.

After selecting **Download and install**, the launcher shows the download
percentage, followed by the file verification status. Confirm installation in
the Android installer. If Android asks for permission, grant it, return to the
updates page, and select **Install downloaded update**.

If validation fails, the launcher reports the reason: an APK for another app,
the same or an older build, a different signature, unavailable certificates,
an unreadable file, or a verification error. For file problems, download the
update again. If the signature differs, tell the author where you obtained
the installed version; if a verification error persists, send a diagnostic
report. You do not need to uninstall the launcher or delete its data.

The launcher remembers granted access in local settings: accessibility for button
remapping, notifications, display over other apps, usage statistics, system settings
changes, and Continue Watching. If permissions are reset, it periodically tries to
restore them through the previously configured local ADB connection, including
outside app updates. Access that has never been granted is not enabled automatically.
The initial state comes from a snapshot saved by the previous version or permissions
observed by the current version.

Background checks run roughly every 15 minutes. Android may postpone them,
particularly during sleep. The service has 30 seconds to connect; after three
background attempts, recovery pauses for an hour, then continues. ADB unavailability
does not erase remembered permissions. After an update, up to five additional fast
attempts run within 15 minutes.
To stop accessibility recovery, disable it through the ADB page in CuteLauncher.
Disabling it only in Android settings is treated as lost access and may be reversed
by a background check. Force-stopping the app suspends checks until its next launch.
If ADB is unavailable, you can enable the required access manually in Android settings.
Waiting and failure reasons are included in the diagnostics report.

In **Advanced**, **Reset all settings** appears above **About CuteLauncher**.
After confirmation, Android completely clears CuteLauncher data: preferences,
sections, Favorites, statistics, remote mappings, ADB and cloud connections,
automatic backup preferences, weather keys, and files in app storage. CuteLauncher will close;
the next launch will use the initial settings, and access must be configured again.
Files saved outside CuteLauncher storage (for example, backups in Downloads or on
USB) and other apps are not deleted.

About CuteLauncher shows the version, attribution, and licenses.
Select the QR code for the public repository or the 4PDA discussion and scan
it with your phone. Under **Support the developer**, select CloudTips or
YooMoney to show that service’s payment code.
The interface displays versions without a build number; Android keeps an internal
build counter for installing updates.

## Memory and resource saving

Open **Launcher settings → Memory → Limits and caches**.

- Choose **App feeds** or **Continue Watching** to set independent RAM and disk limits for each source.
- Preload 4, 8, 16 or 32 cards in the active row. The default is 32. If scrolling stutters, try a smaller window or turn preloading off.
- Under **App tiles**, icons and banners have separate RAM limits and share a disk limit of 4, 8, 16, 32 or 64 MiB.
- Under **Decoded images (RAM)**, set separate limits for app and interface images and for posters.
- You can also clear RAM caches when leaving the launcher and restore the default limits on this TV.

Each of the three disk caches defaults to 32 MiB. Selecting **Off** deletes that category’s cached copies and stops further reads and writes immediately. The RAM cache still works. Posters may use more data if they need to download again after a restart or RAM eviction. Custom banners are preserved.

**Memory saving** temporarily fixes RAM limits and sets preloading to 16 cards. Disk limits remain editable. Turning saving off restores your previous RAM and preload choices.

**Memory usage** shows only the launcher's own memory and works without
ADB, a computer, or network debugging. The summary shows PSS, measurement time,
and the change since the previous successful measurement. If an update fails,
the previous result remains visible with a warning.

The cache section shows sizes, cached image counts by type, and decoded image
cache usage relative to its limit. Decoded app artwork and posters use separate
caches. Expand “Image files in memory” to see usage and limits by category.
**Disk caches** shows usage, limits and file counts by category, plus total disk usage. Press OK on a category to clear it, or choose **Clear all image caches on disk**. The launcher shows how much space was freed and keeps your limits.
Clearing RAM shows cache sizes and process memory
before and after the action; settings and files are preserved. Android may release
memory later, so a cache reduction does not imply an equal drop in process memory.

The **Advanced diagnostics** submenu contains memory observation, technical
details, and help on interpreting the values. “Memory observation” records a
PSS graph for one minute, sampling every five
seconds. You can stop recording; it also stops when you collapse the section,
leave the page, or put the app in the background. Returning does not restart it.
RSS and graphics are available under “Technical details”, with explanations in
expandable help. Do not add PSS, RSS, graphics, and caches together: they overlap.
Cache sizes are not the complete memory usage of individual features.

Memory saving reduces RAM caches and limits demanding visual effects.
When another app hides the Home screen for six seconds, the launcher releases
it from memory. Returning sooner keeps the tiles ready. After the screen has
been released, Home recreates it and the artwork takes a little longer to appear.
Open settings, diagnostic recordings and backup operations are protected from
interruption. With memory saving off, the launcher keeps the hidden screen in memory.
It prepares feed cards closer to when they appear on screen and loads
the realistic landscape photo at a lower resolution. Text and tiles retain their
usual sharpness. Turning memory saving off restores the full-resolution landscape,
the usual feed loading behavior, and your appearance preferences.

<a id="диагностика"></a>
## Compatible graphics output

Path: **Settings → Diagnostics → Compatible graphics output**.
If the interface flickers with night dimming, try enabling this mode.
On verified models, the workaround is enabled automatically, as shown in settings.
Other TVs have a switch. After changing it, select
**Apply and restart launcher**: settings close and Home opens.
The mode may increase graphics load. The choice is saved only on this device
and is not transferred through backups or synchronization.

## Diagnostics

Path: **Settings → Diagnostics → Reports and recording**. You can create a basic report or
start an extended recording before reproducing an issue. You can copy or save
either report to disk. **Compatibility check results** opens device details and individual checks.

**A basic report** contains the TV model and firmware, CuteLauncher version,
permissions, current settings, and up to 20 recent operations with short results.
Use it immediately after an unexpected failure.

Both reports include widget placement settings and the latest observations
from the top bar and the last quick panel session. For the remote battery
widget, the report shows the selection mode, device names and types,
Bluetooth permission and read results. It keeps the latest attempt without
a battery level alongside the latest result. These observations come from
normal widget use. If the issue occurs in the quick panel, close it before
creating the report.

**An extended report** adds detailed logs from the recording, memory usage,
compatibility results, installed apps, and section contents. The recording
continues after you leave Settings while the launcher process is running.
It stops after 10 minutes or when it reaches the event limit. You can export
the captured history by selecting **Create extended report**.

In the remapper, select **Launcher functions → Extended diagnostics (start/stop)**.
The first press starts recording. Press again to stop and save a ZIP in Downloads.
If a completed recording has yet to be saved, the next press saves it before
starting a new one. If saving fails, the recording remains available.
Manual diagnostic exports also save a ZIP containing `report.json`.

On Android 11–12, a file access request can open the CuteLauncher app details
if the special access screen is unavailable. Check Permissions → Files and media there.

The extended report also includes display modes, HDR, video/audio decoders and audio-output
formats. These are capabilities reported by Android, not playback test results;
unavailable metadata is marked separately. Audio device names and addresses are
excluded from this metadata.

Detailed logs include error stages and causes, and redacted arguments, responses
and exception text. ADB entries
also contain the command, stdout/stderr and exit code. Each recorded error links
to a snapshot of the settings applied at that moment; later changes before export
do not replace earlier values. Settings at export are listed separately.
Snapshots exclude passwords, keys, accounts, coordinates, addresses, paths,
app lists and personal content.

For app-feed and Continue Watching artwork, the report separately shows the source,
loading stage and duration, HTTP status, received bytes, queue wait, cache use,
and recent network and app-resume events. Repeated requests for the same image
can be matched by an anonymized identifier; full image addresses and query
parameters are not stored. If artwork disappears, start extended recording,
reproduce the issue, and create the report **before force-stopping the launcher**.

The extended report also adds installed apps with package identifiers, names,
versions, system flags and enabled states, plus section names, contents, order,
visibility and sorting. Empty and hidden sections, spacers and the Continue
Watching position are included. Installed app names use the Android language
at the time the report is created. Package identifiers remain readable for diagnosis.
Unavailable or truncated data is marked.

The absence of the proprietary TCL filter on an unsupported device is recorded
as an unavailable capability and is not treated as a diagnostic failure.

For video background errors, file validation and playback are recorded separately:
the original player message, stage, timeout, file size, known video dimensions
and duration, position and playback state. Available ExoPlayer/MediaCodec error
logs are also collected from the launcher process only, without ADB or additional
permissions. If the firmware blocks log access, the report says so. Paths and
personal data are redacted; technical decoder names are retained. Start extended
recording before reproducing the error.

The basic log and extended recording stay in memory for the current session.
Restarting the process clears both. Viewing compatibility results and exporting
reuse the existing report. Successful collection replaces it, and a failure
preserves the previous report. **Clear report** removes the logs and the current report. During recording,
you must confirm that you want to stop and discard it. Press Back to keep recording. Previously saved files remain on disk. Nothing is sent
automatically.

Compatibility checks inspect metadata and API availability without changing settings.
They do not verify the physical remote, HDMI, sleep or full feature operation.
If collection fails, the extended file retains errors and marks compatibility
results as unknown.

### Reporting an issue

1. Open **Settings → Diagnostics → Reports and recording**.
2. If the problem already happened, select **Create report**. If you need more
   detail and can reproduce the issue, select **Start extended diagnostics**,
   leave Settings, and reproduce it. Return to Diagnostics and select
   **Finish recording and create report**. To create it later, select
   **Stop recording** first, then select **Create extended report**.
3. Wait until the report is ready. Select **Export report → Save to disk**, choose a folder,
   and finish saving.
4. Include the controls you used, the steps, the expected result, and the
   actual result in your message with `cutelauncher_diagnostics_….zip`.

Send the diagnostics file only to the author of CuteLauncher in a private message. The file contains information about the device, the system, and how CuteLauncher is running.

Both report types include up to 32 recent mapped button presses received by the
accessibility service, along with the remapper action types and their results.

The extended report also includes a list of installed apps, their versions and status, and the names, contents, and order of sections.

## Device data and reports

Diagnostics collects model/firmware details and available APIs/permissions.
The app disabling manager collects installed-package information and states. Collection
and export are user-initiated; reports are never sent automatically.

The latest button report is stored as `remote-buttons-last.zip` in the app's own
external folder. The app disabling manager exports its disabled-app report as a ZIP
that you can select when importing a list. Its original-state and recovery journal is
stored internally, separately per firmware. Do not clear launcher data while you
still need that recovery journal.

Choose the save location during export. Temporary export cache does not replace
a saved file. Review a report before sharing it: it may contain device and
installed-app information. Reading packages does not verify every TV feature,
and a disabled-app list is not a recommendation for a different TV.

<a id="разрешения-и-ограничения"></a>
## Permissions and limitations

| Access or condition | Features that need it |
|---|---|
| Default home-app assignment | Home returns to CuteLauncher and normal launcher startup |
| Accessibility | Home interception and supported remote-button mappings |
| Display over other apps | Night filter and relevant overlays |
| Notification access | Notification list, popups, and media sessions |
| Usage access | Traffic and active-app detection for night-mode exceptions |
| Modify system settings | Supported brightness controls |
| Location | Automatic weather coordinates and solar scheduling |
| Exact alarms | System sleep-timer deadline event |
| Install unknown apps | APK updates through Android's installer |
| Authorized local ADB | App disabling manager, relevant TV-control operations, and fallback readings for CPU load and temperature |
| Compatible file manager | Additional file sources and system folder selection; a built-in browser is also available |

Permissions are granted by the user and may be revoked by Android. A visible
setting does not guarantee firmware support. When asking about your device,
include its exact model, Android version, and firmware build.

The KVN on TV startup switch enables autostart separately. The method and app appear below it. Disabling preserves these choices; changing always-on KVN requires a restart.

TCL firmware may block AmneziaWG from starting in the background. If the boot command fails, the launcher briefly opens the KVN client once, starts the selected tunnel and restores the previous screen. If you have moved to another app, that app stays open.

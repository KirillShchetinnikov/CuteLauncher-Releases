# CuteLauncher changelog

[Русский](CHANGELOG_RU.md) · [English](CHANGELOG_EN.md) · [About the launcher](README_EN.md)

## v2.0.1 — 2026-12-30

### Startup and updates

- **Autostart.** When you set CuteLauncher as the home screen via ADB, it requests autostart permission on TVs that support it. If CuteLauncher cannot confirm the permission, it lets you know and remains the home screen.
- **Updating from 2.0.0.** If CuteLauncher is already your home screen, it checks the autostart permission after the update and requests it if needed through your existing local ADB connection.
- **Returning to the home screen.** On Android 11 and later, CuteLauncher tries to reopen the home screen if it was visible when the update was installed and CuteLauncher is the default launcher.
- **Switching to HDMI.** If Android has yet to detect the selected input after the TV starts, CuteLauncher waits up to 15 seconds beyond the configured delay. Pressing a button on the remote or leaving the home screen cancels the wait.

### Notifications

- Fixed flickering app names and icons when the open notification panel refreshes.

## v2.0.0 — 2026-12-29

### Moving to Java

- Rewrote the launcher in Java. When upgrading from 1.9.6, CuteLauncher migrates your settings, sections and app layout.
- Before migration, CuteLauncher saves a settings backup and tries to copy it to Downloads. If Downloads is unavailable, the backup stays in private app storage. If the launcher cannot save the backup, migration continues and you can export your settings manually.
- **Restore points.** Choose a local restore point in Settings and confirm the rollback. You can undo it even with a one-backup limit.
- **Launcher recovery.** The recovery screen now includes a grid of TV apps and asks you to confirm the launcher for the Home button.
- **Update checks.** The first launch of this version enables daily checks and update notifications. You can turn them off afterwards.
- **ADB sessions.** The first launch enables persistent sessions for background commands and manual actions. You can disable them in ADB settings.

### Settings and appearance

- **Settings search.** Find a setting by name and jump to it. Press Back to return to the results.
- Choose Outline, Groups or Fill for settings and widget menus. Group headers can have a line, an icon or a background.
- Fresh installs use the Groups style, headers with a background, Onest font, a light blue accent and round buttons. On upgrade, the launcher applies the new defaults only to unset options and those still using the previous defaults.
- Choose the shape of top bar buttons and adjust icon transparency separately. The Quick Settings panel can have its own appearance. Turn off the option to mirror the top bar to customize it independently.
- On fresh installs, the clock and date appear on the wallpaper by default, with weather on the top bar.
- **Settings and file browser.** Updated lists, dialogs, wizards and date and weather editors. The file browser shows the folder path. Arrows mark rows you can move.
- **On-screen keyboard.** The settings panel keeps its height, with wallpaper and tiles visible beside the keyboard. Fixed reopening Gboard TV after pressing Back.
- Returning from a submenu restores the scroll position and selected row. After scrolling, you can resume navigation from a visible row.
- **Top bar.** The minimum height is now 32 dp. Buttons scale with the text and icons stay centered. The bar grows taller when widgets need more space.
- Removed blur from tiles and the top bar.
- **Tile appearance.** Open an app’s menu to choose how its image fits the tile and pick an icon from a set or restore the default icon.
- **Notifications.** Cards are grouped by day and show their source. The header stays visible. You can open the app when a notification has no action. Filter changes apply before a pop-up appears.

### Sections and apps

- Choose which apps appear in any section, including All Apps. Hold OK on a tile and choose App sections to add it to several sections at once or remove it from Home.
- Bulk selection in the section editor lets you select all apps, clear the selection, select TV or non-TV apps, or invert the selection.
- Use Move to section to move a tile. Choose Add to Category to keep it in the original section as well.
- You can delete Favorites, TV Apps and Non-TV Apps. The All Apps section is protected from deletion.
- The Applications settings page now has separate tabs for user and system apps.
- Enable automatic addition of new apps separately for each section. By default, new apps go only to All Apps. Select multiple sections, including hidden ones, or disable it everywhere.
- **App list.** Search all tabs by app name or package name. Apps with the same name show their versions and packages. Long package names scroll when selected.
- Moved app details into the card header and grouped actions. Extra dialogs open beside the settings panel.
- **Sections and APK replacement.** Tile order is preserved across multiple replacements and removal of nearby apps. Removing an app frees its feed slots.
- The cross in the recent apps panel force-stops the selected app. Close all stops every app with a cross. Protected system apps and the default launcher stay open. The panel requires ADB and Accessibility access.
- **Live TV.** On TVs with a compatible built-in tuner, a TV option now appears at the end of the input list. The system app selects the channel. On some devices, it returns to the last input.

### Home screen and feeds

- Wallpaper, the top bar and the first tiles appear earlier at startup and when returning Home. Directional input before the grid appears is applied after loading.
- Pressing Home again preserves the animation. Wallpaper, widgets and notification icons continue to update while settings are open.
- **Home screen tiles.** Fixed a jump in the grid when opening settings and returning without making changes.
- **First section position.** With free scrolling, set the offset from 0 to 90% in 1% steps.
- **Refreshing feeds.** Focus the first card and press Left to reload just that feed from Android TV. Use Right in a right-to-left interface. To fetch new videos from the service, refresh them in the app itself.
- **Ru-Tubych subscriptions and other app feeds.** If an app temporarily returns no cards or a read fails, the launcher retries automatically. You no longer need to select the feed again.
- **Card spacing.** With custom styling, adjust horizontal spacing in 1 dp steps for app feeds and Continue Watching.
- **Feed scrolling.** Fixed cards extending into the side margins when scrolling in either direction.
- **Back and Home.** Smooth scrolling and speed settings now apply when returning to the start of a row, going back to the previous section or pressing Home again.
- **Feed cards.** Fixed rounded corners on placeholders and progress bars.
- **Long labels.** Text on the focused card scrolls even when system animations are disabled.
- **Continue Watching.** When cover art is unavailable, the card shows a movie icon on a background tinted with your accent color.
- **Cover size.** In the feed and Continue Watching settings, choose a shared limit of 4, 8, 16 or 32 MiB per file. The default is 8 MiB. Memory saver temporarily reduces the 16 and 32 MiB limits to 8 MiB.
- **Cover downloads.** When an online cover exceeds the limit, the launcher tries to load a thumbnail and skips further requests for the oversized cover for 15 minutes.
- **Cover cache.** Fixed a cache cleanup error that could interrupt cover downloads.
- The launcher retries failed online artwork downloads.
- **Player.** Focus stays on the selected command when artwork appears. A message tells you if the player rejects Play or Pause.
- **Home screen.** Reduced the work needed to draw precipitation, the clock and the top bar.

### Remote, quick settings and ADB

- Open launcher settings over the current app from Quick Settings. The panel stays visible when opening settings or a widget.
- Updated the remote button assignment dialog and action list. The chosen command remains visible when focus moves elsewhere.
- **Remote action order.** Select an action or pause in the assignment editor and press Left or Right. Move the step with Up and Down, press OK and save the assignment.
- **Long pauses.** Choose “Manual” in the duration list and enter 1 to 360 minutes.
- **Original button code.** The remapper can send the original key code over ADB. If you assign an action only to a long press, a short press sends the original key code. Without ADB, the short press has no effect.
- **Button remapper.** Changing an assignment cancels a press in progress and any pending screenshot. Holding an intercepted Home button opens the launcher once.
- **Home button and ADB.** Added connection and service status, updated the confirmation dialog and restored the expandable command list.
- When setting the home app via ADB, if the owner of saved networks is unknown, the launcher warns about possible Wi-Fi loss and asks for confirmation.

### Night mode and sleep timer

- Added extra dimming to the night mode schedule. Set a separate start time, end time and dimming level.
- The night filter covers recent apps, the sleep timer, the volume indicator and the power confirmation. Quick Settings background dimming has its own control.
- **TCL night profiles.** Schedule sound and picture modes on compatible TVs. Your previous settings return in the morning. Sound profiles require local ADB.
- **Sleep on TCL.** On compatible TVs with local ADB configured, “Sleep (without confirmation)” now switches the TV from Audio Only to standby. Allow time for the system countdown by adding a pause after “Turn off TCL screen”.
- Fixed recovery of the timer indicator after Android refused to display the window and restoration of TCL night mode on first launch.
- **Sleep timer.** If the new time cannot be saved, the previous timer stays active.
- **Waking up.** The night filter appears as soon as the TV wakes up. The launcher checks for app changes and refreshes feeds during pauses between remote button presses.

### Wallpaper and holiday decorations

- **New Year countdown widget.** On December 31, the top bar shows a countdown to midnight. You can turn it off under New Year decorations → Widgets and string lights.
- **New Year celebration.** If the home screen is open, a ten-second countdown leads into fireworks and a greeting at midnight. If you were in another app or your TV was off, you’ll see a shorter greeting the first time you open the home screen on January 1. The celebration works even with decorations turned off.
- **Celebration preview.** Select “Preview the celebration” under New Year decorations to see the celebration ahead of time. You can replay the preview.
- **Online wallpaper.** Downloads start as soon as you select a source in settings.
- **Holiday decorations.** Fixed the initial download and subsequent changes of holiday wallpapers from Wallhaven. The last wallpaper frame stays visible when you return to the home screen. The launcher loads only the decorations you enable.
- **Folder wallpapers.** At startup, the launcher shows a saved thumbnail of the last photo or video frame while reading the folder. A read error stays visible until the next attempt on the home screen.
- **Wallpapers from a folder.** When you return from an app, a photo or video frame stays on screen. A gradient replaces the black background while the folder loads for the first time.
- **Video wallpaper.** When you open settings, the last frame of the video stays on screen.
- **Wallpaper refresh.** You can leave the page and change other settings while online wallpapers, including New Year wallpapers, download. Progress and error details appear below “Refresh wallpapers”.
- **Download time limits.** Manual refresh now waits up to 20 seconds for images and 90 seconds for Aerial Views videos. If the download fails, the current wallpaper stays in place. A late response cannot replace a background you have since selected.
- **Blurred photo edges.** Choose “Over blurred copy” under Home screen → Background → Wallpaper display → Placement. The entire photo stays visible, with blurred edges filling the space on either side. Blur is disabled for videos and in memory saving mode.
- **Wallpaper.** If applying a file fails, the previous wallpaper and settings return. Importing a still background replaces local video. Sync preserves local videos and unchanged images.

### Widgets and weather

- **System widget.** Readings and hourly charts now appear in two columns. TV uptime is shown in days, hours and minutes.
- **System.** Added the current screen resolution and refresh rate.
- **Background monitoring.** Enable CPU and RAM monitoring in the System widget settings to collect data in other apps while the screen is on. Restarting the launcher clears the history.
- The System widget retains focus and scroll position when readings update.
- **Weather on the top bar.** Increased the maximum widget width to 420 dp. Fixed the width calculation when the temperature replaces a dash.
- **Precipitation alert.** The alert now appears alongside the temperature and can wrap to the next line.
- **Weather.** Fixed daily ranges in the city’s local time, Fahrenheit rounding and updates after clock changes. Breezy keeps the last valid forecast when incoming data is invalid.
- Fixed the VPN client name disappearing when the top bar refreshed.
- Added a Bluetooth permission prompt to the remote battery menu.
- **Calendar and KVN.** The open calendar updates today’s date at midnight. The KVN menu reflects connection changes made outside the launcher.

### Backups and sync

- **Backups.** Banners up to 64 megapixels are now included. Existing backups are kept if saving the new limit fails.
- **Sync.** Fixed delayed updates and preservation of local groups. If enabling sync fails, you can retry in the same wizard.
- **Autostart.** After switching networks, the launcher waits for internet access on the new connection. Fixed startup after boot when the home screen is already open.

### Error reports

- **Error reports.** Find this option directly in Launcher settings. One button now stops extended recording and creates the report.
- **Standard diagnostic report.** You can now create a report after a failure even if the launcher has restarted. It includes recent actions, errors and crashes, along with details about apps, sections, widgets and remote button assignments.
- **Extended diagnostics.** Added memory measurements and available system messages from the recording period. The ZIP includes a summary and separate logs for actions, errors and crashes.
- **Saving reports.** Choose a destination folder under Error reports. This also applies to recordings made with the remote.
- **Error reports.** Both standard and extended reports now include feed and top bar dimensions and margins, smooth scrolling settings and the active cover size limit.

### Supporting the project

- The project support dialog now offers **Cloudtips (Russia)** and **Tribute (worldwide)**. Tribute replaces YooMoney.

## v2.0.0-test.6 — 2026-12-28

- **Live TV.** On TVs with a compatible built-in tuner, a TV option now appears at the end of the input list. The system app selects the channel. On some devices, it returns to the last input.
- **Cover size.** In the feed and Continue Watching settings, choose a shared limit of 4, 8, 16 or 32 MiB per file. The default is 8 MiB. Memory saver temporarily reduces the 16 and 32 MiB limits to 8 MiB.
- **Cover downloads.** When an online cover exceeds the limit, the launcher tries to load a thumbnail and skips further requests for the oversized cover for 15 minutes.
- **Top bar.** The minimum height is now 32 dp. Buttons scale with the text and icons stay centered. The bar grows taller when widgets need more space.
- **Feed scrolling.** Fixed cards extending into the side margins when scrolling in either direction.
- **Back and Home.** Smooth scrolling and speed settings now apply when returning to the start of a row, going back to the previous section or pressing Home again.
- **Cover cache.** Fixed a cache cleanup error that could interrupt cover downloads.
- **Error reports.** Both standard and extended reports now include feed and top bar dimensions and margins, smooth scrolling settings and the active cover size limit.

## v2.0.0-test.5 — 2026-12-27

- **Settings search.** Find a setting by name and jump to it. Press Back to return to the results.
- **Tile appearance.** Open an app’s menu to choose how its image fits the tile and pick an icon from a set or restore the default icon.
- **App list.** Search all tabs by app name or package name. Apps with the same name show their versions and packages. Long package names scroll when selected.
- **TCL night profiles.** Schedule sound and picture modes on compatible TVs. Your previous settings return in the morning. Sound profiles require local ADB.
- **Background monitoring.** Enable CPU and RAM monitoring in the System widget settings to collect data in other apps while the screen is on. Restarting the launcher clears the history.
- **System widget.** Readings and hourly charts now appear in two columns. TV uptime is shown in days, hours and minutes.
- **Restore points.** Choose a local restore point in Settings and confirm the rollback. You can undo it even with a one-backup limit.
- **Launcher recovery.** The recovery screen now includes a grid of TV apps and asks you to confirm the launcher for the Home button.
- **Error reports.** Find this option directly in Launcher settings. One button now stops extended recording and creates the report.
- **Update checks.** The first launch of this version enables daily checks and update notifications. You can turn them off afterwards.
- **ADB sessions.** The first launch enables persistent sessions for background commands and manual actions. You can disable them in ADB settings.
- **Notifications.** Cards are grouped by day and show their source. The header stays visible. You can open the app when a notification has no action. Filter changes apply before a pop-up appears.
- **Settings and file browser.** Updated lists, dialogs, wizards and date and weather editors. The file browser shows the folder path. Arrows mark rows you can move.
- **On-screen keyboard.** The settings panel keeps its height, with wallpaper and tiles visible beside the keyboard. Fixed reopening Gboard TV after pressing Back.
- **Home button and ADB.** Added connection and service status, updated the confirmation dialog and restored the expandable command list.
- **Button remapper.** Changing an assignment cancels a press in progress and any pending screenshot. Holding an intercepted Home button opens the launcher once.
- **Player.** Focus stays on the selected command when artwork appears. A message tells you if the player rejects Play or Pause.
- **Weather.** Fixed daily ranges in the city’s local time, Fahrenheit rounding and updates after clock changes. Breezy keeps the last valid forecast when incoming data is invalid.
- **Wallpaper.** If applying a file fails, the previous wallpaper and settings return. Importing a still background replaces local video. Sync preserves local videos and unchanged images.
- **Backups.** Banners up to 64 megapixels are now included. Existing backups are kept if saving the new limit fails.
- **Sync.** Fixed delayed updates and preservation of local groups. If enabling sync fails, you can retry in the same wizard.
- **Sections and APK replacement.** Tile order is preserved across multiple replacements and removal of nearby apps. Removing an app frees its feed slots.
- **Autostart.** After switching networks, the launcher waits for internet access on the new connection. Fixed startup after boot when the home screen is already open.
- **Sleep timer.** If the new time cannot be saved, the previous timer stays active.
- **Calendar and KVN.** The open calendar updates today’s date at midnight. The KVN menu reflects connection changes made outside the launcher.

## v2.0.0-test.4 — 2026-12-27

- **Refreshing feeds.** Focus the first card and press ← to reload just that feed from Android TV. Use → in a right-to-left interface. To fetch new videos from the service, refresh them in the app itself.
- **Remote action order.** Select an action or pause in the assignment editor and press ◀ or ▶. Move the step with ▲ and ▼, press OK and save the assignment.
- **Long pauses.** Choose “Manual” in the duration list and enter 1 to 360 minutes.
- **Sleep on TCL.** On compatible TVs with local ADB configured, “Sleep (without confirmation)” now switches the TV from Audio Only to standby. Allow time for the system countdown by adding a pause after “Turn off TCL screen”.
- **Continue Watching.** When cover art is unavailable, the card shows a movie icon on a background tinted with your accent color.
- **Feed cards.** Fixed rounded corners on placeholders and progress bars.
- **Long labels.** Text on the focused card scrolls even when system animations are disabled.
- **Card spacing.** With custom styling, adjust horizontal spacing in 1 dp steps for app feeds and Continue Watching.
- **First section position.** With free scrolling, set the offset from 0 to 90% in 1% steps.
- **System.** Added the current screen resolution and refresh rate.
- **Weather on the top bar.** Increased the maximum widget width to 420 dp. Fixed the width calculation when the temperature replaces a dash.
- **Precipitation alert.** The alert now appears alongside the temperature and can wrap to the next line.
- **Folder wallpapers.** At startup, the launcher shows a saved thumbnail of the last photo or video frame while reading the folder. A read error stays visible until the next attempt on the home screen.
- **Wallpaper refresh.** You can leave the page and change other settings while online wallpapers, including New Year wallpapers, download. Progress and error details appear below “Refresh wallpapers”.
- **Download time limits.** Manual refresh now waits up to 20 seconds for images and 90 seconds for Aerial Views videos. If the download fails, the current wallpaper stays in place. A late response cannot replace a background you have since selected.
- **Standard diagnostic report.** You can now create a report after a failure even if the launcher has restarted. It includes recent actions, errors and crashes, along with details about apps, sections, widgets and remote button assignments.
- **Extended diagnostics.** Added memory measurements and available system messages from the recording period. The ZIP includes a summary and separate logs for actions, errors and crashes.
- **Saving reports.** Choose a destination folder under Diagnostics → Reports and recording. This also applies to recordings made with the remote.

## v2.0.0-test.3 — 2026-12-26

- **Wallpaper refresh.** Fixed a delay when changing settings after pressing “Refresh wallpapers”. You can leave the page and change other settings while online wallpapers, including New Year wallpapers, download. Progress and error details appear below the button.
- **Download time limits.** Manual refresh now waits up to 20 seconds for images and 90 seconds for Aerial Views videos. If the download fails, the current wallpaper stays in place. A late response cannot replace a background you have since selected.
- **Folder wallpapers.** An error reading a photo or video stays visible until the next attempt on the home screen.
- **Standard diagnostic report.** You can now create a report after a failure even if the launcher has restarted. It includes recent actions, errors and crashes, along with details about apps, sections, widgets and remote button assignments.
- **Extended diagnostics.** Added memory measurements and available system messages from the recording period. The ZIP includes a summary and separate logs for actions, errors and crashes.
- **Saving reports.** Choose a destination folder under Diagnostics → Reports and recording. This also applies to recordings made with the remote.

## v2.0.0-test.2 — 2026-12-26

- **Wallpapers from a folder.** When you return from an app, a photo or video frame stays on screen. A gradient replaces the black background while the folder loads for the first time.
- **Home screen tiles.** Fixed a jump in the grid when opening settings and returning without making changes.
- **Ru-Tubych subscriptions and other app feeds.** If an app temporarily returns no cards or a read fails, the launcher retries automatically. You no longer need to select the feed again.
- **Blurred photo edges.** Restored “Over blurred copy” under Home screen → Background → Wallpaper display → Placement. Narrow photos appear in full, with blurred edges filling the space on either side. Blur is disabled for videos and in memory saver mode.

## v2.0.0-test.1 — 2026-12-25

### Moving to Java

- Rewrote the launcher in Java. When upgrading from 1.9.6, CuteLauncher migrates your settings, sections and app layout.
- Before migration, CuteLauncher saves a settings backup and tries to copy it to Downloads. If Downloads is unavailable, the backup stays in private app storage. If the launcher cannot save the backup, migration continues and you can export your settings manually.

### Appearance and navigation

- Choose Outline, Groups or Fill for settings and widget menus. Group headers can have a line, an icon or a background.
- Fresh installs use the Groups style, headers with a background, Onest font, a light blue accent and round buttons. On upgrade, the launcher applies the new defaults only to unset options and those still using the previous defaults.
- Choose the shape of top bar buttons and adjust icon transparency separately. The Quick Settings panel can have its own appearance. Turn off the option to mirror the top bar to customize it independently.
- On fresh installs, the clock and date appear on the wallpaper by default, with weather on the top bar.
- Moved app details into the card header and grouped actions. Extra dialogs open beside the settings panel.
- Returning from a submenu restores the scroll position and selected row. After scrolling, you can resume navigation from a visible row.
- Removed blur from tiles, the top bar and wallpaper edges.
- Wallpaper, the top bar and the first tiles appear earlier at startup and when returning Home. Directional input before the grid appears is applied after loading.
- Pressing Home again preserves the animation. Wallpaper, widgets and notification icons continue to update while settings are open.

### Sections and apps

- Choose which apps appear in any section, including All Apps. Hold OK on a tile and choose App sections to add it to several sections at once or remove it from Home.
- Bulk selection in the section editor lets you select all apps, clear the selection, select TV or non-TV apps, or invert the selection.
- Use Move to section to move a tile. Choose Add to Category to keep it in the original section as well.
- You can delete Favorites, TV Apps and Non-TV Apps. The All Apps section is protected from deletion.
- The Applications settings page now has separate tabs for user and system apps.
- Enable automatic addition of new apps separately for each section. By default, new apps go only to All Apps. Select multiple sections, including hidden ones, or disable it everywhere.
- The cross in the recent apps panel force-stops the selected app. Close all stops every app with a cross. Protected system apps and the default launcher stay open. The panel requires ADB and Accessibility access.

### Quick settings and remote

- Open launcher settings over the current app from Quick Settings. The panel stays visible when opening settings or a widget.
- Updated the remote button assignment dialog and action list. The chosen command remains visible when focus moves elsewhere.
- When setting the home app via ADB, if the owner of saved networks is unknown, the launcher warns about possible Wi-Fi loss and asks for confirmation.

### Night mode and sleep timer

- Added extra dimming to the night mode schedule. Set a separate start time, end time and dimming level.
- The night filter covers recent apps, the sleep timer, the volume indicator and the power confirmation. Quick Settings background dimming has its own control.
- Fixed recovery of the timer indicator after Android refused to display the window and restoration of TCL night mode on first launch.

### Wallpaper and widgets

- Online wallpaper downloads start when you select a source in settings. Fixed initial downloads and subsequent changes of Wallhaven holiday wallpapers.
- The holiday wallpaper frame is preserved when returning Home. The launcher loads only enabled decorations.
- The launcher retries failed online artwork downloads.
- Fixed the VPN client name disappearing when the top bar refreshed.
- Added a Bluetooth permission prompt to the remote battery menu.
- The System widget retains focus and scroll position when readings update.

## v1.9.6 — 2026-12-11

### Interface

- **Settings scrolling.** A single press moves the list more smoothly. Holding an arrow key keeps it moving smoothly between items.
- **Home screen scrolling.** The selected card stays visible while you scroll quickly. Scrolling inside grids follows the selected vertical scrolling speed.
- **Tile focus effects.** Tiles scale, lift, and change dimming in sync. The outline and glow resume pulsing smoothly after scrolling.
- **Holiday decorations.** Snow, ornaments, and lights move more smoothly on the home screen. Decorations stay still in memory saver mode.

### Memory and caches

- **Disk cache limits.** You can set limits for or disable the image caches for app tiles, app feeds, and Watch Next individually. These settings are also available in memory saver mode.
- **View and clear disk caches.** The Memory usage page shows the size, limit, and file count of each category. You can clear one category or all of them at once.
- **Poster preloading.** Preload 4, 8, 16, or 32 cards in the active row, or turn preloading off.

### Remote buttons

- **Unassigned arrow keys.** The remapper passes through regular arrow key presses faster when no action is assigned.

## v1.9.4 — 2026-12-10

### Remote buttons

- **Start and stop extended diagnostics with one button.** Assign “Extended diagnostics (start/stop)” to a short or long press in the remapper. The first press starts recording. Press again to stop recording and save a ZIP to Downloads.
- **Update the launcher from the remote.** The “Update launcher” action checks for updates. If an update is found, press again to download the APK and open the system installer. If the launcher already knows an update is available, one press is enough.
- **“Do nothing” Back action.** The home screen stays open even when CuteLauncher is not set as the default home app.

### Diagnostics

- **ZIP reports.** Launcher diagnostics, remote button tests, and app disabling reports are saved as ZIP archives. You can select an app disabling report ZIP when importing a list of disabled apps.

## v1.9.3 — 2026-12-09

### Video wallpapers

- **Video player selection.** Choose ExoPlayer, MediaPlayer, or MediaCodec in the wallpaper display settings. If a video fails to play, try another player.
- **A video frame in place of a blank background.** While a video starts or if playback fails, the launcher displays a still frame when it can retrieve one.
- **Video wallpaper diagnostics.** The extended report shows the video wallpaper startup and playback stages and any player errors.

### Weather

- **City only.** A new weather format switch shortens the location name to the city in the weather label and forecast menu.

### Remote buttons

- **Color buttons in the remapper.** Send green, red, blue, and yellow button presses via ADB. Assign these actions to buttons or add them to action sequences.

### Updates and text entry

- **Update progress.** The launcher shows the APK download percentage, then the verification status and the handoff to the system installer.
- **On-screen keyboard on Android 12 and 12L.** Fixed the system keyboard display in launcher text fields, including city search and SMB settings.

## v1.9.2 — 2026-12-08

### Remote buttons

- **Open system Settings with a remote button.** Fixed saved button assignments on devices where the button failed to open system Settings.
- **Separate Play and Pause actions.** Assign them to buttons or add them to a sequence of actions. Each command also has an ADB variant.
- **Remapper diagnostics.** Basic and extended reports show recent mapped button presses, the selected actions, and their outcomes. App launches also show the launch method and failure reason.

### Help

- **Installation and permissions.** Updated the instructions for installing the launcher, choosing the Home app, and setting up accessibility and ADB.

## v1.9.1 — 2026-12-07

### Sync and network accounts

- **One sync file per TV group.** In shared settings mode, the first successful sync merges data from the old per-TV files into one shared file. Update CuteLauncher on every TV in the group so that older versions stop creating separate files.
- **Sync files screen.** The shared scope now shows one file and its last updated date. You can delete it after confirming. The next sync may recreate it. Use the cleanup action to merge any remaining files for the shared group.
- **Network account editor.** The Connection section shows the status and the **Check connection** button. If a check fails, it shows the reason and lets you configure the connection. The backup password is now at the end of the account settings section.
- **New QR code when signing back in to cloud storage.** If the connection check fails for Google Drive or Yandex Disk, **Configure connection** requests a new QR code when the Client ID and Client Secret are filled in.

### Feeds

- **LIVE badge.** A red dot and a LIVE label appear on live broadcast artwork when the app reports its live status.
- **Finer control over artwork size.** In the custom appearance mode, the size step goes from 8 to 4 dp in App feeds and Continue Watching.

## v1.9.0 — 2026-12-06

### New Year decorations

A small New Year gift is included. By default, New Year decorations turn on every year **from December 1 through January 10**, using the TV’s local time.

**How to turn them off**

1. On the home screen, select the tree next to the gear and press **OK**.
2. Open **When to enable** and select **Off**.

During the season, you can also open the same page from **CuteLauncher settings → Launcher settings → Appearance → New Year decorations**. To turn the automatic schedule back on, select **December 1 through January 10**.

### Wallpapers and weather

- **Aerial Views video wallpapers.** Added the Apple Aerial, Amazon, Robin Fourcade, and mixed collections. Videos play without sound and pause when you leave the home screen. If a new video is unavailable, the previous wallpaper stays in place.
- **Freeze online wallpapers.** The current photo or video stays in place after restarting. Use **Refresh wallpaper** to change the background manually and keep it frozen.
- **Download online wallpapers.** Save the current photo or video to Downloads even while offline.
- **Weather animation on regular wallpapers.** Enable rain, snow, and sleet on photos and gradients. This setting works independently of the weather widget.
- **Lightning and shooting stars.** With weather animation enabled, regular wallpapers show lightning during thunderstorms and meteors on clear nights.
- **Smooth image transitions.** The previous image fades into the next one when changing online wallpapers, day and night backgrounds, slideshow images, and photos from a folder.
- **Switch videos from a folder on a timer.** The current clip loops until the interval expires. By default, the next clip starts when the current one ends.
- **Smooth transitions between videos from a folder.** The final frame of the previous clip stays visible until the next clip starts, then fades out.
- **Realistic landscape.** Wind moves the clouds, heavy rain falls faster and more vertically, and six-pointed snowflakes vary in size and speed. Weather effects stay visible when you return to the home screen while the data refreshes.
- **wttr.in weather source.** Works without a key and shows current weather and a three-day forecast including today.
- **Chance of precipitation.** Appears in the forecast when the provider supplies it. You can also add today’s chance to a custom weather text format.
- **Wind direction.** You can show a wind direction arrow in the forecast and include it in a custom weather text format.
- **Weather icon scale.** Icons scale with the font, and you can adjust their size from ×1.0 to ×2.0. Fixed the cloud size in precipitation icons.
- **Weather after waking the TV.** Data from the past 12 hours stays visible during a refresh. If the refresh fails, the reading is hidden until a successful update.

### Home screen and feeds

- **Smooth scrolling.** Enable horizontal tile scrolling and vertical section scrolling separately and set the speed for each. The focused card stays visible while you scroll quickly through feeds.
- **Replace a tile in a section.** Use **Replace in section** to swap in another installed app in Favorites or a custom section. The new tile takes the previous position in manually ordered sections.
- **Replace an app from an APK.** **Replace from APK** removes the old app and its data, installs the selected APK using local ADB, and keeps the tile positions in manually ordered sections.
- **Feed names.** Rename feeds and hide app names in feed headings globally or for individual feeds.
- **Feed genres.** Hide genres in section settings. KinoTrend genres are now supported.
- **Rating format.** Choose `7.4/10`, `★ 7.4`, or `7.4`. Five-point NUM and KinoTrend ratings convert to a ten-point scale, percentages keep the `%` sign, and ratings with an unknown scale appear as supplied. NUM ratings no longer appear twice in the genre line.
- **Section appearance.** Spacing between section backgrounds is consistent, and tile glow remains visible with zero spacing below the heading. The preview scrolls to the feed you are editing.
- **Faster startup and return.** Saved tiles become usable sooner and visible artwork and feeds load earlier. Loaded cards stay in memory when you return quickly.
- **Memory saving.** The hidden home screen releases some cached data. With memory saving enabled, the home screen unloads after six seconds in another app.

### Remote, panels, and widgets

- **Remote action sequences.** Assign separate sequences of up to 10 steps to a short press and a hold. Edit steps individually. Added delays from 0.1 to 120 seconds, arrow keys and OK, sound, channel and playback commands, and shortcuts to Android settings.
- **Assignment editor.** Categories and commands appear side by side. Configure a delay, webhook, or ADB command in the same window. Accessibility status and the assignment list are on the remapper page.
- **Media buttons.** Choose between a standard Android media command and a key press sent through local ADB.
- **On-demand key filtering.** Filtering turns on when the remapper is active, Home is overridden, a button is being learned, or a button report is being recorded. Home override is off by default.
- **All apps over the current window.** Open the list with an assigned remote button or an Android system action. Back returns you to the current app. Fixed the night filter being applied twice in this window.
- **Quick actions on the quick settings panel.** The lightning button is visible by default. You can hide it or move it. The home screen and the panel share the same actions.
- **Top panel height.** Choose the panel height in appearance settings. Information shown on the wallpaper adjusts to the selected height.
- **Remote battery history.** See eight weeks of readings, plus average drain and estimated time remaining once enough readings are available. History is stored separately for each remote. Fixed reading the charge of remotes with a Keyboard suffix in their name.
- **Widget readings.** Remote battery, network speed, and CPU usage show the last reading while a fresh measurement is collected. Pressing Home again on the home screen keeps the current polling cycle.
- **Sleep timer by remote.** Start an interval from the sleep timer widget with a dedicated assignment or as a step in a sequence. The timer cancels when the TV enters standby. On compatible TCL TVs with local ADB, it also works in Audio Only mode.

### ADB connection

- **Separate connections.** Background polling, manual actions, and quick remote commands use separate connections. Persistent sessions for background and manual operations can be configured independently, and remote commands can use a fresh connection for each call.
- **Remapper recovery.** If the remapper is selected in Accessibility and its service fails to connect, recovery through local ADB can begin after three seconds on the visible home screen.

### Backup and synchronization

- **Separate pages and wizards.** The backup and sync pages show the last result and provide an action to run again. The backup wizard has three steps, and the sync wizard has four, including the first sync.
- **Network accounts.** Save named connections, select one, and test access before saving. Leaving with unsaved changes prompts for confirmation.
- **Account backup password.** Set a password in the network account settings for backups and sync through that account. Older encrypted backups can be opened with their previous password.
- **Sync files.** The sync page has a separate entry for viewing the file list.
- **Import an SMB address from a file.** Load an `smb://` address from a UTF-8 text file. An example appears below the address field.
- **Anonymous SMB access.** Enter just the folder address when the server allows guest access.
- **SMB connection fix.** Fixed an issue that could immediately report a network error or timeout when connecting to a network folder.

### Settings and updates

- **Wrap settings navigation.** Enable arrow navigation from the last item on a page to the first, and back.
- **Numeric settings by remote.** A short press changes the value by one step. Holding the button updates the value in the row, and releasing it applies the appearance change.
- **On-screen keyboard.** Fixed the keyboard reopening and the cursor position resetting while editing.
- **App updates.** The installed version, update checks, and available update actions are grouped together. If a manual check finds an update, focus moves to Install while it is still on the check button.
- **Take a screenshot from settings.** The screenshot settings page has a capture button that uses the selected folder and delay. A configured local ADB connection is required.
- **Memory and maintenance.** Image limits moved to the main Memory settings page, and Maintenance appears above Memory.
- **Open Android Accessibility.** When the firmware lacks a direct shortcut, the launcher opens the main Android settings.

## v1.9.0-test.11 — 2026-12-06

### Backup and synchronization

- **Connecting to Samba / SMB.** Fixed an issue that could make the launcher immediately report a network error or timeout when connecting to a network folder.
- **Anonymous SMB access.** Turn on “Anonymous access” in the connection settings and enter the folder address. This mode works when the server allows guest access.

## v1.9.0-test.10 — 2026-12-06

### Backup and synchronization

- **Updated settings and setup wizards.** The separate backup and synchronization pages show the last result and let you start a backup or sync. Automation settings, storage, files, and setup are grouped below. The backup wizard has three steps, and the sync wizard has four, including the first sync.
- **Network account management.** In storage settings, you can select a saved account or create one, name it, and check the connection before saving. Saving returns focus to the account in the list. Leaving with unsaved changes opens a confirmation.
- **Backup password per account.** Set the password in the network account settings. Backups and synchronization through that account use the same password. Previous passwords can still unlock older encrypted backups.
- **Import an SMB address from a file.** The address field has a format example and an import button below it. A UTF-8 text file containing one `smb://` address fills the field so you can review and edit it.
- **Synchronization files.** The file list has its own entry on the synchronization page.

### Top panel

- **Top panel height.** Choose the height in the appearance settings. The panel contents and the information block on the wallpaper adapt to the selected height.

### Settings and remote

- **On-screen keyboard.** Fixed the keyboard opening twice and the cursor being reset when editing text with the remote.
- **Installing updates.** When a manual check finds an update, focus moves to the install action if the check button still has focus.

## v1.9.0-test.8 — 2026-12-05

- **A small New Year’s gift has been added**. You can already find it and turn it on in Settings. Well done if you find it! Everyone else will see it closer to the New Year.

### Wallpapers

- **Lightning on regular wallpapers.** With weather animation enabled, lightning appears over photos and gradients during thunderstorms.
- **Shooting stars on regular wallpapers.** Meteors appear on clear nights, at different times and along different paths.
- **More varied precipitation.** Raindrops and snowflakes move at different speeds and along different paths. In rain, downpours and sleet, individual particles reappear independently.

### Fixes

- **Night mode in the All apps window.** Opening the list over another app no longer applies dimming and the color filter twice.
- **Ratings in the NUM feed.** When NUM repeats the rating at the start of the genre field, the card shows the rating once and keeps the genre name.

## v1.9.0-test.7 — 2026-12-05

### Panels and remote

- **All apps opens over the current window.** Open the app list from Settings over the current app using an assigned remote button or Android's system command. Back returns to that app.
- **Quick actions in the Quick Settings panel.** The lightning button is visible by default. You can hide or move it in the panel layout settings. Both panels share the same configured actions. Refresh wallpaper is available from the home screen.
- **Remote key filtering on demand.** The accessibility service enables filtering when remapping or the Home button override is active, or while learning a button or recording a key report. The Home button override is off by default.

### Wallpapers

- **Timed rotation for videos from a folder.** Enable Change videos in the source settings to loop each clip until the shared rotation interval ends. By default, the next clip starts when the current one finishes.
- **Smooth transitions between videos from a folder.** The outgoing clip's last frame stays visible until the next clip produces its first frame, then fades out.

### Weather

- **Weather icon size.** Choose a scale from ×1.0 to ×2.0 in steps of 0.1 in the weather format settings. This also applies to the wind arrow.
- **Consistent cloud size in precipitation icons.** A rain cloud is now the same size as a regular cloud. Raindrops appear below the text baseline.

### App feeds

- **Genre display setting.** You can hide the genre across all feeds in the section. KinoTrend genres are now supported.
- **Rating format.** Choose `7.4/10`, `★ 7.4`, or `7.4`. Five-point ratings from NUM and KinoTrend are converted to ten-point ratings. Percentage ratings include a `%` sign, and numbers with an unknown scale are shown as provided.

### Home screen and memory

- **Lower memory use in the background.** The hidden home screen releases some cached images while keeping visible tiles loaded for a quick return.
- **Home screen unloads in memory-saving mode.** After six seconds in another app, the hidden home screen unloads. A quick return keeps it in memory. After unloading, covers may take a little longer to appear.

## v1.9.0-test.6 — 2026-12-04

### Wallpapers

- **Aerial Views video wallpapers.** Online wallpapers offer Apple Aerial, Amazon, Robin Fourcade, and a mixed collection. Videos play without sound, pause when you leave the home screen, and can be frozen, changed manually while staying frozen, or saved to Downloads. A temporary network error triggers a retry. If the new video fails to download or play, the previous wallpaper stays in place.
- **Weather animation on regular wallpapers.** Photos and gradients can show rain, snow, and sleet based on the current weather. The option is under Home screen → Background → Wallpaper display and works independently of the weather widget.

### Weather

- **Chance of precipitation.** The forecast shows it when the provider supplies it. Today’s chance of precipitation can also be added to your custom weather text.
- **Wind direction.** The forecast menu has an arrow showing which way the wind is blowing. You can also add it to your custom weather text.
- **Icon size.** Icons in every set now scale with the weather text font and size.

### Home screen and feeds

- Saved tiles can receive focus and launch while the app list is being refreshed in the background. Visible artwork appears sooner on a cold start.
- Feeds load sooner on the first read. When you return quickly to the home screen, cards that have already loaded are retained.
- The gaps between the backgrounds of app sections, feeds, and Continue Watching are now consistent.

### Widgets and settings

- On launch and when returning to the home screen, the remote battery widget shows the last verified reading while a fresh reading is retrieved.
- Pressing HOME again on the open home screen keeps the widget readings and avoids another refresh.
- Remote battery settings are grouped into display, source, and low battery.
- Maintenance now appears above Memory in the launcher settings.

### ADB

- If the button remapping service is selected in Accessibility but has not connected, recovery via local ADB can begin after three seconds on the open home screen.

## v1.9.0-test.5 — 2026-12-03

Full list of changes since `v1.9.0-test.3`.

### Home screen and feeds

- Smooth scrolling is restored in app rows, app feeds, and Continue Watching. Under Settings → Home screen → Focus and animation → Motion, you can independently enable smooth horizontal scrolling and smooth vertical scrolling between sections. Each direction has four speeds: ×0.5, ×1, ×1.5, and ×2.
- NUM ratings and five-point ratings are converted to a ten-point scale, such as `7.0/10`. Percentage ratings are shown as `95%`. Ratings with an unknown scale are hidden.

### Wallpapers and weather

- When online wallpapers, day and night images, slideshows, or photos in a folder change, the previous image fades out as soon as the next image is ready to fade in. In memory saver mode or when system animations are disabled, the image switches as soon as it loads.
- When you return to the home screen, the adaptive landscape keeps showing the latest valid weather effects while it refreshes.

### Widgets

- After a pause, the network speed and CPU usage widgets keep showing the previous reading while gathering a new pair of measurements.

### Android TV settings

- When the firmware cannot open Accessibility directly, CuteLauncher opens the main Android settings so you can select Accessibility there.

## v1.9.0-test.3 — 2026-12-02

### Home screen and apps

- In Favorites and custom sections, use “Replace in section” to swap a tile for another installed app. Both apps stay installed. In manually ordered sections, the new tile takes the previous tile’s place. Replacing an installed app with a file is now called “Replace from APK”.
- Android’s system “All apps” action opens the corresponding section in CuteLauncher and focuses its first tile. If the section is hidden, it stays visible until you leave it.
- The selected card stays visible when scrolling feeds quickly with the arrow buttons.

### Settings and remote control

- The Updates page groups the installed version, check status, and actions for an available update in one block.
- A short arrow press changes a numeric appearance setting by one step, and a short OK press toggles a setting once. Holding an arrow updates the number in the row, and the appearance changes when you release it. The selected number stays visible while saving, and whole numbers no longer display an extra `.0`.

### Wallpapers and weather

- When the TV wakes up, it shows the last weather reading if it was received within the past 12 hours. If the refresh fails, the previous reading is hidden until a refresh succeeds.
- Clouds and precipitation move more smoothly in the animated realistic landscape. Brightness for this landscape is capped at 100% while animation is enabled.
- Light and moderate rain in the realistic landscape uses rounded drops with highlights. In downpours and thunderstorms, drops fall faster and straight down, while the wind still moves the clouds.

## v1.9.0-test.2 — 2026-12-02

### App replacement

- Hold OK on a tile, choose Replace, and select an APK. After confirmation, local ADB removes the previous app and its data and installs the selected APK. The new app takes the previous app’s places in manually ordered sections.

### Wallpapers and weather

- You can freeze the current online wallpaper across restarts, change it manually while keeping it frozen, or save it to Downloads while offline.
- In the realistic landscape, wind moves clouds over the mountains. The sky shows through gaps in light cloud cover, and clouds grow thicker and darker during downpours and thunderstorms.
- Six-pointed snowflakes vary in size and fall at different speeds. During sleet, raindrops fall among the snowflakes.
- Added wttr.in as a weather source. It requires no key and shows current conditions and a three-day forecast including today.

### Remote buttons and battery

- For play/pause, stop, track changes, seeking, and recording, you can assign a standard Android media command or a button press through local ADB.
- When you return to the home screen, the remote battery widget shows the last known percentage while it refreshes in the background.

### ADB connections

- Background polling, manual operations, and fast remote button presses use separate connections. When ADB mappings are active, the launcher opens the fast button connection in advance so presses can go through while polling or a long manual command is running.
- Persistent sessions for background and manual operations can be configured independently under ADB Connection. Both are on by default. In the remote settings, you can open a separate connection for each ADB call.

## v1.9.0-test.1 — 2026-11-30

### Remote button mapping

- Short presses and holds can each run a sequence of up to 10 steps. Steps can be edited and removed individually. Ignore Button is available as a single action.
- Added pauses from 0.1 to 120 seconds, directional buttons and OK, and audio, channel, and player commands. Mappings can open system settings for network, Bluetooth, display, sound, apps, storage, accessibility, and captions. Availability depends on the firmware, and some commands require local ADB.
- The wide action picker shows categories and commands side by side, with a Save button to confirm the choice. Configure pauses, webhooks, and ADB commands in the same picker. Actions that require ADB are marked in the list.
- The remapping switch, assignments, and accessibility status are grouped together. The assignments list opens in the intended order with focus already set.

### App channels and settings

- App channels can be renamed. App names in channel titles can be hidden globally or configured per channel. Unavailable channels stay in the ordering list while their visibility is enabled.
- The preview scrolls to the channel being edited. Appearance settings for App Channels and Continue Watching are grouped, and tile glow stays visible with the gap below titles set to zero.
- An optional wraparound setting lets you navigate between the first and last items on a settings page with the arrow keys. Image limits are now available on the main Memory settings page.
- Screenshot settings now include a Take Screenshot button. It uses the selected folder and delay and requires configured local ADB.

### Remote battery and sleep timer

- The battery menu shows eight weeks of remote battery history. Once enough readings are available, it shows the average weekly drain and estimated time until the battery runs out. History is stored separately for each remote.
- Fixed battery readings for remotes with the Keyboard suffix in their names.
- A remote button can start the sleep timer using an interval from the widget, including as a step in a sequence. The timer cancels when the TV enters standby. On compatible TCL TVs with local ADB, the timer can also put the TV into standby from Audio Only mode.

## v1.8.7 — 2026-11-29

### Adaptive landscape

- The landscape reflects different amounts of cloud cover and precipitation. Drizzle, heavy rain, sleet, and blizzards have been added. When the weather source reports wind speed, it affects cloud movement and the angle of precipitation.
- During thunderstorms, the sky darkens and lightning flashes when animation is enabled. A rainbow may appear if the sky clears after rain and the sun is low, with Time of Day and Rain and Snow enabled.
- After showing a full day, the demo shows weather effects by season. Each season starts with a clear landscape.

### Home screen and remote

- The Gap Below Title setting reduces the space between a section title and its tiles from 8 to 0 logical pixels. Set the gap for all sections or for a specific section, including App Channels and Continue Watching.
- The Take Screenshot remote action lets you choose a folder and set a delay of up to 30 seconds. PNG files go to Downloads by default, and the notification shows the full file path. Screenshots require configured local ADB.

## v1.8.6 — 2026-11-27

### Remote battery

- Auto selects a device whose battery level can be read. Remotes take priority over keyboards.
- You can pin a device manually. An X appears when the pinned device disconnects, and reading resumes when it reconnects.
- Press the battery icon to see the device name and its Bluetooth address when available. In the same menu you can switch devices or open settings with the gear. The top bar and quick settings panel can be enabled separately under Placement.
- The icon fills to match the battery level. You can hide the percentage. A separate switch enables the low-battery color warning. The default threshold is 10%, and it can be set from 1% to 30% in 1% steps.

### Diagnostics

- Basic and extended reports keep the placement, latest reading, and most recent error of widgets on the top bar and quick settings panel. The quick panel summary survives closing the panel.
- Remote battery diagnostics show the selection mode, device names and types, matches with paired BLE devices, and read attempts. The most recent attempt without a percentage is kept alongside the latest reading.

## v1.8.6-test.1 — 2026-11-27

- Basic and extended reports now include a widget summary for the top bar and Quick Settings. It shows placement, the latest result and the latest error. The Quick Settings summary is saved when the panel closes.
- For the Remote Battery widget, the report shows Bluetooth permission, the source of the battery percentage and why a reading could not be obtained. For example, it shows whether the launcher found a matching remote and whether the Bluetooth read succeeded.

## v1.8.5 — 2026-11-26

- The Remote Battery widget now shows the percentage for compatible Bluetooth remotes when Android appends a button group label to the device name.

## v1.8.4 — 2026-11-26

- Added a Remote Battery widget that can be enabled separately for the top bar and Quick Settings. The battery percentage is available on compatible remotes. Reading it over Bluetooth on Android 12 and later may require the Nearby devices permission.
- The Volume and Audio Output widget can show both values, volume only, or output only. The widget and the volume overlay have separate settings sections.
- Fixed HDMI audio output detection on Formuler boxes. The built-in audio output is now labeled Speakers.
- Widget text and icons are vertically centered in the top bar and Quick Settings.
- Fixed detection of the Live TV and Guide buttons when setting up button mappings on DEXP remotes.
- Fixed clipped glow on app tiles and dark corners around transparent icons when tiles are filled using the edge color.

## v1.8.3 — 2026-11-25

- Enabled feeds stay on the home screen when their app tile is hidden. Each feed's visibility is controlled in the feed settings.
- App feeds and Continue Watching let you choose the scrolling mode for long card labels. By default, text scrolls in a continuous loop. In Restart mode, the label returns to the start after a two-second pause.

## v1.8.2 — 2026-11-24

### Home screen and settings

- Section creation and editing now share a layout. New sections can start hidden, with a choice of sorting and layout. The name of an existing section stays in the header while scrolling and can be changed with the pencil icon. Sections and order shows each chosen icon, including for hidden sections.
- Shared section appearance has its own menu entry. Home screen behavior groups buttons and focus separately from system tiles. The hint in the section list changes when reordering starts.
- App Channels settings now give channel order, limits and appearance their own entries. Visibility and order can be changed with the remote in a single list, including for unavailable sources. The list refreshes when opened, and focus stays on a channel after changing its visibility.
- The Watch Next editor now has a visibility switch that keeps the section's position. Participating apps, limits, card settings and appearance are available from one menu. You can also grant Watch Next access there and restore hidden cards from section settings.
- Fixed moving channels and items with the remote. On-screen hints show which buttons change the position and finish the move.
- The gear icon in the top bar uses the accent color when an update is available. When there is no update, the settings header offers a shortcut to support the developer.
- The app list has labeled tabs, and the add-to-section dialog marks hidden sections. The saved choice is highlighted when selecting a language, gradient or auto-launch target.
- Top bar and Quick Settings group item visibility and order on a single page for each panel. The top bar stays visible while you adjust widget placement. Input settings are grouped by display, HDMI-CEC and individual inputs. Sleep timer intervals are grouped into visible and hidden lists.

### Memory and artwork

- Launcher Settings now has a Memory page with separate limits for feed artwork and app icons and banners. You can preload 16 or 32 cards in the active row, clear RAM when leaving the launcher and restore the default limits.
- App Channels and Watch Next now have separate memory and disk caches for artwork. The disk cache reuses downloaded artwork when you scroll back. The Memory page shows cache sizes and lets you clear the disk cache separately.
- Memory Saver uses fixed limits, prepares cards in neighboring feeds closer to when they appear and loads the realistic landscape image at a lower resolution. Turning it off restores your settings.

### Remote and fixes

- A screenshot action is available for remote buttons. With local ADB configured, screenshots are saved in Downloads.
- You can assign a button to open Quick Settings directly from the panel's settings page. Button mappings and other features that require access lead to the shared ADB Connection and Accessibility pages and return to the original setting. The Accessibility page can open Android settings or enable the CuteLauncher service through authorized ADB.
- The built-in Open Apps panel checks local ADB and the accessibility service before opening. If access is missing, it shows what to configure. CuteLauncher appears last as a switchable entry and is protected from being closed.
- The network widget settings show the connection type and whether internet access is available. The indicator can be enabled separately for the top bar and Quick Settings.
- Manual import replaces the current layout with the one in the file, and missing or invalid settings can return to their defaults. If auto-launch settings or button mappings cannot be read, changes are blocked until a retry succeeds.
- Clearing a diagnostic report during an active recording now asks for confirmation. Pressing Back keeps the recording running.
- Diagnostics can show the results of individual compatibility checks. App maintenance uses clearer section names and provides a direct entry to the preinstalled app list. File selection and built-in file browser settings have separate entries.
- Fixed link traversal when scanning the wallpaper folder for images. Links outside the folder and circular links are skipped.

## v1.8.1 — 2026-11-22

- When home screen recommendations refresh, a card keeps its artwork, title and action until the replacement artwork loads. The row no longer flashes placeholders as recommendations change.
- Fixed compact section spacing with tile glow enabled. The spacing now changes at every slider step.
- Local ADB works on TV boxes where the ADB service runs as root. When it connects this way, the launcher warns about the risk of leaving root ADB debugging enabled.
- The diagnostics dialog now clarifies what the extended report contains and where to send the file.

## v1.8.0 — 2026-11-20

### Settings and home screen

- Redesigned the settings menu. Language and appearance are grouped together, widgets and panels share a section, and backup, sync, export and import are available in one place.
- On startup, the home screen uses the saved section layout while Android refreshes the app catalog. Tile images are cached. Fixed banners disappearing after a cache cleanup and reduced memory use when returning home.
- Tiles can use an installed APK icon pack. Apps without a matching icon keep their regular image. Section titles can show icons, and sections can use tighter spacing.
- The Back button can return to the first card in a section or move up through sections one at a time. Both options work in feeds and Watch Next.
- Long feed captions scroll when focused, and two lines can scroll together. Opacity controls share a scale from 0% (fully visible) to 100% (fully transparent). Inactive feeds within a group can use this setting. Section previews respond immediately to visibility changes, and the Medeo fonts were updated to 1.1.0.
- Buttons on the app information card can be reordered or hidden. Local ADB can check app status and restart an app once it has stopped successfully.

### Wallpapers, weather and widgets

- A single folder source handles photos and videos on the TV or a USB drive. It supports subfolders, configurable photo timing, sorting by name or date, shuffle and manual advance. Videos play without sound. Existing folder settings are migrated automatically.
- Online wallpapers transition smoothly once the new image has decoded. Scheduled downloads wait if the launcher is busy. The previous video is now released when checking a new file. On compatible devices, the launcher tries another way to display the video if playback fails.
- Adaptive landscapes can use a selected source for sunrise and sunset or times set manually. The fallback sunset calculation has been fixed.
- Auto weather switches between MET Norway, Open-Meteo and Gismeteo. City search checks the built-in catalog first, then GeoNames. Coordinates can be entered manually for weather and night mode. The weather format editor supports line alignment, placeholders for missing readings and notes on data availability.
- Night mode calculates sunrise and sunset offline once a location is set. Scheduled backlight levels range from 0% to 100% in 10% steps.
- Persistent top-bar widgets appear with the clock, and conditional icons appear after a status check. The System widget can show CPU temperature on compatible devices, including through configured local ADB. The Wi-Fi summary shows the channel when it is known.
- Media volume and the active sleep timer can appear over other apps, with separate position and appearance settings. The timer hides in CuteLauncher and fits its full text. The volume indicator keeps the same width as the value changes.

### Remote and device controls

- The top bar can show a Quick Actions menu with a configurable list and order. The menu can launch the system screensaver on compatible firmware and manually advance to another wallpaper or file in a folder.
- Sleep puts the device into standby, including for older shutdown mappings. Full shutdown is available with confirmation through local ADB in Quick Actions and remote mappings. ADB reboot can be assigned with confirmation or as an immediate action.
- Remote buttons can toggle night mode, open the TV guide on compatible TCL devices, or run an ADB shell command entered manually or loaded from a `.sh` file. The built-in Black Screen action remains available. Mappings for the third-party Black Screen app have been removed.
- ADB settings can make CuteLauncher the home app or restore the previous launcher. CuteLauncher checks which app Android actually selected. A separate button opens Android's default home app settings. The ADB connection check retries after an interrupted handshake.
- Fixed autostart after sleep when the launcher is recreated, and opening an app from a notification in the remote quick settings panel. If Android's notification settings are unavailable, the launcher tries to open the system app information page. Opening quick settings successfully from the remote no longer shows an extra toast.

### Backup and sync

- Backup and sync have separate setup wizards, accounts and settings, including separate encryption passwords. Yandex Disk supports code-based sign-in, and Samba network folders support SMB 2/3.
- The sync wizard can select entire subgroups or individual settings. During the first exchange, it explains how to apply, replace or merge settings. Sync files can be managed in the launcher. Back returns from the storage page to the wizard.
- Fixed settings transfer during a full sync. Canceling before changes are applied preserves recent local edits, and repaired sync history persists across restarts. Restoring a backup removes unused imported banners.
- Resetting appearance restores button sounds, section titles and the startup landscape. Resetting one local background source preserves files used by other sources.

### Updates, diagnostics and fixes

- A compatible update appears at the top of Settings with its version, and release notes are available in the update section. With the prerelease channel enabled, the launcher finds the next test version. Update and About dialogs offer support QR codes, and About also offers QR codes for the repository and the 4PDA discussion.
- Recents shows total RAM use, estimated memory use per app and an unloaded status. The memory screen works without ADB. You can create a standard report or start, stop and export an extended diagnostic recording.
- Fixed the cover download queue stalling after HTTP errors and timeouts. Reports show download stages, HTTP statuses and data sizes. Reduced background checks for network traffic, the brightness schedule and Watch Next, reduced memory use when creating a standard report, and fixed a memory leak in the clock animation.
- In the built-in file browser, Left opens the parent folder and Right reveals a long name. Improved HDMI audio output detection on Android 11–12 and added missing translations for system screens.

## v1.8.0-test.14 — 2026-11-19

**Pre-release.**

- Redesigned the settings menu. Language and appearance are grouped together, and widgets and panels share a section. Backup, sync, export and import are now in one place.
- The update and About screens now offer a “Support the developer” button with QR codes for CloudTips and YooMoney. The About screen also has QR codes for the public repository and the 4PDA discussion.
- The Wi-Fi summary shows the network channel when available. Fixed autostart after sleep when Android recreates the launcher.

## v1.8.0-test.13 — 2026-11-18

**Pre-release.**

- Remote button settings now include a dedicated action for opening the TV guide on compatible TCL TVs.
- You can assign a custom ADB shell command to a remote button. Enter the command manually or import it from a `.sh` file.
- The ADB connection check retries if the connection drops during the handshake.
- The volume overlay keeps the same width as its reading changes.
- Resetting appearance restores the defaults for button sounds, section headings, and the initial landscape. Resetting an individual local wallpaper source preserves files used by other sources.

## v1.8.0-test.12 — 2026-11-17

**Pre-release.**

- Tapping a notification in the remote quick settings panel opens its app again. If Android cannot open the launcher's notification settings, CuteLauncher tries to open its system app info page.
- Cancelling sync before changes are applied preserves recent local edits. Repairs to damaged sync history persist across restarts.
- After restoring a backup, the launcher removes old imported banners that are no longer in use.
- The launcher performs fewer background checks for the data usage widget, the Continue Watching row, and scheduled brightness. The top bar and quick menu share data usage requests, and Continue Watching cards refresh when their content changes.
- Fixed automatic online wallpaper rotation. If the launcher is busy when a wallpaper change is due, the scheduled download waits its turn.

## v1.8.0-test.10 — 2026-11-16

**Pre-release.**

- You can hide and reorder buttons in an app's details panel. Open the settings using the gear in the panel or go to Settings → Home screen → App info settings. You can also enable a status check over local ADB when opening the panel.
- The app details panel now has a Restart action. When the app can be opened, the launcher starts it after confirming that it was stopped over local ADB.
- When a compatible update is found, its version appears at the top of Settings. Select that entry to open Updates, where you can read What's new before installing.
- Diagnostics offers a standard report and extended recording. Start recording before reproducing an issue, then stop it manually or create an extended report right away.
- Six icons are now available for section headings: Weather, Reading, Kids, Smart home, Travel, and Podcasts.
- Fixed app banners disappearing after the cache is cleared when returning to the home screen. Reduced memory use when repeatedly returning to the home screen and when generating a standard report.
- Fixed how the previous video wallpaper is released when checking a new file. Video wallpaper compatibility depends on the device firmware and decoders. Use H.264 in an MP4 file for better compatibility.

## v1.8.0-test.7 — 2026-11-15

**Pre-release.**

- Add Quick Actions to the top bar using the lightning button. Choose which commands to show and put them in the order you want. From the menu you can start the system screensaver on supported firmware and manually switch the wallpaper or play the next video from a folder.
- Sleep puts the device in standby. A separate command now shuts the device down completely after confirmation and requires local ADB to be configured. The command is available in Quick Actions and remote button mappings. Existing power-off mappings keep their behavior and now appear as Sleep.
- You can map a remote button to toggle Night Mode. Press it again to restore the previous state. The saved filter and schedule settings are preserved.
- Section appearance settings now let you choose a heading icon for built-in and custom sections. For App Feeds, the setting applies to all feeds.
- Adaptive Landscape lets you choose the source of sunrise and sunset times or set them manually. The fallback sunset calculation has been fixed.
- Opening Quick Settings successfully with a mapped remote button no longer shows an extra toast.

## v1.8.0-test.3 — 2026-11-13

**Prerelease.** Video playback from a folder still needs testing on a TV.

- Added video wallpapers from a folder on the TV or a USB drive. Videos loop without sound. You can play them by name, by modification date, or in a random order without repeats within each cycle, and skip to the next video manually.
- Appearance settings now use a consistent transparency scale. At 0% an element is fully visible, and at 100% it is fully transparent.
- General section settings now let you apply transparency to inactive feeds within the selected group. The current feed stays fully visible.
- Fixed update detection between prereleases. The launcher now offers the next test version when the prerelease channel is enabled.

## v1.8.0-test.2 — 2026-11-13

**Prerelease.** Some new features are still being tested. If you are unsure, wait for the stable release.

- The Back button can return to the first card in the current section or move up through sections with repeated presses. This also works in recommendation feeds and Continue Watching.
- The System widget shows CPU temperature on compatible devices. A separate switch displays it in the top bar. If direct readings are unavailable, the widget can use an existing local ADB connection.
- Always-visible top bar widgets appear alongside the clock at startup. Icons that depend on connectivity or another condition appear once that condition is confirmed.
- Improved cold startup. App card artwork is cached. Fixed duplicate images in memory and a memory leak in the clock animation.
- One button in ADB settings sets CuteLauncher as the home screen and lets you restore the previous launcher. The app checks which launcher Android selected. A separate button opens Android's default launcher settings.

## v1.8.0-test.1 — 2026-11-12

**Prerelease.** This version includes new features, some of which have not yet been fully tested. Based on current checks, we do not expect critical issues. If you are unsure, skip this release and wait for the stable version.

- Backup and synchronization now have separate setup wizards, accounts, and settings. Added Yandex Disk with code-based sign-in and Samba network folders (SMB 2/3). Backup and sync files can use separate encryption passwords.
- Fixed settings transfer in full synchronization. The wizard lets you enable entire subgroups or individual settings. On the first exchange it explains how to apply, replace, or merge settings from storage. Added sync file management. Pressing Back on the remote returns from storage settings to the wizard.
- Weather defaults to Auto mode and switches between MET Norway, Open-Meteo, and Gismeteo. City search checks the built-in catalog first and then GeoNames. Weather and night mode accept manually entered coordinates. The format editor adds line alignment, dashes for missing values, and explanations of data availability.
- Night mode calculates sunrise and sunset offline after a location is set. Scheduled backlight levels range from 0% to 100% in 10% increments.
- Media volume and the active sleep timer can appear over other apps. Each indicator has independent position and appearance settings. The timer hides in CuteLauncher and widens its single-line overlay to fit the full text and icon.
- Standby and restart can be mapped to the remote with confirmation or immediate execution. Restart requires configured ADB. Mappings for the third-party Black Screen app have been removed. The built-in Black Screen action is available.
- Long captions in app feeds and Watch Next scroll while focused. When needed, both lines scroll together. The switch is in the section appearance settings. Section previews react immediately to visibility changes. Medeo fonts were updated to 1.1.0.
- Fixed the cover loading queue getting stuck after HTTP errors and timeouts. Diagnostic reports now include loading stages, HTTP status, bytes received, and network events without storing full image URLs.
- Recents now shows overall RAM usage, per-app memory estimates, and a separate “Unloaded” status. The CuteLauncher Memory page works without ADB and shows measurements and caches. The chart and technical figures are available under Advanced diagnostics.
- In the built-in file browser, Left opens the parent folder and Right expands a long name. Improved HDMI audio output detection compatibility on Android 11–12 and added missing translations for system screens.

## v1.7.5 — 2026-11-11

- Added “App permissions” under “Launcher and TV control”. With local ADB configured, you can grant a user-installed app supported permissions for autostart and background activity, and enable or reconnect its accessibility service. System apps are excluded.
- Added automatic recovery of granted access and the accessibility service when disabled. To disable it permanently, turn off “Restore when disabled” or select “Disable service and recovery”. The app card refreshes after actions; available permissions depend on the firmware.
- Fixed the initial sync when settings differ: you are asked which settings to keep both when enabling sync and when refreshing once with sync disabled. After changing the mode, storage, folder, or sync scope, enable sync again. Cancel and Back cancel the exchange.

## v1.7.4 — 2026-11-10

- Clock, date, and weather settings are grouped in one section. The top bar and wallpaper share formats and can be styled separately. Date format previews use the current date. New installations default to a short date format with the weekday.
- Pressing Back in the date and weather format editors now asks for confirmation. Fixed Gboard language switching in the weather editor.
- Focus moves directly to cards when quickly moving between home screen feeds. If artwork fails to load, the launcher retries while the card remains active.
- Fixed button focus indicators across dialog styles and preserved focus when settings refresh. The section editor now opens on the right. The preview stays in place when settings open on the left.
- The night mode accent highlights the moon icon. It is enabled by default on new installations.
- Improved detection of active Bluetooth audio on Android 9–12 and HDMI ARC on Android 11–12. Fixed a crash when selecting HDMI ARC on Android 11. System settings and input switching depend on the firmware.
- Remote mappings pause while testing buttons. After capturing a button, focus moves to OK. If a mapped action fails, the launcher explains why.
- When resuming sync with a conflict, you can choose which settings to keep. Restoring and syncing settings preserve local app launch counts.
- Updated app dependency information in the TV cleaner for supported firmware. The system file browser is now called External file browser in settings.

## v1.7.2 — 2026-11-09

- You can navigate the home screen as soon as it opens. Static placeholders appear in place of tiles and cards while artwork and data load. Focus and scroll position are preserved as content loads. Previously loaded cards stay visible if a refresh temporarily fails.
- App feeds and Continue Watching can each use their own appearance, the shared tile settings, or the appearance of a specific app section. Captions can be configured separately. Inactive section opacity now applies to feeds and Continue Watching as well.
- Artwork is back in Continue Watching. Covers show the app icon and name, along with a progress bar when progress data is available. Feed cards can show the year, rating, genre, duration, or channel name below the title.
- The maximum number of cards in each feed can be set from 20 to 50. Feeds scroll smoothly with the arrow buttons, and Back can be configured to return to the first card in the current feed.
- Empty feeds, feeds with no available cover art or thumbnails, and the TCL system Favorites feed are hidden from the home screen and feed picker. A feed returns with its previous setting when its artwork becomes available again. Uninstalling an app also removes its feeds from the saved selection.
- When you enable or disable a feed, focus stays on its toggle. The arrow buttons follow the new order of settings. The home screen scrolls smoothly to empty sections, where OK opens section settings.
- Opening settings for a visible section scrolls the home screen to that section so you can see appearance changes immediately. Exiting restores the previous position.
- Remote button remapping now supports switching to a specific HDMI input, opening live TV, toggling media mute, and opening network or Bluetooth settings. The picker is more compact, actions are grouped by category, and long names wrap at word boundaries.
- A remote button can now trigger the built-in Black Screen, the native Audio Only mode on compatible TCL TVs, or toggle the paid Black Screen app.
- An optional accent fill highlights the Night Mode button in the top panel while the mode is active.

## v1.7.1 — 2026-11-08

- Added shared and per-section title size settings, from 12 to 40.
- Fixed accent colour updates: open panels now apply a newly selected colour immediately.
- Remote instructions stay pinned to the bottom of settings and remain visible while scrolling. Compact text fits in at most three lines.
- Updated the first-run profile: Standard style, Medeo Sans, an orange accent, tile labels off, spacing of 6, and enlarged tiles with glow. Updating preserves existing settings, including earlier defaults that were never selected manually.
- Reduced APK size without removing landscapes or fonts. Universal now contains ARMv7 and ARM64; a separate APK is available for x86_64.

## v1.7.0 — 2026-11-08

- Redesigned settings: long pages are divided into related groups. Added Accent strip and Shared surface group styles.
- Added the Calm interface style. Improved readability, highlighting, and remote navigation.
- Added custom app names and an option to align section headings with tiles.
- Added independent clock, date, and weather appearance profiles for the top panel and wallpaper, including formats, fonts, colors, and icons.
- Added horizontal and vertical offsets, size, and alignment for the wallpaper information block. Layer settings apply to the entire block; the menu automatically chooses the side with less overlap.
- Added a weather text editor with previews for the panel and wallpaper, insertion of weather fields at the cursor, and reset to the default template. It supports custom text, a line break, temperature, feels-like temperature, city, description, wind, humidity, and warnings, with remote navigation and on-screen keyboard support.
- Added seven weather icon sets, separate text and icon colors, and feels-like temperature in the forecast.
- Added a custom Open-Meteo server option with address and token import from files, along with OpenWeather and Yandex API key import.
- Added an experimental Gismeteo source with forecasts for up to seven days; it is not intended for regular use.
- Added a preferred file manager setting. The built-in browser now offers starting folder, sorting, hidden file, and file information options, and remembers visited folders.
- Added switching of font family and style with the arrow buttons directly in the settings row.

## v1.6.12 — 2026-11-08

- Long settings pages now use consistent groups with clear headings. Related controls stay together, while short menus keep their simple layout.
- Added a shared choice of group appearance: Accent strip or Shared surface (the default).
- Group appearance applies to home and panel settings, weather, night mode, brightness, notifications, KVN, startup, Continue watching, the file browser, button mappings, and backups.

## v1.6.11 — 2026-11-06

- Redesigned clock, date and weather settings with independent panel and wallpaper profiles, a shared preview, and sections for formats, position, fonts, colors and layers. Existing settings are preserved.
- Weather editing now offers presets and saves the template, units and warnings together. Back discards the entire draft.
- While editing wallpaper information, settings automatically move to the side with less overlap. This option can be disabled.
- Grouped date and weather use two rows in total in the top panel. Saved weather line breaks remain available in other layouts.

## v1.6.10 — 2026-11-05

- Top bar and background clocks can use one color or separate colors for hours and minutes. The colon can also be hidden.
- Scrollbars have three modes: always hidden, visible while scrolling, and always visible (the default).
- Redesigned the app details panel. Information, status, and actions have separate sections, and the status check is started manually.
- Fixed remote navigation between Add section and Reset settings. Long settings lists begin scrolling as focus approaches the middle of the screen.
- The NAS setting is unavailable on devices without NAS support.

## v1.6.9 — 2026-11-04

- Added NAS and USB storage indicators to the top bar and quick settings. NAS is available on compatible Formuler firmware.
- Added a volume refresh interval setting: from 1 to 10 seconds, with a default of 3 seconds.
- Application information now lists the sections containing the app, including hidden sections.
- Panel tooltips can now be toggled and are disabled by default.
- Added an option to turn off always-visible scrollbars.
- Fixed the custom date format editor: the input and preview stay above the keyboard, and Done moves focus to the dialog buttons.
- Fixed wallpaper slideshow transitions: the previous image stays on screen until the next one is ready.
- Removed the overall App Feeds heading from the home screen; the section name in settings is now fixed.
- Tidied up the System and Network widget menus.
- Remote control instructions in settings are now visible without expanding help.
- The presence of Google Cast alone no longer blocks disabling the stock launcher.
- Expanded service and network error diagnostics, including the HTTP status code when an update check fails.

## v1.6.8 — 2026-11-04

- Added NASA APOD as an online wallpaper source — the astronomy picture of the day.
- Added a custom date format with a preview and a format reference. Weather settings moved to the main Clock, date and weather page.
- Background clock, date and weather can now be placed independently above landscape mountains and weather effects.
- Added a configurable update interval for the System widget. The network menu now groups IPv4 and IPv6 addresses separately.
- Added Turn off TV and Restart TV actions to the remote button remapper. Turning off puts the device into standby; restarting requires configured ADB. Assigned power actions run without an additional confirmation.
- Added Google Drive Client ID and Client Secret import from JSON. Redesigned the connection page with a separate account status card and a reconnect action.
- Separated manual settings synchronization from full backup management. Backup names include the device model and ID, and the list identifies backups from the current TV. The ID persists across a normal reinstall with the same signing certificate; old backups remain accessible.
- Scrollbars in settings and menus stay visible while content overflows. Fixed nested top panel menu sizing and focus restoration when managing backups.
- Restored fitting app icons in full as the default while preserving user-selected modes. Improved navigation to file permissions on Android TV 12.

## v1.6.7 — 2026-11-03

- Added a download and upload speed widget with a configurable refresh interval. It can be enabled in the top bar and quick settings panel.
- Grouped network status, KVN, speed, and data usage under Network in panel object settings.
- Fixed ADB connection checks on older Android versions: a successful connection no longer fails while reading launcher information. Compatibility errors are no longer reported as connection failures.
- Fixed audio output information collection on older Android versions.
- Feed artwork now fills each card without distortion, cropping excess edges to remove extra margins around wide previews.
- Fixed the diagnostics export dialog: copy and save buttons display correctly, and the explanation is available in collapsed help.
- The 24-hour time format picker now shows morning and afternoon examples to distinguish formats with and without a leading zero.

## v1.6.6 — 2026-11-03

- Improved feed artwork sharpness when cropping images and enlarging the focused card.
- Added automatic artwork format selection and a separate format setting for each feed.
- Added remote-controlled reordering of selected feeds. The editor follows the section ordering layout, with drag handles, app labels and up/down arrows.
- Improved file access requests on Android TV 11–12: when the special access screen is unavailable, the launcher offers the app details page with an explanation of the required permission.
- Placed ADB and accessibility statuses side by side below the open apps panel title, above its action buttons.

## v1.6.5 — 2026-11-03

- Fixed signature validation during in-app updates on some TVs: a valid APK is no longer rejected solely because Android does not return signing certificate information.

## v1.6.4 — 2026-11-02

- Apps with a banner now default to **Fill with cropping** in **Tiles and labels** settings.

## v1.6.3 — 2026-11-02

- Added separate image modes for apps with and without banners: fit the whole image, fill with cropping, and fill unused space with the image edge color. Banners can also be replaced with an app icon; settings account for the tile shape and can be overridden per section.
- Added section background opacity and corner radius. Fixed layout of the selected number of complete grid rows, including labels and spacing.
- Added reordering of the wallpaper clock, date, and weather, plus weather warnings next to the temperature.
- Added volume hold modes when the button remapper is enabled: automatically pause interception while the system volume panel is visible, pause on a timer, generate repeats, or disable the workaround. Button mappings and Home interception are temporarily unavailable during a pause.
- Added an “Ignore button” action. Home screen and settings key sounds can now be enabled independently.
- Added an option to wait for internet before automatically launching an app. The KVN widget now supports connecting and disconnecting Incy.
- Improved opening TV inputs when the standard method fails. Added a CEC-only HDMI status option and fixed system HDMI names on Philips TVs.
- Strengthened protection of important system components and stock HOME dependencies during TV cleanup. Added per-package results for the last operation, including the reason and stage of failures.
- Fixed app list updates when returning Home and retries for unavailable tile images.
- Fixed slideshow wallpaper changes after returning from another app: the next change deadline is preserved, and an elapsed deadline advances to the next image.
- Clarified APK update validation failures. Diagnostics now include system-reported display, HDR, decoder, and audio output capabilities.

## v1.6.2 — 2026-11-02

- Fixed the all-files access permission route on TVs: the launcher prefers Android TV system settings over third-party permission filters. A clear message appears when no suitable screen is available.
- Fixed memory and CPU readings in the quick settings panel displayed over apps. CPU availability depends on the firmware and configured access.
- Fixed vertical movement of a lone single-row app section when scrolling with the mouse wheel.
- Added a banner fill setting for tiles, with a global value and separate choices for individual sections.
- Added a date format with an abbreviated weekday and a comma, such as “Sun, 1 Nov”.
- Updated Medeo Sans and Medeo Mono to version 1.0. Added Medeo Serif for the interface, panel, and clock.

## v1.6.1 — 2026-11-01

- Added independent placement for the clock, date and weather: each can stay in the top panel, move onto the wallpaper or be hidden. The wallpaper block has size, alignment, font, color and glow settings; mountains in the adaptive landscape overlap the lower part of the clock to create depth.
- Updated adaptive landscape clouds with varied shapes and sizes, slow movement at slightly different speeds and smooth wrapping at screen edges. Clouds and other weather effects appear above the wallpaper clock.
- Reworked Clock, date and weather settings with separate placement, panel appearance, wallpaper appearance, formats and data options. Quick settings have independent visibility and grouping; calendar and forecast views open according to the selected block's contents.
- Added Wallhaven online wallpapers with Mixed, Nature, Space, Cities and Minimalism themes, manual switching and scheduled updates. No account or API key is required; availability depends on the network and provider.
- Added a KVN widget with client selection, supported connection controls and TV startup settings. Available actions depend on the KVN client and firmware.
- Added volume and current audio output to the top panel, plus a System widget with memory, storage and CPU/RAM charts. Individual readings depend on the device and granted access.
- Added content feeds from installed apps, with channel selection, section appearance settings and opening content from the home screen. App and system support is required.
- Reworked settings with grouped help, clearer shared and individual appearance options, and improved remote navigation, focus and scrolling in long lists.
- Updated the built-in file browser with a more compact header and controls, accessible full paths, improved wallpaper folder selection and file saving without overwriting files with the same name.
- Improved the weather forecast and calendar, and added app selection for background startup with the TV.
- Added launcher settings reset and full app data reset with confirmation. New installations receive prepared initial settings.
- Fixed night filter flicker after sleep, feed artwork refresh, backup saving and cloud storage error handling. Improved recovery of previously granted permissions.
- Improved KVN configuration and TV startup behavior, including handling of autostart restrictions, cancelled actions, removed clients and connection confirmation.
- Open apps settings now show the status of required access and provide shortcuts to configure it. Unavailable TV input settings are no longer offered for editing.
- Added suitable-file filtering, file size and modification date to the file browser. Long names expand when truncated, with improved access to controls and remote navigation.
- Fixed clipping of enlarged tiles and glow at section edges, neighboring tiles covering the focused tile, focus rendering in feeds and thin seams in glow effects. Improved card spacing and section behavior when hiding or restoring sections.
- Fixed the top boundary of home screen scrolling so tiles and their focus effects stay outside the top panel area.
- Fixed lost focus when selecting feeds or opening the apps panel, unnecessary settings scrolling, deletion cancellation and preservation of remote button assignment drafts. Clarified messages for saving, export, backups and cloud storage disconnection.
- Made network, notification, media, TV input and online wallpaper updates more robust when leaving and returning to the launcher. Online wallpaper failures now show the source, stage and cause in settings and diagnostic reports.
- Improved performance by reducing unnecessary updates and repaints and optimizing section and feed scrolling, tile focus animation, backgrounds, weather effects and app list loading in settings.

## v1.5.1 — 2026-10-28

- Fixed recovery of button remapping access after an update when Android blocks accessibility. Previously granted access and a configured ADB connection are required.

## v1.5.0 — 2026-10-28

- **Noticeably faster in everyday use.** Home screen preparation time is down by almost **40%**, total cold startup time by about **15%**, and return-to-home time by almost **20%**. Figures are rounded from controlled measurements; results depend on the device and settings.
- Optimized interface rendering and sped up opening quick settings, the inputs menu, the sleep timer, and the open apps panel for more responsive controls.
- Added the Open apps panel with app switching, individual app closing, and Close all for user apps. Settings let you choose the built-in panel or an available system panel.
- Open apps can be assigned to a remote button. Home supports a separate long-press action while a short press still returns to the launcher.
- Improved the remote mapping editor with a separate button capture dialog, app icons in the picker, webhook URL import from a text file, and deletion confirmation. Removed the Action completed line from the mappings list.
- Added the Medeo Sans and Medeo Mono fonts for the interface, panel, and clock.
- Fixed navigation from Continue Watching across empty sections and improved focus retention.
- Fixed night mode schedule resumption and improved permission recovery and accessibility service connection monitoring.

## v1.4.2 — 2026-10-27

- Fixed thin anti-aliasing seams inside Medeo Pixel characters that appeared at certain text sizes and positions.

## v1.4.1 — 2026-10-27

- Added a recent apps panel with app switching, individual app closing, and Close all for user apps. Settings let you choose the built-in panel or an available system panel.
- Recent apps can be assigned to a remote button. Home supports a separate long-press action while a short press still returns to the launcher.
- Added the Medeo Sans, Medeo Mono, and Medeo Pixel font families for the interface, panel, and clock.

## v1.4.0 — 2026-10-26

- Added Android 9 and 10 support, including file access, backups, update installation, and system permissions.
- Improved video wallpaper compatibility: after a playback failure on Android 10 or later, the launcher automatically tries another video output mode. Codec support depends on the device.
- Fixed a false diagnostic error on TCL devices where the system picture filter is unavailable.
- Expanded the catalog of preinstalled app descriptions for the TV cleaner.

## v1.3.1 — 2026-10-26

- Fixed text being clipped at the top and bottom in settings, including labels, values, and buttons using Manrope.
- Added a separate one-time confirmation when disabling the stock launcher carries an identified risk of losing saved Wi-Fi networks. Disabling remains blocked if Wi-Fi safety cannot be determined.

## v1.3.0 — 2026-10-26

- Added local video wallpapers with silent looping playback. Codec support depends on the TV; video files are not included in backups.
- Reworked the TV cleanup manager with app groups, a protected baseline state, named snapshots, restoration, and export. The state of selected apps is saved automatically before disabling them through a list. Restoration requires local ADB.
- Added sleep timer settings: custom intervals, ordering and visibility controls, display options, and optional seconds.
- Updated notifications: launcher messages and app notifications now share one stack that can appear in any screen corner. Fixed notification actions and entrance and exit animations.
- The traffic menu now shows downloaded, uploaded, and total data for the day, week, and month together.
- Added an option to stop a running app from its information menu when ADB is active.
- Combined diagnostics into a single report covering TV details, compatibility, and errors. Reports should be sent to the author privately.
- Added recovery of previously granted access after updates when a saved access state and configured ADB are available.
- Unified widget menus and settings across the main and popup panels. Fixed navigation, focus retention, panel sizing, and minor visual issues; weekends are now highlighted in red in the calendar.

## v1.2.1 — 2026-10-24

- Added Power management under Launcher and TV controls, with buttons for standby and restart. Actions require confirmation; standby requires the CuteLauncher accessibility service or local ADB, while restart requires ADB.
- Fixed mouse wheel scrolling over a highlighted app tile. In app strips, the wheel scrolls apps horizontally and passes scrolling to the page at the edge.

## v1.2.0 — 2026-10-24

- Updated adaptive landscapes with smooth lighting transitions, richer sunrises and sunsets, a distinct evening twilight palette, and more pronounced seasonal differences.
- The sun and moon follow separate arcs. The night sky now features meteors with fading trails and an optional star rotation setting. Weather effects have been reworked.
- Added a landscape demonstration showing changes in time of day, seasons, and weather, with an option to stop playback.
- Added connection details and current download and upload rates to the network menu. Fixed traffic totals for the selected period; unavailable history now appears as a dash. Ethernet traffic history can also be read through a configured local ADB connection.
- Combined clock, date, and weather settings. Unified the appearance of top panel menus, added wraparound navigation between its buttons, and introduced a wallpaper refraction effect in text and icons.
- Fixed clipped text in settings, font weight selection, category appearance inheritance, and the initial app highlight when opening the home screen.
- Fixed weather updates, hidden app filters, and slideshow intervals being reset by unrelated settings changes.
- Added a recovery screen after repeated launcher startup crashes.

## v1.1.4 — 2026-10-22

- Fixed delayed controls when returning to the home screen with the Home button.
- Added MET Norway as a weather source without an API key. Forecasts are adapted from MET Norway data under CC BY 4.0; precipitation probability is not shown for this source.

## v1.1.2 — 2026-10-22

- Fixed repeated app sorting changes: returning to the original mode now applies and saves correctly.
- Fixed text being clipped at the top and bottom in settings buttons using Manrope, including multiline values in the Glass style.
- Public release descriptions now include links to the Russian and English changelogs.

## v1.1.1 — 2026-10-22

- Fixed saving the manual app order in All Apps, TV Apps, and Non-TV Apps: the order survives restarts and settings reloads, including when apps are hidden.
- The build number is hidden from the displayed version. APK filenames now include the app version.

## v1.1.0+75 — 2026-10-22

- CuteLauncher 1.1 leaves beta as a public stable release. APKs and source code are available in the public repository; this release is not marked as a prerelease.

- Added Glass, Soft, and Outline interface styles, plus language-aware Google Sans, Onest, Manrope, and Outfit font choices. Fixed the selected font being applied to the open settings panel.
- Added adaptive landscapes with illustrated and photorealistic variants, time-of-day and seasonal changes, and weather effects. Artwork from the selected app can also be used as the background.
- The clock, date, and weather can be combined into one top-panel block. TV input buttons show connection status when the firmware provides it.
- Added TV compatibility diagnostics, a device catalog, and a cleanup manager with a preview of packages to disable and recovery of their previous states. Fixed app inventory access on Android 14. Availability depends on firmware and permissions; third-party disable lists are not considered verified for every TV.
- Reorganized remote button remapping settings and assignment editing. Made adjustments to the active night filter smoother and strengthened protection of saved Wi-Fi when disabling the initial setup wizard.
- Updated the Russian and English user documentation and added a gallery of 12 screenshots in 4K. Public source code is published as a separate snapshot without internal documentation or private development history.
- Reddit wallpapers remain unavailable; use Bing or a custom URL for online wallpapers.

Historical APKs are available in [releases](https://github.com/KirillShchetinnikov/CuteLauncher-Releases/releases).
Entries for older versions have not been reconstructed retrospectively.

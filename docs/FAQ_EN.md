# CuteLauncher FAQ

[Русский](FAQ_RU.md) · [English](FAQ_EN.md) · [User guide](USER_GUIDE_EN.md)

Menu paths start at the CuteLauncher gear icon unless they refer to Android settings.

## Which APK should I download, and which devices does CuteLauncher support?

For an ARM-based TV or box running Android TV or Google TV, download `universal`. It supports ARMv7 and ARM64. For x86_64, choose the separate APK. You only need one file. [Download the APK and check compatibility](README_EN.md#downloads-and-installation). CuteLauncher requires Android 9 or later. If Android asks for permission to install apps from the selected source, grant it.

## Which permissions does CuteLauncher need?

Launching apps requires no extra permissions. Grant them as needed. Enable **Accessibility** for button remapping and the Home override, **Notification access** for notifications and the media card, and **Display over other apps** for the night filter outside the launcher. Android may ask for **Nearby devices** access to read a Bluetooth remote’s battery level. [See the user guide for details](USER_GUIDE_EN.md#permissions-and-limitations).

## How do I make CuteLauncher the home screen?

In **Default launcher and ADB**, open **Choose launcher in Android**. If the option is missing or the firmware resets your choice, use **Set via ADB**. To keep the stock launcher enabled, enable the CuteLauncher service in Android accessibility settings, then go to **Home button and startup → Override the Home button**. Test Home from another app. [Setup instructions](USER_GUIDE_EN.md#launcher-and-device-controls).

## Do I need to install ADB separately? What if it cannot connect?

ADB is built in. You can launch apps without it. Enable ADB over TCP in Android developer options, then go to **Default launcher and ADB → ADB connection**, select **Check connection**, and approve the prompt on the TV. If it fails, check that network debugging is active and the port matches. The default is `5555`.

## Why does the stock home screen open at startup, or why does autostart fail?

Check which launcher Android uses as its home screen. If you use the Home override, check **Default launcher and ADB → Home button and startup → Start when the device turns on**. To launch a specific app, choose it under **Launcher features → Autostart**. Startup and wake are separate events. Launching after wake depends on the firmware.

## Why did my accounts disappear, and why can’t I switch Google accounts?

On some Google TV devices, **Accounts & Sign In** depends on the stock launcher. The page can become empty when you disable it, even though the accounts are still on the TV. Go to **Default launcher and ADB → Set via ADB → Restore the previous default launcher via ADB**, then select a profile on the Google TV home screen. If you switch profiles often, you can leave the stock launcher enabled and use the Home override.

## How do I move Favorites up, reorder tiles, or show a hidden app?

In **Home screen → Sections and order**, highlight a category, press ◀ or ▶, move it with the arrow keys, and press OK. To rearrange tiles, set the category’s sort order to **Manual**, hold OK on a tile, and choose **Reorder**. To restore a hidden tile, go to **Applications → Hidden Apps → Show**.

## How do I move an app row down, resize tiles, or use a custom banner?

In **Home screen → Section appearance**, choose **Section scrolling → Anchored section** to reveal **Active section position**. Change tile size in **Home screen → Tiles and labels**. For a custom banner, hold OK on a tile and choose **Set Custom Banner**.

## Why is my SmartTube, NUM, or other app feed missing? Where do ratings come from?

Check the feed’s visibility in **Home screen → Sections and order → App feeds**. A feed appears when the app publishes it through Android TV. The app supplies its artwork and ratings. For **Continue Watching**, check that the category is visible, the apps are selected, and Watch Next access is granted.

## How do I set a video wallpaper? Why can’t I see videos in the folder picker?

Go to **Home screen → Background → Background source**, choose **Local image or video** or **Photos or videos from a folder**, then open **Source settings**. The folder picker shows folders. Select **Use this folder** and the launcher will find the files inside. If a video fails to play, try MP4 with H.264.

## Why does the adaptive landscape stay in daytime when the demo shows night?

In **Home screen → Background → Source settings**, turn on **Time of day** and check the system clock. If you use the **Auto** schedule, check the weather or night mode coordinates. You can set sunrise and sunset times manually.

## What if I can’t find my city or the weather doesn’t update?

Go to **Widgets and panels → Widget settings**, select **Settings** in the **Clock, date and weather** group, then open **Weather settings**. Start with **Auto**. If you can’t find your city, select **Location → Enter manually → Coordinates**. If the forecast is blank, check the TV’s internet connection and select **Refresh weather**.

## How do I use Aerial Views or enable weather effects on regular wallpaper?

For video, go to **Home screen → Background**, select **Online wallpaper**, then choose **Source settings → Source → Aerial Views**. To show rain or snow on photos and gradients, turn on **Home screen → Background → Wallpaper display → Animate weather**.

## Why did the gear button stop working on my TCL, and how do I make it open Android settings?

On some TCL TVs, the gear button stops opening the TV’s quick settings after the stock launcher is disabled. Enable the CuteLauncher accessibility service. Go to **Launcher features → Remote button remapper → Button assignments → Add assignment**, capture the gear button, and select **Short press**. Choose **Add action → Applications → Settings**, save, and enable remapping. If the gear button can’t be captured, use another button. [How to open settings with an ADB action](USER_GUIDE_EN.md#remote-remapper-and-quick-settings-panel).

## Why can’t the remapper detect a button? How do I open recent apps?

Enable the CuteLauncher accessibility service. Select **Capture** first, then press the remote button. The firmware may withhold some buttons from the service. To open recent apps, select the **Open apps panel** action. CuteLauncher’s own panel also requires local ADB.

## Why doesn’t the volume keep changing when I hold a button?

On some TVs, intercepting remote buttons affects volume repeat. In **Launcher features → Remote button remapper → Hold volume buttons**, try **Auto: while the panel is visible** or **Timed pause**. Button mappings and the Home override are suspended during the pause.

## Why does the remote battery widget show a dash?

In **Widgets and panels → Widget settings → Remote battery**, check the selected device and grant **Nearby devices** access if Android asks for it. A dash means the launcher couldn’t read the battery level. This can happen even when system settings show a percentage.

## What can I do if the home screen feels slow?

Try **Launcher settings → Memory → Memory saving**. If scrolling through tiles feels slow, see whether disabling blur helps.

## How do I report a problem?

Go to **Diagnostics → Reports and recording → Create report**, then **Export report → Save to disk**. Send the file only to the developer in a private message on 4PDA. Include the TV model, steps, and what happened. If the issue is easy to repeat, use **Start extended diagnostics** to record it. [What the report contains](USER_GUIDE_EN.md#reporting-an-issue).

## How do I move settings to another TV?

Go to **Launcher settings → Backups and sync → Export to file**. On the other TV, open the same page and choose **Import from file**. The backup transfers launcher settings, categories, and appearance. Install your apps separately.

## How do I open CuteLauncher quick settings over another app?

Enable the CuteLauncher accessibility service. Go to **Widgets and panels → Quick settings panel → Assign a button to open the panel**, choose a remote button, and save the mapping. Turn on **Enable remapping** in the remapper.

## Why does the night filter only work on the home screen?

In Android settings, allow CuteLauncher to display over other apps. If the filter is missing in just one app, check the exclusions in **Launcher features → Night mode**.

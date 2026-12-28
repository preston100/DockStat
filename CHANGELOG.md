# Changelog

## 1.0.2

- Closing Settings, Customize or the details gives focus back to the app you were using.
- Window managers such as Rectangle can no longer move the panels away from the Dock.

## 1.0.1

Panels
- Hide in every kind of full-screen app, including games and players that hide the Dock themselves.
- Hide when the Dock leaves no room for them (such as a vertical monitor) instead of covering its icons.
- React to full screen and space switches right away instead of on the next update.
- No longer jump to a guessed spot while the Dock restarts or before Accessibility is allowed.

Dock resizing
- Automatic fitting never shrinks the Dock below 70% of your size, and undoes itself if it can't make room.
- A Dock size you change in System Settings is always respected.
- "Restore My Dock Size" also turns automatic resizing off, so it isn't undone at the next launch.

Other fixes
- Opening DockStat while it's running shows Settings, so it can be reached when the panels are hidden.
- Clicking outside the details closes them after switching from one panel to the other.
- Closed windows and details no longer keep redrawing in the background.
- The temperature graph covers the same time as the other graphs (it showed twice as long).
- No false network spike when an adapter is plugged in, and no CPU blip when details open.
- Settings fits on small displays and shows when Accessibility is off.

## 1.0.0 — first public release

- Glass panels that sit right beside the Dock, matching its height and style.
- Stats: CPU, memory, chip temperature (Apple Silicon), battery, network, disk.
- Drag-and-drop layout: choose which stats sit on each side of the Dock.
- Click a panel for details: 2-minute graphs, per-core CPU, memory pressure and breakdown,
  battery health, cycles and power draw, disk space.
- Four tile styles: Numbers, Bars, Rings, Graph. °C or °F. Update every 1–5 seconds.
- Works with the Dock at the bottom, left or right, auto-hide, full-screen apps and
  multiple displays.
- Optionally resizes the Dock to make room, and can put it back when DockStat quits.
- Welcome window that explains the Accessibility permission before asking for it.
- Launch at login, daily update check (can be turned off), VoiceOver labels.
- Universal app (Apple Silicon and Intel), macOS 14 or later; built and tested on macOS 26+.

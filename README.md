# PortWatch

Lightweight Linux desktop app built with [Pulse](https://github.com/vern-lang/pulse) and [Vern](https://github.com/vern-lang/vern) to inspect open TCP/UDP ports and terminate owning processes from a system tray utility.

![PortWatch screenshot](assets/screenshot.png)

## Download & Install (`.deb`)

Download the latest `.deb` package from [GitHub Releases](https://github.com/vern-lang/portwatch/releases/latest):

```bash
sudo dpkg -i portwatch_0.1.6_amd64.deb
```

The installed `/usr/bin/portwatch` launcher enables `PULSE_RENDER=direct` and `VERN_PROCS=1` by default (~0.56 MB private RAM / ~4.8 MB RSS, constant even in 4K fullscreen).

## Features

- lists open TCP/UDP ports via `ss -tulpnH` in a background worker;
- filters by port, process name, address, PID, or protocol (`All` / `TCP` / `UDP` / `With PID`);
- terminates processes (`Kill` = `SIGTERM`, `Force` = `SIGKILL`);
- displays a system tray icon (StatusNotifierItem) with `Refresh` / `Quit` menu and live open-port tooltip;
- auto-refreshes every 3 seconds without blocking the UI thread.

## Run from source

```bash
./run.sh
```

Render modes (using `pulse.backend.native`):
- `PULSE_RENDER=direct ./run.sh` — zero-framebuffer X11 server-side drawing (~0.56 MB private / ~4.8 MB RSS, constant even in 4K)
- `PULSE_RENDER=soft ./run.sh` — anti-aliased `SoftCanvas` CPU framebuffer
- `PULSE_SCALE=1.5 ./run.sh` — override automatic HiDPI detection

## Build the `.deb` package

```bash
./packaging/build-deb.sh
sudo dpkg -i dist/portwatch_0.1.6_amd64.deb
```

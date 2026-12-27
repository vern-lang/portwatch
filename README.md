# PortWatch

Lightweight Linux desktop app built with [Pulse](https://github.com/vern-lang/pulse) and [Vern](https://github.com/vern-lang/vern):
- lists open TCP/UDP ports (`ss -tulpnH` in the main app, direct `/proc/net/*` in `extreme/`);
- filters by port, process name, address, PID, or protocol;
- terminates processes (`Kill` = `SIGTERM`, `Force` = `SIGKILL`);
- displays a system tray icon (StatusNotifierItem) with `Refresh` / `Quit` menu and live open-port tooltip;
- auto-refreshes every 3 seconds in a background worker.

## Run from source

```bash
./run.sh
```

Render modes (using `pulse.backend.native`):
- `PULSE_RENDER=direct ./run.sh` — zero-framebuffer X11 server-side drawing (~0.56 MB private / ~4.8 MB RSS, constant even in 4K)
- `PULSE_RENDER=soft ./run.sh` — anti-aliased `SoftCanvas` CPU framebuffer
- `PULSE_SCALE=1.5 ./run.sh` — override automatic HiDPI detection

## Ultra-minimal X11 mode (`extreme/`)

Pure X11 binary (~125 KB, ~320 KB private RAM, ~3 MB RSS) with XEMBED tray icon, dynamic resizing, auto DPI scaling, direct `/proc/net/*` parsing, and `kill()` syscall:

```bash
./extreme/run.sh
```

## Build and install the `.deb` package

```bash
./packaging/build-deb.sh
sudo dpkg -i dist/portwatch_0.1.0_amd64.deb
```

The installed `/usr/bin/portwatch` launcher enables `PULSE_RENDER=direct` and `VERN_PROCS=1` by default.

# Heimdall Design

**Switch between 60 themes on your existing Heimdall dashboard.** The theme pack
adds a palette picker, keyboard search and optional layout effects without
replacing the Heimdall service.

## Before and after

The same six placeholder cards, rendered locally without connecting to a Heimdall server:

| Base fixture | With the theme pack |
| --- | --- |
| ![Six sample dashboard links before loading the theme](.github/assets/preview-before.webp) | ![The same sample dashboard with Tokyo Midnight, clock, and palette control](.github/assets/preview-after.webp) |

This preview uses the repository CSS and JavaScript with synthetic dashboard
markup. It illustrates styling, not confirmed compatibility with a specific
Heimdall release. [Regenerate the fixture preview](.github/assets/scripts/preview.sh)
with Chromium and ffmpeg from a checkout.

## Quick start

1. Confirm your dashboard has **Settings → Advanced → Custom CSS** and
   **Custom JavaScript**. Save a copy of the current values before replacing them.
2. Paste [custom.css](master-theme/custom.css) into **Custom CSS** and
   [custom.js](master-theme/custom.js) into **Custom JavaScript**. Save and reload.
3. Open the palette button and try a theme. To undo the change, restore the saved
   values (or clear both fields) and reload.

## Compatibility

This add-on targets the [LinuxServer Heimdall dashboard](https://docs.linuxserver.io/images/docker-heimdall/)
and its classic `.appheader` and `#sortable .item` layout. It is not a stand-alone
container and does not target other dashboards. The project does not publish an
upstream version support matrix. Test on a disposable or staging dashboard
first if your version or another theme changes the page structure.
Status Probes are off by default; leave them off if you do not want each
viewer’s browser to contact card origins.

## Features

1.  **🎛️ Ultra-Compact Smart Sizing**: Redesigned from the ground up to be even more space-efficient than the native Heimdall view. Fits up to 14 widgets per row on desktop while automatically expanding for detailed metrics.
2.  **🐍 Precision Snake Borders**: A high-end animated border effect that features a sharp glowing line traveling around the perimeter of your app cards on hover.
3.  **💓 Health Pulse Status**: Service-aware animation. Any card detected as offline will automatically pulse with a soft red warning glow.
4.  **🎨 60 Injected Themes**: Includes popular styles like Tokyo Midnight, Catppuccin, Nord, Rose Pine, Dracula Pro, and many more.
5.  **💎 Glassmorphic Ripple Effects**: Rich tactile response when clicking any dashboard card.
6.  **📈 Self-Host Ping Monitors**: Real-time connectivity dots that indicate the status of your services. Opt-in via the **Status Probes** toggle in the 🎨 panel (off by default): when enabled, each viewer's browser sends a `HEAD` request to every service origin's `/favicon.ico` once a minute (deep links are never requested).
7.  **🌸 Ambient Particles & Auroras**: Togglable flowing background effects for a premium "living" dashboard feel.
8.  **✨ Animated SVG Engine**: Automatically inlines icons to enable internal path animations (spinning gears, pulsing hearts, etc.). Inlined icons are sanitised first (scripts, `on*` event handlers, `<foreignObject>`, `<style>`, non-SVG elements and `javascript:` links are stripped).
9.  **🔍 Spotlight Search (Cmd/Ctrl+K)**: Instant quick launcher overlay to filter and jump to any app card by name or description with keyboard navigation (`Esc` to dismiss).
10. **🕒 Live Clock & Date**: Clean header clock and date widget with continuous updates.
11. **🧘 Zen Mode**: Minimalist icon-only mode togglable in settings for an uncluttered overview.
12. **🔄 Auto-Refresh**: Optional hourly dashboard reload timer to keep service state indicators current.

No third-party resources are loaded: the theme uses the dashboard's own fonts and makes no requests to external font CDNs.

## Featured themes

1.  **🌌 Tokyo Midnight**: Deep indigo glass with electric accents.
2.  **📐 Swiss Brutalism**: High-contrast black and white.
3.  **❄️ Nord Polar**: Frosty blue arctic palette.
4.  **🐱 Catppuccin**: Soothing pastel mocha.
5.  **🌹 Rose Pine**: Ethereal twilight aesthetic.
6.  **🧛 Dracula Pro**: The ultimate dark mode.
7.  **📦 Gruvbox**: Retro-modern "retro-groove" look.
8.  **🌑 One Dark**: Refined syntax-style dark theme.
9.  **🍋 Cyber Lime**: High-energy neon green on obsidian.
10. **🥊 Cyber Red**: Intense red-line hacker aesthetic.
*...and 50 other profiles included!*

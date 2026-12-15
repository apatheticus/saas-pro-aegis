# SaaS Pro Aegis Design System

SaaS Pro is a business analytics SaaS platform (dashboards, revenue analytics, customer/order management). This design system was derived from a single provided design inspiration image: `uploads/saaspro.jpg` — a glassmorphic 3D dashboard rendering. No codebase, Figma, or brand kit was provided; all tokens and components are original interpretations of that image.

## Visual identity in one line
Frosted glass over a soft blue-white page, a solid ice blue brand core, dark deep navy data cards, and vivid solid accent chips (coral, green, orange, purple).

## Version
This is v2 (style A, "Evolve"). The shell, colors, type, controls and badges are unchanged from v1. New in v2: 24px cards, grouped KPI panels, striped segment bars, and a navy card with notched tabs holding compact rows, a detail panel or a board. `DESIGN.md` §8 is the page recipe and §9 is the v1 to v2 checklist. `ui_kits/orders/` is the reference page.

## Theme

The SaaS Pro design system as a cyber defense theme: white and ice blue on deep navy, calm and soft-cornered.

| Color | Hex | Job in the system |
|---|---|---|
| Ice blue | `#9DD3F5` | Brand: primary buttons, the active route, selected rows. It carries dark text. |
| Navy | `#12263E` | The page in the dark theme. Cards are one tone lighter (`#1A3350`). |
| Deep navy | `#081424` | Data cards (`--navy-900`, with two lighter tones for rows and tiles), and the top bar family. |
| White | `#FFFFFF` | Headings, numbers and outlines in the dark theme; with steel blue it stripes the bars on data cards. |
| Mint | `#6EE7B0` | Good news on data cards. Rose `#FF8FA0` is bad news, amber `#F9B55A` is warning. |

What differs from SaaS Pro Design:

- It is dark first. With no attribute the page is navy; `data-theme="light"` on `html` or a wrapper gives the light theme.
- Text on a brand fill is dark (`--text-on-brand` is `--ink-fixed`), because ice blue cannot carry white text.
- The top bar is deep navy (`--fill-header`), not brand.
- Corners, shadows and type are SaaS Pro's own: 24px cards, 10px controls, Plus Jakarta Sans.
- There are no gradients: every `--grad-*` token is a flat fill.

Token names are the same as in SaaS Pro Design, so a page moves between the systems by swapping its stylesheet. A name says the job, not the hue: `--navy-900` is the dark data card and `--accent-coral` is the "bad news" accent, whatever their color here. The rules say "navy" for the dark card for the same reason.

This theme adds tokens SaaS Pro Design does not have: `--text-on-brand-chip`, `--radius-max`, `--radius-round`, and the type tokens `--font-title`, `--font-label`, `--font-number`, `--font-display` and `--font-badge` with their case, tracking and scale. They are at the end of the first block in `tokens/typography.css` and `tokens/spacing.css`.

Every color that is not named above is a tint or shade worked out from one of them, at the lightness of the SaaS Pro token it replaces, then moved until it meets the same contrast rule.

Colors moved to meet a contrast rule, hue kept, by the least that passes:

- `--warning` is `#EDA94E`, not `#F9B55A`: made darker to reach 2:1 as a fill on white.

Where this theme bends a rule:

- `--text-on-purple` flips to `--ink-fixed` (5.08:1)

Contrast gaps. These pairs pass in SaaS Pro Design and fall short here:

- light theme, brand-500 graphic on white: 1.61:1 (needs 3:1)

## Sources
- `uploads/saaspro.jpg` — sole inspiration image (3D glassmorphic dashboard mock).

## No logo
No logo asset was provided. Render the wordmark "SaaSPro" in Plus Jakarta Sans ExtraBold, white on brand-500 (or ink-900 on light). Do not draw a mark.

## CONTENT FUNDAMENTALS
- Tone: confident, compact, product-first. No fluff, no exclamation marks.
- Casing: Title Case for nav items and card titles ("Total Revenue", "Recent Orders"); Sentence case for body and helper text.
- Numbers are the hero: large, bold, comma/abbreviated ("$24.8K", "1,248"). Deltas always paired with direction + comparison: "+12.5% vs last month".
- Statuses are single words in pills: "Completed", "Pending", "Failed".
- Person + role pattern: name in semibold, role below in a status dot pill ("John Doe / ● Admin").
- Voice: system speaks in third person; addresses the user as "you" in empty states and confirmations ("You're all caught up").
- No emoji in product UI. Icons carry the playfulness instead.

## VISUAL FOUNDATIONS
- **Color**: ice blue brand (#9DD3F5) with a strong blue secondary (#4F86DB); cool steel-tinted neutrals ("ink" scale); saturated solid accents used as chip/tile backgrounds, never as page backgrounds. Two card worlds: light cards (`--surface-card`) for KPIs/forms, dark deep navy (#081424) cards for dense data (charts, tables).
- **Gradients**: opt-in. No surface requires one. Use a gradient only when the site's design calls for it, at most one gradient surface per region. Flat fallbacks: `--brand-500` for brand fills, `--surface-page` for the page. Components ship flat (`--fill-*` tokens); add the `data-gradients` attribute to a wrapper to switch that region to gradients and glows. See DESIGN.md §2.
- **Dark theme**: one attribute, `data-theme="dark"`, on `html` or on any wrapper. The tokens change, the components do not: the ink scale flips, surfaces go dark, soft fills become deep tints and shadows go near-black, while brand, accent and status fills, gradients and navy cards stay as they are. Never paint a surface `#fff`: use `--surface-card`, `--surface-raised`, `--surface-control` or `rgba(var(--glass-rgb), a)`. `theme.js` sets the attribute on the demo pages. See DESIGN.md §2.
- **Text on fills**: use the fill's `--text-on-*` token. White on navy and danger (`--fill-danger`); `--ink-fixed` on brand, green, orange, coral and purple (the light theme's ink-900, which does not flip in the dark theme). Icons inside a tile follow the same token.
- **Text contrast**: muted text is `--text-muted` (ink-500); ink-400 is the control-outline grey; ink-300 and lighter are for decoration and disabled states. Status colors used as text take `--success-text`, `--warning-text`, `--danger-text`, `--info-text`; fills, dots and bars keep the base color. Icons and chart marks need 3:1: teal, coral, orange, green, `--warning` and brand only reach it on navy cards.
- **Type**: Plus Jakarta Sans (400–800). Headings 700–800 with -0.02em tracking; UI labels 600; body 400–500. JetBrains Mono for IDs, amounts in tables, code.
- **Backgrounds**: flat soft blue-white page (--surface-page). Panels may be frosted glass: a `rgba(var(--glass-rgb), a)` fill (white in the light theme) + backdrop-blur + 1px inner highlight.
- **Radii**: generous, one step smaller per level in. Cards and panels 24px (`--radius-card`), raised panels inside a card 18px, tiles 14px, list rows and inputs/buttons 10px, pills 999px.
- **Shadows**: soft, ink-tinted, wide (--shadow-md/lg). Colored glow shadows (--shadow-glow-*) are opt-in, like gradients. Glass gets an inset top highlight (--shadow-inner-glass).
- **Borders**: 1px, low-alpha ink (--border-default) for dividers and buttons. Form controls use `--border-control` (ink-400), which reaches 3:1. Dark cards use rgba-white 12% lines.
- **Hover**: lift (translateY(-2px)) + shadow deepen on cards/tiles; brightness bump on filled buttons; bg tint (--ink-050) on rows/list items.
- **Press**: scale(0.97), duration --dur-instant.
- **Focus**: --focus-ring on keyboard focus (2px gap in the page color + 2px brand-600 ring, 3:1 on any surface), never outline: none alone.
- **Keyboard**: every form control is a Tab stop. Checkbox, Radio and Switch wrap a real `<input>`; the FileUpload drop zone is a button. See DESIGN.md §7.
- **High contrast**: in forced-colors mode Checkbox, Switch and Slider redraw in system colors (rule in `tokens/colors.css`); icons on filled tiles use `currentColor`.
- **Transparency & blur**: reserved for chrome (top bars, sidebars, floating docks, overlays) — 55–70% of `--glass-rgb` (white in the light theme) + blur(16–24px).
- **Animation**: entrances fade-up 560ms --ease-enter with 40–60ms stagger; charts draw in; counters count up; playful spring (--ease-spring) reserved for chips, toggles, docks. See MOTION.md.
- **Imagery**: 3D-rendered, saturated, friendly; circular avatar crops on solid accent backdrops. No photography.
- **Layout**: 260px sidebar, 72px top bar, 24px card gutters, 12-col content grid. Floating pill dock for mobile/quick actions. v2 pages stack: head, KPI panel beside one supporting panel, filter row, then one notched navy card (DESIGN.md §8).
- **Density**: list rows are 40px with a 4px gap (`--row-h`, `--row-gap`). Controls inside rows are 30px.

## ICONOGRAPHY
- Icon system: `ui_kits/icons.js`, a local set of 38 Lucide-style line icons (1.75–2px stroke, drawn at 2px; round caps and joins; 24px grid). Nothing loads from a CDN and there is no icon package: load the file after React, then call `window.SPIcons.<name>(size)` (default 17px), e.g. `SPIcons.search(16)`. Names: home, chart, users, box, orders, gear, bell, cart, check, plus, cloud, card, mail, lock, logout, trend, dollar, file, download, filter, dots, search, globe, zap, shield, key, calendar, link, edit, send, flag, list, columns, arrowRight, arrowUpRight, chevronRight, chevronDown, message. Need one that is missing? Add its path to `defs` in that file, drawn to the same stroke and grid. **Substitution flag**: the inspiration uses bespoke 3D icons; this line set is a stand-in. For hero/marketing surfaces, solid colored icon tiles (IconTile component) approximate the 3D chip look.
- Usage: 16px inline, 20px nav, 24px+ inside icon tiles. Icons inherit currentColor; inside an IconTile that is the tile's `--text-on-*` color.
- No emoji, no icon fonts, no unicode glyph icons.

## Index
- `styles.css` → `tokens/` (colors, typography, spacing, motion); the dark theme is the `[data-theme="dark"]` block at the end of `tokens/colors.css` and `tokens/spacing.css`
- `theme.js`: sets `data-theme` on the demo pages before first paint (`?theme=dark` or `?theme=light`, then the saved choice, then light) and exposes `SPTheme.get()` and `SPTheme.set()`
- `fonts/`: the two brand fonts as local files; `tokens/typography.css` imports `fonts/fonts.css`, so copy `fonts/` along with `tokens/`
- `vendor/`: local React, ReactDOM, Babel and GSAP for the demo pages only (see `vendor/README.md`); nothing in this folder loads from the network
- `DESIGN.md` — full design standard; `MOTION.md` — motion standard
- `components/forms/` — Button, IconButton, Input, Textarea, Select, Checkbox, Radio, Switch, Slider, FileUpload, SearchInput (v2: `dark` variants on Button, IconButton and Select; `compact` Select)
- `components/display/` — Card, GlassPanel, StatCard, Badge, Pill, Avatar, Tooltip, Table, EmptyState, IconTile; v2: KpiPanel, NotchedCard, ListRow, DetailPanel, Tile, RaisedPanel, Stat, AvatarStack, BoardLane, BoardCard
- `components/feedback/` — Alert, Toast, Modal, ProgressBar, ProgressRing, Gauge, Spinner, Skeleton
- `components/navigation/` — Tabs, Breadcrumb, Pagination, Stepper, Sidebar, Topbar, Dock
- `components/charts/` — Sparkline, LineChart, BarChart, DonutChart, SegmentGauge, LinearGauge, AnimatedCounter; v2: SegmentBar, TabColumns
- `components/display/patterns.card.html` — the v2 patterns together on one card
- `guidelines/` — foundation specimen cards
- `ui_kits/` — 6 kits, all on v2: orders (the reference page: list with detail), dashboard (a cockpit of raised panels), analytics (a metric list with detail), customers (rows that open in place), settings (an index beside a light editor) and auth (glass form with a navy preview); shared `ui_kits/icons.js` icon set
- `reference/Reference Sheet.html` — everything on one page; `reference/hero-stack.js` draws and moves the stack of pages in its hero (and in the Brand Book's)

## Intentional additions
No source component inventory existed (image only), so a standard SaaS set was authored, plus: IconTile (colored icon chip — core motif), GlassPanel, Gauge, Dock, AnimatedCounter, chart set (the product is analytics; charts are first-class). v2 added the style A set (KpiPanel, SegmentBar, AvatarStack, TabColumns, NotchedCard, ListRow, DetailPanel, Tile, BoardLane, BoardCard, then RaisedPanel and Stat when the five older kits were rebuilt), drawn from a second idea board and proven on a real app before it was adopted.

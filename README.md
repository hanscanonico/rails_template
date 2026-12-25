# Design System

A plain-CSS design system — no build step, no dependencies. Extracted from
[VantageLedger](https://vantage-ledger.com); the "Editorial" look (cream paper,
ink black, forest-emerald accent) ships as the example brand.

Open `demo/index.html` in a browser to see every token, utility, and component.

## Files

| File | Layer | Purpose |
|------|-------|---------|
| `css/00-tokens-brand.css` | **Brand (per-app)** | Colors, font stacks, wordmark. Replace values per app. |
| `css/00-tokens-structural.css` | Shared | Type scale, spacing, borders, radii, shadows, motion, z-index, component tokens, token utilities. |
| `css/01-buttons.css` | Shared | Buttons (`.btn`, variants, sizes, groups). |
| `css/02-forms.css` | Shared | Inputs, selects, textareas, checkboxes/radios, notices, input groups. |
| `css/03-layout.css` | Shared | Containers, grid, flex, gap, margin/padding, display utilities. |
| `css/04-components.css` | Shared | Cards, badges, alerts, dividers, code, spinners, progress bars, tooltips. |
| `css/05-typography.css` | Shared | Headings, links, size/weight/leading/tracking utilities, truncation. |

Files are numbered for load order; include them all, in order. CSS custom
properties don't care about definition order, so the two `00-` files can load
in either order relative to each other.

## Themes

`css/00-tokens-brand.css` is the default **Editorial** brand. Four alternate
brand layers ship in [`themes/`](themes/) — each a complete drop-in replacement
for that one file (same semantic contract, scoped to `:root`), so swapping it is
the whole rebrand:

| Theme | Mood | Accent |
|-------|------|--------|
| **Editorial** *(default)* | Cream financial broadsheet | Forest emerald |
| **Midnight** | Deep slate terminal, dark | Electric teal |
| **Clinical** | Cool modern SaaS | Blue |
| **Sunset** | Warm friendly consumer | Coral |
| **Mono** | High-contrast neo-brutalist | Electric ultramarine |

To use one, copy the theme file in as `00-tokens-brand.css` and load its fonts.
See [`themes/README.md`](themes/README.md) for details and how to preview a theme
in the demo.

## Starting a new Rails app

[`template/template.rb`](template/template.rb) is a Rails
application template that does the vendoring for you:

```sh
rails new myapp --database=postgresql -T \
  -m ~/Projets/rails_template/template/template.rb
```

It copies `css/*` into `app/assets/stylesheets/`, drops in the default
[`template/CLAUDE.md`](template/CLAUDE.md) project guide, adds the
Editorial fonts + body reset to the layout, and sets up the standard stack the
guide documents: RSpec + FactoryBot + Faker + shoulda-matchers + SimpleCov,
Capybara with headless Chrome for `js: true` system specs, Pagy, the `Callable`
service concern, RuboCop with the custom `Rails/ServiceClassSuffix` and
`RSpec/NoWhenInIt` cops, and a Claude Code Stop hook (`.claude/settings.json` →
`bin/claude-quality-check`) that lints and runs targeted specs on changed files
before each turn ends. Everything under
[`template/files/`](template/files/) is copied verbatim into the
app, mirroring its destination path. Pass `-T` so `rails new` skips Minitest
(the template removes `test/` anyway).

## Usage in an app

**Vendor the files — don't package them.** Copy `css/*` into the app's
stylesheet directory (in Rails: `app/assets/stylesheets/`, where the numbered
names slot into propshaft's alphabetical load order). When you improve the
system inside an app, port the change back here deliberately, and vice versa.
Each app is free to diverge; this repo is the reference copy, not a dependency.

App-specific styles (domain components, taxonomy colors, extra tokens) live in
the app's own CSS files on top of the core — never edit domain styling into
these seven files.

### Fonts

The example brand expects these Google Fonts (adjust per brand):

```html
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;500;600&family=Newsreader:ital,wght@0,400;0,500;0,600;1,400;1,500&display=swap" rel="stylesheet">
```

Add these stand-ins to the app's own CSS. The font stacks name them right after
the web fonts: they are the visitor's Arial, Roboto and Georgia, made as wide and
as high as Inter and Newsreader, so that the page doesn't move once the web fonts
arrive. The range keeps them from drawing for good the characters that the web
fonts lack. Without these rules, the stacks fall through to the next name.

```css
@font-face {
  font-family: "Inter Arial";
  font-weight: 400 500;
  src: local("Arial"), local("ArialMT");
  size-adjust: 106.4%;
  ascent-override: 91.1%;
  descent-override: 22.7%;
  line-gap-override: 0%;
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}

@font-face {
  font-family: "Inter Arial";
  font-weight: 600 700;
  src: local("Arial Bold"), local("Arial-BoldMT");
  size-adjust: 103%;
  ascent-override: 94.1%;
  descent-override: 23.4%;
  line-gap-override: 0%;
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}

@font-face {
  font-family: "Inter Roboto";
  font-weight: 400 500;
  src: local("Roboto"), local("Roboto-Regular");
  size-adjust: 107.6%;
  ascent-override: 90.1%;
  descent-override: 22.4%;
  line-gap-override: 0%;
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}

@font-face {
  font-family: "Inter Roboto";
  font-weight: 600 700;
  src: local("Roboto Bold"), local("Roboto-Bold");
  size-adjust: 107.8%;
  ascent-override: 89.9%;
  descent-override: 22.4%;
  line-gap-override: 0%;
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}

@font-face {
  font-family: "Newsreader Georgia";
  font-weight: 400 600;
  src: local("Georgia");
  size-adjust: 98.5%;
  ascent-override: 74.6%;
  descent-override: 26.9%;
  line-gap-override: 0%;
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
```

### Body reset

The system assumes a minimal reset in the app's own CSS:

```css
body { margin: 0; padding: 0; }
```

and typically:

```css
body {
  background: var(--paper);
  color: var(--ink);
  font-family: var(--font-sans);
}
```

## Rebranding

Rewrite `00-tokens-brand.css` for the new app, keeping every semantic name.
The shared files never reference raw ramp names (e.g. `--emerald-500`) — only
the semantic aliases — so your brand file can use any ramp (or none) internally
as long as it defines the contract below.

### Brand contract

The semantic names the shared files depend on. All of them must be defined:

- **Surfaces**: `--paper`, `--paper-soft`, `--paper-sunken`, `--paper-warm`
- **Ink**: `--ink`, `--ink-secondary`, `--ink-muted`, `--ink-faint`,
  `--ink-disabled`, `--ink-inverse`, `--ink-pressed`
- **Lines**: `--line`, `--line-strong`, `--line-rule`
- **Accent**: `--accent`, `--accent-hover`, `--accent-pressed`,
  `--accent-soft`, `--accent-tint`
- **Positive**: `--positive`, `--positive-bg`, `--positive-tint`,
  `--positive-strong`, `--positive-pressed`, `--positive-border`,
  `--positive-text`
- **Negative**: `--negative`, `--negative-bg`, `--negative-tint`,
  `--negative-strong`, `--negative-pressed`
- **Premium / warning**: `--premium`, `--premium-bg`, `--premium-tint`,
  `--premium-strong`, `--premium-pressed`
- **Info**: `--info`, `--info-bg`, `--info-tint`, `--info-strong`
- **Dark surfaces**: `--accent-on-dark`, `--ink-on-dark-muted`
- **Neutral ramp**: `--color-gray-50` … `--color-gray-900`
- **Font stacks**: `--font-display`, `--font-sans`, `--font-mono`

Everything structural (type scale, spacing, radii, shadows, motion, component
tokens) lives in `00-tokens-structural.css` and normally doesn't change per
brand — though an app may override individual values after the fact if needed.

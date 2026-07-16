# Rails Template

A starter kit for new Rails apps: an application template
([`template/`](template/)) plus the plain-CSS design system it vendors — no
build step, no dependencies. The design system was extracted from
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
| `css/04-components.css` | Shared | Badges, alerts, dividers, code, spinners, progress bars, tooltips. |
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

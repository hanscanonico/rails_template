# Themes

Alternate **brand layers**. Each file here is a complete, drop-in replacement
for `css/00-tokens-brand.css`: it defines every semantic name in the
[brand contract](../README.md#brand-contract) scoped to `:root`, so the seven
shared files render unchanged. Pick one — an app uses exactly one brand file.

| Theme | File | Mood | Accent | Fonts (display / sans / mono) |
|-------|------|------|--------|-------------------------------|
| Editorial *(default)* | `../css/00-tokens-brand.css` | Cream financial broadsheet | Forest emerald | Newsreader / Inter / IBM Plex Mono |
| Midnight | `midnight.css` | Deep slate terminal, dark | Electric teal | Space Grotesk / Inter / JetBrains Mono |
| Clinical | `clinical.css` | Cool modern SaaS | Blue | Inter Tight / Inter / JetBrains Mono |
| Sunset | `sunset.css` | Warm friendly consumer | Coral | Fraunces / Plus Jakarta Sans / IBM Plex Mono |
| Mono | `mono.css` | High-contrast neo-brutalist | Electric ultramarine | Space Grotesk / Inter / Space Mono |

## Using a theme

1. Copy the chosen file into the app's stylesheet directory **as
   `00-tokens-brand.css`** (replacing the default). Everything else — the
   structural layer and the six component files — is unchanged.
2. Load that theme's Google Fonts. The `<link>` is at the top of each theme
   file. With no webfont the stacks fall back to solid system fonts, so the
   theme still reads as intended.

That's it. No JS, no build step; the shared files only reference semantic
names, so swapping the brand file is the whole rebrand.

## Previewing in the demo

`demo/index.html` loads `../css/00-tokens-brand.css` on line 8 and the Editorial
fonts on line 7. To preview a theme without copying files, temporarily point
those two lines at the theme (e.g. `../themes/midnight.css`) and its font link,
then reload. Revert when done.

## Notes on the token contract

- **Midnight** inverts the neutral ramp (`--color-gray-50` is the *darkest*,
  `--color-gray-900` the *lightest*) because the shared files use `gray-800` as
  the tooltip background against `--paper` text — on a dark theme that has to be
  a light surface. Every `--color-gray-*` usage stays legible as a result.
- **Sunset** and **Mono** add a small, clearly-labelled block of *structural
  nudges* (radii, shadows) at the end of their `:root`. The README allows an app
  to override individual structural values; these are the theme's character
  (pillowy vs. sharp) and are kept minimal. `--radius-full` is preserved so
  spinners stay circular.

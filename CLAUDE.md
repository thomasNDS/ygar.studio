# Ygar Studio — GitHub Pages

Static GitHub Pages site for **Ygar Studio**, an independent Android game studio.

## Conventions

- Each app gets its own subfolder (`enko/`, `igi/`, future apps follow the same pattern). Every app has `index.html` + `privacy-policy.html`, an `<app>:` i18n namespace (+ a `<app>_privacy:` one), an icon SVG in `assets/`, a screenshot carousel fed from
  `assets/<app>/screenshots/`, a card in the home "Our Games" grid, and a link in the shared
  footer (`_layouts/default.html`). Card and link are both gated by `listed_games` in `_config.yml`.
- **Only public games are linked** (owner ruling 2026-12-04): a game in closed test or not yet
  public gets NO link from the site (home grid, footer, cross-links). Its pages still build and
  answer at their direct URL. `listed_games: [enko, igi]` today; re-list a game by adding its id.
- All pages use **Tailwind CSS CDN** with a shared custom config (colors + font families).
- **Site languages = Burn app languages; every page in every language** (owner ruling 2026-10-22).
  The list is Burn's `SUPPORTED` in `D:\dev\burn\game\scripts\autoload\i18n.gd` (19 today);
  `_config.yml` `languages` mirrors it. Add a language there → add it here, with a full
  `_i18n/<code>.yml` (home, app pages, privacy policies, nav/footer, 404). Privacy text must stay
  legally equivalent to EN: no clause added or dropped.
- i18n via `jekyll-multiple-languages-plugin` (`{% t namespace.key %}`), NOT a JS toggle. EN is the
  default at the root (Play Console links those URLs — never move them); others under `/<code>/`.
  Links: `lp | append: "/path/" | relative_url` (`lp` = `""` or `/<code>`). Titles/descriptions come
  from `title_key`/`description_key` front-matter, rendered by the layout's own head tags.
- The layout carries the switcher, hreflang, `dir="rtl"` for `rtl_languages` (ar), and the
  `script_fonts` override (ar/hi/ja/ko/zh/vi/ru/uk — the decorative faces lack those scripts; brand
  marks opt out with `keep-font`). Use logical utilities (`ms-`/`ps-`/`rounded-e-`,
  `border-inline-start`) so RTL mirrors. Text joined around a link/email uses `{{ sp }}`,
  `{{ comma }}`, `{{ period }}` (from `_config.yml` `punctuation`: ja/zh have no spaces, 。、).
- **SEO lives in the layout head, fed by data** — never paste meta tags or JSON-LD into a page.
  Front matter: `title_key` (+ `description_key`) on every page; app pages add `app: <key>`, their
  privacy pages `app: <key>` + `privacy: true` (description = `global.privacy_meta_description`,
  `%app%` replaced). `_data/apps.yml` holds each game's package, share image, `published` flag
  (true only once its Play URL answers 200: it gates `installUrl`) and trailer. The layout derives
  title, canonical, hreflang, Open Graph/Twitter, and one JSON-LD graph (Organization, WebSite,
  WebPage, VideoGame, VideoObject, BreadcrumbList). `sitemap.xml` is ours (every page x language,
  alternates, `lastmod` from git via `_plugins/seo.rb`); `sitemap: false` = noindex (404).
  **`hidden: true`** (owner ruling 2026-12-04: a game in closed test or not public must not be
  discoverable) goes on the app page AND its privacy page: `noindex,nofollow`, out of the sitemap,
  no canonical/hreflang/JSON-LD, share tags kept, URL unchanged. Today: Burn!, Basketball, Titan
  Defense, City Transport, Ygar Solitaire. Remove it (and set `published: true`) at public launch.
  One `<h1>` per page, `<main>` comes from the layout, every `<img>` has `alt`, `width`, `height`.
  New game: add it to `_data/apps.yml` with a square PNG share image (`assets/og/`, 512 px).
- The **studio shell is shared and constant**: `_layouts/default.html` nav + footer use the dark-lapis studio chrome and the gold Macondo "Ygar" wordmark on every page.

### Shared polish layer (`assets/studio.css`)

Linked from the layout's `<body>` (after the Tailwind CDN style, so it wins ties). It holds structure
only, never an app palette: the focus ring, `.btn` (every CTA / ghost button), `.shots` (screenshot
strip), `.policy` (privacy-page reading rhythm), `.game-card` / `.beta-badge` (home), the nav/footer
`.studio-link`, and the `prefers-reduced-motion` switch. A page sets `--focus` on its wrapper to a ring
colour that reads on its ground. Secondary text must hold WCAG AA (4.5:1) on the page's own ground.

### Per-app identity (SPEC)

Each app page must reflect **its own app's** look so it reads as that product, not a studio template. The shared shell (nav/footer) stays studio chrome; the page **content** between them carries the app's identity:

- **Pull the palette, fonts, and mood from the app's own `docs/DESIGN.md`** (in its Android repo). Use inline styles / a scoped `<style>` since the Tailwind config only holds the default (Enko) tokens.
- **Gameplay copy comes from the app itself** — store `description_{en,fr}.md` and the in-app tutorial/didacticiel strings (`values*/strings.xml`) — so the site matches the real rules (e.g. player counts, objectives). Keep numbers in sync with the app (`MAX_PLAYERS` etc.).
- Keep every `_i18n/<code>.yml` 1:1 with `en.yml` (same keys, no empty values).

| App | Page identity | Source repo |
|---|---|---|
| **Enko Clues** | Dark lapis page (`#050D1F`), **purple** accent (`#7C3AED`), Noto Serif body. Matches the shared default config. | `C:\Users\Sesa725153\AndroidStudioProjects\enko` |
| **City Transport** | **Printed transit plan**: warm paper page (`#f4f1e9`), dark-ink text (`#2c3542`/`#1f2733`), water-blue rules (`#a7cbe8`), teal-slate eyebrows (`#315963`), white map tiles with `#dcd6c8` borders, green signal CTA (`#1fa45b`). Line hues (metro blue `#2569cd`, green, amber) are **accents only** — in the game a hue means a line, so they must never become page furniture. Titles **Noto Sans** with wide tracking, not Metamorphous: a decorative face fights a schematic map. | `C:\Users\Sesa725153\AndroidStudioProjects\CityTransport` |
| **Ygar Solitaire** | **The card table**: deep green ground (`#0C2B25`→`#0F3D33`), paper card faces (`#F6F1E6`), ink text (`#1E2126`), the studio gold (`#D4A832`) used only as a rule/accent, red (`#B93F36`) for the red suits and hint teal (`#3E8E7E`) for links. Noto Sans throughout — the app reserves Macondo Swash Caps for its splash wordmark, so the studio's Metamorphous title face is deliberately unused here. | `C:\Users\Sesa725153\AndroidStudioProjects\solitaire` |
| **Burn!** | **Forged lair**: wine-black page (`#12080a`→`#1d0a0e`), forged-wine sheets (`#3b151c`→`#1d0a0e`) in an iron band (`#1e1415`), raised surfaces `#241719`, bone ink (`#f4ead6`), dragon-red plaques (`#a3241f`/`#c0352a`), ember eyebrows (`#e2562b`), ember gold (`#e8b23a`) only for rims, links and the one CTA — the 70/20/10 of the app's `game/scripts/ui/ui_kit.gd`. Titles **Kurale** (the game's UI face, loaded by the page itself), body Noto Sans. | `D:\dev\burn` |
| **Igi** | **Cream parchment** page (`#F5EBD6`→`#E8D9B8`→`#C9B084`), **ink-sepia** text (`#4A3A2E`/`#2A1F18`), **slate/gold** chrome cards (`#1A2237`/`#222C44` + `#C9A24B`), **gold stone-seal** CTA, joker-hat mascot, harlequin-diamond dividers, jewel accents. Titles **Metamorphous**, body **Noto Sans** — **Noto Serif is banned** (mirrors the app's font rule). | `C:\Users\Sesa725153\AndroidStudioProjects\igi` |

## Screenshots

Real frames from the real games, never mockups, **720x1280** — the size both Godot games design
at. Photographic-looking frames go to JPEG, flat UI stays PNG (JPEG rings on crisp card edges and
small text).

| App | Where they come from |
|---|---|
| **Enko Clues** | `enko/store/Screenshot_*.jpg`, device captures. **Stale**: taken April 2026, so they predate the June visual refresh and the new launcher icon (`c6edd37`, `fd46e42`). Re-capture on a device when convenient. |
| **City Transport** | Committed in the app repo at `docs/ship/screenshots/` (its README explains the harness). Copied here; the three map boards recompressed to JPEG. |
| **Ygar Solitaire** | Generated from the game's own harness: `SHOT_SCENE` / `SHOT_VARIANT` / `SHOT_MOVES` / `SHOT_THEME` / `SHOT_SIZE` on `res://tests/shot.tscn`. Always `SHOT_THEME=emerald`, because the page's palette IS the emerald table. Capture from a **detached worktree at HEAD**, never the working tree — an in-flight refactor was caught mid-way and drew button icons on top of their labels. |

## Pre-launch apps

City Transport, Ygar Solitaire and Burn! are not on Play yet, so
`play.google.com/store/apps/details?id=...` **404s** for them. Their pages keep the link (it becomes
correct on publish) and carry a `<app>.store_status` line under the CTA saying where the app
actually is. Drop that line when the listing goes public.

They are off `listed_games` (no home card, no footer link) until they are public. They also carry a
**Beta** badge (`global.beta`) — on their home card (when listed), in studio gold, and on
their own page beside the eyebrow, drawn in that page's own chip colours. Remove the badge
and the status line together when a game reaches production.

## CI

`deploy.yml` builds with Jekyll and publishes through `actions/upload-pages-artifact`. That
artifact **is** the production deploy — the site itself — which is the one kind the owner allows
(ruling 2026-09-04, all projects: "uniquement des artefacts production"). Never add an upload of
anything else: no logs, no test reports, no coverage, no tracking bundle. Failure detail belongs
in the job log.

## Source assets

All original assets live in **`C:\Users\Sesa725153\AndroidStudioProjects\enko`**:

| Asset | Source path |
|---|---|
| Studio logo SVG | `assets/ygar_studio_logo.svg` |
| App icon (Android vector) | `app/src/main/res/drawable/ic_launcher_foreground.xml` |
| Feature graphic SVG | `store/feature_graphic.svg` |
| Studio header SVG | `store/ygar_studio_header.svg` |
| Store screenshots | `store/Screenshot_*.jpg` |
| App description (EN) | `store/description_en.md` |
| App description (FR) | `store/description_fr.md` |
| Colors | `app/src/main/res/values/colors.xml` |

## Design tokens (Tailwind config)

Shared config — Enko accent colors. Studio home uses gold overrides via inline styles.

| Token | Value | Usage |
|---|---|---|
| dark | `#050D1F` | Page background |
| card | `#0D1330` | Card background |
| accent | `#7C3AED` | Enko purple (buttons, borders) |
| accent-light | `#818CF8` | Enko purple light (labels) |
| border | `#2D1A4A` | Card/section borders |
| border-light | `#3D2A5A` | Hover borders |
| muted | `#9CA3AF` | Secondary text |

Studio home gold overrides (inline styles):
- Gold accent: `#D4A947`
- Hero glow: `rgba(185,132,12,0.14)`

Studio logo (`assets/logo.svg`): gold extrusion `#1A1200` → `#916E00`, white front face.

## Typography
- **Studio logo**: Macondo Swash Caps (Google Font) — must be used for 'ygar' in studio logo.
- **Titles**: Metamorphous (Google Font)
- **Body / UI text**: Noto Sans (Google Font) — clean, readable sans-serif with broad Unicode support

## App info

**Enko Clues**
- **Package**: `com.ygar.app.enko`
- **Play Store**: `https://play.google.com/store/apps/details?id=com.ygar.app.enko`
- **Icon**: `assets/enko-icon.svg` — a faithful copy of the app's `store/icon.svg`: a **gold maze
  around a parchment ENKO plaque** on dark lapis. It replaced the old purple meridian sphere when
  the app changed its launcher icon (`c6edd37` + `fd46e42`, June 2026). The page's icon halo is
  gold to match; **the rest of the page stays purple** — `accent_purple` is still the app's UI
  accent in `colors.xml`, and gold is only its logo / market / splash colour.
- **Source assets**: `C:\Users\Sesa725153\AndroidStudioProjects\enko`

**City Transport**
- **Package**: `com.ygar.app.citytransport`
- **Play Store**: `https://play.google.com/store/apps/details?id=com.ygar.app.citytransport` (**in review** since 2026-09-04: closed-testing release submitted, 404s until it clears)
- **Icon**: `assets/citytransport-icon.svg` — generated from the SAME fractional geometry as
  the app's own `tools/gen_logo.py`, so the site mark and the launcher icon are one drawing.
- **Source assets**: `C:\Users\Sesa725153\AndroidStudioProjects\CityTransport`

**Ygar Solitaire**
- **Package**: `com.ygar.app.solitaire`
- **Play Store**: **not published yet** — pre-launch (device hardening / internal testing
  still open in its ROADMAP). The page links to the store URL anyway, as City Transport's
  does — see **Pre-launch apps** above for the status line that goes with it.
- **Icon**: `assets/solitaire-icon.svg` — the app's own `docs/store/icon.svg` geometry
  verbatim, cross-checked against `res/drawable/ic_launcher_foreground.xml`.
- **No player-facing seeds** (owner ruling 2026-09-04, app `608af61`): deals are still
  reproducible — an engine invariant, app SPEC §4 — but the number is internal and the player
  never sees or types one. The page's vocabulary is **New game / Replay last game / Restart
  game**, the wording Microsoft Solitaire Collection uses. Never put a `#123456` back on the
  page, and say "game"/"hand", not "deal you can share".
- **Free forever**: no ads, no IAP, no paid version (its SPEC §1.3 makes that a rule, not a
  current state) — so its policy is the simplest of the four: VIBRATE only, no network.
- The app opens this policy from `game/scripts/ui/settings_screen.gd` (`PRIVACY_URL`). It used to
  point at `ygar.studio/solitaire/privacy` — a domain with no CNAME, and a path that does not
  exist; City Transport had shipped the same bug. Both now point here.
- **Source assets**: `C:\Users\Sesa725153\AndroidStudioProjects\solitaire`

**Burn!**
- **Package**: `com.ygar.app.burn`
- **Play Store**: **closed test** (2026-10-22), no public listing — pre-launch pattern above.
- **Icon**: `assets/burn-icon.png` — the app's own `app/src/main/res/mipmap-xxxhdpi/ic_launcher.png`
  copied as is (192 px), never redrawn.
- **Monetization** (app `docs/spec/monetization.md`): one paid extension, *The Demon Kingdom*
  (FR *Le Royaume des démons*), via Play Billing; AdMob rewarded ads planned after the closed test.
  No screenshot carousel yet: add one from real 720x1280 frames when the store set exists.
- **Source assets**: `D:\dev\burn`

**Basketball** / **Titan Defense**
- **Packages**: `com.ygar.app.basketball` (`D:/dev/ninja-basket`), `com.ygar.app.titan` (`D:/dev/titan-defense`).
- **Play Store**: pre-launch (closed test), pattern above. Icons `assets/basketball-icon.png` /
  `assets/titan-icon.png`: the launcher art downscaled to 192 px. No carousel yet.

**Igi**
- **Package**: `com.ygar.app.igi`
- **Play Store**: `https://play.google.com/store/apps/details?id=com.ygar.app.igi`
- **Icon**: `assets/igi-icon.svg` (joker-hat crest on slate, derived from the Igi launcher vector)
- **Source assets**: `C:\Users\Sesa725153\AndroidStudioProjects\igi`

- **Publisher**: Ygar Studio 𒅗𒃻
- **Contact**: ygar.studio@gmail.com

## Privacy policy

- One per app: `enko/privacy-policy.html` (`privacy:` namespace), `igi/privacy-policy.html`
  (`igi_privacy:`), `citytransport/privacy-policy.html` (`citytransport_privacy:`) and
  `solitaire/privacy-policy.html` (`solitaire_privacy:`) and `burn/privacy-policy.html` (`burn_privacy:`), `basketball/privacy-policy.html` (`basketball_privacy:`) and
  `titan/privacy-policy.html` (`titan_privacy:`). Those two are served at `.../privacy-policy.html`
  (`permalink`), the URL in their Play forms; fully offline, no permission, no save, so their shared
  text reuses `solitaire_privacy` with their own s3/s5/s6.
- Enko covers optional Google Play Games cloud save and **AdMob rewarded ads** (UMP consent in
  EEA/UK/CH, Settings > Privacy choices; AD_ID permission; no purchases since Play Billing was
  removed, Oct 2026); Igi is fully offline
  (no network access, no cloud, no third-party services); **City Transport** is offline too but
  has **in-app purchases**, so its policy carries a Play Billing section and declares the
  `com.android.vending.BILLING` permission alongside `VIBRATE`.
- **Burn!** also has ads: Play Billing (extension), Play Asset Delivery, and an AdMob
  section written as it will apply after the closed test (advertising ID, consent, Google links).
  Re-check it against the app's manifest/`build.gradle.kts` when AdMob actually lands.
- **Every language must be kept in sync** when updating policy text.
- City Transport's policy is a MIRROR: the source of truth is `docs/legal/privacy-policy.md` in
  the app repo, and the app links here (`PRIVACY_URL` in `game/scripts/ui/settings.gd`). Change
  one, change the other.

## Search Console (2026-12-04)

- Property: URL prefix `https://ygar-studio.github.io/pages/`, under **ygar.studio@gmail.com** (Chrome
  account index 4 in the debug profile: `https://search.google.com/u/4/search-console/...`).
- Ownership: HTML-file method. `google4a2e5300c22e7923.html` at the repo root must **never be removed**
  (content `google-site-verification: google4a2e5300c22e7923.html`).
- Sitemap: submitted as `sitemap.xml` (95 URLs, public games only; hidden games are `noindex` and absent).
  Re-submit is not needed after content changes: Google re-reads it. Right after the first submit (2026-12-04) the status read "Couldn't fetch" although the file answers 200
  `application/xml` (normal for a fresh property): check Sitemaps > status again after a day or two.
- How it was done (debug-chrome Playwright, `context.newPage()`, DOM `evaluate` clicks, no screenshots
  needed): welcome page > "Add a website" > URL prefix > Enter URL; copy the file name from "Verify
  ownership"; commit that file at the repo root and push; reopen the same flow, it reports "Ownership
  auto verified"; then `.../sitemaps?resource_id=<encoded property URL>`, type `sitemap.xml`, click SUBMIT.
- Add a game to Google: remove `hidden: true` from its two pages, set `published: true` in
  `_data/apps.yml`, add its id to `listed_games` in `_config.yml`; it joins the sitemap on the next build.

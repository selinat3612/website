# selinatran.com

Selina Tran's portfolio: a static site built with [Zola](https://www.getzola.org) (0.23, Tera templates with components, Sass), with no theme. Selina is a UI/UX designer and owns every design decision.

## Working with Selina

- The design follows Selina's Figma mockups of the home page and a case study: white page, gray rounded panels, Inter. Reuse its pieces and the values at the top of `sass/site.scss`. Don't add visual design (colors, fonts, spacing, effects, layout ideas) that wasn't asked for. If a request leaves a choice open that matters, ask, or offer two or three options.
- Never invent content about Selina: no made-up bio, projects, clients, quotes or numbers. Ask, or leave a visible gap (`photo` for images).
- Explain changes in terms of what they look like, not the code. Say which page to open to see them.
- Keep it accessible: semantic HTML, alt text, visible keyboard focus, readable contrast. If a requested design conflicts with this, say so.
- Don't commit or push unless asked. A push to `main` goes live.

## Commands

Tools and git hooks are set up in one of two ways. Use whichever the machine has, and don't install Nix on Selina's Mac.

- **Mac (Selina):** `scripts/setup-mac.sh` installs the tools from `Brewfile` with Homebrew. Run commands directly. Scripts must work with the Bash 3.2 and BSD tools that macOS ships.
- **Nix (Owen):** `direnv allow` once, or `nix develop -c <command>`.

A tool added to one of `Brewfile` and `flake.nix` goes in the other too.

```bash
scripts/preview.sh            # preview, with drafts, at http://127.0.0.1:1111 (another port if that is taken: read its output)
zola check --skip-external-links
pre-commit run --all-files    # before finishing: templates, links, spelling, file sizes
```

New files must be `git add`ed for the hooks to see them. Spell-check false positives go in `_typos.toml`.

## Where things are

- `sass/site.scss`: the only stylesheet. Split it into partials as it grows.
- `templates/base.html`: the frame of every page. `index.html` is the home page, `section.html` a list of cards, `page.html` everything else. `partials/` has the navigation, page header and backlinks.
- `templates/components/`: `arrow`, `card`, `figure`, `photo`, `points`, `youtube` and `seo`. Usage is at the top of each file.
- `content/`: the pages, in Markdown. `content/_index.md` is the introduction and the "special sauce" on the home page.
- `zola.toml`: site address, the "Let's Connect" buttons (`social`), media address.
- `static/`: files served as they are, such as fonts and scripts. The font, `fonts/inter.woff2`, is cut down to Latin and Vietnamese letters, weights 400 to 700.

A page can have its own layout with `template = "name.html"` in its front matter.

## Content

- A project or hobby is `content/<projects|hobbies>/<name>/index.md`, with its images next to it. Copy an `example` folder. `draft = true` keeps it off the site.
- Projects and hobbies are ordered by `weight`, 1 first; a project's big number is its place in that order. In `[extra]`, `thumbnail` is the card's image, `summary` the longer text on the Projects page, `headline` a different line under the title on the page itself, `tags` the pills, and `facts` the boxes such as Role and Timeline.
- Projects and Hobbies (titled "Fun") appear in the navigation once they have a published page, and projects also on the home page. A page directly under `content/`, such as `content/resume/index.md`, gets its own navigation link, ordered by `weight`, after them, or before them with `nav_first = true` in `[extra]`.
- **Collections:** for a topic with several posts, rename its `index.md` to `_index.md`, add `sort_by = "date"`, and put each post in `<name>/<post>/index.md`. It stays one card. Links to it need the new file name.
- Link between pages with `[text](@/projects/name/index.md)`. The target then lists the link under "Mentioned in".
- `card.png` (1200 × 630) in `content/`, or next to a page, is the link-preview image.

## Images and video

- Commit PNGs and JPEGs next to the page at full resolution, up to 2 MB, and show them with `figure`, which serves resized WebP.
- Videos, GIFs and other large files go in the Cloudflare R2 bucket, never in git: `scripts/media.sh [--loop|--raw] <file> <project>/<name>.mp4`. It encodes, uploads, and prints the snippet to paste. Uploading needs `npx wrangler login` once.
- To replace a video, upload it under a new name; the old one is cached for 30 days.
- Hooks and CI refuse videos, archives, design source files and files over 2 MB, and `media:` names that aren't in the bucket. Never bypass them with `--no-verify`.

## Deploy

`.github/workflows/deploy.yml` deploys pushes to `main` to Cloudflare Pages, and pull requests to `https://<branch>.selina-tran-com.pages.dev`. `links.yml` checks external links weekly. First-time setup is in `QUICKSTART.md`.

When bumping Zola, change `ZOLA_VERSION` and `ZOLA_SHA256` in both workflows and `zolaVersion` in `flake.nix`, then run `nix flake update`. Homebrew always installs the newest Zola, so a Mac can get ahead of CI: if a build differs between the two, compare `zola --version` first.

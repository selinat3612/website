# selina-tran.com

Your portfolio site. It's intentionally plain right now: the pages and the publishing are in place, and the design is yours to make. You can do that by describing what you want to an AI agent, such as Claude Code, opened in the `website` folder.

## Setting up your Mac

You do this once, in the Terminal app.

1. Install [Homebrew](https://brew.sh) by pasting the command from its home page. At the end it prints a couple of "Next steps" commands; run those too.
2. Download the site. The sign-in opens your browser:

   ```bash
   brew install gh
   gh auth login
   gh repo clone selinat3612/website
   cd website
   ```

3. Install the rest:

   ```bash
   scripts/setup-mac.sh
   ```

To see the site, run `scripts/preview.sh` and open the address it prints (usually <http://127.0.0.1:1111>), or ask your agent to. Press Control-C to stop it.

To put the site online for the first time, follow [QUICKSTART.md](QUICKSTART.md).

## Asking for design changes

Start with **"Start the preview and give me the link."** The page updates as the agent works.

**Set the overall look**

> Here's a screenshot of my Figma style guide. Set up the site's colors, type sizes and spacing to match, for light and dark mode. Don't change any layouts yet.

**Build a layout from a mockup**

> Make the home page match home-desktop.png and home-mobile.png. Ask me about anything the mockups don't show, like hover states and in-between widths.

**Change one thing**

> On the project cards, put the title above the image and make the gap between cards 32px. Leave everything else alone.

**Explore before deciding**

> Show me three different layouts for a project page, as separate drafts I can compare. Don't change the real one.

**Add motion**

> When I hover a project card, scale the image up slightly over 200ms, ease-out. Turn it off for people who prefer reduced motion.

**Add a project**

> Start a new project called "Checkout redesign", as a draft. Its images are in ~/Desktop/checkout. Ask me for the text you need.

**Check the result**

> Look at every page at phone, tablet and desktop widths, and check contrast and keyboard use. List the problems before fixing anything.

**Publish**

> Put this up as a pull request so I can see a preview link.

> This looks good, publish it.

### What helps

- **Show it.** Exported frames or screenshots work better than descriptions. Give the file's location or paste the image.
- **Be exact where you care**, with hex codes, pixel sizes and font names, and say "your call" where you don't.
- **Say what shouldn't change.**
- **Go one step at a time:** colors and type, then layout, then details.
- **React like you would in a critique.** "The title competes with the image" is enough to work from.
- **Ask to undo.** Asking the agent to commit when you like something gives you a point to return to.

## How it works

- **Zola** turns the text in `content/`, the layouts in `templates/` and the styles in `sass/` into a website.
- **GitHub** keeps the files and their history. Updating the `main` branch publishes the site.
- **Cloudflare** hosts the site, and stores videos separately because they are too big for GitHub.
- **Automatic checks** catch broken links, typos and oversized files before they go live.

The technical details are in [AGENTS.md](AGENTS.md), which agents read by themselves.

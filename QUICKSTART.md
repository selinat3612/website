# Quickstart: getting the site online

GitHub Actions builds the site. Cloudflare Pages serves it. Cloudflare R2, a storage "bucket", holds the videos, which are too big for git. You do this once.

## What you need

| | Where it goes |
| --- | --- |
| A [Cloudflare account](https://dash.cloudflare.com/sign-up), with a payment method for R2 | |
| The domain `selina-tran.com`, in that Cloudflare account | |
| A Cloudflare **API token** | GitHub secret `CLOUDFLARE_API_TOKEN` |
| Your Cloudflare **account ID** | GitHub secret `CLOUDFLARE_ACCOUNT_ID` |

The token is a password: it goes in the GitHub secret and nowhere else, not in a file or a chat. Uploading videos doesn't use it; that goes through `wrangler login` on your computer.

Run the commands below from the repository, inside the dev shell (`direnv allow` or `nix develop`; see [AGENTS.md](AGENTS.md#commands)). For `npx` alone, [Node.js](https://nodejs.org) is enough.

## 1. Domain

Buying it from Cloudflare (**Domains** in the dashboard) is simplest, as it is then already set up. If it was bought elsewhere, add it to the Cloudflare account as a site and change its nameservers to the two Cloudflare gives you.

**Using another domain?** Replace `selina-tran.com` in `base_url` and `media_url` in `zola.toml`, and in `.github/workflows/links.yml`, and use yours in the steps below.

## 2. Pages project

```bash
npx wrangler login      # opens the browser
npx wrangler pages project create selina-tran-com --production-branch=main
npx wrangler whoami     # shows the account ID, for step 3
```

## 3. API token and GitHub secrets

1. In Cloudflare: **My Profile → API Tokens → Create Token → Create Custom Token**.
2. Permissions: **Account · Cloudflare Pages · Edit**. Nothing else.
3. Account Resources: include only your account. Create it and copy the token; it is shown once.
4. In the GitHub repository: **Settings → Secrets and variables → Actions → New repository secret**. Add `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`. Only the repository's owner (`selinat3612`) can do this.

## 4. First deploy

Push to `main`, or run **Actions → Build and deploy to Cloudflare Pages → Run workflow**. Open the run and check that its **Deploy** step ran: without the secrets it is skipped, and the run is still green.

The site is now at `selina-tran-com.pages.dev`, but **its styles and links won't work until step 5**, because its links point to `selina-tran.com`.

## 5. Connect the domain

**Workers & Pages → selina-tran-com → Custom domains → Set up a domain** → `selina-tran.com`. Cloudflare adds the DNS record and certificate. Once it shows *Active*, the site is live.

## 6. Bucket for videos

This can wait until you have a video to show.

1. **R2 Object Storage** in the sidebar → enable it. It asks for a payment method even though this stays in the free tier (10 GB stored, no download charges).
2. **Create bucket** → name `selina-tran-media`, location Automatic, Standard storage. Or `npx wrangler r2 bucket create selina-tran-media`.
3. In the bucket: **Settings → Custom Domains → Add** → `media.selina-tran.com`. Leave **Public Development URL** (r2.dev) disabled: it is rate-limited and isn't cached.
4. Once that shows *Active*, test it:

   ```bash
   scripts/media.sh --raw README.md test/readme.txt
   curl -I https://media.selina-tran.com/test/readme.txt     # should say 200, with a cache-control header
   npx wrangler r2 object delete selina-tran-media/test/readme.txt --remote
   ```

No CORS rules are needed. Uploading from another computer needs `npx wrangler login` there first.

## If something is wrong

| What you see | Likely cause |
| --- | --- |
| Green run, but nothing deployed | A secret is missing or misspelled, so Deploy was skipped |
| Deploy fails with an authentication error | The token lacks **Cloudflare Pages: Edit**, or the account ID is from another account |
| Deploy says the project doesn't exist | Step 2 wasn't done, or the name differs from `PAGES_PROJECT` in `deploy.yml` |
| The page has no styles | You are on `pages.dev` before step 5, or `base_url` doesn't match the domain |
| `check-media: ... -> 404` | The video isn't uploaded; run `scripts/media.sh` |

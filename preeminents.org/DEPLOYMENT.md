# Production Deployment & Hardening Runbook (`preeminents.org`)

This runbook documents how to deploy the local fixes, custom child theme (`plugins/themes/preeminent/`), sanitized SQL migration (`migrations/01_cleanup_and_theme.sql`), Apache hardening (`.htaccess`), and `config.inc.php` security updates to the live DirectAdmin/Apache hosting server.

---

## 1. Summary of Workspace Deliverables

| Item | Location | Purpose |
| :--- | :--- | :--- |
| Custom Child Theme | `public_html/plugins/themes/preeminent/` | Complete Archive.org-style theme extending `DefaultThemePlugin` across portal, press collections, catalog Grid/List views, Book & Chapter Item Theater, search, auth cards, editorial/docs pages, SEO meta tags, JSON-LD Schema.org, and sitemap filtering. |
| Apache Configuration | `public_html/.htaccess` | Blocks access to `config.inc.php`, `cache/`, `dbscripts/`, `tools/`, `.sql`/`.json`/`.log` files; forces HTTP → HTTPS (exempting `.well-known/`); routes `/sitemap.xml` and clean RESTful URLs. |
| Robots Policy | `public_html/robots.txt` | Blocks internal directories and declares `Sitemap: https://preeminents.org/sitemap.xml`. |
| SQL Cleanup Migration | `migrations/01_cleanup_and_theme.sql` | Removes pasted AI HTML wrappers (`data-path-to-node`, `model-response-message-contentr_*`, `.container`), fixes `pracd` (`Carrier` → `Career`), fixes `ptt`/`pwgk`/`prp` markup and stale `/index.php/pr/` links, removes `prp`'s mismatched banner image, activates `preeminent` across the site + 15 presses, and adds `pijc` published books (`4, 5, 6`) to `new_releases`. |
| SQL SEO Migration | `migrations/02_seo_metadata.sql` | Adds unique 140–160 char `searchDescription` entries across all 15 presses and ensures Google Scholar + Dublin Core plugins stay enabled. |
| Webroot Cleanup | `public_html/omp-3.5.0-3/` (removed) | Removed redundant empty `omp-3.5.0-3` folder from webroot. |

> **Important:** Keep `migrations/`, `DEPLOYMENT.md`, `preemine_dsd.sql`, `preemine_dsd.json`, and `TemporaryRorRegistryCache.zip` **outside** `public_html/`.

---

## 2. Pre-Deployment Backup & Live Divergence Check

Before applying any changes on the live server (`preeminents.org`):

1. **Take a fresh live backup** of both the live database (`preemine_dsd`) and `public_html/` via DirectAdmin / phpMyAdmin / SSH.
2. **Investigate why live currently renders unstyled HTML & `0 Titles` in `pijc`:**
   Compare the live database against `preemine_dsd.sql`:
   ```sql
   SELECT setting_name, setting_value FROM site_settings WHERE setting_name = 'themePluginPath';
   SELECT press_id, setting_value FROM press_settings WHERE setting_name = 'themePluginPath';
   SELECT plugin_name, context_id, setting_name, setting_value FROM plugin_settings WHERE plugin_name LIKE '%theme%';
   SELECT product, product_class_name, current, lazy_load FROM versions WHERE product_type = 'plugins.themes';
   SELECT submission_id, context_id, status FROM submissions;
   ```
   - Verify whether `defaultthemeplugin` was disabled or `versions` / `submissions` differ from the `2026-12-04 10:14` dump.
   - If live `submissions` (`4, 5, 6`) were deleted or unpublished after `10:14`, restore them from `preemine_dsd.sql` before proceeding (or verify in OMP Admin).

---

## 3. Deploy Files to Production

1. **Upload the child theme directory** to the live server:
   - Upload `public_html/plugins/themes/preeminent/` → `/home/preemine/domains/preeminents.org/public_html/plugins/themes/preeminent/`
2. **Upload `.htaccess` and `robots.txt`** to the live webroot:
   - Upload `public_html/.htaccess` → `/home/preemine/domains/preeminents.org/public_html/.htaccess`
   - Upload `public_html/robots.txt` → `/home/preemine/domains/preeminents.org/public_html/robots.txt`
3. **Remove the empty directory on production** (if present):
   - Delete `/home/preemine/domains/preeminents.org/public_html/omp-3.5.0-3/`
4. **Verify PHP `8.2+` and extensions on production** (including `ftp`, `gd`, `intl`, `mbstring`, `mysqli`, `openssl`, `fileinfo`, `xml`, `zip`).

---

## 4. Register Theme & Apply SQL Migration

1. **Register the `preeminent` plugin version** via SSH (inside `public_html/`):
   ```bash
   php lib/pkp/tools/installPluginVersion.php plugins/themes/preeminent/version.xml
   ```
   *(Note: `migrations/01_cleanup_and_theme.sql` also includes an idempotent `INSERT INTO versions ... WHERE NOT EXISTS` fallback if you do not have SSH access.)*
2. **Apply the SQL migrations** via phpMyAdmin or `mysql` CLI:
   - Import/execute `migrations/01_cleanup_and_theme.sql` and `migrations/02_seo_metadata.sql` against the live `preemine_dsd` database.
3. **Clear all OMP compiled caches** (crucial so Smarty and LESS recompile cleanly):
   ```bash
   rm -f cache/*.css cache/t_compile/*.php cache/_db/*.php
   ```
   *(Or delete all files inside `cache/` **excluding** `cache/.htaccess` or subdirectories themselves — leave the `cache/t_compile`, `cache/t_cache`, `cache/t_config`, `cache/_db`, `cache/HTML`, `cache/URI`, `cache/opcache` folders intact and writable by PHP.)*
4. **Rebuild the search index and drain queued indexing jobs**:
   ```bash
   php tools/rebuildSearchIndex.php
   php lib/pkp/tools/jobs.php run
   ```

---

## 5. Production `config.inc.php` Security Hardening

Edit `/home/preemine/domains/preeminents.org/public_html/config.inc.php` directly on the server (never commit live credentials):

1. **Rotate placeholder secret salt & API secret (`[security]`):**
   Generate two random 64-character hex strings (`php -r "echo bin2hex(random_bytes(32)) . PHP_EOL;"`) and update:
   - `salt = "<generated-64-char-hex>"` *(replaces default `"YouMustSetASecretKeyHere!!"`)*
   - `api_key_secret = "<generated-64-char-hex>"`
2. **Enforce HTTPS (`[security]`):**
   - `force_ssl = On`
   - `force_login_ssl = On`
   *(Only enable after verifying `https://preeminents.org/` serves a valid SSL certificate.)*
3. **Optional Clean URLs (`[general]`):**
   - Set `restful_urls = On` to drop `/index.php/` from generated URLs (supported by the new `.htaccess` rewrite rule).
   - Verify `allowed_hosts = '["preeminents.org"]'` (add `"www.preeminents.org"` if `www` resolves to the same site).
4. **Spam Protection (`[captcha]`):**
   - Enable built-in privacy-friendly ALTCHA (`altcha = on` with a generated `altcha_hmackey`) or Google reCAPTCHA keys to protect `user/register` and `login`.
5. **Email Deliverability (`[email]`):**
   - Configure authenticated SMTP (`smtp = On`, `smtp_server`, `smtp_port`, `smtp_auth`, credentials) and a valid `@preeminents.org` `default_envelope_sender` with SPF/DKIM/DMARC DNS records.

---

## 6. Follow-Up Content Tasks in OMP Admin

- **Press `2` (`prp` - Preeminent Research Publication):** Upload a dedicated *Preeminent Research Publication* banner image under **Website → Appearance → Setup → Homepage Image** (the mismatched *Preeminent News Bulletin* banner setting was cleared).
- **Press `10` (`pijc`):** Attach downloadable PDF/EPUB **Publication Formats** under each published submission (`4`, `5`, `6`) → **Publication → Publication Formats → Add Format & Upload File** so readers can view/download the books directly from the book landing pages.
- **Check other presses (`3`–`9`, `11`–`16`):** Verify `homepageImage`, contact addresses, and editorial mastheads as monographs are published.

---

## 7. Post-Deployment Smoke Test Checklist

- [ ] `http://preeminents.org/` redirects (`301`) to `https://preeminents.org/`.
- [ ] `https://preeminents.org/` renders the deep-navy header, `Register` / `Login` links, cleaned institutional overview, and 3-column press grid (`200 OK` on CSS, JS, and fonts; `0` console/mixed-content errors).
- [ ] `https://preeminents.org/index.php/prp` (or `/prp` if `restful_urls = On`) renders the full *Preeminent Research Publication* overview in `<main>` and a concise footer.
- [ ] `https://preeminents.org/index.php/pijc` displays the 3 *New Releases* on the homepage and `3 Titles` on `/catalog` and `/search`.
- [ ] `https://preeminents.org/index.php/pracd` shows `"Preeminent Research Academy and Career Development Center"`.
- [ ] `https://preeminents.org/config.inc.php` returns `403 Forbidden`.

---

## 8. GitHub CI Validation & VS Code FTPS Deployment

The workspace tracks all clean `public_html/` runtime code, `plugins/themes/preeminent/`, `.htaccess`, `robots.txt`, `public/`, `migrations/*.sql`, and `DEPLOYMENT.md` in Git (`anya0123/preeminets.org`), while keeping `config.inc.php`, `cache/`, `files/`, logs, dumps, and `.vscode/sftp.json` out of Git.

### A. GitHub Actions Validation (`ci.yml`)

- Runs automatically on `push` and `pull_request` to `main` via `.github/workflows/ci.yml` (**no GitHub FTP/SFTP secrets required**).
- Verifies secret/cache safety, required deliverables, PHP `8.2` syntax (`php -l`), XML manifests (`version.xml`, `settings.xml`), JavaScript syntax (`node --check`), and LESS compilation (`fonts.less` + `preeminent.less`).

### B. Deploying via VS Code `.vscode/sftp.json` (InfinityFree FTPS)

1. Open `.vscode/sftp.json` and replace `<your-if0_xxxxxxxx-ftp-username>` with your **InfinityFree FTP Username** (shown under **Account → FTP Details** in the InfinityFree Client Area; host is `ftpupload.net`, protocol `ftp`, port `21`, `"secure": true`).
   - Use `"remotePath": "/htdocs"` for your account's primary domain, or `"/<yourdomain.com>/htdocs"` if hosting an addon domain.
2. In VS Code Explorer (`preeminents.org/preeminents.org/public_html/`), right-click and upload runtime folders/files (`.vscode/sftp.json` automatically ignores `config.inc.php`, `cache`, `Sun-ExtA.ttf`, and `Sun-ExtB.ttf`). Enter your InfinityFree hosting account FTP password when VS Code prompts.
   - Set `"uploadOnSave": true` in `.vscode/sftp.json` only after your initial upload completes cleanly.

---

## 9. InfinityFree Migration & OMP 3.5.0-3 Compatibility Notes

InfinityFree free hosting enforces strict platform limits compared to cPanel/DirectAdmin VPS or shared hosting — verify these before switching live DNS:

1. **No SSH / SFTP (`port 22`):** InfinityFree only allows **FTP / Explicit FTPS** via `ftpupload.net` on port `21`.
2. **Everything must live inside `/htdocs/`:** InfinityFree deletes files placed outside `htdocs/`. Set OMP's `files_dir` inside `config.inc.php` to your `htdocs/omp_files` path (for example `/home/vol.../htdocs/omp_files`) and upload `files/presses/` there — `.htaccess` already blocks direct HTTP requests to `/files` and `/omp_files`.
3. **10 MB max file size & 30,000 inode caps:** `lib/pkp/lib/vendor/mpdf/mpdf/ttfonts/Sun-ExtA.ttf` (`21.93 MB`) and `Sun-ExtB.ttf` (`16.82 MB`) exceed InfinityFree's 10 MB per-file limit and are excluded in `.vscode/sftp.json`. Keep `cache/` and `scheduledTaskLogs` cleaned so total files stay well below 30,000 inodes.
4. **Locked PHP extensions (`platform_check.php`):** OMP 3.5.0-3 requires PHP `8.2+` with `bcmath`, `curl`, `dom`, `fileinfo`, `filter`, `ftp`, `gd`, `hash`, `intl`, `json`, `libxml`, `openssl`, `pcre`, `session`, `tokenizer`, `xml`, `zip`, and `zlib`. InfinityFree free tier locks `php.ini` and extension toggles — test `index.php` first before moving DNS; if `platform_check.php` reports a missing extension (`intl`, `ftp`, `fileinfo`, etc.), OMP 3.5 cannot run on that free node without upgrading or switching hosts.
5. **MySQL & `config.inc.php`:** Update `[database]` `host` (for example `sqlXXX.infinityfree.com`), `username`, `password`, and `name` from **InfinityFree Control Panel → MySQL Databases**, import your database + `migrations/01_cleanup_and_theme.sql` + `migrations/02_seo_metadata.sql` via InfinityFree phpMyAdmin, and ensure `htdocs/cache/` (`t_cache/`, `t_compile/`, `t_config/`, `_db/`, `HTML/`, `URI/`, `opcache/`) folders exist.
6. **API / Crawler / Sitemap note:** InfinityFree free tier injects a browser JS challenge cookie (`?i=1`) that blocks non-browser clients (curl, external sitemaps, OAI-PMH harvesters) unless Cloudflare/custom DNS is configured carefully.

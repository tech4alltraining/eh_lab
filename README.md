# 6158 Ethical Hacking Lab

Quarto website for Course 6158 (Diploma, Semester 6): 12 experiments, a lab manual guide, and an open-ended experiment page. It is published with GitHub Pages.

## Open a wave

Edit **one word** in [`_release.yml`](_release.yml), then commit and push:

```yaml
wave-2: published   # was: upcoming
```

The sidebar, search, links, status badges and page contents all follow that flag. Locked pages are left out of the site.

> If this repository is public, students can still read locked experiments in the source files. Use a private repository if that matters. GitHub Pages on a private repository needs a paid GitHub plan.

## Work on the site

```bash
conda activate quarto
quarto preview
```

`quarto render` builds the site into `_site/`. Every page starts with `wave: N` in its front matter, which links it to its flag. To review locked pages, set their wave to `published` locally and do not commit the change.

## Publish it the first time

1. Push this folder to a GitHub repository, on the `main` branch.
2. In the repository, open **Settings → Pages** and set **Source** to **GitHub Actions**.
3. Push again, or run *Publish site* from the **Actions** tab.
4. Optional: put the site's address in `site-url` in `_quarto.yml`.

## Files

| Path | Purpose |
|---|---|
| `_release.yml` | Wave flags. The only file to edit for a release |
| `_quarto.yml` | Site settings and sidebar |
| `index.qmd` | Home page: ethics banner, lab machines, legal scope, release table |
| `manual-guide.qmd` | Five-section record sheet, rules and Result rubric |
| `experiments/` | `exp-01.qmd` to `exp-12.qmd` |
| `exams/` | Lab Exam I and II notes |
| `open-ended/index.qmd` | M4.04 stub |
| `_includes/` | Notes shared by the experiment pages |
| `_tools/` | Scripts behind the wave flags and badges |
| `_drafts.yml` | Generated from `_release.yml`. Do not edit |
| `styles.scss` | Colours, badges, and print rules (printing leaves out Part A) |

`execute: freeze: auto` is on. The pages contain no executable code today. If you add some, commit the `_freeze/` folder, so that published pages are not run again in later builds.

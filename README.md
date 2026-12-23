# ai-factory-websites

[![CI](https://github.com/barbarosydev/ai-factory-websites/actions/workflows/ci.yml/badge.svg)](https://github.com/barbarosydev/ai-factory-websites/actions/workflows/ci.yml)

Small business websites that an AI software factory built from GitHub issues. Local language models write the texts, a template turns them into plain HTML and CSS, and every page has to pass the same browser checks before it is merged. The businesses are fictional and the issues are test requests.

The factory itself lives in [`ai-software-factory`](https://github.com/barbarosydev/ai-software-factory). This repo holds its requests, its output and the checks that judge it.

| [Harbour Lane Records](sites/harbour-lane-records/index.html) | [Goldschmiede Lindenhof](sites/goldschmiede-lindenhof/index.html) |
| --- | --- |
| ![Dark page of a record shop in Bristol](sites/harbour-lane-records/evidence/desktop.png) | ![Light page of a goldsmith in Erfurt](sites/goldschmiede-lindenhof/evidence/desktop.png) |

## Sites

| Site | Language | Asked for in | Changed in |
| --- | --- | --- | --- |
| [Harbour Lane Records](sites/harbour-lane-records/), record shop | English | [#41](https://github.com/barbarosydev/ai-factory-websites/issues/41) | |
| [Polly's Paws](sites/pollys-paws/), dog groomer | English | [#42](https://github.com/barbarosydev/ai-factory-websites/issues/42) | |
| [Goldschmiede Lindenhof](sites/goldschmiede-lindenhof/), goldsmith | German | [#46](https://github.com/barbarosydev/ai-factory-websites/issues/46) | [#54](https://github.com/barbarosydev/ai-factory-websites/issues/54) |
| [Yogaraum Isarufer](sites/yogaraum-isarufer/), yoga studio | German | [#40](https://github.com/barbarosydev/ai-factory-websites/issues/40) | |
| [Kaffeekultur Berlin](sites/kaffeekultur-berlin/), coffee shop | English | [#5](https://github.com/barbarosydev/ai-factory-websites/issues/5) | [#9](https://github.com/barbarosydev/ai-factory-websites/issues/9), [#17](https://github.com/barbarosydev/ai-factory-websites/issues/17), [#44](https://github.com/barbarosydev/ai-factory-websites/issues/44) |
| [Konditorei Flora Berlin](sites/konditorei-flora-berlin/), bakery | English | [#7](https://github.com/barbarosydev/ai-factory-websites/issues/7) | [#24](https://github.com/barbarosydev/ai-factory-websites/issues/24) |
| [Buchhandlung Morgenrot](sites/buchhandlung-morgenrot/), bookshop | English | [#15](https://github.com/barbarosydev/ai-factory-websites/issues/15) | [#26](https://github.com/barbarosydev/ai-factory-websites/issues/26) |
| [Kiezgarten Kaffee](sites/kiezgarten-kaffee/), coffee shop | English | [#22](https://github.com/barbarosydev/ai-factory-websites/issues/22) | |

An earlier version of the factory built the last four. [Pull request 32](https://github.com/barbarosydev/ai-factory-websites/pull/32) moved them to the current page template.

The issues also show what the factory does with requests it cannot take. It [asked back](https://github.com/barbarosydev/ai-factory-websites/issues/42) when one said only "a nice website for my business", and turned down an [online shop](https://github.com/barbarosydev/ai-factory-websites/issues/36) and [live delivery tracking](https://github.com/barbarosydev/ai-factory-websites/issues/43).

## How a request moves

The label of an issue is its state:

| Label | Meaning |
| --- | --- |
| `factory:ready` | Waiting for the factory, which looks every 30 seconds |
| `factory:running` | A build is running |
| `factory:waiting` | The factory asked a question. A reply on the issue continues the work |
| `factory:review` | The pull request is open, with screenshots and notes. Once a person approves it and the checks are green, the factory merges it |
| `factory:rejected` | Closed with the reason |
| `factory:failed` | No version passed the checks after three attempts, or an error stopped the work |

The factory answers only its owner. Issues, replies and approvals from other accounts are ignored, because the repo is public.

## The checks

[`tests/site.spec.mjs`](tests/site.spec.mjs) opens each page in Chromium with Playwright. The factory runs it while it builds, and CI runs it again for every site.

- **Accessibility:** no axe-core violation of WCAG 2.1 A or AA, on desktop and phone.
- **Layout:** nothing wider than the screen at 1280 and 375 pixels.
- **Structure:** one `h1`, no skipped heading level, no duplicate id, a `:focus-visible` style, a phone menu that opens and closes.
- **Links and requests:** every anchor has a target, and the page loads nothing from another host.
- **Content:** navigation, sections and footer match the site's `spec.json`, with no placeholder text and no section purpose from `spec.json` copied into the page.

These checks cannot tell whether an opening hour is right. That is why a person approves every page.

## Each site folder

| File | What it is |
| --- | --- |
| `spec.json` | What the PM agent decided: sections, navigation, colors |
| `content.json` | The texts. A later change edits these |
| `index.html`, `styles.css`, `script.js` | The page, without a framework or build step |
| `evidence/` | Screenshots from the checks |

## Run it

[docs/prerequisites.md](docs/prerequisites.md) has the one-time setup. If your shell does not find `task`, run `eval "$(mise activate zsh)"` first. Then:

```bash
task preview -- --open                     # browse all sites
SITE_SLUG=pollys-paws task test            # check one site
ALL_SITES=1 task ci                        # everything CI runs
```

More in the [runbook](docs/runbook.md) and the [decision records](docs/adr/README.md).

[MIT](LICENSE)

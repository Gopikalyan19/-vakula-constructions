# Vakula Constructions

The website of Vakula Constructions, a civil contractor building highways, bridges, irrigation works, and urban infrastructure, along with commercial, industrial, and residential buildings.

![Home page of the Vakula Constructions website](docs/home.jpg)

## Overview

- **Static HTML.** No server, database, or framework.
- **Self-contained pages.** Styles, scripts, fonts, and images are built into each HTML file. Only the three Home page videos are separate files.
- **Responsive.** Laid out for phones, tablets, and desktop screens.
- **Accessible.** Semantic markup, image descriptions, keyboard-friendly menus, and support for reduced motion.
- **Quick to start.** Text and menus load first, and the remaining photos follow.
- **No cookies or trackers.**

## Pages

| Page | File | Purpose |
| --- | --- | --- |
| Home | `index.html` | Introduction to the company and its work |
| About | `website/about.html` | Principles, process, and scope of work |
| Quality & Safety | `website/quality.html` | Checks at each stage, concrete strength, and site safety |
| Projects | `website/projects.html` | Types of project, with filters |
| Expertise | `website/expertise.html` | Six construction sectors and six work packages |
| Insights | `website/insights.html` | Short guides to how roads and buildings are made |
| Contact | `website/contact.html` | Project enquiry form that opens as an email |
| Privacy Policy | `website/privacy.html` | How enquiry details are handled |
| Terms of Service | `website/terms.html` | Terms for using the website |
| Not found | `404.html` | Shown for an address that does not exist |

## Technology

| Area | Used |
| --- | --- |
| Markup and scripts | HTML5 and plain JavaScript, with no runtime libraries |
| Styles | Tailwind CSS 3.4.17 (standalone, included in the repository) |
| Fonts | Overpass and Overpass Mono, embedded in each page |
| Build | PowerShell, Bash, and Perl |

## Getting started

To view the site, clone the repository and open `index.html` in a browser. Nothing needs to be installed.

```
git clone https://github.com/Gopikalyan19/-vakula-constructions.git
```

To rebuild it you need Windows and [Git for Windows](https://git-scm.com), which includes Bash and Perl.

1. Edit the files in `source/`.
2. Run `source/build.cmd`.
3. Open `index.html` to check the result.

> `index.html`, `404.html`, `robots.txt`, `sitemap.xml`, and everything in `website/` are generated. Changes made there are replaced by the next build.

## Project structure

```
.
├── index.html               Home page (generated)
├── 404.html                 Not found page (generated)
├── robots.txt              Rules for search engines (generated)
├── sitemap.xml             List of pages for search engines (generated)
├── website/                 Other pages (generated) and videos
├── docs/                    Images for this README
└── source/
    ├── build.cmd            Starts the build
    ├── build.ps1            Build script
    ├── settings.conf        Contact details, company record, certificates
    ├── tailwind.config.js   Colours, type sizes, and spacing
    ├── pages/               Content and layout of each page
    ├── styles/              Shared styles and one file per page
    ├── scripts/             Page scripts (Home's is in pages/home.sh)
    ├── images/              Photos and logos
    ├── video/               Home page videos
    ├── fonts/               Font files and their licence
    └── tools/               Tailwind and the page assembler
```

## Editing content

All paths are inside `source/`.

| To change | Edit |
| --- | --- |
| The website's address, for search engines | `SITE` in `settings.conf` |
| Phone, WhatsApp, and office address | `settings.conf` |
| Company record on the About page | `TRACK` in `settings.conf` |
| Certificates on the Quality & Safety page | `CERTS` in `settings.conf` |
| Navigation, phone menu, and footer | `pages/home.sh` |
| Text on a page | `pages/<page>.sh` |
| A project type | Its `item` line in `pages/projects.sh` |
| An article | Its `article` block in `pages/insights.sh` |
| The Expertise drawing | `pages/expertise-drawing.pl` |
| A photo | Replace the `.webp` file in `images/`, keeping its name |

### Videos

Each video on Home has a desktop file, a phone file, and a still of its first frame. Replace them together and keep the file names.

| Video | Files in `video/` | Stills in `images/shared/` |
| --- | --- | --- |
| Opening | `hero.mp4`, `hero-phone.mp4` | `herowide.webp`, `herophone.webp` |
| Flyover | `interchange.mp4`, `interchange-phone.mp4` | `interchange.webp` |
| Our approach | `approach.mp4`, `approach-phone.mp4` | `approach.webp` |

Use silent clips of 10 to 15 seconds, under 5 MB for desktop and 2.5 MB for phones. The points on the flyover video follow that exact clip, so a new clip needs new positions in the `spot` lines of `pages/home.sh`.

## Deployment

Set `SITE` in `source/settings.conf` to the final address and build once. Then upload `index.html`, `404.html`, `robots.txt`, `sitemap.xml`, and the `website/` folder to the top level of the domain, keeping them side by side. The `source/` and `docs/` folders are not needed on the server.

Many hosts use `404.html` automatically. On Apache, add this line to `.htaccess`:

```
ErrorDocument 404 /404.html
```

## Credits

- **Fonts:** [Overpass](https://github.com/RedHatOfficial/Overpass), under the SIL Open Font License 1.1.
- **Videos:** [Highway bridge](https://mixkit.co/free-stock-video/aerial-view-of-a-highway-bridge-100215/), [city flyover](https://mixkit.co/free-stock-video/aerial-shot-of-a-busy-avenue-in-the-city-2034/), and [building at sunset](https://mixkit.co/free-stock-video/sunset-behind-a-building-under-construction-3971/) from Mixkit, under the Mixkit Stock Video Free License.
- **Photos:** Representative images, not completed Vakula Constructions projects.

## Contact

[hello@vakulaconstructions.com](mailto:hello@vakulaconstructions.com)

© 2026 Vakula Constructions. All rights reserved.

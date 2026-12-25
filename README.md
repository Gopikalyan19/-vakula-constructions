# Vakula Constructions website

A website of seven main pages, plus Privacy, Terms, and a "page not found" page. Every page is one self-contained HTML file: styles, script, font, and images are inside it, so it opens directly in a browser and needs nothing installed. The one exception is the video at the top of Home, which is two separate files (`website/hero.mp4`, and `website/hero-phone.mp4` for phones) so the page stays quick to open. Without them, Home shows the photo.

## Folders

```
Vakula/
├── index.html            Home. The page visitors land on.
├── 404.html             Shown when someone opens a wrong address
├── website/              The other finished pages
│   ├── about.html
│   ├── quality.html
│   ├── projects.html
│   ├── expertise.html
│   ├── insights.html
│   ├── contact.html
│   ├── privacy.html
│   ├── terms.html
│   ├── hero.mp4         The video at the top of Home
│   ├── hero-phone.mp4   The same video, cut tall for phones
│   ├── interchange.mp4  The flyover video further down Home
│   └── interchange-phone.mp4  The same video, smaller for phones
├── source/               What the pages are built from. Edit here.
│   ├── settings.conf     Phone, WhatsApp, and office address
│   ├── build.cmd         Double-click to rebuild the pages
│   ├── build.ps1         The build itself
│   ├── tailwind.config.js  Colours, type sizes, spacing
│   ├── pages/            Text and layout of each page
│   ├── styles/           base.css (shared) and one file per page
│   ├── scripts/          One file per page (Home's script is in pages/home.sh)
│   ├── images/           Photos and logos
│   ├── video/            The two videos on Home
│   ├── fonts/            Overpass and Overpass Mono (open licence)
│   └── tools/            Tailwind and the page assembler
└── README.md
```

To publish, upload `index.html`, `404.html`, and the `website` folder together, keeping them side by side at the top level of the domain. Many hosts show `404.html` by themselves; on Apache hosting, add the line `ErrorDocument 404 /404.html` to `.htaccess`.

Do not edit `index.html`, `404.html`, or the files in `website/`: the next build replaces them. Edit `source/` instead.

## Make a change

1. Edit the file in `source/`.
2. Double-click `source/build.cmd`.
3. Open `index.html` to check it.

Building needs Windows with [Git for Windows](https://git-scm.com) installed.

| To change | Edit |
| --- | --- |
| Phone, WhatsApp, office | `settings.conf` |
| Company record on About (years, projects) | `TRACK` in `settings.conf` |
| Certificates on Quality & Safety | `CERTS` in `settings.conf` |
| Navbar, footer, menu (all pages) | `pages/home.sh` |
| A page's text | `pages/<page>.sh` |
| Privacy or Terms wording | `pages/privacy.sh`, `pages/terms.sh` (change the date at the top too) |
| A project on the Projects page | its `item` line in `pages/projects.sh` |
| An Insights article | its `article` block in `pages/insights.sh` |
| The drawing at the top of Expertise | `pages/expertise-drawing.pl` |
| A photo | replace the `.webp` file in `images/`, keeping its name |
| The video at the top of Home | replace `video/hero.mp4` (wide, under 5 MB) and `video/hero-phone.mp4` (tall, under 2.5 MB), keeping their names (silent, 10 to 15 seconds). Also replace `herowide.webp` and `herophone.webp` in `images/shared/` with a still of each video's first frame |
| The flyover video on Home | replace `video/interchange.mp4` and `video/interchange-phone.mp4` the same way, and `images/shared/interchange.webp` with a still of the first frame |

The opening video is [clip 100215](https://mixkit.co/free-stock-video/aerial-view-of-a-highway-bridge-100215/) and the flyover video is [clip 2034](https://mixkit.co/free-stock-video/aerial-shot-of-a-busy-avenue-in-the-city-2034/), both from Mixkit under the Mixkit Stock Video Free License: business use and editing allowed, no credit needed.

## Before going live

- [ ] Add phone, WhatsApp, and office address in `settings.conf`
- [ ] Add the company's real record (`TRACK` in `settings.conf`)
- [ ] Confirm that hello@vakulaconstructions.com receives mail
- [ ] Replace representative photos and project types with real ones
- [ ] Have an engineer confirm the "Core" and "As needed" labels (Expertise and Projects)
- [ ] Have an engineer read the three Insights articles
- [ ] Confirm that every check, safety rule, and record on the Quality & Safety page matches how the company works, and have an engineer check the concrete strength curve
- [ ] Add certificates (`CERTS` in `settings.conf`), if the company holds any
- [ ] Point the social links in the footer to the company's own profiles
- [ ] Have someone with legal knowledge read the Privacy and Terms pages
- [ ] Update the Privacy page if you add analytics, embedded maps or video, or a form that sends by itself

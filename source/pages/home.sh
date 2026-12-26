# expands repeated markup, writes .build/home.html
A='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
link(){ echo "<a class=\"link $3\" href=\"$2\">$1 $A</a>"; }
PSL=(x highways bridges irrigation urban commercial residential)
proj(){ echo "<a href=\"projects.html#${PSL[$7]}\" class=\"group block $1\"><span class=\"shot $2\"><img src=\"{{img:$3}}\" alt=\"$4\" loading=\"lazy\"></span><span class=\"cap\"><span>$5</span><span>$6</span></span></a>"; }
svc(){ echo "<li class=\"svc\"><h3 class=\"text-15.5 leading-24 tracking-[-0.010em]\"><span class=\"block\">$1</span>$2</h3><p class=\"max-w-312 text-14.5 leading-20 tracking-[0em] text-[#929091]\">$3</p></li>"; }
svcimg(){ echo "<li class=\"shot aspect-square\"><img src=\"{{img:$1}}\" alt=\"$2\" loading=\"lazy\"></li>"; }
step(){ echo "<li class=\"border-b border-line\"><h3><button class=\"flex h-51 w-full items-center gap-17 text-left text-15.5 font-medium tracking-[-0.012em] transition-[padding] duration-300 hover:pl-6\" aria-expanded=\"false\" aria-controls=\"s$1\" data-fold><span class=\"grid h-20 w-20 place-items-center rounded-full bg-[#c7c5c6] text-11.5\">$1</span>$2</button></h3><div class=\"fold\" id=\"s$1\"><div><p class=\"pb-16 pl-37 pr-20 text-14.5 leading-20 tracking-[0em] text-mute\">$3</p></div></div></li>"; }
faq(){ echo "<li class=\"border-t border-line\"><h3><button class=\"flex min-h-53 w-full items-center justify-between gap-20 text-left text-14.5 font-medium leading-20 tracking-[0em] transition-opacity duration-300 hover:opacity-60\" aria-expanded=\"false\" aria-controls=\"f$1\" data-fold=\"faq\">$2<svg class=\"plus mr-2 h-14 w-14 shrink-0 transition-transform duration-500\" viewBox=\"0 0 14 14\" stroke=\"currentColor\" stroke-width=\"1.3\" aria-hidden=\"true\"><path d=\"M7 .5v13M.5 7h13\"/></svg></button></h3><div class=\"fold\" id=\"f$1\"><div><p class=\"max-w-600 pb-20 text-14.5 leading-22 tracking-[0em] text-mute\">$3</p></div></div></li>"; }
post(){ echo "<a href=\"insights.html#$5\" class=\"group block lg:w-344\"><span class=\"shot aspect-[344/323]\"><img src=\"{{img:$1}}\" alt=\"$2\" loading=\"lazy\"></span><h3 class=\"mt-14 text-14.5 font-medium leading-21.5 tracking-[0em]\">$3</h3><p class=\"meta mt-5\"><span>$4</span><span>Read</span></p></a>"; }
logo(){ echo "<li class=\"logo\"><svg viewBox=\"0 0 28 28\" aria-hidden=\"true\">$2</svg>$1</li>"; }
FEATHER='<path d="M10 2h13l-2 3H8zM5 7h13l-2 3H3zM12 11h14l-2 3H10zM5 15h13l-2 3H3zM12 19h12l-2 3H10zM7 23h11l-2 3H5z"/>'
RAYS=$(for a in 0 30 60 90 120 150 180 210 240 270 300 330; do echo -n "<path d=\"M13 2h2v7h-2z\" transform=\"rotate($a 14 14)\"/>"; done)
nav(){ for n in About:about Quality:quality Projects:projects Expertise:expertise Insights:insights Contact:contact; do echo "$1" | sed "s/@L/${n%%:*}/;s/@H/${n##*:}/;s,#expertise,expertise.html,;s,#about,about.html,;s,#quality,quality.html,;s,#projects,projects.html,;s,#contact,contact.html,;s,#insights,insights.html,"; done; }
sector(){ echo "<li id=\"sector-$1\" class=\"svc scroll-mt-100\"><h3 class=\"text-15.5 leading-24 tracking-[-0.010em]\"><span class=\"mb-4 block font-mono text-13 leading-20 text-[#a3a0a1]\">0$1</span>$2</h3><p class=\"mt-20 max-w-312 text-14.5 leading-20 tracking-[0em] text-[#a3a0a1]\">$3</p></li>"; }
pack(){ local n=$1 t=$2 o=false c= i; shift 2; [ $n = 1 ] && o=true c=' open'; echo "<li class=\"border-t border-[#4a4748]$c\"><h3><button class=\"flex min-h-60 w-full items-center gap-17 text-left text-17 font-medium leading-22 tracking-[-0.010em] transition-opacity duration-300 hover:opacity-70\" aria-expanded=\"$o\" aria-controls=\"p$n\" data-fold><span class=\"grid h-22 w-22 shrink-0 place-items-center rounded-full bg-[#4a4748] text-11.5\">$n</span><span class=\"flex-1\">$t</span><svg class=\"plus mr-2 h-14 w-14 shrink-0 transition-transform duration-500\" viewBox=\"0 0 14 14\" stroke=\"currentColor\" stroke-width=\"1.3\" aria-hidden=\"true\"><path d=\"M7 .5v13M.5 7h13\"/></svg></button></h3><div class=\"fold\" id=\"p$n\"><div><ul class=\"grid gap-8 pb-24 pl-39 pr-20 text-14.5 leading-20 tracking-[0em] text-[#b9b6b7]\">"; for i in "$@"; do echo "<li class=\"relative pl-14 before:absolute before:left-0 before:top-8 before:h-4 before:w-4 before:bg-[#7b7879] before:content-['']\">$i</li>"; done; echo "</ul></div></div></li>"; }
SECTORS=("Highways &amp; Expressways" "Bridges, Flyovers &amp; Viaducts" "Irrigation &amp; Water Resources" "Urban &amp; Municipal Infrastructure" "Commercial &amp; Industrial Buildings" "Residential Projects")
menunav(){ local n go='<svg class="m-go h-10 w-14" viewBox="0 0 14 10" fill="none" stroke="currentColor" stroke-width="1.2" aria-hidden="true"><path d="M0 5h13M9 1l4 4-4 4"/></svg>'
  for n in About Quality Projects Expertise Insights Contact; do
    if [ $n = Expertise ]; then echo "<li><div class=\"flex items-center\"><a class=\"m-link\" href=\"expertise.html\">$n</a><button id=\"menu-more\" class=\"-mr-15 grid h-44 w-44 shrink-0 place-items-center\" aria-expanded=\"false\" aria-controls=\"menu-sectors\" aria-label=\"What we build\"><svg class=\"h-14 w-14\" viewBox=\"0 0 14 14\" stroke=\"currentColor\" stroke-width=\"1.2\" aria-hidden=\"true\"><path class=\"m-bar\" d=\"M7 .5v13\"/><path d=\"M.5 7h13\"/></svg></button></div><div class=\"fold\" id=\"menu-sectors\"><div><ul class=\"pb-14 text-16 leading-36 tracking-[-0.010em] text-mute\">$(sectornav)</ul></div></div></li>"
    else echo "<li><a class=\"m-link\" href=\"${n,,}.html\">${n/Quality/Quality \&amp; Safety}$go</a></li>"; fi
  done; }
# A point on the flyover video: sector number, short name, three kinds of project, then where it sits (x y in %, once a second)
spot(){ echo "<button type=\"button\" class=\"spot\" aria-expanded=\"false\" aria-controls=\"spot-card\" aria-label=\"$2\" data-n=\"$1\" data-name=\"${SECTORS[$(($1-1))]}\" data-list=\"$3\" data-path=\"$4\"><i><svg viewBox=\"0 0 14 14\" stroke=\"currentColor\" stroke-width=\"1.4\" aria-hidden=\"true\"><path d=\"M7 1.5v11M1.5 7h11\"/></svg></i><span>$2</span></button>"; }
sectornav(){ local n=1 s; for s in "${SECTORS[@]}"; do echo "<li><a class=\"transition-opacity hover:opacity-60\" href=\"#sector-$n\">$s</a></li>"; n=$((n+1)); done; }
# PHONE is what visitors see; PHONE_INTL / WHATSAPP_INTL are digits only with country code. Until set, both icons lead to the contact section.
. <(tr -d '\r' < settings.conf)
TEL="href=\"contact.html\" aria-label=\"Phone: see contact details\""; WA="href=\"contact.html\" aria-label=\"WhatsApp: see contact details\""; PHONEROW=
[ -n "$PHONE_INTL" ] && TEL="href=\"tel:+$PHONE_INTL\" aria-label=\"Call $PHONE\"" && PHONEROW="Phone|<a href=\"tel:+$PHONE_INTL\">$PHONE</a>"
[ -n "$WHATSAPP_INTL" ] && WA="href=\"https://wa.me/$WHATSAPP_INTL?text=Hello%20Vakula%20Constructions%2C%20I%20have%20a%20project%20enquiry.\" target=\"_blank\" rel=\"noopener\" aria-label=\"Chat with us on WhatsApp\""
CALL="<div id=\"quick\" class=\"flex items-center gap-8\"><a $WA class=\"round\"><svg class=\"h-20 w-20\" viewBox=\"0 0 24 24\" fill=\"currentColor\" aria-hidden=\"true\"><path d=\"M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z\"/></svg></a><a $TEL class=\"round\"><svg class=\"h-20 w-20\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M5 3h4l2 5-2.5 1.5a11 11 0 0 0 6 6L16 13l5 2v4a2 2 0 0 1-2 2A16 16 0 0 1 3 5a2 2 0 0 1 2-2z\"/></svg></a></div>"
CALL2=${CALL/ id=\"quick\"/}   # the same pair inside the phone menu
cat > .build/home.html <<H
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Vakula Constructions — Civil, Infrastructure &amp; Building Works</title>
<meta name="description" content="Vakula Constructions executes highways, bridges, irrigation, urban infrastructure, commercial, industrial, and residential civil works, from earthwork to finishing.">
<link rel="icon" type="image/png" sizes="64x64" href="{{logo:icon}}">
<link rel="apple-touch-icon" sizes="180x180" href="{{logo:touch}}">
<style>{{css}}</style>
<script>try { if (localStorage.getItem('theme') === 'dark') document.documentElement.classList.add('dark'); } catch (e) {} // before the first paint</script>
</head>
<body class="overflow-x-hidden bg-paper font-sans text-16 text-ink">
<div id="pre" aria-hidden="true"><div><img src="{{logo:dark}}" alt="" width="455" height="96"><b></b><i></i></div></div>
<script>
// Preloader: the logo fills in while the page loads. Shown on arrival and refresh, not when moving between pages.
(() => {
  const root = document.documentElement, inside = window.name === 'vakula';
  window.name = '';
  addEventListener('click', e => {
    const a = e.target.closest && e.target.closest('a[href]');
    if (a && a.protocol === location.protocol && a.host === location.host && a.pathname !== location.pathname && !a.target && !e.ctrlKey && !e.metaKey && !e.shiftKey) window.name = 'vakula';
  });
  addEventListener('pageshow', () => window.name = '');
  const entry = performance.getEntriesByType('navigation')[0];
  if (inside || (entry && entry.type === 'back_forward') || matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  root.classList.add('loading');
  const pre = document.getElementById('pre'), cover = pre.querySelector('i'), start = performance.now();
  let ready = false, p = 0, last = start;
  addEventListener('ready', () => ready = true);                    // sent once the page works; the other photos follow behind
  const step = now => {
    const t = now - start, dt = Math.min(50, now - last); last = now;
    if (t > 5000) ready = true;                                   // never keep anyone waiting
    p = ready ? Math.min(1, p + dt / 650) : p + (.9 - p) * dt / 900;
    cover.style.transform = 'scaleX(' + (1 - p * p * (3 - 2 * p)) + ')';
    if (p < 1) return requestAnimationFrame(step);
    setTimeout(() => { root.classList.add('loaded'); setTimeout(() => { root.classList.remove('loading', 'loaded'); pre.remove(); }, 650); }, 80);
  };
  requestAnimationFrame(step);
})();
</script>

<a href="#main" class="sr-only focus:not-sr-only focus:fixed focus:left-16 focus:top-16 focus:z-50 focus:bg-paper focus:p-12">Skip to content</a>

<header id="site-header" class="fixed inset-x-0 top-0 z-40 flex h-54 items-center justify-between px-20 text-paper lg:h-76 lg:px-27">
  <a href="#top" class="shrink-0" aria-label="Vakula Constructions home"><img src="{{logo:light}}" alt="Vakula Constructions" width="455" height="96" class="logo-light h-24 w-auto lg:h-34"><img src="{{logo:dark}}" alt="Vakula Constructions" width="455" height="96" class="logo-dark h-24 w-auto lg:h-34"></a>
  <div class="flex items-center gap-14 lg:gap-24">
    <nav aria-label="Primary" class="hidden lg:block"><ul class="flex items-center gap-32">
      <li class="has-sub relative"><a class="nav-link" href="about.html" data-spy="about">About<svg class="caret h-10 w-10 transition-transform duration-300" viewBox="0 0 10 10" fill="none" stroke="currentColor" stroke-width="1.4" aria-hidden="true"><path d="m1.5 3.5 3.5 3.5 3.5-3.5"/></svg></a>
        <div class="sub absolute -left-20 top-full pt-12"><ul class="w-190 rounded-card border border-line bg-paper px-20 py-12 text-ink"><li><a class="drop-link" href="about.html">The company</a></li><li><a class="drop-link" href="quality.html">Quality &amp; Safety</a></li></ul></div></li>
      <li><a class="nav-link" href="projects.html" data-spy="projects">Projects</a></li>
      <li id="drop" class="relative"><button class="nav-link" data-spy="expertise" aria-expanded="false" aria-controls="drop-panel">Expertise<svg class="caret h-10 w-10 transition-transform duration-300" viewBox="0 0 10 10" fill="none" stroke="currentColor" stroke-width="1.4" aria-hidden="true"><path d="m1.5 3.5 3.5 3.5 3.5-3.5"/></svg></button>
        <div id="drop-panel" class="absolute -left-20 top-full pt-12"><div class="w-190 rounded-card border border-line bg-paper px-20 py-12 text-ink"><ul>
          $(n=1; for s in Highways Bridges Irrigation Urban Commercial Residential; do echo "<li><a class=\"drop-link\" href=\"#sector-$n\">$s</a></li>"; n=$((n+1)); done)
        </ul><a class="drop-link mt-8 border-t border-line pt-14 text-mute" href="expertise.html">All expertise</a></div></div></li>
      <li><a class="nav-link" href="insights.html" data-spy="insights">Insights</a></li>
    </ul></nav>
    $CALL<a href="contact.html" data-spy="contact" class="nav-cta hidden h-40 items-center rounded-full px-20 text-14 font-medium tracking-[0em] transition-colors duration-300 lg:inline-flex">Contact</a>
    <button id="menu-open" class="flex lg:hidden h-44 items-center gap-7 text-12.5 font-medium tracking-[-0.010em] transition-opacity hover:opacity-60" aria-label="Menu" aria-haspopup="dialog"><svg class="h-7 w-14" viewBox="0 0 16 8" stroke="currentColor" stroke-width="1.2" aria-hidden="true"><path d="M0 1.5h16M0 6.5h12"/></svg><span class="menu-word">MENU</span></button>
  </div>
</header>

<div id="top" class="relative h-700 overflow-hidden bg-coal sm:h-740 text-paper lg:h-819">
  <picture><source media="(max-width: 639px)" srcset="{{img:herophone}}"><img src="{{img:herowide}}" alt="Highway bridge on tall concrete piers crossing a wooded valley" class="absolute inset-0 h-full w-full object-cover" fetchpriority="high"></picture>
  <video id="hero-video" class="absolute inset-0 h-full w-full object-cover opacity-0 transition-opacity duration-700" muted playsinline disablepictureinpicture preload="none" tabindex="-1" aria-hidden="true"></video>
  <div class="absolute inset-0 bg-gradient-to-b from-ink/60 via-ink/60 to-ink/80 lg:from-ink/70 lg:via-ink/40" aria-hidden="true"></div>
  <div class="pointer-events-none absolute inset-y-0 left-20 right-20 grid grid-cols-4 border-r border-white/10 lg:left-27 lg:right-27" aria-hidden="true"><i class="border-l border-white/10"></i><i class="border-l border-white/10"></i><i class="border-l border-white/10"></i><i class="border-l border-white/10"></i></div>
  <div class="hero-in relative px-20 pt-315 lg:px-27 lg:pt-430">
    <h1 class="text-26 leading-32 tracking-[-0.011em] sm:text-32 sm:leading-39 lg:text-46 lg:leading-55">Building roads, bridges, <br>and communities.</h1>
    <div class="mt-16 sm:mt-24 lg:mt-40 lg:grid lg:grid-cols-4">
      <p class="max-w-720 text-14 leading-21 tracking-[0em] sm:text-15 sm:leading-23 lg:col-span-3">We execute civil works from earthwork and deep foundations to pavements, structures, and finishing — for main contractors, government agencies, and developers.</p>
      <a href="#expertise" class="pill mt-20 inline-flex h-36 items-center gap-8 justify-self-start rounded-full bg-paper px-16 text-11.5 sm:mt-24 sm:h-41 sm:gap-10 sm:px-20 sm:text-12.5 font-semibold tracking-[-0.023em] text-ink transition-colors duration-300 hover:bg-cream lg:mt-3">SEE WHAT WE BUILD $A</a>
    </div>
  </div>
  <a href="#about" class="absolute left-27 top-756 hidden font-mono text-12 leading-20 tracking-[0em] text-white/60 transition-colors hover:text-white lg:block">[SCROLL DOWN]</a>
  <button id="hero-pause" type="button" hidden class="absolute bottom-12 right-20 py-12 font-mono lg:bottom-auto lg:right-27 lg:top-744 text-12 leading-20 tracking-[0em] text-white/60 transition-colors hover:text-white">[PAUSE VIDEO]</button>
</div>

<main id="main">
<section id="about" aria-label="About us" class="px-20 pt-72 lg:px-27 lg:pt-115">
  <div id="pin"><div class="sticky">
  <p class="eyebrow">About us</p>
  <h2 class="h-sec mt-15 max-w-1380" id="statement"><span class="plate on">Vakula Constructions</span> is a civil contractor building highways, bridges, irrigation works, and urban infrastructure, along with commercial, industrial, and residential buildings — executed package by package, from earthwork to finishing.</h2>
  </div></div>
  <div class="mt-40 grid gap-32 border-t border-line pt-27 lg:mt-65 lg:grid-cols-[25%_1fr_auto] lg:gap-0">
    <div class="shot aspect-[226/158] w-full max-w-310"><img src="{{img:about1}}" alt="Site engineer in a high-visibility vest filling in a checklist"></div>
    <div class="max-w-485 text-15.5 leading-24 tracking-[0em] text-mute">
      <p>Every project starts with the ground — from clearing and excavation to embankment filling and compaction — because what sits below decides how long the work above lasts.</p>
      <p class="mt-17">We take on complete works or individual packages: piling and foundations, structural concrete, road and pavement layers, drainage and retaining structures, and building finishing — so contractors, agencies, and developers have one team to coordinate with.</p>
      $(link "More about us" "about.html" "mt-38 text-ink")
    </div>
    <div class="shot aspect-[453/537] w-full lg:w-453"><img src="{{img:woman}}" alt="Welder at work on a steel truss bridge"></div>
  </div>
  <dl class="stats">
$(for s in "6|Construction sectors|Highways to housing" "6|Work packages|Earthwork to finishing" "26|Site activities|Across the six packages" "3|Client groups|Contractors, agencies, developers"; do IFS='|' read -r n l d <<<"$s"; echo "    <div class=\"stat\" style=\"--n:$n\"><dt>$l<span>$d</span></dt><dd><span data-count>$n</span></dd></div>"; done)
  </dl>
</section>

<div class="mt-72 h-300 overflow-hidden sm:h-480 lg:mt-160 lg:h-795" id="showcase">
  <div class="relative h-full w-full origin-bottom overflow-hidden rounded-card">
    <img src="{{img:interchange}}" alt="Aerial view of a curved city flyover with traffic on several levels" class="h-full w-full object-cover">
    <video id="show-video" class="absolute inset-0 h-full w-full object-cover opacity-0 transition-opacity duration-700" muted playsinline disablepictureinpicture preload="none" tabindex="-1" aria-hidden="true"></video>
    <div class="absolute inset-x-0 bottom-0 h-120 bg-gradient-to-t from-ink/60 to-transparent" aria-hidden="true"></div>
    <div id="spots">
      $(spot 2 Bridges "Highway flyovers, elevated corridors, Road Over Bridges (ROBs)" "39,57.6 37.6,55.6 38,56.3 38,56.3 38.2,56.3 38.2,56.3 38.6,56.7 40.5,58.1 40.9,59.6 40.9,61.1 41.1,63.1 41.1,65.4")
      $(spot 4 Urban "Smart city roads, stormwater drainage networks, public utility corridors" "52.5,43 51,41.5 51,43 51,43.9 51,44.8 51,46.1 51,47.4 51,49.1 51,51.3 51,53.5 51,56.1 51,59.1")
      $(spot 5 Commercial "Office complexes, IT parks, retail malls" "81,30 79,28.5 78.4,30 77.8,31.5 77.1,32.8 76.5,34.3 76.1,35.7 75.4,37.6 74.5,39.8 73.7,42 73.1,44.8 72.5,47.8")
      $(spot 6 Residential "High-rise apartments, gated communities, villas" "33,15.9 31.9,15 32.3,17.2 32.7,19.4 33.1,21.7 33.4,23.7 33.9,25.9 34.3,28.5 34.7,31.5 35.1,34.4 35.3,37.8 35.5,41.5")
    </div>
    <div id="spot-card" aria-live="polite" inert>
      <p class="eyebrow max-lg:hidden">What we build</p>
      <p class="spot-name"></p>
      <p class="spot-list"></p>
      <a href="#sector-2">See what we build <svg class="h-10 w-14" viewBox="0 0 14 10" fill="none" stroke="currentColor" stroke-width="1.2" aria-hidden="true"><path d="M0 5h13M9 1l4 4-4 4"/></svg></a>
      <button type="button" aria-label="Close"><svg class="h-12 w-12" viewBox="0 0 14 14" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="m2 2 10 10M12 2 2 12"/></svg></button>
    </div>
    <button id="show-pause" type="button" hidden class="absolute bottom-4 right-16 py-12 font-mono text-12 leading-20 tracking-[0em] text-white/80 transition-colors hover:text-white lg:bottom-12 lg:right-27">[PAUSE VIDEO]</button>
  </div>
</div>

<section id="projects" aria-labelledby="h-projects" class="px-20 pt-72 lg:px-27 lg:pt-115">
  <p class="eyebrow">Project types</p>
  <div class="mt-9 flex flex-col gap-16 lg:flex-row lg:items-end lg:justify-between">
    <h2 class="h-sec" id="h-projects">What We Work On</h2>
    <p class="text-14.5 leading-20 tracking-[0em] text-mute lg:w-567">From highways and bridges to canals, city services, industrial buildings, and homes, across six construction sectors. Images are representative.</p>
  </div>
  <div class="mt-32 grid gap-32 lg:mt-54 lg:gap-52">
    <div class="grid gap-32 lg:flex lg:items-start lg:justify-between lg:gap-0">
      $(proj "lg:w-[49.5%]" "aspect-[702/734]" atelier "Multi-lane highway seen from above" "Highways &amp; Expressways" "01" 1)
      $(proj "lg:w-[49.5%]" "aspect-[702/526]" sereno "Concrete arch bridge crossing a green valley" "Bridges, Flyovers &amp; Viaducts" "02" 2)
    </div>
    <div class="grid gap-32 lg:flex lg:items-start lg:justify-between lg:gap-0">
      $(proj "lg:w-[42.03%]" "aspect-[596/623]" verra "Irrigation canal running between farm fields" "Irrigation &amp; Water Resources" "03" 3)
      $(proj "lg:w-[48.94%]" "aspect-[694/520]" armonia "Excavator beside large concrete drainage pipes in a city" "Urban &amp; Municipal" "04" 4)
    </div>
    <div class="grid gap-32 lg:flex lg:items-start lg:justify-between lg:gap-0">
      $(proj "lg:w-[48.94%]" "aspect-[694/725]" terra "Steel roof trusses going up over an industrial building" "Commercial &amp; Industrial" "05" 5)
      $(proj "lg:w-[42.03%]" "aspect-[596/446]" luma "Concrete apartment tower under construction" "Residential Projects" "06" 6)
    </div>
  </div>
  <div class="mt-48 border-t border-line pb-72 pt-15 lg:mt-131 lg:pb-119">$(link "See all project types" "projects.html")</div>
</section>

<section id="expertise" aria-labelledby="h-exp" class="bg-coal px-20 py-72 text-paper lg:px-27 lg:pb-102 lg:pt-103">
  <h2 class="h-sec max-w-1380" id="h-exp">We build across infrastructure and buildings, from national highways to gated communities. We work with main contractors, government agencies, and developers.</h2>
  <div class="mt-34 border-t border-[#343233] pt-24"><p class="eyebrow !text-[#929091]">What we build</p></div>
  <ul class="mt-32 grid gap-8.5 sm:grid-cols-2 lg:mt-54 lg:grid-cols-4">
    $(sector 1 "${SECTORS[0]}" "National Highways (NH), State Highways (SH), greenfield expressways, ring roads, bypasses, and service roads.")
    $(sector 2 "${SECTORS[1]}" "Major and minor river bridges, highway flyovers, elevated corridors, Road Over Bridges (ROBs), Road Under Bridges (RUBs), and pedestrian underpasses.")
    $(sector 3 "${SECTORS[2]}" "Main and branch canals, distributaries, aqueducts, check dams, barrages, lift irrigation civil works, reservoirs, and flood protection embankments.")
    $(sector 4 "${SECTORS[3]}" "Smart city roads, stormwater drainage networks, underground sewerage and water supply pipelines, Sewage Treatment Plant (STP) and Water Treatment Plant (WTP) civil works, and public utility corridors.")
    $(sector 5 "${SECTORS[4]}" "Warehouses, logistics parks, industrial sheds, factory buildings, office complexes, IT parks, and retail malls.")
    $(svcimg serv2 "Tower cranes above a building under construction")
    $(sector 6 "${SECTORS[5]}" "High-rise apartments, gated communities, villas, affordable housing, and integrated township infrastructure.")
    <li class="grid h-120 place-items-center rounded-card bg-panel transition-colors duration-500 hover:bg-[#424041] sm:aspect-square sm:h-auto">$(link "Explore our expertise" "expertise.html")</li>
  </ul>
  <div id="packages" class="mt-72 scroll-mt-110 lg:mt-102 lg:flex lg:justify-between">
    <div class="lg:w-460">
      <p class="eyebrow !text-[#929091]">Execution packages</p>
      <h2 class="h-sec mt-15">Specialized Work Packages</h2>
      <p class="mt-20 max-w-420 text-14.5 leading-20 tracking-[0em] text-[#a3a0a1]">Award us a complete scope or a single package. Open each one to see the activities we execute.</p>
    </div>
    <ul class="mt-32 border-b border-[#4a4748] lg:mt-0 lg:w-[51.1%]">
      $(pack 1 "Earthwork &amp; Site Preparation" "Jungle clearance, clearing, and grubbing" "Bulk excavation in ordinary soil, hard murrum, and hard rock (including controlled blasting)" "Embankment filling, watering, grading, and vibratory compaction" "Subgrade preparation and slope protection (turfing, stone pitching, gabion walls)")
      $(pack 2 "Piling &amp; Deep Foundations" "Bored cast-in-situ RCC piling" "Pile load testing and pile cap construction" "Open foundations, isolated/combined footings, and raft foundations" "Ground improvement, dewatering, and sheet piling")
      $(pack 3 "Structural &amp; Concrete Works" "Shuttering/formwork (conventional, Mivan/aluminum, slipform, and bridge staging)" "Reinforcement steel cutting, bending, and binding (BBS execution)" "Mass concreting and RCC works (piers, pier caps, abutments, columns, slabs, shear walls)" "Prestressed concrete (PSC) girders, box girders, and precast element erection" "Heavy structural steel fabrication and erection")
      $(pack 4 "Road &amp; Pavement Layers" "Granular Sub-Base (GSB) and Wet Mix Macadam (WMM)" "Prime coat and tack coat application" "Bituminous layers: Bituminous Macadam (BM), Dense Bituminous Macadam (DBM), and Bituminous Concrete (BC)" "Rigid pavement: Dry Lean Concrete (DLC) and Pavement Quality Concrete (PQC)" "Kerb laying, median construction, and interlocking paver blocks")
      $(pack 5 "Cross-Drainage &amp; Retaining Structures" "RCC box culverts and Hume pipe culverts" "Lined and unlined roadside stormwater drains" "Reinforced Earth (RE) walls, RCC retaining walls, and breast walls")
      $(pack 6 "Building Finishing &amp; Allied Civil Works" "Brickwork, AAC block masonry, and internal/external plastering" "Waterproofing (basements, roofs, wet areas, bridge decks)" "Flooring (industrial VDF/tremix flooring, tiling, granite/marble)" "Road safety &amp; furniture (W-beam metal crash barriers, concrete crash barriers, thermoplastic road markings, overhead gantry signboards)" "Compound walls, internal paved roads, and external site development")
    </ul>
  </div>
</section>

<section id="process" aria-labelledby="h-proc" class="px-20 pb-72 pt-72 lg:px-27 lg:pb-206 lg:pt-115">
  <div class="flex flex-col-reverse gap-40 lg:flex-row lg:justify-between lg:gap-0">
    <ol class="self-start border-t border-line max-lg:w-full lg:w-453">
      $(step 1 "Scope &amp; Site Review" "We go through your drawings, quantities, and site conditions to confirm which packages are needed.")
      $(step 2 "Planning &amp; Mobilization" "The work is sequenced package by package, and manpower, plant, and materials are lined up for site.")
      $(step 3 "Execution &amp; Testing" "Earthwork, foundations, structures, and pavement layers are built in order, with testing such as pile load tests.")
      $(step 4 "Finishing &amp; Handover" "Waterproofing, flooring, road furniture, and external development complete the work for handover.")
    </ol>
    <div class="lg:w-[48.94%]">
      <p class="eyebrow">Our process</p>
      <h2 class="h-sec mt-16" id="h-proc">A Clear Sequence from Site Preparation to Handover</h2>
      <p class="mt-20 max-w-465 text-14.5 leading-20 tracking-[0em] text-mute">Civil work depends on doing things in the right order. We prepare the site, put foundations in, raise the structure or build up the pavement, and then finish. Working in defined packages keeps the scope clear and lets each stage be checked before the next one begins.</p>
      $(link "View work packages" "#packages" "mt-32 lg:mt-53")
    </div>
  </div>
  <div class="mt-48 grid gap-20 lg:mt-117 lg:flex lg:items-start lg:justify-between lg:gap-0">
    <div class="shot aspect-[453/351] lg:w-453"><img src="{{img:proc1}}" alt="Road works with a freshly laid lane and a traffic cone" loading="lazy"></div>
    <div class="shot aspect-[694/949] lg:w-[48.94%]"><img src="{{img:proc2}}" alt="Excavator standing on a prepared site" loading="lazy"></div>
  </div>
</section>

<section aria-label="Capabilities" class="overflow-hidden border-t border-line [mask-image:linear-gradient(90deg,transparent,#000_10%,#000_90%,transparent)]">
  <div class="flex h-125 w-max animate-logos items-center pl-11 hover:[animation-play-state:paused]" data-loop><ul class="flex shrink-0">
    $(logo "Highways" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Bridges" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Flyovers" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Canals" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Drainage" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Piling" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Foundations" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Pavements" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Structures" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
    $(logo "Finishing" '<path d="M14 2c1 8 4 11 12 12-8 1-11 4-12 12-1-8-4-11-12-12 8-1 11-4 12-12z"/>')
  </ul></div>
</section>

<section id="approach" aria-roledescription="carousel" aria-label="How we approach our work" class="relative flex h-560 items-center justify-center overflow-hidden bg-coal text-paper lg:h-819">
  <img src="{{img:approach}}" alt="" class="dusk" loading="lazy">
  <video id="approach-video" class="dusk opacity-0 transition-opacity duration-700" muted playsinline disablepictureinpicture preload="none" tabindex="-1" aria-hidden="true"></video>
  <div class="absolute inset-0 bg-ink/50" aria-hidden="true"></div>
  <figure id="slide" class="relative flex flex-col items-center px-64 text-center transition-opacity duration-300" aria-live="polite">
    <blockquote class="max-w-900 text-20 leading-28 tracking-[-0.029em] lg:text-24 lg:leading-34" data-quote>Good construction starts below the surface. We treat excavation, compaction, and foundations with the same care as the structure you see above them.</blockquote>
    <figcaption class="mt-30 flex items-center gap-10 text-left">
      <img src="{{logo:icon}}" alt="" class="h-41 w-41 rounded-full bg-paper object-contain p-6">
      <span><span class="block text-16 font-medium leading-21 tracking-[0em]" data-name>Groundwork First</span><span class="block text-12 leading-21 tracking-[-0.014em] text-white/60" data-role>Our approach – Vakula Constructions</span></span>
    </figcaption>
  </figure>
$(for d in "prev|Previous|left-12 lg:left-22|M9 2 4 7l5 5" "next|Next|right-12 lg:right-23|m5 2 5 5-5 5"; do IFS='|' read -r i l c p <<<"$d"; echo "  <button data-step=\"$i\" aria-label=\"$l slide\" class=\"absolute top-1/2 grid h-35 w-35 -translate-y-1/2 place-items-center rounded-full bg-white/20 transition-colors hover:bg-white/40 $c\"><svg class=\"h-17 w-17\" viewBox=\"0 0 14 14\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.4\" aria-hidden=\"true\"><path d=\"$p\"/></svg></button>"; done)
  <button id="approach-pause" type="button" hidden class="absolute bottom-8 right-20 py-12 font-mono text-12 leading-20 tracking-[0em] text-white/60 transition-colors hover:text-white lg:right-27">[PAUSE VIDEO]</button>
  <div id="dots" class="absolute bottom-19 left-1/2 flex -translate-x-1/2 rounded-full bg-white/10 px-2.5"></div>
</section>

<section id="insights" aria-labelledby="h-ins" class="px-20 pt-72 lg:px-27 lg:pt-141">
  <p class="eyebrow">Insights</p>
  <h2 class="h-sec mt-15" id="h-ins">What Goes Into the Work.</h2>
  <div class="relative mt-32 grid gap-32 lg:mt-53 lg:flex lg:justify-between lg:gap-0">
    <a href="insights.html#excavation-to-handover" class="group block lg:w-[49.5%]"><span class="shot aspect-[702/659]"><img src="{{img:post1}}" alt="Multi-storey building frame under construction with a tower crane" loading="lazy"></span><h3 class="mt-15 text-14.5 font-medium leading-21.5 tracking-[0em]">From Excavation to Handover: How a Building Comes Together</h3><p class="meta mt-5 lg:mt-26"><span>Buildings</span><span>Read</span></p></a>
    <div class="grid gap-32 lg:flex lg:w-[49.5%] lg:justify-between lg:gap-0">
      $(post post2 "Worker in a hard hat fixing a roof surface" "What Good Finishing Covers: Plaster, Waterproofing, and Flooring" "Finishing" good-finishing)
      $(post post3 "Flyover above a road with painted kerbs" "The Roads, Kerbs, and Paving Behind Every Township" "Roads" township-roads)
    </div>
    $(link "See all" "insights.html" "justify-self-start lg:!absolute lg:bottom-10 lg:right-0")
  </div>
</section>

<div class="mt-72 overflow-hidden border-y border-line lg:mt-168">
  <div class="-ml-58 flex w-max animate-words whitespace-nowrap text-48 leading-100 tracking-[-0.028em] text-[#2a2321] hover:[animation-play-state:paused] lg:text-86 lg:leading-180" data-loop><p class="pr-[0.22em]">Building Roads that Connect. Raising Structures that Last.</p></div>
</div>

<section id="faq" aria-labelledby="h-faq" class="grid gap-40 px-20 pb-72 pt-72 lg:flex lg:justify-between lg:gap-0 lg:px-27 lg:pb-285 lg:pt-170">
  <div class="flex flex-col lg:h-527 lg:w-460">
    <p class="eyebrow">FAQ</p>
    <h2 class="h-sec mt-15" id="h-faq">Your Answers To <br>Popular Questions</h2>
    <p class="mt-24 text-14.5 leading-20 tracking-[0em] text-mute lg:mt-auto">Answers to what contractors, agencies, and developers often ask — or reach out if yours is not covered here.</p>
    $(link "Let’s talk" "#contact" "mt-26 self-start")
  </div>
  <ul class="lg:w-[51.1%]">
    $(faq 1 "What works does Vakula Constructions take on?" "Highways, bridges, irrigation, urban infrastructure, commercial and industrial buildings, and residential projects, from earthwork through to finishing.")
    $(faq 2 "Do you work on both residential and commercial projects?" "Yes. Residential work covers apartments, gated communities, villas, and townships. Commercial and industrial work covers warehouses, factories, offices, IT parks, and malls.")
    $(faq 3 "Can you take on a single work package?" "Yes. Our work is organized into six packages, so you can award one, such as piling or pavement layers, or combine several.")
    $(faq 4 "What types of road pavement do you build?" "Both flexible and rigid. We lay GSB, WMM, BM, DBM, and BC for bituminous roads, and DLC and PQC for concrete pavements.")
    $(faq 5 "Do you excavate in hard rock?" "Yes. We handle bulk excavation in ordinary soil, hard murrum, and hard rock, including controlled blasting.")
    $(faq 6 "Do you carry out piling and pile load testing?" "Yes. We execute bored cast-in-situ RCC piles, pile load testing, and pile caps, along with open and raft foundations.")
    $(faq 7 "Which formwork systems do you use?" "Conventional, Mivan/aluminum, and slipform shuttering, plus staging for bridge works.")
    $(faq 8 "How is the cost of a project worked out?" "It depends on scope, quantities, ground conditions, and specifications. Share your drawings or bill of quantities so we can review them.")
    $(faq 9 "Do you build drainage and retaining structures?" "Yes. We build box and pipe culverts, roadside drains, Reinforced Earth (RE) walls, RCC retaining walls, and breast walls.")
    $(faq 10 "How can I start a project with Vakula Constructions?" "Send us an enquiry with the location, scope of work, and expected timeline.")
  </ul>
</section>

<section id="contact" aria-labelledby="h-contact" class="relative overflow-hidden bg-coal px-20 py-57 lg:grid lg:h-800 lg:items-center">
  <img src="{{img:cta}}" alt="" class="absolute inset-0 h-full w-full object-cover" loading="lazy"><div class="absolute inset-0 bg-[#171310]/45" aria-hidden="true"></div>
  <div class="page relative mx-auto max-w-552 overflow-hidden rounded-card bg-paper lg:grid lg:max-w-1120 lg:grid-cols-[29rem_1fr]">
    <div class="shot !rounded-none aspect-[3/2] lg:aspect-auto"><img src="{{img:card}}" alt="Orange tower crane against a deep blue sky" loading="lazy"></div>
    <div class="flex flex-col px-22 pb-6 pt-28 lg:px-44 lg:pb-14 lg:pt-44">
      <p class="eyebrow">Start a project</p>
      <h2 class="mt-14 text-38 leading-42 tracking-[-0.030em] lg:-ml-2 lg:mt-20 lg:text-64 lg:leading-66" id="h-contact">Let’s build <br>together.</h2>
      <p class="mt-14 max-w-420 text-16 leading-25 tracking-[0em] text-mute lg:mt-20 lg:text-17 lg:leading-27">Tell us your location, scope, and timeline. We’ll review the work packages your project needs.</p>
      <div class="mt-24 flex flex-wrap items-center gap-x-28 gap-y-18 lg:mt-32">
        <a href="contact.html" class="pill inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Send us an enquiry $A</a>
        <a href="mailto:hello@vakulaconstructions.com?subject=Project%20enquiry" class="link">Email us</a>
      </div>
      <dl class="mt-36 border-t border-ink sm:grid sm:grid-cols-3 lg:mt-64">$(for i in "Location|Where the site is" "Scope|What you need built" "Timeline|When you want to start"; do echo "<div class=\"flex items-baseline justify-between gap-16 border-b border-line py-12 last:border-0 sm:block sm:border-0 sm:py-16 sm:pr-16 sm:last:pr-0\"><dt class=\"font-mono text-13 leading-20 text-mute\">${i%%|*}</dt><dd class=\"text-15 leading-22 sm:mt-4\">${i##*|}</dd></div>"; done)</dl>
    </div>
  </div>
</section>
</main>

<footer class="foot px-20 pb-13 pt-51 lg:px-27">
  <div class="flex flex-col gap-40 lg:h-214 lg:flex-row lg:justify-between">
    <div class="grid grid-cols-2 gap-y-40 lg:flex">
      <nav aria-label="Footer" class="lg:w-194"><p class="foot-label">Menu</p><ul class="mt-8 text-20 font-medium leading-32 tracking-[-0.012em]"><li><a href="#top" aria-current="page">Homepage</a></li>$(nav '<li><a href="#@H">@L</a></li>')</ul></nav>
      <nav aria-label="Expertise" class="lg:w-194"><p class="foot-label">Expertise</p><ul class="mt-8 text-20 font-medium leading-32 tracking-[-0.012em]">$(n=1; for s in Highways Bridges Irrigation Urban Commercial Residential; do echo "<li><a href=\"#sector-$n\">$s</a></li>"; n=$((n+1)); done)</ul></nav>
      <div class="max-lg:col-span-2"><p class="foot-label">Social</p><ul class="mt-8 max-lg:grid max-lg:grid-cols-2 text-20 font-medium leading-32 tracking-[-0.012em]"><li><a href="https://www.facebook.com/" target="_blank" rel="noopener" class="out">Facebook</a></li><li><a href="https://www.instagram.com/" target="_blank" rel="noopener" class="out">Instagram</a></li></ul></div>
    </div>
    <address class="grid sm:grid-cols-2 content-start gap-y-28 text-15 font-medium not-italic leading-22 tracking-[-0.010em] lg:w-440 lg:grid-cols-[1fr_11.875rem] lg:gap-x-27">
$(for c in ${PHONEROW:+"$PHONEROW"} 'E-mail|<a href="mailto:hello@vakulaconstructions.com">hello@vakulaconstructions.com</a>' 'Enquiries|<a href="contact.html">Send project details</a>' 'We Work With|Main contractors, government agencies, developers' 'Work Packages|<a href="#packages">Earthwork to finishing</a>'; do echo "      <div><p class=\"foot-label mb-8\">${c%%|*}</p>${c#*|}</div>"; done)
    </address>
  </div>
  <img src="{{img:footer}}" alt="" aria-hidden="true" width="1622" height="590" class="foot-bridge by-day"><img src="{{img:footernight}}" alt="" aria-hidden="true" width="1622" height="590" class="foot-bridge by-night">
  <div class="relative flex items-center gap-25"><span class="h-px flex-1 bg-line"></span><a href="#top" class="mark block" aria-label="Vakula Constructions, back to top"><img src="{{logo:dark}}" alt="Vakula Constructions" width="455" height="96" class="h-39 w-auto"></a><span class="h-px flex-1 bg-line"></span></div>
  <div class="relative mt-18 flex flex-wrap justify-between gap-x-20 gap-y-8 text-13 font-medium leading-20 tracking-[-0.010em] lg:mt-20"><button id="theme" type="button"><svg viewBox="0 0 20 20" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path class="moon" d="M16.5 11.8A7 7 0 0 1 8.2 3.5a7 7 0 1 0 8.3 8.3z"/><g class="sun"><circle cx="10" cy="10" r="3.4"/><path d="M10 1.8v1.7M10 16.5v1.7M1.8 10h1.7M16.5 10h1.7M4.2 4.2l1.2 1.2M14.6 14.6l1.2 1.2M4.2 15.8l1.2-1.2M14.6 5.4l1.2-1.2"/></g></svg><span class="to-dark">Dark<span class="sr-only"> theme</span></span><span class="to-light">Light<span class="sr-only"> theme</span></span></button><p>©2026 Vakula Constructions &nbsp;<span class="text-mute">•</span>&nbsp; All rights reserved</p><p><a href="terms.html">Terms of Service</a> &nbsp;<span class="text-mute">•</span>&nbsp; <a href="privacy.html">Privacy Policy</a></p></div>
</footer>

<dialog id="menu" aria-label="Menu" class="m-0 h-fit max-h-full w-full max-w-none overflow-y-auto overscroll-contain rounded-b-card bg-paper p-0 text-ink">
  <div class="solid sticky top-0 z-10 flex h-54 items-center justify-between border-b border-line bg-paper px-20">
    <a class="m-logo" href="#top" aria-label="Vakula Constructions home"><img src="{{logo:dark}}" alt="Vakula Constructions" width="455" height="96" class="h-24 w-auto"></a>
    <div class="flex items-center gap-14">$CALL2<button id="menu-close" autofocus class="flex h-44 items-center gap-7 text-12.5 font-medium tracking-[-0.010em] transition-opacity hover:opacity-60" aria-label="Close menu"><svg class="h-14 w-14" viewBox="0 0 14 14" stroke="currentColor" stroke-width="1.2" aria-hidden="true"><path d="m2 2 10 10M12 2 2 12"/></svg><span class="menu-word">CLOSE</span></button></div>
  </div>
  <nav aria-label="Menu" class="px-20 pt-8"><ul class="m-list">$(menunav)</ul></nav>
  <div class="m-foot px-20 pb-24 pt-20"><i class="m-rule" aria-hidden="true"></i><a class="mt-16 inline-block text-15 leading-24 tracking-[-0.010em]" href="mailto:hello@vakulaconstructions.com">hello@vakulaconstructions.com</a></div>
</dialog>

<script>
(() => {
  const \$ = (s, r = document) => r.querySelector(s), \$\$ = (s, r = document) => [...r.querySelectorAll(s)];
  const still = matchMedia('(prefers-reduced-motion: reduce)').matches;
  const clamp = v => Math.min(1, Math.max(0, v));

  // Menu
  const menu = \$('#menu');
  const more = \$('#menu-more'); let shut;
  const closeMenu = now => {
    menu.classList.remove('shown'); document.documentElement.style.overflow = '';
    clearTimeout(shut); shut = setTimeout(() => menu.close(), now === true || still ? 0 : 350);
  };
  const setMore = open => { more.setAttribute('aria-expanded', open); more.closest('li').classList.toggle('open', open); };
  \$('#menu-open').onclick = () => { clearTimeout(shut); setMore(false); if (!menu.open) menu.showModal(); document.documentElement.style.overflow = 'hidden'; void menu.offsetWidth; menu.classList.add('shown'); };
  \$('#menu-close').onclick = closeMenu;
  more.onclick = () => setMore(more.getAttribute('aria-expanded') !== 'true');
  menu.addEventListener('cancel', e => { e.preventDefault(); closeMenu(); });
  menu.addEventListener('click', e => { if (e.target === menu) closeMenu(); else if (e.target.closest('a')) closeMenu(true); });
  matchMedia('(min-width: 1152px)').addEventListener('change', () => { if (menu.open) closeMenu(true); });

  // Navbar: light bar after scrolling, current-section highlight, sectors dropdown
  const bar = \$('#site-header'), solid = () => bar.classList.toggle('solid', scrollY > 40);
  addEventListener('scroll', solid, { passive: true }); solid();
  const links = \$\$('nav[aria-label="Primary"] .nav-link, .nav-cta');
  const spy = new IntersectionObserver(es => es.forEach(e => links.forEach(l => {
    const hit = (l.dataset.spy || l.hash.slice(1)) === e.target.id;
    if (e.isIntersecting ? !hit : hit) l.removeAttribute('aria-current'); else if (hit) l.setAttribute('aria-current', 'true');
  })), { rootMargin: '-45% 0px -55% 0px' });
  ['about', 'projects', 'expertise', 'insights', 'contact'].forEach(id => spy.observe(document.getElementById(id)));
  const drop = \$('#drop'), dropBtn = \$('button', drop); let over = false;
  const setDrop = open => dropBtn.setAttribute('aria-expanded', open);
  drop.addEventListener('pointerenter', e => { if (e.pointerType === 'mouse') { over = true; setDrop(true); } });
  drop.addEventListener('pointerleave', e => { if (e.pointerType === 'mouse') { over = false; setDrop(false); } });
  dropBtn.onclick = () => setDrop(over || dropBtn.getAttribute('aria-expanded') !== 'true');
  \$\$('a', drop).forEach(a => a.addEventListener('click', () => setDrop(false)));
  drop.addEventListener('focusout', e => { if (!over && !drop.contains(e.relatedTarget)) setDrop(false); });
  document.addEventListener('keydown', e => { if (e.key === 'Escape' && dropBtn.getAttribute('aria-expanded') === 'true') { setDrop(false); dropBtn.focus(); } });
  document.addEventListener('pointerdown', e => { if (!drop.contains(e.target)) setDrop(false); });

  // Light and dark: the button in the footer. The choice stays in this browser, and every page follows it.
  const theme = \$('#theme'), root2 = document.documentElement;
  const paint = dark => root2.classList.toggle('dark', dark);
  const saved = () => { try { return localStorage.getItem('theme') === 'dark'; } catch (e) { return root2.classList.contains('dark'); } };
  paint(saved());
  theme.onclick = () => {
    const dark = !root2.classList.contains('dark');
    try { localStorage.setItem('theme', dark ? 'dark' : 'light'); } catch (e) {}
    if (document.startViewTransition && !still) document.startViewTransition(() => paint(dark)); else paint(dark);
  };
  addEventListener('storage', e => { if (e.key === 'theme') paint(e.newValue === 'dark'); });
  addEventListener('pageshow', e => { if (e.persisted) paint(saved()); });

  // Accordions (FAQ keeps one answer open at a time)
  const setFold = (b, open) => { b.setAttribute('aria-expanded', open); b.closest('li').classList.toggle('open', open); };
  \$\$('[data-fold]').forEach(b => b.onclick = () => {
    const open = b.getAttribute('aria-expanded') !== 'true';
    \$\$('[data-fold]', b.closest('ul,ol')).forEach(o => setFold(o, false));
    setFold(b, open);
  });

  // Article cards open the matching work package

  // Marquees: four copies keep the -50% loop seamless on very wide screens
  \$\$('[data-loop]').forEach(t => { for (let i = 0; i < 3; i++) { const c = t.firstElementChild.cloneNode(true); c.setAttribute('aria-hidden', 'true'); t.append(c); } });

  // Approach slider
  const slides = [
    ['quote', 'name', 'role'].map(k => \$('#slide [data-' + k + ']').textContent),
    ['Every layer matters. From sub-base to final surface, a road is only as strong as the layer beneath it, so each one is built up in sequence.', 'Built in Layers', 'Our approach – Vakula Constructions'],
    ['Water is the hardest test of any structure. Drains, culverts, and waterproofing are planned into the work, not left until the end.', 'Drainage by Design', 'Our approach – Vakula Constructions'],
    ['Clear packages make clear projects. You know exactly which activities we are executing and where our scope begins and ends.', 'Defined Scope', 'Our approach – Vakula Constructions'],
    ['The job is not done when the concrete sets. Finishing, road safety, and external development are part of building it properly.', 'Finished Properly', 'Our approach – Vakula Constructions']
  ];
  const slide = \$('#slide'), dots = \$('#dots'); let at = 0, timer;
  slides.forEach((_, i) => {
    const b = document.createElement('button');
    b.className = 'group grid h-21 w-13.5 place-items-center'; b.setAttribute('aria-label', 'Show slide ' + (i + 1));
    b.innerHTML = '<i class="block h-7 w-7 rounded-full bg-white opacity-50 transition-opacity group-hover:opacity-100 group-aria-[current=true]:opacity-100"></i>';
    b.onclick = () => go(i); dots.append(b);
  });
  const mark = () => [...dots.children].forEach((d, i) => d.setAttribute('aria-current', i === at));
  const go = i => {
    at = (i + slides.length) % slides.length; mark(); slide.style.opacity = 0; clearTimeout(timer);
    timer = setTimeout(() => { ['quote', 'name', 'role'].forEach((k, n) => \$('#slide [data-' + k + ']').textContent = slides[at][n]); slide.style.opacity = 1; }, still ? 0 : 300);
  };
  mark();
  \$\$('[data-step]').forEach(b => b.onclick = () => go(at + (b.dataset.step === 'next' ? 1 : -1)));
  \$('#approach').addEventListener('keydown', e => { if (e.key === 'ArrowRight') go(at + 1); if (e.key === 'ArrowLeft') go(at - 1); });

  // Swipe between the slides on touch screens
  const hall = \$('#approach'); let from = null;
  hall.addEventListener('touchstart', e => { from = e.touches.length === 1 ? e.touches[0] : null; }, { passive: true });
  hall.addEventListener('touchend', e => {
    if (!from) return;
    const dx = e.changedTouches[0].clientX - from.clientX, dy = e.changedTouches[0].clientY - from.clientY; from = null;
    if (Math.abs(dx) > 45 && Math.abs(dx) > Math.abs(dy) * 1.5) go(at + (dx < 0 ? 1 : -1));
  }, { passive: true });

  // Points on the flyover video: they follow the road and buildings as the camera moves, and open a small card
  const spots = \$\$('.spot'), card = \$('#spot-card'), clip = \$('#show-video'), stage = \$('#showcase').firstElementChild, layer = \$('#spots');
  const paths = spots.map(s => s.dataset.path.split(' ').map(p => p.split(',').map(Number)));
  const place = () => {
    const w = stage.offsetWidth, h = stage.offsetHeight, k = Math.max(w / 16, h / 9), at = clip.currentTime * 11 / 10.96;
    spots.forEach((s, i) => {
      const n = Math.min(10, Math.floor(at)), f = Math.min(1, at - n), a = paths[i][n], b = paths[i][n + 1];
      const x = Math.max(24, Math.min(w - 24, w / 2 + ((a[0] + (b[0] - a[0]) * f) / 100 - .5) * 16 * k)), y = h / 2 + ((a[1] + (b[1] - a[1]) * f) / 100 - .5) * 9 * k;
      s.style.transform = 'translate(' + x.toFixed(1) + 'px,' + y.toFixed(1) + 'px)';
    });
  };
  const follow = () => { place(); if (!clip.paused) requestAnimationFrame(follow); };
  place(); addEventListener('resize', place);
  clip.addEventListener('playing', () => { layer.classList.remove('away'); follow(); });
  clip.addEventListener('timeupdate', () => { if (clip.duration - clip.currentTime < 1) layer.classList.add('away'); });
  const openSpot = s => {
    spots.forEach(o => o.setAttribute('aria-expanded', o === s));
    stage.classList.toggle('asking', !!s); card.inert = !s;
    if (!s) return;
    \$('.spot-name', card).textContent = s.dataset.name; \$('.spot-list', card).textContent = s.dataset.list;
    const a = \$('a', card); a.href = a.href.replace(/#.*/, '#sector-' + s.dataset.n);
  };
  const shutSpot = () => { const s = spots.find(o => o.getAttribute('aria-expanded') === 'true'); if (s) { openSpot(); if (card.contains(document.activeElement) || document.activeElement === s) s.focus({ preventScroll: true }); } };
  spots.forEach(s => s.onclick = () => s.getAttribute('aria-expanded') === 'true' ? openSpot() : openSpot(s));
  \$('button', card).onclick = shutSpot;
  stage.addEventListener('click', e => { if (!e.target.closest('button, #spot-card')) openSpot(); });
  stage.addEventListener('keydown', e => { if (e.key === 'Escape') shutSpot(); });

  if (still) return;

  // Statement: the page holds on this paragraph while its letters fill in, then scrolling carries on
  const st = \$('#statement'), text = st.textContent;
  st.innerHTML = '<span class="sr-only"></span><span aria-hidden="true"></span>'; st.firstChild.textContent = text;
  const letters = [], NAME = 'Vakula Constructions'; // the name is underlined and readable from the start
  const plate = document.createElement('span'); plate.className = 'plate'; plate.textContent = NAME; st.lastChild.append(plate);
  new IntersectionObserver((es, o) => es.forEach(e => { if (e.isIntersecting) { plate.classList.add('on'); o.disconnect(); } }), { rootMargin: '0px 0px -25% 0px' }).observe(plate);
  text.slice(NAME.length + 1).split(' ').forEach(w => {
    st.lastChild.append(' ');
    const word = document.createElement('span'); word.className = 'inline-block';
    for (const ch of w) { const s = document.createElement('span'); s.textContent = ch; word.append(s); letters.push(s); }
    st.lastChild.append(word);
  });

  const pin = \$('#pin'), held = pin.firstElementChild;
  let hold = 0, stop = 0;
  const layout = () => {
    const vh = document.documentElement.clientHeight, h = held.offsetHeight;
    hold = h + 100 < vh ? vh : 0; // too tall to hold (e.g. phone in landscape): fill in while scrolling past
    stop = Math.max(90, (vh - h) / 2);
    held.style.top = stop + 'px'; held.style.position = hold ? '' : 'static'; pin.style.height = hold ? h + hold + 'px' : '';
  };

  // Showcase photo grows to full width
  const show = \$('#showcase'), photo = show.firstElementChild;
  let queued = false;
  const onScroll = () => {
    queued = false; const vh = innerHeight;
    const r = pin.getBoundingClientRect();
    const lit = clamp(hold ? (stop - r.top) / (hold * .85) : (vh * .9 - r.top) / (vh * .45 + r.height)) * (letters.length + 6);
    letters.forEach((s, i) => s.style.opacity = .1 + .9 * clamp((lit - i) / 6));
    const p = clamp((vh - show.getBoundingClientRect().top) / vh);
    photo.style.transform = 'scale(' + (.944 + .056 * p) + ')';
  };
  const queue = () => { if (!queued) { queued = true; requestAnimationFrame(onScroll); } };
  addEventListener('scroll', queue, { passive: true }); addEventListener('resize', () => { layout(); onScroll(); }); layout(); onScroll();
  document.fonts.ready.then(() => { layout(); onScroll(); });

  // Arrivals: photos uncover and headings and tiles rise as they come into view, once. Anything already on screen is left alone.
  const arrive = new IntersectionObserver(es => {
    let n = 0;
    es.forEach(e => {
      const t = e.target;
      if (!e.isIntersecting && e.boundingClientRect.top > 0) return;
      arrive.unobserve(t); t.style.setProperty('--wait', (e.isIntersecting ? n++ : 0) * 70 + 'ms'); t.classList.remove('wait');
      setTimeout(() => { t.classList.remove('arrive'); t.style.removeProperty('--wait'); }, 1900);
    });
  }, { rootMargin: '0px 0px -8% 0px' });
  \$\$('main .h-sec:not(#statement), main .shot, #expertise > ul > li:not(.shot)').forEach(t => {
    if (t.closest('#contact') || t.getBoundingClientRect().top < innerHeight) return;
    t.classList.add('arrive', 'wait'); arrive.observe(t);
  });

  // Mouse only: a soft light follows the pointer over the sector tiles, and a small round label over photos that open a page
  if (matchMedia('(hover: hover) and (pointer: fine)').matches) {
    \$\$('#expertise .svc').forEach(t => t.addEventListener('pointermove', e => {
      const b = t.getBoundingClientRect(); t.style.setProperty('--x', e.clientX - b.left + 'px'); t.style.setProperty('--y', e.clientY - b.top + 'px');
    }));
    const tag = document.createElement('div'); tag.id = 'tag'; tag.setAttribute('aria-hidden', 'true'); tag.innerHTML = '<span></span>'; document.body.append(tag);
    let x = 0, y = 0, tx = 0, ty = 0, moving = false;
    const glide = () => {
      x += (tx - x) * .2; y += (ty - y) * .2; tag.style.transform = 'translate(' + x.toFixed(1) + 'px,' + y.toFixed(1) + 'px)';
      moving = Math.abs(tx - x) + Math.abs(ty - y) > .3; if (moving) requestAnimationFrame(glide);
    };
    \$\$('#projects a .shot, #insights a .shot').forEach(s => {
      s.addEventListener('pointerenter', e => { tag.firstChild.textContent = s.closest('#insights') ? 'Read' : 'View'; if (!tag.classList.contains('on')) { x = e.clientX; y = e.clientY; } tag.classList.add('on'); });
      s.addEventListener('pointermove', e => { tx = e.clientX; ty = e.clientY; if (!moving) { moving = true; requestAnimationFrame(glide); } });
      s.addEventListener('pointerleave', () => tag.classList.remove('on'));
    });
  }

  // Stat counters
  const io = new IntersectionObserver(es => es.forEach(e => {
    if (!e.isIntersecting) return; io.unobserve(e.target);
    const end = +e.target.textContent, t0 = performance.now();
    const tick = t => { const p = clamp((t - t0) / 1200); e.target.textContent = Math.round(end * (1 - (1 - p) ** 3)); if (p < 1) requestAnimationFrame(tick); };
    requestAnimationFrame(tick);
  }), { threshold: .6 });
  \$\$('[data-count]').forEach(n => io.observe(n));

  // Ruler above the numbers: ticks are marked off as each one comes into view
  if (!still) {
    const mark = new IntersectionObserver(es => es.forEach(e => { if (e.isIntersecting) { e.target.classList.remove('wait'); mark.unobserve(e.target); } }), { threshold: .3 });
    \$\$('.stat').forEach(s => { s.classList.add('wait'); mark.observe(s); });
  }

  // Videos: each plays over a still of its own first frame, so it starts unseen, and fades back to that still before each
  // repeat. Slow or data-saving connections and reduced motion keep the still. Off-screen videos wait and do not download.
  const link = navigator.connection || {};
  const reel = (id, file) => {
    const film = \$('#' + id + '-video'), btn = \$('#' + id + '-pause'); let paused = false, seen = false;
    const run = () => { if (paused || !seen) film.pause(); else film.play().catch(() => {}); };
    film.addEventListener('playing', () => { film.classList.remove('opacity-0'); btn.hidden = false; });
    film.addEventListener('timeupdate', () => { if (film.duration - film.currentTime < 1) film.classList.add('opacity-0'); });
    film.addEventListener('ended', () => { film.currentTime = 0; run(); });
    btn.onclick = () => { paused = !paused; btn.textContent = paused ? '[PLAY VIDEO]' : '[PAUSE VIDEO]'; run(); };
    new IntersectionObserver(es => {
      seen = es[es.length - 1].isIntersecting;
      if (seen && !film.src) film.src = 'website/' + file + (matchMedia('(max-width: 639px)').matches ? '-phone' : '') + '.mp4';
      run();
    }, { rootMargin: '150px 0px' }).observe(film);
  };
  if (!still && !link.saveData && !/2g|3g/.test(link.effectiveType || '')) {
    const begin = () => { reel('hero', 'hero'); reel('show', 'interchange'); reel('approach', 'approach'); };
    if (document.readyState === 'complete') begin(); else addEventListener('load', begin);
  }
})();
</script>
</body>
</html>
H

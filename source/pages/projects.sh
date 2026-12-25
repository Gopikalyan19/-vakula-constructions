# Projects page body; header, footer and menu come from the home page (home.sh)
# To show a real project, edit one "item" line: slug, sector number, photo, photo description, name, sentence.
AR='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
SEC=("Highways" "Bridges" "Irrigation" "Urban" "Commercial" "Residential")
SLUG=(highways bridges irrigation urban commercial residential)
PK=("Earthwork" "Piling &amp; Foundations" "Structure &amp; Concrete" "Road &amp; Pavement" "Drainage &amp; Retaining" "Finishing")
item(){ echo "<li class=\"tile group\" data-slug=\"$1\" data-sec=\"$2\" data-text=\"$6\"><span class=\"shot\"><img src=\"{{img:$3}}\" alt=\"$4\" loading=\"lazy\"></span><div class=\"mt-12 flex items-baseline justify-between gap-16 lg:mt-14\"><h2 class=\"text-18 font-medium leading-24 tracking-[-0.014em] lg:text-19\"><button class=\"open text-left\" aria-haspopup=\"dialog\">$5</button></h2><p class=\"shrink-0 text-14 leading-20 tracking-[0em] text-mute\">${SEC[$(($2-1))]}</p></div></li>"; }
ITEMS=$(
item national-highways 1 atelier "Multi-lane highway seen from above" "National highways" "Earthwork, granular base, and bituminous or concrete pavement, with drains, kerbs, crash barriers, and signs."
item bridges-over-valleys 2 sereno "Concrete arch bridge crossing a green valley" "Major and minor bridges" "Foundations, piers, abutments, and decks across rivers and valleys, in cast or precast concrete."
item sewerage-and-water 4 armonia "Excavator beside large concrete drainage pipes in a city" "Sewerage and water pipelines" "Excavation, pipe laying, and backfilling for the services that run under a city."
item canals 3 verra "Lined irrigation canal running between farm fields" "Main and branch canals" "Excavation, embankments, and lining that carry water to the fields."
item high-rise-apartments 6 luma "Concrete apartment tower under construction" "High-rise apartments" "Piled or raft foundations, concrete frame, masonry, plaster, waterproofing, and flooring."
item highway-flyovers 2 pjflyover "Concrete flyover on piers above a road with painted kerbs" "Highway flyovers" "Piles, piers, and girders that carry one road over another."
item office-complexes 5 post1 "Multi-storey building frame under construction with a tower crane" "Office complexes" "Foundations, concrete frame, masonry, and finishing, through to external development."
item ring-roads 1 show "City interchange with curving elevated roads seen from above" "Ring roads" "Embankments, flyovers, culverts, and pavement layers for routes around a city."
item bypasses 1 pjbypass "Cloverleaf interchange surrounded by trees" "Bypasses" "New routes that take through traffic around a town, from clearing and embankment to the final surface."
item industrial-sheds 5 terra "Steel roof trusses going up over an industrial building" "Industrial sheds" "Foundations, structural steel, and industrial flooring for factories and storage."
item stormwater-drainage 4 pjculvert "Concrete box culvert carrying water under an embankment" "Stormwater drainage" "Box culverts, pipe culverts, and roadside drains that move rainwater away."
item it-parks 5 pjcranes "Tower cranes above a large concrete structure" "IT parks" "Deep foundations, framed structures, and internal roads for larger campuses."
item elevated-corridors 2 testi "City traffic at night beside an elevated road" "Elevated corridors" "Long runs of piers and box girders that lift traffic above busy streets."
item townships 6 hero "Curving road leading towards a group of apartment blocks" "Integrated townships" "Internal roads, drains, compound walls, and external development around new homes."
)
tab(){ echo "<li><button class=\"tab\" data-f=\"$1\" aria-pressed=\"$4\">$2<span class=\"ml-6 font-mono text-13 text-mute\">$3</span></button></li>"; }
cat <<H
<main id="main">
<section aria-labelledby="h-pro" class="grid gap-22 px-20 pb-36 pt-102 lg:grid-cols-[1fr_453px] lg:items-end lg:gap-27 lg:px-27 lg:pb-64 lg:pt-150">
  <div><p class="eyebrow">Projects</p><h1 id="h-pro" class="mt-16 text-44 leading-48 tracking-[-0.030em] lg:-ml-4 lg:mt-20 lg:text-86 lg:leading-88">Roads, bridges, <br class="hidden sm:block">water, buildings.</h1></div>
  <p class="max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:pb-10 lg:text-17 lg:leading-27">The kinds of projects we take on, across six sectors. Open one to see what it takes to build. Images are representative.</p>
</section>

<section aria-label="Project types">
  <div id="tabs" class="sticky top-54 z-30 lg:top-66 border-b border-line bg-paper"><ul class="flex gap-24 overflow-x-auto px-20 lg:gap-32 lg:px-27" aria-label="Filter by sector">
    $(tab all All $(grep -c 'data-slug' <<<"$ITEMS") true)
    $(for i in 0 1 2 3 4 5; do tab ${SLUG[$i]} "${SEC[$i]}" $(grep -c "data-sec=\"$((i+1))\"" <<<"$ITEMS") false; done)
  </ul></div>
  <p id="found" class="sr-only" aria-live="polite"></p>
  <ul id="grid" class="px-20 pb-88 pt-20 lg:px-27 lg:pb-150 lg:pt-27">
$ITEMS
  </ul>
</section>

<section id="contact" aria-labelledby="h-contact" class="scroll-mt-90 px-20 pb-88 lg:px-27 lg:pb-150">
  <form id="plot">
    <i class="edge et"></i><i class="edge er"></i><i class="edge eb"></i><i class="edge el"></i><i class="peg" style="left:0;top:0"></i><i class="peg" style="left:100%;top:0"></i><i class="peg" style="left:100%;top:100%"></i><i class="peg" style="left:0;top:100%"></i>
    <span class="sight" aria-hidden="true"><i></i><i></i></span>
    <div class="relative flex flex-wrap items-center justify-between gap-x-32 gap-y-12"><p class="text-15 leading-22 tracking-[0em] text-mute">Planning something like this?</p><a href="about.html#process" class="link max-lg:hidden">How a job runs $AR</a></div>
    <h2 id="h-contact" class="relative mt-14 text-44 leading-48 tracking-[-0.030em] lg:mt-20 lg:text-86 lg:leading-88">Your project <br class="sm:hidden">goes here.</h2>
    <div class="relative mt-56 grid gap-28 lg:mt-auto lg:grid-cols-[1fr_1fr_auto] lg:items-end lg:gap-27">
      <label class="field"><span>Where is the site?</span><input id="c-where" name="where" type="text" autocomplete="off" placeholder="City or district"></label>
      <label class="field"><span>What does it need?</span><input id="c-what" name="what" type="text" autocomplete="off" placeholder="A road, a bridge, a building"></label>
      <button class="pill inline-flex h-48 items-center gap-12 justify-self-start rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Send enquiry $AR</button>
    </div>
    <p class="relative mt-16 text-13 leading-19 tracking-[0em] text-mute">Opens a ready-to-send message in your email app.</p>
  </form>
</section>
</main>

<dialog id="sheet" aria-labelledby="s-name">
  <div class="sheet-bar"><p id="s-count" class="font-mono text-14 leading-20 tracking-[0em] text-mute"></p>
    <div class="flex items-center gap-8"><button class="rnd" id="s-prev" aria-label="Previous project type"><svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M13 7H1M5.8 2.2 1 7l4.8 4.8"/></svg></button><button class="rnd" id="s-next" aria-label="Next project type">$AR</button><button class="rnd rnd-dark ml-8" id="s-close" aria-label="Close"><svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.4" aria-hidden="true"><path d="m2.5 2.5 9 9M11.5 2.5l-9 9"/></svg></button></div></div>
  <div class="sheet-body">
    <div class="shot" id="s-shot"><img id="s-img" alt=""></div>
    <div class="flex flex-col">
      <p id="s-sec" class="text-14 leading-20 tracking-[0em] text-mute"></p>
      <h2 id="s-name" class="mt-8 text-32 leading-38 tracking-[-0.028em] lg:text-44 lg:leading-50"></h2>
      <p id="s-text" class="mt-12 max-w-453 text-15.5 leading-24 tracking-[0em] text-mute lg:mt-16 lg:text-16 lg:leading-25"></p>
      <div class="mt-32 lg:mt-auto lg:pt-32">
        <h3 class="pb-12 text-15 font-medium leading-20 tracking-[0em]">What it takes</h3>
        <ol id="s-pk" class="border-b border-line">$(for i in 0 1 2 3 4 5; do echo "<li><a href=\"expertise.html#package-$((i+1))\"><i></i><span>${PK[$i]}</span><b></b></a></li>"; done)</ol>
        <p class="mt-12 text-13 leading-19 tracking-[0em] text-mute">Typical for this sector. Your drawings decide the final scope.</p>
        <a id="s-ask" href="mailto:hello@vakulaconstructions.com" class="pill mt-24 inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Enquire about this $AR</a>
      </div>
    </div>
  </div>
</dialog>
H

# Quality & Safety page body; header, footer and menu come from the home page (home.sh)
. <(tr -d '\r' < settings.conf)
AR='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
TICK='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.6" aria-hidden="true"><path d="m2.5 7.4 3 3 6-6.6" pathLength="1"/></svg>'
# gate "work" "check" "check" "check" "what may start once they pass"
gate(){ echo "<li class=\"gate\"><h3>$1</h3><ul><li><i>$TICK</i>$2</li><li><i>$TICK</i>$3</li><li><i>$TICK</i>$4</li></ul><p class=\"then\"><svg class=\"boom\" viewBox=\"0 0 44 32\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.5\" aria-hidden=\"true\"><path d=\"M6 31V17M1 31h10\"/><path class=\"arm\" d=\"M6 19h37\"/></svg><span><span class=\"sr-only\">Then: </span>$5</span></p></li>"; }
risk(){ echo "<li><h3>$1</h3><p>$2</p></li>"; }
# Certificates: hidden while the list in settings.conf is empty
certs(){ [ ${#CERTS[@]} = 0 ] && return; local c; echo "<h3 class=\"mt-48 text-15 font-medium leading-20 lg:mt-72\">Certificates</h3><ul class=\"papers mt-16\">"; for c in "${CERTS[@]}"; do echo "<li>$c</li>"; done; echo "</ul>"; }
cat <<H
<main id="main">
<section aria-labelledby="h-quality" class="relative overflow-hidden px-20 pt-102 lg:px-27 lg:pt-150">
  <img class="scaffold by-day" src="{{img:qscaffold}}" alt="Workers in helmets and vests high on a tall scaffold" fetchpriority="high">
  <img class="scaffold by-night" src="{{img:qscaffoldnight}}" alt="Workers in helmets and vests high on a tall scaffold">
  <div class="relative lg:flex lg:h-590 lg:flex-col lg:justify-between lg:pb-20">
    <div><p class="eyebrow">Quality &amp; Safety</p>
    <h1 id="h-quality" class="mt-16 text-44 leading-48 tracking-[-0.030em] lg:-ml-4 lg:mt-20 lg:text-86 lg:leading-88">Checked <br>before it’s <br>covered.</h1></div>
    <p class="mt-22 max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:mt-0 lg:max-w-400 lg:text-17 lg:leading-27">Most of a structure ends up out of sight: soil under a road, steel inside concrete, pipes below a floor. The time to check it is before the next layer goes on.</p>
  </div>
</section>

<section id="checks" aria-labelledby="h-checks" class="px-20 pt-80 lg:px-27 lg:pt-140">
  <div class="flex flex-col gap-14 lg:flex-row lg:items-end lg:justify-between"><h2 class="h-sec" id="h-checks">Nothing Moves On Until It Passes</h2><p class="max-w-453 text-15.5 leading-24 tracking-[0em] text-mute">Six work packages, and what is checked in each one before the next step can start.</p></div>
  <ol id="gates" class="mt-28 border-b border-line lg:mt-48">
    $(gate "Earthwork" "Soil moisture" "Compacted density" "Finished level" "Next layer of fill")
    $(gate "Piling" "Depth and clean base" "Steel cage in position" "Concrete mix" "Concrete in the bore")
    $(gate "Structure" "Formwork line and level" "Steel size and spacing" "Gap from steel to surface" "The pour")
    $(gate "Pavement" "Layer thickness" "Compacted density" "Level and slope" "Next road layer")
    $(gate "Drainage" "Slope along the run" "Sealed joints" "Water test" "Backfilling")
    $(gate "Finishing" "Waterproofing complete" "Water test" "Slope to the drain" "Tiles")
  </ol>
</section>

<section id="strength" aria-labelledby="h-strength" class="px-20 pt-88 lg:px-27 lg:pt-150">
  <div class="cure">
    <div class="said">
      <h2 class="h-sec" id="h-strength">Strength Takes 28 Days</h2>
      <p class="mt-14 max-w-440 text-15.5 leading-24 tracking-[0em] text-mute">Concrete looks finished long before it is. Drag along the ruler to see how it gains strength.</p>
      <p class="big" aria-hidden="true"><span id="pct">65</span><small>%</small></p>
      <p class="mt-10 text-14 leading-20 text-mute" aria-hidden="true">of its 28-day strength, on day <span id="day">7</span></p>
      <div id="notes">
        <div data-from="0"><h3>Poured</h3><p>It sets within hours but has almost no strength yet. The surface is covered so that it does not dry out.</p></div>
        <div data-from="2"><h3>Kept wet</h3><p>Water is what makes concrete harden. If it dries out now, it stays weaker for good.</p></div>
        <div data-from="7"><h3>First cube test</h3><p>Sample cubes from the same pour are crushed to see whether the strength is on track.</p></div>
        <div data-from="10"><h3>Props stay in place</h3><p>Slabs and beams are held up until the concrete is strong enough to support itself.</p></div>
        <div data-from="28"><h3>28-day test</h3><p>More cubes from the same pour are crushed. The design is based on this result.</p></div>
      </div>
    </div>
    <div class="plot">
      <div class="relative"><svg viewBox="0 0 900 460" preserveAspectRatio="none" aria-hidden="true">
        <path class="guide" d="M0 1H900M0 230H900"/>
        <g id="under"><path class="fill" id="area"/></g>
        <path class="curve faint" id="curve-all"/>
        <path class="curve" id="curve"/>
      </svg>
      <span class="level-mark" style="top:0">100%</span><span class="level-mark" style="top:50%">50%</span><i id="dot" aria-hidden="true"></i></div>
      <div class="ruler"><b aria-hidden="true"></b><input id="days" type="range" min="0" max="28" step="0.1" value="7" aria-label="Days since the concrete was poured"></div>
      <div class="ticks" aria-hidden="true">$(for d in 0 7 14 21 28; do echo "<span style=\"left:calc($d / 28 * 100%)\">$([ $d = 0 ] && echo Day 0 || echo $d)</span>"; done)</div>
    </div>
  </div>
  <p class="mt-28 text-13 leading-20 text-mute lg:mt-40">A typical curve for ordinary concrete that is kept wet. Mix, cement type, and weather change it, which is why every pour is tested.</p>
</section>

<section id="safety" aria-labelledby="h-safety" class="grid gap-32 px-20 pt-88 lg:grid-cols-2 lg:gap-27 lg:px-27 lg:pt-150">
  <figure><div class="shot aspect-[4/5] lg:aspect-[709/800]"><img src="{{img:qharness}}" alt="Two workers in helmets and safety harnesses at the edge of a building" loading="lazy"></div><figcaption class="mt-12 text-13 leading-20 tracking-[0em] text-mute">Images on this page are representative.</figcaption></figure>
  <div class="lg:flex lg:flex-col lg:justify-between lg:pb-32 lg:pl-54">
    <div><h2 class="h-sec" id="h-safety">Everyone Goes Home</h2>
    <p class="mt-16 max-w-560 text-20 leading-29 tracking-[-0.012em] lg:mt-27 lg:text-26 lg:leading-36">The day starts with a short talk about the work and its risks. If something looks unsafe, work stops until it is put right.</p></div>
    <ul class="risks">
      $(risk "At height" "Edges and openings are guarded. Anyone near a drop wears a harness, and it is clipped on.")
      $(risk "In the ground" "Deep trenches are sloped or supported before anyone goes in. Dug soil is kept back from the edge.")
      $(risk "Around machines" "People stay clear of moving machines and lifted loads, and one person gives the signals.")
      $(risk "Beside traffic" "Live lanes are kept apart with barriers, cones, and signs, and lit at night.")
    </ul>
  </div>
</section>

<section id="records" aria-labelledby="h-records" class="grid gap-24 px-20 pt-88 lg:grid-cols-2 lg:gap-27 lg:px-27 lg:pt-150">
  <div><h2 class="h-sec" id="h-records">Ask to See It on Paper</h2><p class="mt-14 max-w-440 text-15.5 leading-24 tracking-[0em] text-mute">A check only counts if it is written down. These are worth asking for on any project, ours included.</p></div>
  <div>
    <ul class="papers">$(for i in "Soil and compaction test results" "Steel and cement test certificates" "Cube test results at 7 and 28 days" "Pile load test reports" "Water test records" "Drawings of the work as built"; do echo "<li>$i</li>"; done)</ul>
    $(certs)
  </div>
</section>

<section id="contact" aria-labelledby="h-contact" class="px-20 py-88 lg:px-27 lg:py-150">
  <h2 id="h-contact" class="max-w-1000 text-34 leading-40 tracking-[-0.028em] lg:text-56 lg:leading-64">Working to a specification? Send it with your drawings and we’ll review them.</h2>
  <div class="mt-28 flex flex-wrap items-center gap-x-32 gap-y-20 lg:mt-44">
    <a href="contact.html" class="pill inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Send project details $AR</a>
    <a href="expertise.html#packages" class="link">See the six work packages $AR</a>
  </div>
</section>
</main>
H

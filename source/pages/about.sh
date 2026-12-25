# About page body; header, footer and menu come from the home page (home.sh)
AR='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
link(){ echo "<a href=\"$2\" class=\"link $3\">$1 $AR</a>"; }
fact(){ echo "<div class=\"grid grid-cols-[112px_1fr] gap-x-16 border-t border-line py-16 text-15 leading-23 tracking-[0em] lg:grid-cols-[190px_1fr] lg:gap-x-27 lg:py-19 lg:text-16 lg:leading-24\"><dt class=\"text-mute\">$1</dt><dd>$2</dd></div>"; }
rule(){ echo "<li class=\"rule\"><div class=\"shot\"><img src=\"{{img:$1}}\" alt=\"$2\" loading=\"lazy\" style=\"object-position:$3\"></div><h3 class=\"text-28 leading-34 tracking-[-0.025em] lg:text-44 lg:leading-50\">$4</h3><p class=\"mt-10 max-w-500 text-15.5 leading-24 tracking-[0em] text-mute lg:mt-16 lg:text-16 lg:leading-25\">$5</p></li>"; }
step(){ echo "<li class=\"stage\" style=\"--n:$1\"><p class=\"font-mono text-13 leading-20 text-mute\">$1</p><h3 class=\"mt-6 text-20 font-medium leading-26 tracking-[-0.014em] lg:mt-10 lg:text-21\">$2</h3><p class=\"mt-8 max-w-440 text-15 leading-23 tracking-[0em] text-mute lg:mt-10 lg:max-w-280\">$3</p></li>"; }
who(){ echo "<li><a href=\"$1\" class=\"who group\"><span class=\"text-28 leading-34 tracking-[-0.025em] lg:text-44 lg:leading-50\">$2</span><span class=\"mt-8 max-w-440 text-15 leading-23 tracking-[0em] text-[#c9c5c4] lg:mt-0 lg:text-16 lg:leading-25\">$3</span><span class=\"go\">$AR</span></a></li>"; }
# Scope charts: counted from the lists on the Expertise page, so the two pages always agree. One block is one item in a list.
. <(tr -d '\r' < settings.conf)
SECTORS=("Highways" "Bridges" "Irrigation" "Urban" "Commercial" "Residential"); PACKAGES=("Earthwork" "Piling" "Structure" "Pavement" "Drainage" "Finishing")
KINDS=; WORKS=; NK=0; NW=0
bar(){ local name=$1 to=$2 i b= l=; shift 2; for i in "$@"; do b+="<i data-t=\"$i\"></i>"; l+="<li>$i</li>"; done; echo "<li><details class=\"bar\"><summary><span>$name</span><span class=\"units\" aria-hidden=\"true\">$b</span><b>$#</b><svg class=\"plus\" viewBox=\"0 0 14 14\" stroke=\"currentColor\" stroke-width=\"1.3\" aria-hidden=\"true\"><path d=\"M7 .5v13M.5 7h13\"/></svg></summary><div><ul>$l</ul><a class=\"fact-link\" href=\"expertise.html#$to\">See it on the Expertise page</a></div></details></li>"; }
sec(){ local n=$1; shift 3; KINDS+=$(bar "${SECTORS[$((n-1))]}" "sector-$n" "$@"); NK=$((NK+$#)); }
panel(){ local n=$1; shift 2; WORKS+=$(bar "${PACKAGES[$((n-1))]}" "package-$n" "$@"); NW=$((NW+$#)); }
eval "$(tr -d '\r' < pages/expertise.sh | sed -n 's/^ *\$(\(\(sec\|panel\) [1-6] .*\))$/\1/p')"
chart(){ echo "<div><h3 id=\"$1\"><span>$2</span>$3</h3><ul class=\"bars\" aria-labelledby=\"$1\">$4</ul></div>"; }
record(){ [ ${#TRACK[@]} = 0 ] && return; local t n l d; echo "<h3 class=\"mt-72 text-15 font-medium leading-20 lg:mt-110\">Our record</h3><dl class=\"record\">"; for t in "${TRACK[@]}"; do IFS='|' read -r n l d <<<"$t"; echo "<div><dt>$l<span>$d</span></dt><dd>$n</dd></div>"; done; echo "</dl>"; }
cat <<H
<main id="main">
<section aria-labelledby="h-about" class="px-20 pt-102 lg:px-27 lg:pt-150">
  <p class="eyebrow">About us</p>
  <div class="mt-16 grid gap-22 lg:mt-20 lg:grid-cols-[1fr_453px] lg:items-end lg:gap-27">
    <h1 id="h-about" class="text-44 leading-48 tracking-[-0.030em] lg:-ml-4 lg:text-86 lg:leading-88">One team, from <br class="hidden sm:block">bare ground to <br class="hidden sm:block">finished work.</h1>
    <p class="max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:pb-10 lg:text-17 lg:leading-27">Vakula Constructions is a civil contractor building highways, bridges, irrigation works, and urban infrastructure, along with commercial, industrial, and residential buildings.</p>
  </div>
  <figure class="mt-36 lg:mt-60">
    <div id="lead" class="shot aspect-[4/5] sm:aspect-[1418/680]"><img src="{{img:abhero}}" alt="A road under construction: a finished asphalt lane beside a lane still being built up" fetchpriority="high" class="max-sm:object-[64%_50%]"></div>
    <figcaption class="mt-12 text-13 leading-20 tracking-[0em] text-mute">One lane finished, the next still being built up. Images on this page are representative.</figcaption>
  </figure>
</section>

<section aria-labelledby="h-glance" class="grid gap-40 px-20 pt-80 lg:grid-cols-2 lg:gap-27 lg:px-27 lg:pt-140">
  <div class="lg:pr-80">
    <p class="max-w-560 text-22 leading-31 tracking-[-0.014em] lg:text-28 lg:leading-38">Every project starts with the ground, because what sits below decides how long the work above lasts.</p>
    <p class="mt-20 max-w-500 text-15.5 leading-24 tracking-[0em] text-mute lg:mt-27 lg:text-16 lg:leading-25">We take on complete works or individual packages: piling and foundations, structural concrete, road and pavement layers, drainage and retaining structures, and building finishing. Contractors, agencies, and developers have one team to coordinate with.</p>
  </div>
  <div>
    <h2 id="h-glance" class="pb-14 text-15 font-medium leading-20 tracking-[0em]">At a glance</h2>
    <dl class="border-b border-line">
      $(fact "Work" "Civil construction, from earthwork to finishing")
      $(fact "Scope" "Complete works or individual packages")
      $(fact "Sectors" '<a class="fact-link" href="expertise.html#sectors">6 sectors, from highways to housing</a>')
      $(fact "Packages" '<a class="fact-link" href="expertise.html#packages">6 work packages, 26 site activities</a>')
      $(fact "Checks" '<a class="fact-link" href="quality.html">What is checked before work is covered</a>')
      $(fact "Clients" "Main contractors, government agencies, and developers")
      $(fact "Enquiries" '<a class="fact-link [overflow-wrap:anywhere]" href="mailto:hello@vakulaconstructions.com">hello@vakulaconstructions.com</a>')
    </dl>
  </div>
</section>

<section id="approach" aria-labelledby="h-rules" class="px-20 pt-88 lg:px-27 lg:pt-150">
  <h2 class="h-sec" id="h-rules">What We Hold To</h2>
  <div class="mt-28 lg:mt-48 lg:grid lg:grid-cols-2 lg:gap-27">
    <div class="hidden lg:block"><div id="frame" aria-hidden="true"></div></div>
    <ol id="rules">
      $(rule abground "Excavator digging a trench beside concrete drainage pipes" "42% 50%" "Groundwork First" "Good construction starts below the surface. We treat excavation, compaction, and foundations with the same care as the structure you see above them.")
      $(rule atelier "Multi-lane highway with a finished asphalt surface" "50% 72%" "Built in Layers" "Every layer matters. From sub-base to final surface, a road is only as strong as the layer beneath it, so each one is built up in sequence.")
      $(rule verra "Lined canal running between farm fields" "30% 50%" "Drainage by Design" "Water is the hardest test of any structure. Drains, culverts, and waterproofing are planned into the work, not left until the end.")
      $(rule abscope "Site engineer filling in a checklist over drawings" "45% 50%" "Defined Scope" "Clear packages make clear projects. You know exactly which activities we are executing and where our scope begins and ends.")
      $(rule abfinish "Worker in a hard hat fixing a roof surface" "56% 50%" "Finished Properly" "The job is not done when the concrete sets. Finishing, road safety, and external development are part of building it properly.")
    </ol>
  </div>
</section>

<section id="process" aria-labelledby="h-run" class="px-20 pb-88 pt-88 lg:px-27 lg:pb-140 lg:pt-150">
  <div id="held"><div>
  <div class="flex flex-col gap-14 lg:flex-row lg:items-end lg:justify-between"><h2 class="h-sec" id="h-run">How a Job Runs</h2><p class="max-w-453 text-15.5 leading-24 tracking-[0em] text-mute">The grey line is the ground as we find it. The dark line is the level we hand over.</p></div>
  <div id="run" class="mt-32 lg:mt-56">
    <div class="level" aria-hidden="true">
      <svg viewBox="0 0 1418 200" preserveAspectRatio="none">
        <defs><pattern id="cut" width="9" height="9" patternUnits="userSpaceOnUse"><path d="M-2 11 11-2M-2 2 2-2M7 11 11 7" stroke="#bdb8b7" stroke-width="1"/></pattern></defs>
        <g class="done"><path fill="url(#cut)" d="$(cat pages/about-ground-line.txt)L1418 70 0 130Z"/></g>
        <path class="ground" d="$(cat pages/about-ground-line.txt)"/>
        <g class="done"><path class="grade" d="M0 130 1418 70"/></g>
      </svg>
      <i style="--n:1"></i><i style="--n:2"></i><i style="--n:3"></i><i style="--n:4"></i>
    </div>
    <ol class="stages">
      $(step 1 "Scope &amp; Site Review" "We go through your drawings, quantities, and site conditions to confirm which packages are needed.")
      $(step 2 "Planning &amp; Mobilization" "The work is sequenced package by package, and manpower, plant, and materials are lined up for site.")
      $(step 3 "Execution &amp; Testing" "Earthwork, foundations, structures, and pavement layers are built in order, with testing such as pile load tests.")
      $(step 4 "Finishing &amp; Handover" "Waterproofing, flooring, road furniture, and external development complete the work for handover.")
    </ol>
  </div>
  </div></div>
</section>

<section id="scope" aria-labelledby="h-scope" class="border-t border-line px-20 py-88 lg:px-27 lg:py-150">
  <div class="flex flex-col gap-14 lg:flex-row lg:items-end lg:justify-between"><h2 class="h-sec" id="h-scope">Our Scope, Counted</h2><p class="max-w-453 text-15.5 leading-24 tracking-[0em] text-mute">Each block is one kind of project we take on, or one activity we carry out. Pick a <span class="lg:hidden">row</span><span class="max-lg:hidden">tower</span> to see what is in it.</p></div>
  <div id="charts" class="mt-40 grid gap-64 lg:mt-48 lg:grid-cols-2 lg:gap-54">
    $(chart c-kinds $NK "kinds of project, across six sectors" "$KINDS")
    $(chart c-works $NW "site activities, across six work packages" "$WORKS")
  </div>
  <div id="pick"></div>
  <p class="mt-28 text-13 leading-20 text-mute lg:mt-40">These figures show the work we take on, not a count of completed projects.</p>
  $(record)
</section>

<section aria-labelledby="h-who" class="bg-coal px-20 py-80 text-paper lg:px-27 lg:py-130">
  <h2 id="h-who" class="text-15 font-medium leading-20 tracking-[0em] text-[#a3a0a1]">Who we work with</h2>
  <ul class="mt-20 border-b border-white/15 lg:mt-32">
    $(who "expertise.html#packages" "Main contractors" "Award us a single package, such as piling or pavement layers, or combine several.")
    $(who "expertise.html#sector-1" "Government agencies" "Highways, bridges, irrigation works, and urban infrastructure.")
    $(who "expertise.html#sector-6" "Developers" "Townships, apartments, offices, and warehouses, from earthwork to finishing.")
  </ul>
</section>

<section id="contact" aria-labelledby="h-contact" class="px-20 py-88 lg:px-27 lg:py-150">
  <h2 id="h-contact" class="max-w-1000 text-34 leading-40 tracking-[-0.028em] lg:text-56 lg:leading-64">Have drawings or a bill of quantities? Send them over and we’ll review them.</h2>
  <div class="mt-28 flex flex-wrap items-center gap-x-32 gap-y-20 lg:mt-44">
    <a href="mailto:hello@vakulaconstructions.com?subject=Project%20enquiry&amp;body=Hello%20Vakula%20Constructions%2C%0D%0A%0D%0ALocation%3A%20%0D%0AScope%20of%20work%3A%20%0D%0ATimeline%3A%20%0D%0APhone%3A%20" class="pill inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Send enquiry $AR</a>
    $(link "Explore our expertise" "expertise.html")
  </div>
</section>
</main>
H

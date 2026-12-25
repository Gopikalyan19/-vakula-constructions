# Insights page body; header, footer and menu come from the home page (home.sh)
# To add an article, copy one "article" block. Then add a card on Home if you want one.
AR='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
LIST=; BODY=
h(){ local id; id=$(tr 'A-Z ' 'a-z-' <<<"${1//,/}"); echo "<section class=\"bit\" id=\"$id\"><h3>$1</h3><p>$2</p></section>"; }
check(){ local t=$1 i; shift; echo "<div class=\"check\"><h3>$t</h3><ul>"; for i in "$@"; do echo "<li><label><input type=\"checkbox\"><span>$i</span></label></li>"; done; echo "</ul></div>"; }
# layers "Title" "thickness|name|what it does" ... from the top of the road down
layers(){ local t=$1 i n r; shift; echo "<div class=\"layers\"><h3>$t</h3><ol>"; for i in "$@"; do r=${i#*|}; echo "<li style=\"--h:${i%%|*}\"><span>${r%%|*}</span><span>${r#*|}</span></li>"; done; echo "</ol></div>"; }
# article slug "photo|photo in the list" "photo description" "Title" "Topic|what it covers" "link text|link" "opening" "text" "next slug|next label"
article(){
  local toc; toc=$(sed -n 's/.*<section class="bit" id="\([^"]*\)"><h3>\([^<]*\)<.*/<li><a href="#\1">\2<\/a><\/li>/p' <<<"$8")
  LIST+="<li><a href=\"#$1\" class=\"entry\"><span class=\"name\">$4</span><span class=\"info\"><span>${5%%|*}</span><span>${5#*|}</span></span>$AR<img src=\"{{img:${2#*|}}}\" alt=\"\"></a></li>"
  BODY+="<article id=\"$1\" aria-labelledby=\"h-$1\"><header><div class=\"shot\"><img src=\"{{img:${2%%|*}}}\" alt=\"$3\" loading=\"lazy\"></div><p class=\"meta mt-14\">${5%%|*}</p><h2 id=\"h-$1\">$4</h2><nav class=\"toc\" aria-label=\"In this article\"><ol>$toc</ol></nav></header><div class=\"copy\"><p class=\"lead\">$7</p>$8<div class=\"ends\"><a href=\"${6#*|}\" class=\"link\">${6%%|*} $AR</a><a href=\"#${9%%|*}\" class=\"next\">${9#*|}</a></div></div></article>"
}

article excavation-to-handover "post1|pjcranes" "Multi-storey building frame under construction with a tower crane" \
  "From Excavation to Handover: How a Building Comes Together" "Buildings|Digging, foundations, frame" "See the six work packages|expertise.html#packages" \
  "A finished building hides most of the work that holds it up. This is the usual order on site, and why each stage waits for the one before it." \
  "$(h "Clearing and digging" "The site is cleared, levels are marked, and the ground is dug to the depth on the drawings. What comes up matters. Ordinary soil, hard murrum, and hard rock are each dug differently, and hard rock may need controlled blasting.")
   $(h "Foundations" "Where firm ground is close to the surface, open or raft foundations can spread the load. Where it lies deeper, bored piles carry the load down to it, and pile caps tie them to the columns above. Load tests check that the piles can carry what they were designed for.")
   $(h "The frame" "Columns, beams, and slabs go up floor by floor. Every floor repeats the same round: formwork, steel, concrete, curing. Props stay in place until the concrete is strong enough to support itself, so the floors below a fresh slab are often full of them.")
   $(h "Walls and hidden services" "Masonry fills in the frame. Pipes and conduits are fixed before plaster covers them, because opening a finished wall later costs far more than planning the route now.")
   $(h "Finishing" "Waterproofing, plaster, flooring, and paint follow, roughly in that order. Each one covers the last, so each is checked before the next begins.")
   $(h "Outside, then handover" "Internal roads, drains, and boundary walls complete the site. Before handover, the building is walked room by room, small defects are listed, and each one is closed.")
   $(check "Worth asking before work starts" "What does the soil report say about the foundation depth?" "Who checks levels and steel before each pour?" "Which services must be in place before plastering?")" \
  "good-finishing|Next: Finishing"

article good-finishing "post2|abfinish" "Worker in a hard hat fixing a roof surface" \
  "What Good Finishing Covers: Plaster, Waterproofing, and Flooring" "Finishing|Surfaces, sealing, slopes" "See the finishing package|expertise.html#package-6" \
  "Finishing is the part everyone sees. How long it lasts depends on the surface underneath, and on doing things in the right order." \
  "$(h "Plaster" "Plaster needs a clean, damp surface to grip. Brick and concrete move differently, so the joint between them is usually covered with mesh to reduce cracks. Thick plaster goes on in more than one coat, and it is kept damp for several days so that it hardens without shrinking too fast.")
   $(h "Waterproofing" "Bathrooms, terraces, basements, and water tanks need a barrier with no breaks in it. Leaks usually begin at corners, pipe outlets, and joints, so those are treated first. The area is then covered with shallow water and left, often for a day or two, to show any leak before tiles hide it.")
   $(h "Flooring" "The layer below the tiles sets the level, and in wet areas it sets the slope to the drain. Tiles need full support underneath, because a hollow spot is where one cracks. Industrial floors are judged differently: by the loads they carry, how flat they are, and where their joints fall.")
   $(h "Why the order matters" "Waterproofing goes before tiles, and plaster dries before paint. When a stage is rushed, the fault often shows only after the next one has covered it.")
   $(check "Easy checks on a site visit" "Tap plaster and tiles, and listen for a hollow sound." "Pour water on a wet-area floor and watch it reach the drain." "Look along a wall with light from the side to see waves." "Ask to see the water test before tiles are laid.")" \
  "township-roads|Next: Roads"

article township-roads "post3|hero" "Flyover above a road with painted kerbs" \
  "The Roads, Kerbs, and Paving Behind Every Township" "Roads|Layers, drains, pavers" "See the road and pavement package|expertise.html#package-4" \
  "A road is only as good as the layers nobody sees. Many early failures begin with water or a weak base, long before the surface wears out." \
  "$(h "The ground" "The natural ground, called the subgrade, is shaped and compacted first. Soft patches are dug out and replaced, because every layer above will follow any dip left here.")
   $(h "The base" "Granular Sub-Base spreads the load and lets water drain away. Wet Mix Macadam, a graded stone mixed with water and rolled tight, goes on top and gives the road most of its stiffness before the surface is laid.")
   $(h "The surface" "A bituminous road finishes with Dense Bituminous Macadam and a thinner coat of Bituminous Concrete. It opens to traffic quickly and is simple to patch. A concrete road uses a slab of Pavement Quality Concrete over Dry Lean Concrete. It usually costs more to build and needs less upkeep.")
   $(h "Kerbs and drains" "Kerbs hold the edge of the road and guide rainwater to the drains. The road is built with a slight slope to the side so that water does not stand on it.")
   $(h "Paver blocks" "Footpaths and parking areas often use paver blocks on a bed of sand, locked in by a firm edge. They can be lifted and laid again, which helps when a pipe below needs repair.")
   $(layers "Inside a bituminous road, from the top down" "1|Bituminous Concrete|The smooth surface tyres run on" "1.5|Dense Bituminous Macadam|Carries and spreads the wheel load" "2.4|Wet Mix Macadam|Tightly rolled graded stone" "2.4|Granular Sub-Base|Spreads load and drains water" "3|Subgrade|The compacted ground")" \
  "articles|All articles"

cat <<H
<main id="main">
<section aria-labelledby="h-ins" class="grid gap-22 px-20 pb-48 pt-102 lg:grid-cols-2 lg:items-end lg:gap-0 lg:px-27 lg:pb-80 lg:pt-150">
  <div><p class="eyebrow">Insights</p><h1 id="h-ins" class="mt-16 text-44 leading-48 tracking-[-0.030em] lg:-ml-4 lg:mt-20 lg:text-86 lg:leading-88">What goes into <br>the work.</h1></div>
  <p class="max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:pb-10 lg:text-17 lg:leading-27">Short, plain guides to how roads and buildings are put together, for anyone planning a project or visiting a site.</p>
</section>
<nav id="articles" aria-label="Articles" class="scroll-mt-66 px-20 lg:px-27"><ul class="entries">$LIST</ul><div id="peek" aria-hidden="true"></div></nav>
<div class="articles">$BODY</div>
<section id="contact" aria-labelledby="h-contact" class="border-t border-line px-20 py-88 lg:px-27 lg:py-150">
  <h2 id="h-contact" class="max-w-1000 text-34 leading-40 tracking-[-0.028em] lg:text-56 lg:leading-64">Every site is different. Tell us about yours and we’ll look at what it needs.</h2>
  <div class="mt-28 flex flex-wrap items-center gap-x-32 gap-y-20 lg:mt-44">
    <a href="contact.html" class="pill inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Send project details $AR</a>
    <a href="projects.html" class="link">See project types $AR</a>
  </div>
</section>
</main>
H

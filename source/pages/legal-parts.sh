# Shared by privacy.sh and terms.sh: the layout of a legal page. Wording lives in those two files.
MAIL=hello@vakulaconstructions.com
MAILTO="<a href=\"mailto:$MAIL\">$MAIL</a>"
TOC=; TEXT=; N=0
# part "Heading" "paragraph or <ul>" ...
part(){ N=$((N+1)); local id="part-$N" n; n=$(printf %02d $N); TOC+="<li><a href=\"#$id\"><span>$n</span>$1</a></li>"; TEXT+="<section id=\"$id\" aria-labelledby=\"h-$id\"><h2 id=\"h-$id\">$1</h2><div>"; shift; local t; for t in "$@"; do case $t in "<ul>"*) TEXT+=$t;; *) TEXT+="<p>$t</p>";; esac; done; TEXT+="</div></section>"; }
fact(){ echo "<div><dt>$1</dt><dd>$2</dd></div>"; }
# legal "Eyebrow" "Heading" "Intro" "facts"
legal(){ cat <<H
<main id="main">
<section aria-labelledby="h-legal" class="grid gap-22 px-20 pb-48 pt-102 lg:grid-cols-2 lg:items-end lg:gap-0 lg:px-27 lg:pb-80 lg:pt-150">
  <div><p class="eyebrow">$1</p><h1 id="h-legal" class="mt-16 text-44 leading-48 tracking-[-0.030em] lg:-ml-4 lg:mt-20 lg:text-86 lg:leading-88">$2</h1></div>
  <p class="max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:pb-10 lg:text-17 lg:leading-27">$3</p>
</section>
<section aria-label="In short" class="px-20 lg:px-27"><dl class="facts">$4</dl></section>
<div class="grid px-20 pb-88 pt-48 lg:grid-cols-4 lg:items-start lg:px-27 lg:pb-150 lg:pt-72">
  <nav aria-label="On this page" class="toc"><ol>$TOC</ol><p>Last updated $UPDATED</p></nav>
  <div class="prose-legal lg:col-span-3">$TEXT<p class="mt-40 text-14 leading-20 text-mute lg:hidden">Last updated $UPDATED</p></div>
</div>
</main>
H
}

# Contact page body; header, footer and menu come from the home page (home.sh). Phone, WhatsApp and office come from settings.conf
. <(tr -d '\r' < settings.conf)
MAIL=hello@vakulaconstructions.com
AR='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
chips(){ local type=$1 name=$2 i; shift 2; echo "<div class=\"mt-16 flex flex-wrap gap-8 lg:mt-20\">"; for i in "$@"; do echo "<label class=\"chip\"><input type=\"$type\" name=\"$name\" value=\"${i%%|*}\" data-say=\"${i##*|}\"><span>${i%%|*}</span></label>"; done; echo "</div>"; }
q(){ echo "<fieldset class=\"ask\"><legend>$1</legend>$2</fieldset>"; }
field(){ echo "<div class=\"field $5\"><label for=\"c-$1\">$2</label><input id=\"c-$1\" name=\"$1\" type=\"${6:-text}\" autocomplete=\"$4\" placeholder=\"$3\" maxlength=\"120\"><p class=\"err\" id=\"e-$1\" hidden></p></div>"; }
p(){ echo "<path pathLength=\"1\" d=\"$1\"/>"; }
c(){ echo "<circle pathLength=\"1\" cx=\"$1\" cy=\"$2\" r=\"$3\"/>"; }
row(){ echo "<div><dt>$1</dt><dd data-out=\"$2\"></dd></div>"; }
direct(){ [ -n "$2" ] && echo "<div class=\"border-t border-line py-16 lg:py-19\"><dt class=\"text-14 leading-20 tracking-[0em] text-mute\">$1</dt><dd class=\"mt-4 text-19 leading-27 tracking-[-0.012em] lg:text-22 lg:leading-30\">$2</dd></div>"; }
cat <<H
<main id="main">
<section aria-labelledby="h-con" class="grid gap-22 px-20 pb-48 pt-102 lg:grid-cols-[1fr_580px] lg:items-end lg:gap-54 lg:px-27 lg:pb-80 lg:pt-150">
  <div><p class="eyebrow">Contact</p><h1 id="h-con" class="mt-16 text-44 leading-48 tracking-[-0.030em] lg:-ml-4 lg:mt-20 lg:text-86 lg:leading-88">Start with <br>the site.</h1></div>
  <p class="max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:pb-10 lg:text-17 lg:leading-27">Answer a few questions and your enquiry writes itself on the sheet. Prefer to write your own? Email <a class="text-ink underline decoration-ink/25 underline-offset-4 transition-colors duration-300 [overflow-wrap:anywhere] hover:decoration-ink" href="mailto:$MAIL">$MAIL</a>.</p>
</section>

<section aria-label="Enquiry form" class="px-20 lg:px-27">
  <form id="form" novalidate class="grid gap-56 lg:grid-cols-[1fr_580px] lg:items-start lg:gap-54">
    <div>
      $(q "What do you need?" "$(chips checkbox need "Complete works|Complete works" "Earthwork|Earthwork" "Piling &amp; foundations|Piling &amp; foundations" "Structure &amp; concrete|Structure &amp; concrete" "Road &amp; pavement|Road &amp; pavement" "Drainage &amp; retaining|Drainage &amp; retaining" "Finishing|Finishing")")
      $(q "What are you building?" "$(chips radio kind "Highway|a highway" "Bridge or flyover|a bridge or flyover" "Irrigation works|irrigation works" "Urban infrastructure|urban infrastructure" "Commercial or industrial|a commercial or industrial building" "Residential|a residential project")")
      $(q "Where is the site?" "$(field where "City, district, or nearest town" "" off mt-16)")
      $(q "When would you like to start?" "$(chips radio start "As soon as possible" "Within 3 months" "In 3 to 6 months" "Still planning")")
      $(q "Who should we reply to?" "<div class=\"mt-16 grid gap-24 sm:grid-cols-2 sm:gap-27\">$(field name "Your name" "" name)$(field company "Company or agency (optional)" "" organization)$(field phone "Phone (optional)" "" tel "" tel)</div>")
      $(q "Anything else we should know?" "<div class=\"field mt-16\"><label for=\"c-notes\">Quantities, ground conditions, access (optional)</label><textarea id=\"c-notes\" name=\"notes\" rows=\"3\" maxlength=\"700\"></textarea></div>")
    </div>
    <div id="side">
      <div id="paper" role="group" aria-label="Your enquiry so far">
        <svg id="sketch" viewBox="0 0 520 170" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linejoin="round" aria-hidden="true">
          <g data-k="">$(p "M0 140H520")$(p "M70 140V112H92V122H70M450 140V112H428V122H450")</g>
          <g data-k="Highway">$(p "M0 46H520")$(p "M30 166 238 46M490 166 282 46")$(p "M8 166 230 46M512 166 290 46")$(p "M260 166V140M260 124V106M260 95V83M260 75V67M260 61V56")$(p "M96 128V104M150 97V78M424 128V104M370 97V78")</g>
          <g data-k="Bridge or flyover">$(p "M0 58H520M0 72H520")$(p "M0 46H520M30 58V46M100 58V46M170 58V46M240 58V46M310 58V46M380 58V46M450 58V46M510 58V46")$(p "M92 72 106 88V146H130V88L144 72M234 72 248 88V146H272V88L286 72M376 72 390 88V146H414V88L428 72")$(p "M0 146C40 139 70 153 106 146M130 146C170 139 210 153 248 146M272 146C310 139 350 153 390 146M414 146C450 139 485 153 520 146")</g>
          <g data-k="Irrigation works">$(p "M0 56H118L196 142H324L402 56H520")$(p "M0 66H112L190 152H330L408 66H520")$(p "M150 90H370")$(p "M184 104H242M272 104H338M206 118H256M286 118H316")$(p "M40 56V44M52 56V38M64 56V46M456 56V40M468 56V46M480 56V38")</g>
          <g data-k="Urban infrastructure">$(p "M0 48H520")$(p "M238 48V70H282V48M244 70V104M276 70V104")$(c 110 110 34)$(c 110 110 27)$(c 260 126 24)$(c 260 126 18)$(c 400 104 30)$(c 400 104 23)$(p "M0 48V34H60M460 34H520V48M330 48V26M322 26H338")</g>
          <g data-k="Commercial or industrial">$(p "M0 146H520")$(p "M70 146V72L130 50V72L190 50V72L250 50V146")$(p "M100 146V108H150V146M176 96H226V114H176Z")$(p "M290 146V26H450V146")$(p "M290 56H450M290 86H450M290 116H450")$(p "M330 26V146M370 26V146M410 26V146")</g>
          <g data-k="Residential">$(p "M0 146H520")$(p "M60 146V26H150V146M180 146V52H270V146")$(p "M76 44H94V58H76ZM116 44H134V58H116ZM76 74H94V88H76ZM116 74H134V88H116ZM76 104H94V118H76ZM116 104H134V118H116Z")$(p "M196 70H214V84H196ZM236 70H254V84H236ZM196 100H214V114H196ZM236 100H254V114H236Z")$(p "M306 146V96L350 64 394 96V146M340 146V116H360V146")$(p "M420 146V96L456 70 492 96V146M448 146V120H464V146")</g>
        </svg>
        <p id="say" class="text-22 leading-30 tracking-[-0.014em] lg:text-26 lg:leading-35"></p>
        <dl class="lines">$(row Start start)$(row Notes notes)</dl>
        <dl class="titleblock">$(row Name name)$(row Company company)$(row Phone phone)$(row Date date)</dl>
      </div>
      <div class="mt-20 flex flex-wrap items-center gap-x-24 gap-y-14">
        <button class="pill inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Send by email $AR</button>
        ${WHATSAPP_INTL:+<button type="button" id="wa" data-to="$WHATSAPP_INTL" class="inline-flex h-48 items-center rounded-full border border-ink/25 px-24 text-15 font-medium tracking-[-0.010em] transition-colors duration-300 hover:border-ink">Send on WhatsApp</button>}
        <button type="button" id="copy" class="link">Copy text</button>
      </div>
      <p id="hint" class="mt-14 text-13 leading-19 tracking-[0em] text-mute" aria-live="polite">Opens in your email app. Attach drawings or a bill of quantities there before you send.</p>
    </div>
  </form>
</section>

<section id="contact" aria-labelledby="h-direct" class="scroll-mt-66 px-20 pb-88 pt-88 lg:px-27 lg:pb-150 lg:pt-150">
  <div class="grid gap-48 lg:grid-cols-[1fr_580px] lg:gap-54">
    <div>
      <h2 id="h-direct" class="h-sec">Reach us directly</h2>
      <dl class="mt-24 border-b border-line lg:mt-34">
        $(direct Email "<a class=\"underline decoration-ink/25 decoration-1 underline-offset-4 transition-colors duration-300 [overflow-wrap:anywhere] hover:decoration-ink\" href=\"mailto:$MAIL\">$MAIL</a>")
        $(direct Phone "${PHONE_INTL:+<a href=\"tel:+$PHONE_INTL\">$PHONE</a>}")
        $(direct WhatsApp "${WHATSAPP_INTL:+<a href=\"https://wa.me/$WHATSAPP_INTL\" target=\"_blank\" rel=\"noopener\">Chat with us</a>}")
        $(direct Office "$OFFICE")
      </dl>
    </div>
    <div>
      <h2 class="h-sec">What helps us review it</h2>
      <ul class="mt-24 border-b border-line text-16 leading-24 tracking-[0em] lg:mt-34 lg:text-17">$(for i in "Drawings or a bill of quantities" "Site location and ground conditions" "Specifications, if you have them" "Expected timeline"; do echo "<li class=\"border-t border-line py-14 lg:py-16\">$i</li>"; done)</ul>
      <a href="index.html#faq" class="link mt-28">Read common questions $AR</a>
    </div>
  </div>
</section>
</main>
H

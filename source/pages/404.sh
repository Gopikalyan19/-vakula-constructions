# Page not found. The ruler has a stretch missing, like the page.
AR='<svg viewBox="0 0 14 14" fill="none" stroke="currentColor" stroke-width="1.3" aria-hidden="true"><path d="M1 7h12M8.2 2.2 13 7l-4.8 4.8"/></svg>'
cat <<H
<main id="main">
<section aria-labelledby="h-404" class="px-20 pb-88 pt-102 lg:px-27 lg:pb-150 lg:pt-150">
  <p class="eyebrow">Page not found</p>
  <div class="gap-ruler" aria-hidden="true"><span></span><span></span></div>
  <div class="grid gap-28 lg:grid-cols-[1fr_580px] lg:items-end lg:gap-54">
    <p class="code" aria-hidden="true">404</p>
    <div class="lg:pb-10">
      <h1 id="h-404" class="text-35 leading-40 tracking-[-0.028em] lg:text-52 lg:leading-58">This road ends here.</h1>
      <p class="mt-14 max-w-485 text-16 leading-25 tracking-[0em] text-mute lg:mt-20 lg:text-17 lg:leading-27">The page you are looking for has moved or does not exist. Check the address, or start again from Home.</p>
      <div class="mt-28 flex flex-wrap items-center gap-x-28 gap-y-18 lg:mt-34">
        <a href="index.html" class="pill inline-flex h-48 items-center gap-12 rounded-full bg-coal px-26 text-15 font-medium tracking-[-0.010em] text-paper transition-colors duration-300 hover:bg-[#454243]">Back to Home $AR</a>
        <a href="contact.html" class="link">Contact us</a>
      </div>
    </div>
  </div>
</section>
</main>
H

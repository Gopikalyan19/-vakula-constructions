# Builds Home into ..\index.html and the other pages into ..\website. Each page comes out as one self-contained HTML file.
# Needs Git for Windows (for bash and perl). Run build.cmd, or: powershell -ExecutionPolicy Bypass -File build.ps1
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$out  = Join-Path (Split-Path $root) 'website'
Set-Location $root
New-Item -ItemType Directory -Force .build, $out | Out-Null

$bash = @("$env:ProgramFiles\Git\bin\bash.exe", "${env:ProgramFiles(x86)}\Git\bin\bash.exe", "$env:LOCALAPPDATA\Programs\Git\bin\bash.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $bash) { throw 'Git for Windows is needed to build. Get it from https://git-scm.com' }

function Get-Base64($path) { [Convert]::ToBase64String([IO.File]::ReadAllBytes($path)) }
function Invoke-Step($what, [scriptblock]$step) { & $step; if ($LASTEXITCODE) { throw "$what failed" } }

# An empty stand-in with the photo's own size, so nothing moves when the photo arrives
function Get-Blank($path) {
  $b = [IO.File]::ReadAllBytes($path); $w = 4; $h = 3
  if ([IO.Path]::GetExtension($path) -eq '.png') { $w = $b[18] * 256 + $b[19]; $h = $b[22] * 256 + $b[23] }
  else { switch ([Text.Encoding]::ASCII.GetString($b, 12, 4)) {
    'VP8 ' { $w = ($b[27] -band 63) * 256 + $b[26]; $h = ($b[29] -band 63) * 256 + $b[28] }
    'VP8L' { $n = [BitConverter]::ToUInt32($b, 21); $w = ($n -band 16383) + 1; $h = (($n -shr 14) -band 16383) + 1 }
    'VP8X' { $w = $b[24] + 256 * $b[25] + 1; $h = $b[27] + 256 * $b[28] + 1 }
  } }
  "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='$w' height='$h'/%3E"
}

$utf8 = New-Object Text.UTF8Encoding $false
# Overpass sits high in its line box; the overrides centre its capitals in buttons and rows
$font = "@font-face{font-family:Overpass;font-weight:100 900;font-display:block;ascent-override:96%;descent-override:26%;line-gap-override:0%;src:url(data:font/woff2;base64,$(Get-Base64 "$root\fonts\Overpass.woff2")) format('woff2')}" +
        "@font-face{font-family:'Overpass Mono';font-weight:300 700;font-display:block;ascent-override:96%;descent-override:26%;line-gap-override:0%;src:url(data:font/woff2;base64,$(Get-Base64 "$root\fonts\OverpassMono.woff2")) format('woff2')}"

Invoke-Step 'home' { & $bash -c 'bash pages/home.sh' }
foreach ($page in 'home', 'about', 'quality', 'projects', 'expertise', 'contact', 'insights', 'privacy', 'terms', '404') {
  $styles = 'styles/base.css'
  if ($page -ne 'home') {
    Invoke-Step $page { & $bash -c "bash pages/$page.sh > .build/$page.body.html && perl tools/assemble.pl $page" }
  }
  $sheet = if ($page -in 'privacy', 'terms') { 'legal' } else { $page }
  $styles += " styles/$sheet.css"
  Invoke-Step "$page styles" { & $bash -c "cat $styles > .build/$page.in.css" }
  Invoke-Step "$page Tailwind" { cmd /c "tools\tailwindcss.exe -c tailwind.config.js --content .build/$page.html -i .build/$page.in.css -o .build/$page.css --minify >.build\$page.log 2>&1" }
  Invoke-Step "$page dark theme" { & $bash -c "perl tools/theme.pl .build/$page.css" }

  $html = [IO.File]::ReadAllText("$root\.build\$page.html").Replace('{{css}}', $font + [IO.File]::ReadAllText("$root\.build\$page.css"))
  # Fast start: the text, scripts and first photo come first in the file. The other photos, and the logos in the footer and
  # phone menu, are stored after the page's script and fill in as they arrive.
  $files = @{}
  foreach ($f in Get-ChildItem images\shared, images\about, images\projects -Filter *.webp) { $files["img:$($f.BaseName)"] = $f.FullName }
  foreach ($f in Get-ChildItem images\logo -Filter *.png) { $files["logo:$($f.BaseName)"] = $f.FullName }
  $later = New-Object Collections.Generic.List[string]
  $hold = { param($m) $key = $m.Groups[1].Value; if (-not $later.Contains($key)) { $later.Add($key) }; 'src="' + (Get-Blank $files[$key]) + '" data-photo="' + $key + '"' }
  $first = [regex]::Match($html, '<img (?![^>]*loading="lazy")[^>]*\{\{img:[^>]*>').Value   # the opening photo stays in place
  $html = [regex]::Replace($html, '<img [^>]*\{\{img:[^>]*>', { param($t) if ($t.Value -eq $first) { $first } else { [regex]::Replace($t.Value, 'src="\{\{((?:img|logo):[^}]+)\}\}"', $hold) } })
  $cut = $html.IndexOf('<footer'); if ($cut -lt 0) { throw "$page has no footer" }
  $html = $html.Substring(0, $cut) + [regex]::Replace($html.Substring($cut), 'src="\{\{(logo:[^}]+)\}\}"', $hold)
  $tail = New-Object Text.StringBuilder
  [void]$tail.Append("<script>dispatchEvent(new Event('ready')); const photo = (name, data) => document.querySelectorAll('[data-photo=`"' + name + '`"]').forEach(i => { i.src = data; i.removeAttribute('data-photo'); });</script>`n")
  foreach ($key in $later) {
    $type = if ($key -like 'logo:*') { 'png' } else { 'webp' }
    [void]$tail.Append("<script>photo('$key', 'data:image/$type;base64,$(Get-Base64 $files[$key])')</script>`n")
  }
  $end = $html.LastIndexOf('</body>'); $html = $html.Insert($end, $tail.ToString())

  foreach ($image in Get-ChildItem images\shared, images\about, images\projects -Filter *.webp) {
    $key = "{{img:$($image.BaseName)}}"
    if ($html.Contains($key)) { $html = $html.Replace($key, 'data:image/webp;base64,' + (Get-Base64 $image.FullName)) }
  }
  foreach ($logo in Get-ChildItem images\logo -Filter *.png) { $html = $html.Replace("{{logo:$($logo.BaseName)}}", 'data:image/png;base64,' + (Get-Base64 $logo.FullName)) }
  if ($html -match '\{\{(img|logo|css)[^}]*\}\}') { throw "$page is missing $($matches[0])" }

  # Home and the 404 page sit in the main folder, the other pages one level down
  if ($page -eq 'home') { $name = 'index.html'; $html = $html -replace 'href="(about|quality|projects|expertise|contact|insights|privacy|terms)\.html', 'href="website/$1.html' }
  elseif ($page -eq '404') { $name = '404.html'; $html = $html -replace 'href="(about|quality|projects|expertise|contact|insights|privacy|terms)\.html', 'href="/website/$1.html' -replace 'href="index\.html', 'href="/index.html' }
  else { $name = "website\$page.html"; $html = $html.Replace('href="index.html', 'href="../index.html') }
  [IO.File]::WriteAllText((Join-Path (Split-Path $root) $name), $html, $utf8)
  "{0,-24}{1,6} KB" -f $name, [int]($html.Length / 1KB)
}
Copy-Item "$root\video\*.mp4" $out -Force   # Home's opening video (wide, and a tall cut for phones), kept outside the pages

# For search engines: robots.txt says what may be visited, sitemap.xml lists the pages
$site = [regex]::Match([IO.File]::ReadAllText("$root\settings.conf"), '(?m)^SITE="(https?://[^"/]+)/?"').Groups[1].Value
if (-not $site) { throw 'SITE in settings.conf must be an address such as "https://example.com"' }
$top = Split-Path $root
[IO.File]::WriteAllText("$top\robots.txt", "User-agent: *`nDisallow: /source/`nDisallow: /docs/`n`nSitemap: $site/sitemap.xml`n", $utf8)
$urls = @('') + ('about', 'quality', 'projects', 'expertise', 'insights', 'contact', 'privacy', 'terms' | ForEach-Object { "website/$_.html" })
$list = ($urls | ForEach-Object { "  <url><loc>$site/$_</loc></url>`n" }) -join ''
[IO.File]::WriteAllText("$top\sitemap.xml", "<?xml version=`"1.0`" encoding=`"UTF-8`"?>`n<urlset xmlns=`"http://www.sitemaps.org/schemas/sitemap/0.9`">`n$list</urlset>`n", $utf8)
Remove-Item -Recurse -Force "$root\.build"
"Done: open $(Split-Path $root)\index.html"

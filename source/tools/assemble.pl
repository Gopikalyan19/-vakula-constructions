# Joins one page: the shared head, header, footer and menu from Home, plus the page's own body and script.
# Usage (from the source folder): perl tools/assemble.pl about
use strict; use warnings;

my %PAGES = (
  about     => ['About', 'Vakula Constructions is a civil contractor. See what we hold to, how a job runs from site review to handover, and who we work with.'],
  expertise => ['Expertise', 'Six construction sectors and six work packages: earthwork, piling, structures, pavement, drainage, and finishing by Vakula Constructions.'],
  projects  => ['Projects', 'The kinds of projects Vakula Constructions takes on: highways, bridges, canals, city services, commercial buildings, and homes, and what each one takes to build.'],
  quality   => ['Quality &amp; Safety', 'What is checked before each step of the work is covered, how concrete gains strength, and how people are kept safe on site.'],
  contact   => ['Contact', 'Send Vakula Constructions a project enquiry: what you need, where the site is, and when you want to start.'],
  insights  => ['Insights', 'Short, plain guides from Vakula Constructions: how a building comes together, what good finishing covers, and what lies under a township road.'],
  privacy   => ["Privacy Policy", "How Vakula Constructions handles the details you share in an enquiry. This website sets no cookies and uses no trackers."],
  terms     => ["Terms of Service", "The terms for using the Vakula Constructions website, including enquiries, prices, photos, and drawings."],
  404       => ["Page not found", "This page has moved or does not exist."],
);
my $page = shift // ''; my $info = $PAGES{$page} or die "Unknown page '$page'\n";
my ($title, $about) = @$info;
my $script_file = $page =~ /^(privacy|terms)$/ ? "legal" : $page;   # these two share one style sheet and script

sub slurp { my $f = shift; open my $in, '<', $f or die "Cannot read $f: $!\n"; local $/; return <$in>; }
my ($home, $body, $own) = (slurp('.build/home.html'), slurp(".build/$page.body.html"), slurp("scripts/$script_file.js"));

# Shared parts of Home
my ($head)   = $home =~ /^(.*?)<body/s                                        or die "head not found\n";
my ($header) = $home =~ /(<body.*?<\/header>)/s                               or die "header not found\n";
my ($footer) = $home =~ /(<footer.*?<\/dialog>)/s                             or die "footer not found\n";
my ($script) = $home =~ /(<script>\n\(\(\) => \{.*?)\n  \/\/ Accordions/s     or die "script not found\n";

$head =~ s/<title>.*?<\/title>/<title>$title — Vakula Constructions<\/title>/ or die "title not found\n";
$head =~ s/(name="description" content=")[^"]*/$1$about/                      or die "description not found\n";

# Home underlines the section in view; the other pages mark themselves as current instead
$script =~ s/  const links = .*?observe\(document\.getElementById\(id\)\)\);\n//s or die "section highlight not found\n";
$header =~ s/href="#top" class="shrink-0"/href="index.html" class="shrink-0"/ or die "logo link not found\n";
$footer =~ s/<a href="#top" aria-current="page">Homepage/<a href="index.html">Homepage/           or die "homepage link not found\n";

$footer =~ s/class="m-logo" href="#top"/class="m-logo" href="index.html"/                          or die "menu logo not found\n";
$footer =~ s/class="m-link" href="$page\.html"/class="m-link" href="#top" aria-current="page"/;   # mark this page in the phone menu
$footer =~ s/(<li><a |<p><a |&nbsp; <a )href="$page\.html"/$1href="#top" aria-current="page"/;   # underline this page's own link
if ($page eq 'expertise') {   # opens on a dark scene, so it keeps the see-through navbar
  $script =~ s/light bar after scrolling, current-section highlight/light bar after scrolling/;
  $header =~ s/data-spy="expertise"/aria-current="page"/                      or die "nav item not found\n";
  for ($header, $footer) { s/href="expertise\.html"/href="#top"/g; }
  $header =~ s{href="#top">All expertise}{href="#package-1">Work packages} or die "dropdown link not found\n";
  for ($header, $footer) { s/href="#packages"/href="#package-1"/g; }
} else {                      # opens on white, so the navbar is white from the first frame
  $script =~ s/  \/\/ Navbar: [^\n]*\n[^\n]*\n[^\n]*solid\(\);\n/  \/\/ Navbar: sectors dropdown\n  const bar = \$('#site-header');\n/ or die "navbar script not found\n";
  $header =~ s/class="fixed inset-x-0/class="solid at-top fixed inset-x-0/    or die "navbar not found\n";
  if ($page eq 'contact') { $header =~ s/href="contact\.html" data-spy="contact"/href="#top" aria-current="page"/ or die "nav item not found\n"; }
  elsif ($page eq 'quality') { $header =~ s/(class="nav-link" href="about\.html")/$1 aria-current="true"/ or die "nav item not found\n"; }   # sits under About
  elsif ($page =~ /^(privacy|terms|404)$/) { }   # not in the navbar
  else { $header =~ s/(class="nav-link" )href="$page\.html"/$1href="#top" aria-current="page"/ or die "nav item not found\n"; }
  for ($header, $footer) {
    s/href="#(faq)"/href="index.html#$1"/g;
    s/href="#(packages|sectors|sector-\d)"/href="expertise.html#$1"/g;
    s/href="contact\.html"( aria-label="(?:Phone|WhatsApp))/href="#contact"$1/g if $page eq 'contact';
    s/href="$page\.html"/href="#top"/g;
  }
}
$head =~ s/<title>/<meta name="robots" content="noindex">\n<title>/ if $page eq "404";
$header =~ s{\n<div id="pre".*?</script>}{}s if $page eq '404';   # an error page needs no preloader
$header =~ s/<body /<body id="top" /;

my $out = "$head$header\n\n$body\n$footer\n\n$script$own</script>\n</body>\n</html>\n";
$out =~ s/(const clamp = [^\n]*\n)/$1  document.documentElement.classList.add('js');\n/ or die "script start not found\n";
open my $fh, '>', ".build/$page.html" or die $!; print $fh $out; close $fh;

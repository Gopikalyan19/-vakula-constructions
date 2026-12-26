# Dark theme: turns every grey in a page's finished CSS into a variable, and works out its dark partner.
# Sections that are already charcoal ("isles") keep their own colours in both themes; cards on top of them ("page") turn dark.
# Usage (from the source folder): perl tools/theme.pl .build/home.css
use strict; use warnings;
my $file = shift; open my $in, '<:raw', $file or die $!; my $css = do { local $/; <$in> }; close $in;

# Brightness in the light theme => brightness in the dark theme, joined by straight lines
my @curve = ([0, 255], [34, 238], [74, 205], [111, 166], [141, 130], [180, 100], [207, 78], [231, 50], [243, 37], [254, 24], [255, 24]);
my %special = ('163 38 27' => '236 142 132');   # the red of form errors
my %seen;
sub dark {
  my @c = @_; return $special{"@c"} if $special{"@c"};
  my $l = ($c[0] + $c[1] + $c[2]) / 3;
  for my $i (1 .. $#curve) {
    my ($a, $b) = @curve[$i - 1, $i]; next if $l > $b->[0];
    my $v = int($a->[1] + ($b->[1] - $a->[1]) * ($l - $a->[0]) / ($b->[0] - $a->[0]) + .5);
    return join ' ', $v, $v - 1, $v;
  }
}
sub name {   # the variable for a colour, or nothing if it is not one of the site's greys
  my @c = @_; my ($lo, $hi) = (sort { $a <=> $b } @c)[0, 2];
  return if !$special{"@c"} && ($hi - $lo > 12 || $hi == 0 || $lo == 255);
  my $n = sprintf '--k%02x%02x%02x', @c; $seen{$n} = [@c]; return $n;
}
$css =~ s{([^{}]*)\{([^{}]*)\}}{
  my ($sel, $body) = ($1, $2);
  if ($sel !~ /::backdrop/) {                  # a dimmed backdrop stays dark in both themes
    $body =~ s{rgba?\((\d+) (\d+) (\d+)/}{ my $n = name($1, $2, $3); $n ? "rgb(var($n)/" : $& }ge;
    $body =~ s{rgba?\((\d+),(\d+),(\d+),([\d.]+)\)}{ my $n = name($1, $2, $3); $n ? "rgb(var($n)/$4)" : $& }ge;
    $body =~ s{(?<!\\)#([0-9a-f]{2})([0-9a-f]{2})([0-9a-f]{2})\b}{ my $n = name(hex $1, hex $2, hex $3); $n ? "rgb(var($n))" : $& }gie;
  }
  $sel . "{" . $body . "}";
}ge;
my ($light, $dark) = ('', '');
for my $n (sort keys %seen) { $light .= "$n:@{$seen{$n}};"; $dark .= "$n:" . dark(@{$seen{$n}}) . ';'; }
my $isle = 'section.bg-coal,div.bg-coal,.sec,#site-header:not(.solid)';
my $page = '.page,#drop-panel>div,.sub>ul,#spot-card';
$css .= ":root{$light}.dark{$dark}.dark :is($isle){$light}.dark :is($isle) :is($page){$dark}";
open my $out, '>:raw', $file or die $!; print $out $css; close $out;

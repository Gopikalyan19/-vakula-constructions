# The section drawing that opens the Expertise page: a flyover, its approach road, and a building.
# Prints the inside of the <svg>. Six stages, one per work package; the page draws them in as the visitor scrolls.
# Units: ground level at y=380, road surface at y=170. The main scene is 0 to 1000 wide. The bridge and river carry on
# to the left of it (down to $L), so on wide screens the drawing can run off the edge of the screen.
use strict; use warnings;

# Marks. f = filled surface, l = outline, d = fine detail, h = heavy cut line
sub f { my ($d, $fill, $o) = @_; '<path class="f" d="' . $d . '" fill="' . $fill . '"' . ($o ? " fill-opacity=\"$o\"" : '') . '/>' }
sub l { '<path pathLength="1" d="' . join('', @_) . '"/>' }
sub d { '<path class="d" pathLength="1" d="' . join('', @_) . '"/>' }
sub h { '<path class="h" pathLength="1" d="' . join('', @_) . '"/>' }
sub box { my ($x, $y, $w, $h) = @_; "M$x ${y}h${w}v${h}h-${w}Z" }
sub solid { my ($d, $fill) = @_; f($d, $fill) . l($d) }
sub steps { my ($from, $to, $by) = @_; my @s; for (my $v = $from; $v <= $to; $v += $by) { push @s, $v } @s }

my $L    = -1240;
my @PIER = (map { -1150 + 180 * $_ } 0 .. 8);      # the last two, at 110 and 290, are in the main scene
sub base { $_[0] == -250 ? 34 : 0 }               # the pier in the river stands lower
my @COL  = (724, 791, 858, 925);
my @SLAB = (80, 140, 200, 260, 320, 380);
my @st;

# Parts far to the left are only ever seen on wide screens; phones and tablets skip them
sub far { my ($draw, @at) = @_; my $x = sub { ref $_[0] ? $_[0][0] : $_[0] };
  my $out = join '', map { $draw->($_) } grep { $x->($_) < -480 } @at;
  '<g class="far">' . $out . '</g>' . join '', map { $draw->($_) } grep { $x->($_) >= -480 } @at }

# 1 Earthwork: strata, embankment in compacted lifts, excavation
my $land  = "M$L 380H-390L-350 414H-150L-110 380";
my $rock1 = "M$L 464C-1040 454 -840 472 -640 462S-260 470 0 460C120 452 240 470 360 462S600 454 700 464 900 456 1000 462S1200 468 1300 460";
my $rock2 = "M$L 511C-1040 501 -840 518 -640 508S-240 517 0 507C160 497 300 517 480 507S820 499 1000 511S1200 514 1300 507";
my $bank  = 'M330 380 400 318 428 212H630V380Z';
my $lifts = join '', map { my $y = $_; my $x = $y > 318 ? 400 - ($y - 318) * 70 / 62 : 428 - ($y - 212) * 28 / 106; sprintf 'M%.1f %dH630', $x + 1, $y } steps(226, 366, 14);
my $pitch = join '', map { sprintf 'M%.1f %.1fl-5 -5.600', 336 + $_ * 7, 374.7 - $_ * 6.2 } 0 .. 8;
$st[0] = f("${land}H700V448H950V380H1300V660H${L}Z", '#2f2d2e') . f("${land}H700V448H950V380H1300V660H${L}Z", 'url(#soil)')
  . f("${rock1}V660H${L}Z", '#353334') . f("${rock1}V660H${L}Z", 'url(#gravel)')
  . f("${rock2}V660H${L}Z", '#3d3b3c') . f("${rock2}V660H${L}Z", 'url(#rock)')
  . f($bank, '#393738') . f($bank, 'url(#fillp)')
  . d($lifts) . d($pitch) . d($rock1) . d($rock2)
  . h("${land}H330L400 318 428 212H630V380H700V448H950V380H1300");
$st[0] .= d(map({ sprintf 'M%d %dl5 -6', -389 + $_ * 7, 382 + $_ * 6 } 0 .. 5), map { sprintf 'M%d %dl-5 -6', -111 - $_ * 7, 382 + $_ * 6 } 0 .. 5);   # stone pitching on the river banks

# 2 Piling: bored piles with their steel cages, pile caps, raft
sub pile { my ($x, $y, $w, $len) = @_; my ($a, $b, $e) = ($x + 3, $x + $w - 3, $y + $len - 4);
  my $spiral = "M$a " . ($y + 4); my $i = 0; for (steps($y + 9, $e, 7)) { $spiral .= 'L' . ($i++ % 2 ? $a : $b) . " $_" }
  solid(box($x, $y, $w, $len), 'url(#round)') . d("M$a ${y}V${e}M$b ${y}V$e", $spiral) }
sub mat { my ($x, $y, $w, $h) = @_; my ($t, $u) = ($y + 4, $y + $h - 4); d("M" . ($x + 4) . " ${t}h" . ($w - 8) . "M" . ($x + 4) . " ${u}h" . ($w - 8), map { "M$_ ${t}V$u" } steps($x + 10, $x + $w - 8, 10)) }
$st[1] = far(sub { my $c = shift; my $y = base($c); join('', map { pile($c + $_, 406 + $y, 12, 90 - $y) } -30, -6, 18) . solid(box($c - 36, 384 + $y, 72, 22), 'url(#conc)') . mat($c - 36, 384 + $y, 72, 22) }, @PIER)
  . pile(388, 402, 12, 86) . pile(426, 402, 12, 86) . solid(box(380, 384, 66, 18), 'url(#conc)') . mat(380, 384, 66, 18)
  . join('', map { pile($_ - 7, 448, 14, 48) } @COL) . solid(box(704, 430, 242, 18), 'url(#conc)') . mat(704, 430, 242, 18);

# 3 Structure: haunched box girder on piers and abutment, building frame, tower crane
sub depth { my $x = shift; my ($off, $half) = $x > 290 ? ($x - 404, 96) : (abs(($x - 20 + 1800) % 180 - 90) - 90, 72); my $k = abs($off) / $half; $k > 1 ? 1 : $k }   # 0 at midspan, 1 at a pier
sub soffit { sprintf '%.1f', 194 + 14 * depth($_[0]) ** 2 }
my $under = join '', map { "L$_ " . soffit($_) } reverse steps($L, 410, 5);
my $girder = "M$L 176H410$under" . 'Z';
my $tendon = 'M' . join 'L', map { sprintf '%d %.1f', $_, 189.500 - 5 * depth($_) ** 2 } steps($L, 400, 8);
sub pier { my $c = shift; my ($a, $b, $e) = ($c - 13, $c + 13, 384 + base($c));
  my $s = "M$a ${e}V236C$a 226 " . ($c - 23) . " 224 " . ($c - 25) . " 214H" . ($c + 25) . "C" . ($c + 23) . " 224 $b 226 $b 236V${e}Z";
  solid($s, 'url(#round)') . d('M' . ($c - 5) . " ${e}V230M" . ($c + 5) . " ${e}V230", map { "M$a ${_}H$b" } steps(262, 372, 28))
  . solid(box($c - 17, 208, 10, 6) . box($c + 7, 208, 10, 6), '#c9c5c4') }
my $abut = 'M396 384V204H414V176H428V384Z';
my $frame = join('', map { solid(box(712, $_, 226, 7), '#6b6667') } @SLAB)
  . join('', map { solid(box($_ - 5, 87, 10, 343), 'url(#round)') } @COL)
  . join('', map { my $y = $_; d(map { 'M' . ($COL[$_] + 5) . ' ' . ($y + 14) . 'l9 -7h' . ($COL[$_ + 1] - $COL[$_] - 28) . 'l9 7' } 0 .. 2) } @SLAB);
my $stairs = join '', map { my $y = $_;   # two flights a floor, seen in section
  my $s = 'M738 ' . ($y + 60); $s .= 'v-4.500h6' for 1 .. 6; $s .= 'h8'; my $t = 'M774 ' . ($y + 33); $t .= 'v-4.300h-6' for 1 .. 6; "$s$t" } @SLAB[0 .. 4];
my $lattice = 'M960 380'; { my $i = 0; $lattice .= 'L' . ($i++ % 2 ? 960 : 970) . " $_" for reverse steps(14, 368, 12) }
my $jib = 'M690 12'; { my $i = 0; $jib .= "L$_ " . ($i++ % 2 ? 12 : 4) for steps(698, 954, 8) }
$st[2] = far(\&pier, @PIER) . solid($abut, 'url(#conc)') . d(map { "M396 ${_}H428" } steps(232, 372, 28)) . solid(box(399, 194, 8, 10), '#c9c5c4')
  . f($girder, 'url(#web)') . f("M$L 176H410V183H${L}Z", '#8d8887') . d("M$L 183H410", map { "M$_ 183V" . soffit($_) } steps($L + 8, 398, 18)) . d($tendon) . l($girder)
  . solid(box(704, 380, 8, 50) . box(938, 380, 8, 50), 'url(#conc)') . $frame . d($stairs)
  . d($lattice, $jib) . d('M690 4H996M690 12H996M960 380V-2L965 -18 970 -2V380M965 -18 770 4M965 -18 994 4M716 12V34M704 40 716 34 728 40') . solid(box(972, 14, 6, 10), '#4a4647') . solid(box(702, 40, 28, 5), '#c9c5c4') . solid(box(980, 12, 16, 12), '#6b6667');

# 4 Pavement: each layer stops short of the one below, so all four can be seen
my @LAYER = ([198, 14, 612, 'url(#gsb)'], [187, 11, 594, 'url(#wmm)'], [178, 9, 576, 'url(#dbm)'], [170, 8, 558, '#141213']);
$st[3] = join('', map { my ($y, $t, $x, $p) = @$_; f(box(428, $y, $x - 428, $t), '#2a2728') . solid(box(428, $y, $x - 428, $t), $p) } @LAYER)
  . solid(box($L, 170, 428 - $L, 6), '#141213') . h("M$L 170H558") . solid(box(950, 374, 350, 6), 'url(#dbm)');

# 5 Drainage and retaining: river, box culvert, reinforced earth wall with its strips, roadside drain
my $cell = 'M510 326H552L558 332V372L552 378H510L504 372V332Z';
$st[4] = f('M-376 392H-124L-150 414H-350Z', '#8d8887', '.55') . l('M-376 392H-124') . d('M-352 398h26M-316 403h34M-346 408h18M-232 399h30M-218 406h38M-176 398h22') . solid(box(496, 318, 70, 68), 'url(#conc)') . solid($cell, '#171516') . f('M504 360H558V372L552 378H510L504 372Z', '#6f6b6c') . d('M504 360q4.500 -3 9 0t9 0 9 0 9 0 9 0 9 0M512 367h12M534 370h14')
  . d(map { 'M630 ' . $_ . 'H' . ($_ > 310 ? 574 : 540) . 'v-2v4' } steps(221, 371, 30))
  . solid(box(630, 206, 10, 180), 'url(#round)') . l(map { "M630 ${_}h5v-3h5" } steps(236, 356, 30)) . solid(box(626, 200, 18, 6), '#c9c5c4') . solid(box(625, 386, 20, 6), 'url(#conc)')
  . solid('M652 380V408H690V380H684V402H658V380Z', 'url(#conc)') . f('M658 392H684V402H658Z', '#6f6b6c') . d('M658 392q3.250 -2.500 6.500 0t6.500 0 6.500 0 6.500 0');

# 6 Finishing: half the building is closed in, half stays cut open; barriers, lighting, signs, planting
my %LIT = map { $_ => 1 } '80-0', '140-1', '200-0', '200-1', '260-1';
my ($glass, $bars, $balcony) = ('', '', '');
for my $y (@SLAB[0 .. 3]) {
  $glass .= solid(box(804, $y + 15, 42, 32), $LIT{"$y-0"} ? 'url(#lit)' : '#1d1b1c') . solid(box(870, $y + 11, 44, 45), $LIT{"$y-1"} ? 'url(#lit)' : '#1d1b1c');
  $bars  .= 'M818 ' . ($y + 15) . "v32M832 " . ($y + 15) . 'v32M892 ' . ($y + 11) . 'v45M801 ' . ($y + 49) . 'h48';
  $bars  .= 'M806 ' . ($y + 30) . 'l9 -11M834 ' . ($y + 43) . 'l10 -13' unless $LIT{"$y-0"};
  $balcony .= solid(box(862, $y + 57, 88, 5), '#a39e9d') . l('M864 ' . ($y + 42) . 'H948V' . ($y + 57) . 'M864 ' . ($y + 42) . 'v15') . d(map { "M$_ " . ($y + 42) . 'v15' } steps(870, 944, 6));
}
my $facade = f(box(791, 66, 147, 314), '#474344') . f(box(791, 66, 62, 314), 'url(#brick)') . join('', map { f(box(791, $_, 147, 7), '#8d8887') } @SLAB[0 .. 4]) . l(box(791, 66, 147, 314)) . d(map { "M791 ${_}h147m0 7h-147" } @SLAB[0 .. 4]);
my $ground = solid(box(802, 338, 46, 42), 'url(#lit)') . solid(box(796, 330, 60, 5), '#c9c5c4') . solid(box(864, 336, 66, 38), '#1d1b1c') . d('M825 338v42M814 338v42M836 338v42M821 360v7M829 360v7M886 336v38M908 336v38M868 356l12 -15M891 368l13 -17');
my $roof = solid(box(709, 62, 232, 5), '#c9c5c4') . f(box(712, 67, 79, 13), '#474344') . l('M712 80V67') . solid(box(730, 42, 48, 20), '#474344') . solid(box(726, 38, 56, 4), '#a39e9d') . d('M742 62V48h10v14') . solid(box(884, 46, 30, 12), '#6b6667') . d('M888 58v4M910 58v4M899 46v12');
my $car = 'M744 426v-6q1 -3 6 -3.500l5 -6.500h17l7 6.500q7 .5 7.500 4v5.500Z';
sub tree { my ($x, $y, $s) = @_; my $n = sub { sprintf '%.1f', $_[0] * $s };   # x, ground level, size
  solid('M' . ($x - $s) . " ${y}v" . $n->(-24) . 'h' . $n->(2.5) . 'v' . $n->(24) . 'Z', '#6b6667')
  . solid('M' . ($x - 10 * $s) . ' ' . ($y - 22 * $s) . 'a' . join(' ', $n->(9), $n->(9), 0, 0, 1, $n->(3), $n->(-15), $n->(10), $n->(10), 0, 0, 1, $n->(18), $n->(1), $n->(8), $n->(8), 0, 0, 1, $n->(-1), $n->(14)) . 'Z', '#575253') }
sub lamp { my $x = shift; my $lx = $x + 14; f("M$lx 104h18l22 56h-62Z", 'url(#glow)') . l("M$x 160V108Q$x 100 " . ($x + 9) . " 100H" . ($x + 16)) . solid(box($x + 14, 99, 18, 4), '#fefcfd') . l('M' . ($x - 4) . ' 160h8') }
$st[5] = $facade . $glass . d($bars) . $balcony . $ground . $roof . h('M791 66V380') . solid(box(712, 87, 5, 293), 'url(#brick)') . solid($car, '#8d8887') . d('M757 417l3 -4h10l4 4Z') . f('M752 422a4 4 0 1 0 .1 0ZM778 422a4 4 0 1 0 .1 0Z', '#171516') . f(box(722, 387, 64, 2), '#fefcfd', '.6')
  . far(\&lamp, map { -60 - 180 * $_ } 0 .. 6) . lamp(326) . lamp(470)
  . solid("M$L 160H556V170H${L}Z", 'url(#wall)') . d("M$L 164.500H556", map { "M$_ 160v10" } steps($L + 22, 544, 22)) . l("M$L 154H556", map { "M$_ 154v6" } steps($L + 22, 544, 44))
  . l('M200 154V98H212M200 106H212M196 154h8') . solid(box(212, 92, 92, 36), '#e9e6e5') . f('M226 98h5v14h6l-8.500 10 -8.500 -10h6ZM248 101h46v5h-46ZM248 111h34v3h-34ZM248 117h40v3h-40Z', '#262425')
  . far(sub { tree(@{$_[0]}) }, [986, 374, 1], [-32, 380, 1.3], [14, 380, 1], [-478, 380, 1.2], [-512, 380, 1.7], [-548, 380, 1.1], [-676, 380, 1.4], [-714, 380, 1], [-872, 380, 1.6], [-906, 380, 1.1], [-1060, 380, 1.3]) . solid('M646 380l1.500 -7 -.5 -5h4l-.5 5 1.500 7h-2l-1 -5 -1 5ZM649 362a2.200 2.200 0 1 0 .1 0Z', '#e9e6e5');

print <<'D';
<defs>
<pattern id="soil" width="26" height="22" patternUnits="userSpaceOnUse"><path d="M4 5h2.500M17 11h2.500M9 18h1.500M22 3h1" stroke="#656061" stroke-width="1.200"/></pattern>
<pattern id="gravel" width="30" height="24" patternUnits="userSpaceOnUse"><path d="M3 6l3 -2 3 2 -1 2.500h-4ZM18 16l2.500 -2 3 1.500 -.5 2.500h-4ZM20 4h2M8 19h2" fill="none" stroke="#6b6667" stroke-width=".9"/></pattern>
<pattern id="rock" width="46" height="34" patternUnits="userSpaceOnUse"><path d="M0 10l12 -5 10 6 14 -4 10 3M22 11l-3 12 8 11M36 7l4 14 -6 8M19 23l-14 3L0 34M40 21l6 3" fill="none" stroke="#5f5a5b" stroke-width=".9"/></pattern>
<pattern id="fillp" width="8" height="8" patternUnits="userSpaceOnUse"><path d="M-2 10 10-2" stroke="#575253" stroke-width=".8"/></pattern>
<pattern id="conc" width="12" height="11" patternUnits="userSpaceOnUse"><path d="M0 0h12v11H0z" fill="#5a5556"/><path d="M2 2.500h1.300M8 5h1.600M4 8.500h1.200" stroke="#a39e9d" stroke-width="1.100"/></pattern>
<pattern id="gsb" width="11" height="7" patternUnits="userSpaceOnUse"><circle cx="2.800" cy="2.400" r="1.900" fill="#a39e9d"/><circle cx="8" cy="4.600" r="1.700" fill="#7d7879"/></pattern>
<pattern id="wmm" width="6" height="5" patternUnits="userSpaceOnUse"><circle cx="1.500" cy="1.500" r="1" fill="#b9b4b3"/><circle cx="4.500" cy="3.800" r=".9" fill="#8d8887"/></pattern>
<pattern id="dbm" width="5" height="4" patternUnits="userSpaceOnUse"><path d="M0 0h5v4H0z" fill="#4a4647"/><circle cx="1.300" cy="1.200" r=".6" fill="#a39e9d"/><circle cx="3.700" cy="3" r=".5" fill="#8d8887"/></pattern>
<pattern id="brick" width="10" height="7" patternUnits="userSpaceOnUse"><path d="M0 0h10v7H0z" fill="#5a5556"/><path d="M0 .3h10M0 3.800h10M2.500 .3v3.500M7.500 3.800V7" stroke="#474344" stroke-width=".7"/></pattern>
<linearGradient id="round"><stop stop-color="#5a5556"/><stop offset=".3" stop-color="#a39e9d"/><stop offset=".62" stop-color="#6b6667"/><stop offset="1" stop-color="#474344"/></linearGradient>
<linearGradient id="web" x2="0" y2="1"><stop stop-color="#7d7879"/><stop offset="1" stop-color="#4a4647"/></linearGradient>
<linearGradient id="wall" x2="0" y2="1"><stop stop-color="#6b6768"/><stop offset="1" stop-color="#403d3e"/></linearGradient>
<linearGradient id="lit" x2="0" y2="1"><stop stop-color="#fefcfd"/><stop offset="1" stop-color="#c9c5c4"/></linearGradient>
<linearGradient id="glow" x2="0" y2="1"><stop stop-color="#fefcfd" stop-opacity=".3"/><stop offset="1" stop-color="#fefcfd" stop-opacity="0"/></linearGradient>
<linearGradient id="fade-l"><stop stop-color="#262425"/><stop offset="1" stop-color="#262425" stop-opacity="0"/></linearGradient>
<linearGradient id="fade-b" x2="0" y2="1"><stop stop-color="#262425" stop-opacity="0"/><stop offset="1" stop-color="#262425"/></linearGradient>
</defs>
D
print map { "<use class=\"ghost\" href=\"#st$_\"/>" } 1 .. 6;
print map { my $n = $_ + 1; "<g class=\"st\" data-st=\"$n\"><g id=\"st$n\" class=\"dz\">$st[$_]</g></g>" } 0 .. 5;

# Labels: a leader line and a name
sub t { my ($x, $y, $s, $a) = @_; "<text x=\"$x\" y=\"$y\"" . ($a ? " text-anchor=\"$a\"" : '') . ">$s</text>" }
sub lead { my ($x, $y, $x2, $y2) = @_; "<line x1=\"$x\" y1=\"$y\" x2=\"$x2\" y2=\"$y2\"/><circle cx=\"$x\" cy=\"$y\" r=\"2\"/>" }
my @lbl = (
  lead(540, 270, 540, 160) . t(540, 150, 'Compacted embankment', 'middle') . t(825, 420, 'Excavation', 'middle'),
  lead(134, 450, 150, 450) . t(154, 454, 'Bored piles') . lead(142, 395, 150, 395) . t(154, 399, 'Pile cap') . t(825, 420, 'Raft foundation', 'middle'),
  t(200, 146, 'Bridge deck and girders', 'middle') . lead(118, 300, 146, 300) . t(150, 304, 'Pier') . t(825, 34, 'Structural frame', 'middle'),
  lead(613 - 10, 204, 603, 74) . t(598, 82, 'Granular Sub-Base', 'end') . lead(585, 192, 585, 98) . t(580, 106, 'Wet Mix Macadam', 'end') . lead(567, 182, 567, 122) . t(562, 130, 'Dense Bituminous Macadam', 'end') . lead(549, 174, 549, 144) . t(544, 152, 'Bituminous Concrete', 'end'),
  lead(530, 382, 530, 402) . t(530, 416, 'Culvert', 'middle') . t(646, 300, 'RE wall') . t(671, 424, 'Drain', 'middle'),
  t(825, 34, 'Walls and finishes', 'middle') . t(540, 142, 'Crash barriers', 'middle') . '<g class="max-lg:hidden">' . t(190, 116, 'Signs and lighting', 'end') . '</g>',
);
my $labels = join '', map { '<g class="lbl" data-lb="' . ($_ + 1) . "\">$lbl[$_]</g>" } 0 .. 5;

# The tipper truck that crosses once the work is finished. --c is its colour, --h the colour of windows and hubs
my $wheels = join '', map { "<g class=\"wh\"><circle class=\"tk\" cx=\"$_\" cy=\"36.5\" r=\"6.5\"/><circle class=\"tk-h\" cx=\"$_\" cy=\"36.5\" r=\"2.9\"/><path class=\"tk-l\" d=\"M$_ 31.5v10M" . ($_ - 5) . ' 36.5h10"/></g>' } 17, 32, 74;
print '<g id="truck" style="opacity:0;--c:#fefcfd;--h:#262425"><g transform="translate(0 146.4) scale(.55)"><g class="sway"><path class="tk" d="M4 30H86V34H4Z"/><g class="bed"><path class="load" fill="#8d8887" stroke="none" d="M8 12.5C14 5 20 8 27 5.5S44 6 52 12.5Z"/><path class="tk" d="M3 12H56L52 28.5H7Z"/><path class="tk-l" d="M17 15.5 18.5 26M29.5 15.5V26M42 15.5 40.5 26"/></g><path class="tk" d="M59 30V9.5H73L82.5 20 87 21.5V30Z"/><path class="tk-h" d="M63 13H71.5L77.5 20H63Z"/></g>' . $wheels . '</g></g>'
  . '<g stroke="none"><path fill="url(#fade-l)" d="M-1242 140H-1140V660H-1242Z"/><path fill="url(#fade-b)" d="M-1242 506H1302V600H-1242Z"/><path fill="#262425" d="M-1242 599H1302V720H-1242Z"/></g>'
  . $labels;

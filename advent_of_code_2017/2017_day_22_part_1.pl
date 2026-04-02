my %grid;
my($w,$h);
while( <> ){ $h++; $w = 0; $grid{++$w,$h} = $_ for /./g }
my $dir = 'N'; #north=up
my($x,$y) = ( 1 + int($w/2),
              1 + int($h/2) );
sub info {
    return if !$ENV{VERBOSE};
    print grid_str($x, $y);
    print "dir: $dir   x: $x   y: $y   bursts: $bursts   caused_infection: $caused_infection\n";
}
info();
for(1..10000){
    $bursts++;
    my $turn;
    my $inf = $grid{$x,$y} eq '#';
    $caused_infection++ if !$inf;
    $turn = $inf ? 'R' : 'L';
    $dir = {qw( NL W  NR E  WL S   WR N  SL E  SR W  EL N  ER S )}->{$dir.$turn};
    $grid{$x,$y} = $inf ? '.' : '#';
    $x += { S=>0, W=>-1, N=>0,  E=>1 }->{$dir};
    $y += { S=>1, W=>0,  N=>-1, E=>0 }->{$dir};
    $ENV{VERBOSE} >=2 and info();
    $ENV{VERBOSE} and print "bursts: $bursts   caused_infection: $caused_infection\n"
        if $bursts == 70 or $bursts==10000;
}
print "Answer: $caused_infection\n";

sub grid_str {
    my($X, $Y) = @_;
    my($minx,$maxx)=(sort{$a<=>$b}map{(split$;)[0]}keys%grid)[0,-1];
    my($miny,$maxy)=(sort{$a<=>$b}map{(split$;)[1]}keys%grid)[0,-1];
    my $r = '';
    require Term::ANSIColor;
    my $red   = Term::ANSIColor::color('red');
    my $reset = Term::ANSIColor::color('reset');
    for my $y ( $miny .. $maxy){
        for my $x ( $minx .. $maxx){
            my $g = $grid{$x, $y} // ' ';
            $g = $red.$g.$reset if $x==$X and $y==$Y;
            $r .= "$g ";
        }
        $r .= "\n";
    }
    $r
}

# time perl 2017_day_22_part_1.pl 2017_day_22_input.txt     # 0.028 seconds
# Answer: 5411
    

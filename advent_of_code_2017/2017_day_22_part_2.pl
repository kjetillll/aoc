use strict; use warnings;

my $iterations = 10_000_000;
my %grid;
my($w,$h);
while( <> ){ $h++; $w = 0; $grid{++$w,$h} = $_ for /./g }
my $dir = 'N';  # north = up
my($x,$y) = ( 1 + int($w/2),
              1 + int($h/2) );
my($status, $bursts, $caused_infection);

sub info {
    return if !$ENV{VERBOSE};
    print "---- bursts: $bursts   dir: $dir   status: $status   x: $x   y: $y   caused_infection: $caused_infection\n";
    print grid_str($x, $y);
}

my $VERBOSE = $ENV{VERBOSE};
for( 1 .. $iterations ){
    $bursts++;
    $status = $grid{$x,$y} // '.';
    $status =~ y/.#/CI/;
    if   ($status eq 'C'){ $dir =~ y/NESW/WNES/ } # Clean:    turn left
    elsif($status eq 'W'){ $caused_infection++  } # Weakened becomes infected so count
    elsif($status eq 'I'){ $dir =~ y/NESW/ESWN/ } # Infected: turn right
    elsif($status eq 'F'){ $dir =~ y/NESW/SWNE/ } # Flagged:  turn 180
    $grid{$x,$y} = $status =~ y/CWIF/W#F./r;
    ($x, $y) = $dir eq 'W' ? ($x-1, $y)
             : $dir eq 'E' ? ($x+1, $y)
             : $dir eq 'N' ? ($x,   $y-1)
             : $dir eq 'S' ? ($x,   $y+1) : die;

    if($VERBOSE){
        $VERBOSE >= 2 and info();
        print "bursts $bursts\r" if $bursts % 1000 == 0;
    }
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

# time VERBOSE=1 perl 2017_day_22_part_1.pl 2017_day_22_example.txt    # 6.47 seconds
# Answer: 2511944
    
# time VERBOSE=1 perl 2017_day_22_part_2.pl 2017_day_22_input.txt      # 6.35 seconds
# Answer: 2511416
    

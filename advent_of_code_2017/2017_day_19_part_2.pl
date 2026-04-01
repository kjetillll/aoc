my %grid;
my $y = 0;
while( <> ){
    my @l = /./g;
    for my $x ( 0 .. $#l ){
        next if $l[$x] eq ' ';
        $grid{$x,$y} = $l[$x];
        ($X,$Y) = ($x,$y) if $l[$x] eq '|' and !defined$X;
    }
    $y++;
}

my $dir = 'D';
my %dx = ( D=>0, L=>-1, U=>0,  R=>1 );
my %dy = ( D=>1, L=>0,  U=>-1, R=>0 );

my $path = '';
my $steps = 0;
while( 1 ){
    $steps++;
    print grid_str($X,$Y), "\n\n" if $ENV{VERBOSE};
    my $moved = 0;
    for my $try ( $dir, qw(D U L R) ){
        next if  $dx{$try} == -$dx{$dir}  #dont 180 deg
               and  $dy{$try} == -$dy{$dir};

        my( $tX, $tY ) = ( $X + $dx{$try},
                           $Y + $dy{$try} );
        next if not exists $grid{$tX,$tY};
        ($X, $Y, $dir, $moved) = ($tX, $tY, $try, 1);
        my $g = $grid{$X,$Y};
        $path .= $g if $g =~ /[A-Z]/;
        last;
    }
    last if not $moved;
}
print "Answer: $steps\n";

sub grid_str {
    my($X, $Y) = @_;
    my($minx,$maxx)=(sort{$a<=>$b}map{(split$;)[0]}keys%grid)[0,-1];
    my($miny,$maxy)=(sort{$a<=>$b}map{(split$;)[1]}keys%grid)[0,-1];
    my $r = '';
    require Time::HiRes; Time::HiRes::sleep(0.05);
    require Term::ANSIColor;
    my $red   = Term::ANSIColor::color('red');
    my $reset = Term::ANSIColor::color('reset');
    for my $y ( $miny .. $maxy){
        for my $x ( $minx .. $maxx){
            my $g = $grid{$x, $y} // ' ';
            $g = $red.$g.$reset if $x==$X and $y==$Y;
            $r .= $g;
        }
        $r .= "\n";
    }
    $r
}

# VERBOSE=1 perl 2017_day_19_part_1.pl 2017_day_19_example.txt
# Answer: ABCDEF
    
# time perl 2017_day_19_part_1.pl 2017_day_19_input.txt       # 0.034 seconds
# Answer: HATBMQJYZ

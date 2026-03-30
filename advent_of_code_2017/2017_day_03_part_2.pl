my $inp = <>;
my($s, $l) = (0, 0); #steps so far, limit steps before turn
my $il = 0;
my($x, $y) = (-1, 0);
my($dx, $dy) = (1, 0);
my %g;
while( 1 ){
    $x += $dx;
    $y += $dy;
    if( ++$s >= $l ){
        ($dx, $dy) = "$dx$dy" eq "10"  ? ( 0,  1)
                   : "$dx$dy" eq "01"  ? (-1,  0)
                   : "$dx$dy" eq "-10" ? ( 0, -1)
                   : "$dx$dy" eq "0-1" ? ( 1,  0) : die;
        ($l, $s) = ($l + ++$il % 2, 0) #limit inc every second turn
    }
    $g{$x, $y} = $g{$x-1, $y-1} + $g{$x, $y-1} + $g{$x+1, $y-1}
               + $g{$x-1, $y  }                + $g{$x+1, $y  }
               + $g{$x-1, $y+1} + $g{$x, $y+1} + $g{$x+1, $y+1}   ||   1;
    print( "Answer: ", $g{$x, $y}, "\n" ) and last if $g{$x, $y} > $inp;
}

# perl 2017_day_03_part_2.pl 2017_day_03_input.txt     # Answer: 279138

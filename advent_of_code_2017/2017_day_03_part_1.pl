my $inp = <>;
my($s, $l) = (0, 0); #steps so far, limit steps before turn
my $il = 0;
my($x, $y) = (-1, 0);
my($dx, $dy) = (1, 0);
for ( 1 .. $inp ) {
    $x += $dx;
    $y += $dy;
    if( ++$s >= $l ){
	($dx,$dy) = "$dx$dy" eq "10"  ? (0,1)
	          : "$dx$dy" eq "01"  ? (-1,0)
	          : "$dx$dy" eq "-10" ? (0,-1)
	          : "$dx$dy" eq "0-1" ? (1,0) : die;
        ($l, $s) = ($l + ++$il % 2, 0) #limit inc every second turn
    }
}
print "Answer: ", abs($x) + abs($y), "\n";

# perl 2017_day_03_part_1.pl <( echo 1024 )            #Answer: 31
# perl 2017_day_03_part_1.pl 2017_day_03_input.txt     #Answer: 475

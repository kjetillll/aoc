use strict; use warnings;

my $p = 0;
my(@p, @v, @a);
while(<>){
    my @n = /-?\d+/g;
    $p[ $p ] = [ @n[0, 1, 2] ];
    $v[ $p ] = [ @n[3, 4, 5] ];
    $a[ $p ] = [ @n[6, 7, 8] ];
    $p++;
}

my($same, $closest_last) = (0, -1);
while(1){
    my($mindist, $closest);
    for my $p (0..$#p){
        $v[ $p ][ $_ ] += $a[ $p ][ $_ ] for 0, 1, 2;
        $p[ $p ][ $_ ] += $v[ $p ][ $_ ] for 0, 1, 2;
        my $dist = abs( $p[ $p ][ 0 ] )
                 + abs( $p[ $p ][ 1 ] )
                 + abs( $p[ $p ][ 2 ] );
        ($mindist, $closest) = ($dist, $p) if !defined $mindist or $dist < $mindist;
    }
    $same++ if $closest == $closest_last;
    $closest_last = $closest;
    print "$same   mindist: $mindist   closest: $closest\n" if $ENV{VERBOSE};
    last if $same == 1000; #hm
}
print "Answer: $closest_last\n";


# time VERBOSE=0 perl 2017_day_20_part_1.pl 2017_day_20_input.txt        # 0.0638 seconds
# Answer: 344

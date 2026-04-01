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
my %point_left; @point_left{ 0 .. $#p } = ();

my $stretch_wo_delete = 0;

while( $stretch_wo_delete++ < 1000 ){   #hm 1000
    my %occupants;
    for my $p ( keys %point_left ){
        $v[ $p ][ $_ ] += $a[ $p ][ $_ ] for 0, 1, 2;
        $p[ $p ][ $_ ] += $v[ $p ][ $_ ] for 0, 1, 2;
        my($x, $y, $z) = @{ $p[$p] };
        push @{ $occupants{$x, $y, $z} }, $p;
    }
    for( grep @$_ > 1, values %occupants ){  #grep collitions, more than one occupant
        delete @point_left{ @$_ };
        $stretch_wo_delete = 0; #reset
    }
}

printf "Answer: %d\n", 0 + keys %point_left;


# time perl 2017_day_20_part_2.pl 2017_day_20_input.txt        # 0.522 seconds
# Answer: 404

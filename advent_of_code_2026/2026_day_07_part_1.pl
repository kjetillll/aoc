my %memo;

sub reg {
    my $sub = shift;
    print "$sub\n" if $ENV{VERBOSE};
    eval $sub;
}

while(<>){
    my $sub;
    if( /^(\w+) is at (-?\d+),(-?\d+)/ ){
        reg( sprintf( q( sub %s { (%s,%s) } ), $1, $2, $3)  );
    }
    elsif( /^(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/ ){
        reg( sprintf( q( sub %s { @{ $memo{%s} //= do{ my($x,$y) = %s(); [$x%s, $y%s] } } } ), $1, $1, $4, $2, $3 ) );
    }
    elsif( /^(\w+) is between (\w+) and (\w+)/ ){
        reg( sprintf( q( sub %s { @{ $memo{%s} //= do{ my($x1,$y1) = %s(); my($x2,$y2) = %s(); [($x1+$x2)/2,($y1+$y2)/2] } } } ), $1, $1, $2, $3 ) );
    }
}

printf "Answer: %s,%s\n", SHOVEL();

# time perl 2026_day_07_part_1.pl 2026_day_07_example.txt    # 0.006 seconds
# Answer: 10185,13797

# time perl 2026_day_07_part_1.pl 2026_day_07_input.txt    # 0.024 seconds
# Answer: 17803,19883

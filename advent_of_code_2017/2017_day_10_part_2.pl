while( <> ){
    my @lst = 0 .. 255;
    my @len = map ord($_), /./g;
    push @len, 17, 31, 73, 47, 23;
    my $skip = 0;
    my $pos = 0;
    for( 1 .. 64 ){
        for my $len ( @len ) {
            push @lst, shift @lst for 1 .. $pos;
            unshift @lst, reverse splice @lst, 0, $len;
            unshift @lst, pop @lst for 1 .. $pos;
            $pos = ( $pos + $len + $skip++ ) % @lst;
        }
    }
    my $hash = sprintf "%02x" x 16, map eval( join'^', @lst[ 16 * $_ .. 16 * $_ + 15 ] ), 0 .. 15;
    print "Answer: $hash\n";
}

# time perl 2017_day_10_part_2.pl 2017_day_10_input.txt       # 0.057 seconds
# Answer: 541dc3180fd4b72881e39cf925a50253

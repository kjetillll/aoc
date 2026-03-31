
sub knot_hash {
    my @len = map ord($_), shift() =~ /./gs;
    push @len, 17, 31, 73, 47, 23;
    my @lst = 0 .. 255;
    my $skip = 0;
    my $pos = 0;
    for( 1 .. 64 ){
        for my $len ( @len ) {
	    push @lst, splice @lst, 0, $pos;
            unshift @lst, reverse splice @lst, 0, $len;
            unshift @lst, splice @lst, -$pos;
            $pos = ( $pos + $len + $skip++ ) % @lst;
        }
    }
    sprintf "%02x" x 16, map eval( join'^', @lst[ 16 * $_ .. 16 * $_ + 15 ] ), 0 .. 15;
}

while( <> ){
    chomp;
    printf "Answer: %s\n", knot_hash($_);
}

# time perl 2017_day_10_part_2.pl 2017_day_10_input.txt       # 0.030 seconds
# Answer: 541dc3180fd4b72881e39cf925a50253

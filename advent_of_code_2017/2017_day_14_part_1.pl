sub knot_hash {   # copy from 2017_day_10_part_2.pl
    my @len = map ord($_), shift() =~ /./gs;
    push @len, 17, 31, 73, 47, 23;
    my @lst = 0 .. 255;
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
    sprintf "%02x" x 16, map eval( join'^', @lst[ 16 * $_ .. 16 * $_ + 15 ] ), 0 .. 15;
}

my $inp = <> =~ s/\n//gr;
my $count = 0;
for( 0 .. 127 ){
    my $kh = knot_hash("$inp-$_");
    my $bits = $kh =~ s/./ sprintf "%04b", hex $& /ger;
    print "$inp-$_   kh: $kh   bits: $bits\n" if $ENV{VERBOSE};
    $count += $bits =~ y/1/1/;
}
print "Answer: $count\n";


# time VERBOSE=1 perl 2017_day_14_part_1.pl 2017_day_14_example.txt   # 1.95 seconds
# Answer: 8108

# time VERBOSE=0 perl 2017_day_14_part_1.pl 2017_day_14_input.txt   # 1.94 seconds
# Answer: 8216

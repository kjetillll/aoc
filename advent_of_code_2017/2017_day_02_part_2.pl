print "Answer: ", eval join '+', map {
    my @num = sort { $a <=> $b } /\d+/g;
    my $div;
    I:
    for my $i ( 0 .. $#num-1 ){
    for my $j ( $i+1 .. $#num ){
        if( $num[$j] % $num[$i] == 0 ){
            $div = $num[$j] / $num[$i];
            last I
        }
    }}
    $div
}
<>

# perl 2017_day_02_part_2.pl 2017_day_02_example_part2.txt     # Answer: 9
# perl 2017_day_02_part_2.pl 2017_day_02_input.txt             # Answer: 314

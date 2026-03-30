print "Answer: ", eval join '+', map {
    my($min, $max) = (sort { $a <=> $b } /\d+/g )[0, -1];
    $max - $min
}
<>


# perl 2017_day_02_part_1.pl 2017_day_02_example.txt     # Answer: 18
# perl 2017_day_02_part_1.pl 2017_day_02_input.txt       # Answer: 53978

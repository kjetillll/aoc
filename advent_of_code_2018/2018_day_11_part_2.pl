my($sn, @pa); #serial number (salt kind of) and memoize for pa()
sub pa {      #power for area
    my($x1, $y1, $x2, $y2) = @_;
    $pa[$x1][$y1][$x2]{$y2} //=    #somehow {} on last if faster
        int( ( ( ( ($x2+10) * $y2 + $sn ) * ($x2+10) ) % 1000 ) / 100 ) - 5 + (
        $x1==$x2 && $y1==$y2 ? 0
      : $x1==$x2             ? pa( $x2, $y1, $x2,   $y2-1 )
      : $y1==$y2             ? pa( $x1, $y1, $x2-1, $y2   )
                             : pa( $x1, $y1, $x2-1, $y2-1 ) +
                               pa( $x2, $y1, $x2,   $y2-1 ) +
                               pa( $x1, $y2, $x2-1, $y2   )
        )
}
while(<>){
    ($sn) = /\d+/g;
    @pa = ();
    my($x_max, $y_max, $sz_max, $max);
    my $a = sub{ sprintf"%d,%d,%d  (total power %d)\n", $x_max, $y_max, $sz_max, $max };
    for my $size ( 1 .. 300 ){
        for my $x ( 1 .. 300 - $size + 1 ){
        for my $y ( 1 .. 300 - $size + 1 ){
            my $pa = pa($x, $y, $x + $size - 1, $y + $size - 1);
            ($x_max, $y_max, $sz_max, $max) = ($x, $y, $size, $pa) if $pa > ($max//0)
        }}
        $ENV{VERBOSE} and print "sn: $sn   size: $size   answer_so_far: ", &$a();
    }
    print "Answer: ", &$a();
}

# time VERBOSE=0 perl 2018_day_11_part_2.pl 2018_day_11_example.txt  # 1m 37s
# Answer: 90,269,16  (total power 113) pa_size: 26776348
# Answer: 232,251,12  (total power 119) pa_size: 26776348

# time VERBOSE=0 perl 2018_day_11_part_2.pl 2018_day_11_input.txt    # 28.6 seconds
# Answer: 231,107,14  (total power 156) pa_size: 26776348

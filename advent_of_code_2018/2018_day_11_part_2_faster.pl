# https://en.wikipedia.org/wiki/Summed-area_table
while(<>){
    my($sn) = /\d+/g; #serial number
    my @sa;           #sum power area 0,0 -> x,y
    for my $y ( 1 .. 300 ){
    for my $x ( 1 .. 300 ){
        my $power = int( ( ( ( ($x+10) * $y + $sn ) * ($x+10) ) % 1000 ) / 100 ) - 5;
        $sa[$y][$x] = $power + $sa[$y-1][$x] + $sa[$y][$x-1] - $sa[$y-1][$x-1];
    }}
    my($max, $x_max, $y_max, $s_max) = (-9e9);
    my $a = sub{ sprintf"%d,%d,%d  (total power %d)\n", $x_max, $y_max, $s_max, $max };
    for my $s (  1 .. 300 ){ $ENV{VERBOSE} and print "sn: $sn   size: $s   answer_so_far: ", &$a();
    for my $y ( $s .. 300 ){ my($sa_y, $sa_ys) = @sa[$y, $y-$s];
    for my $x ( $s .. 300 ){
	#my $sa = $sa[$y][$x] - $sa[$y-$s][$x] - $sa[$y][$x-$s] + $sa[$y-$s][$x-$s];  #readable
	my $sa = $$sa_y[$x] - $$sa_ys[$x] - $$sa_y[$x-$s] + $$sa_ys[$x-$s];          #faster
	($max, $x_max, $y_max, $s_max) = ($sa, $x-$s+1, $y-$s+1, $s) if $sa > $max;
    }}}
    print "Answer: ", &$a();
}

# time VERBOSE=0 perl 2018_day_11_part_2_faster.pl 2018_day_11_example.txt  # 3.17 seconds
# Answer: 90,269,16  (total power 113)
# Answer: 232,251,12  (total power 119)
    

# time VERBOSE=0 perl 2018_day_11_part_2_faster.pl 2018_day_11_input.txt    # 1.54 seconds
# Answer: 231,107,14  (total power 156)

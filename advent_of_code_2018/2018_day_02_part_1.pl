while( <> ){
    my %freq;
    $freq{ $_ }++ for split//;
    my %has = reverse %freq;
    $count_2++ if $has{2};
    $count_3++ if $has{3};
}
printf "Answer: %d\n", $count_2 * $count_3;

# time perl 2018_day_02_part_1.pl  2018_day_02_input.txt   # 0.004 seconds
# Answer: 5000

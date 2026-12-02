printf "Answer: %d\n", eval join '+', map int( $_ / 3 ) - 2, <>;

# time perl 2019_day_01_part_1.pl 2019_day_01_input.txt      # 0.006 seconds
# Answer: 3391707
    

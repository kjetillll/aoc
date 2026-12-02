sub fuel {
    my $mass = shift;
    my $fuel = int( $mass / 3 ) - 2;
    $fuel <= 0 ? 0 : $fuel + fuel($fuel)
}

printf "Answer: %d\n", eval join '+', map fuel($_), <>;

# time perl 2019_day_01_part_2.pl 2019_day_01_input.txt      # 0.006 seconds
# Answer: 5084676    

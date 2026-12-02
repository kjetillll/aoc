my %claim;
my @claim = map s/\n//r, <>;
for( @claim ){
    my( $l, $t, $w, $h ) = /^\#\d+ \@ (\d+),(\d+): (\d+)x(\d+)$/ or die;
    for my $x ( 0 .. $w-1 ){
    for my $y ( 0 .. $h-1 ){
        $claim{ $l + $x, $t + $y }++;
    }}
}

printf "Answer: %d\n", 0 + grep $_>1, values %claim;


# time perl 2018_day_03_part_1.pl  2018_day_03_input.txt    # 0.314 seconds
# Answer: 105047

sub max { my $max; !defined($max) || $_ > $max and $max = $_ for @_; $max}

while(<>){
    my( $players, $last, $expected_high_score) = /\d+/g;
    my %score;
    my @c = (0);
    my $p = 1;
    my $i = 0; #current marble index
    for my $marble ( 1 .. $last ){
        if( $marble % 23 ){
            splice @c, $i + 1, 0, $marble;
        }
        else {
            $i = ( $i - 8 ) % @c;
            $score{$p} += $marble + splice @c, $i--, 1;
        }
        $ENV{VERBOSE} and printf"[%2d] @c\n", $p;
        $p++;
        $p = 1 if $p > $players;
        $i += 2;
        $i %= @c;
    }
    my $a = max( values %score );
    printf "Answer: %-6s  %s\n",
        $a,
        $expected_high_score ? $expected_high_score == $a ? "ok" : "NOT OK" : "";
}

# time perl 2018_day_09_part_1.pl 2018_day_09_example.txt   # 0.018 seconds
# Answer: 32      ok
# Answer: 8317    ok
# Answer: 146373  ok
# Answer: 2764    ok
# Answer: 54718   ok
# Answer: 37305   ok
    
# time perl 2018_day_09_part_1.pl 2018_day_09_input.txt   # 0.28 seconds
# Answer: 412117

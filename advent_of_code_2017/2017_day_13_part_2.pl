
my @s;
while(<>){
    my($depth, $range) = /\d+/g;
    push @s, [$depth, $range * 2 - 2];
}

my $delay = -1;
DELAY:
while( 1 ){
    my $last = 0;
    my $ps = ++$delay;
    for ( @s ){
        ( $ps += $$_[0] - $last ) % $$_[1] or next DELAY;
        $last = $$_[0];
    }
    print "Answer: $delay\n";
    exit;
}

# time perl 2017_day_13_part_2.pl 2017_day_13_example.txt
# Answer: 10

# time perl 2017_day_13_part_2.pl 2017_day_13_input.txt      # 1.25 seconds
# Answer: 3913186

# todo speedup: triks med lcm, gcd
# todo speedup: fusjoner to scanners til en, inntil det kun gjenstår bare en fiktiv superscanner

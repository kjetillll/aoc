my($x, $y) = (join('',<>) =~ /(-?\d{4,})/g);

print "x: $x   y: $y\n";

printf "Answer: %d\n", 0 +
    grep ! is_prime( -$x + $y + 17 * $_ ), #hm
    0 .. 1000;                             #hm

sub is_prime {
    my $n = shift;
    return $n > 1 if $n <= 3;
    return 0      if $n % 2 == 0;
    return 0      if $n % 3 == 0;
    my($i, $stop) = (-1, int sqrt $n);
    !( ( $n % $i ) * ( $n % ($i + 2) ) ) and return 0 while ($i += 6) <= $stop;
    return 1
}

# time perl 2017_day_23_part_2.pl 2017_day_23_input.txt      # 0.007 seconds
# Answer: 909

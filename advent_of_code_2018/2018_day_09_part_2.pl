sub max { my $max; !defined($max) || $_ > $max and $max = $_ for @_; $max}
my $mtb = 6; #move to back
while(<>){
    my( $players, $last, $expected_high_score) = /\d+/g;
    $last *= 100;
    my %score;
    my @c = (0);
    my $i = 0; #current marble index
    for my $marble ( 1 .. $last ){
        if( $marble % 23 ){
            splice @c, $i + 1, 0, $marble;
        }
        else {
            $i -= 8;
            $score{  $marble % $players } += $marble + splice @c, $i--, 1;
        }
        $i += 2;
       #push(@c, shift @c) and $i-- while $i > $#c;                             # simple readable (speedup from 2h)
        push(@c, splice @c, 0, $mtb) and $i -= $mtb if $i > $#c and @c > $mtb;  # even faster speedup
    }
    my $a = max( values %score );
    printf "Answer: %-6s  %s\n",
        $a,
        $expected_high_score ? $expected_high_score == $a ? "ok" : "NOT OK" : ""
}

# todo?: https://metacpan.org/pod/Doubly to use doubly linked list
# ...but the speedup trick at line 19 that move to the back of @c the $mtb first elems makes the
# program operate at or near the end of the list all the time, which renders doubly linked list unnecessary

# time perl 2018_day_09_part_2.pl 2018_day_09_input.txt     # 1.31 seconds
# Answer: 3444129546

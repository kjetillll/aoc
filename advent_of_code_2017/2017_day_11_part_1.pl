my %dir = (
    n  => { dx =>  0, dy => -1 },
    ne => { dx =>  1, dy => -1 },
    se => { dx =>  1, dy =>  0 },
    s  => { dx =>  0, dy =>  1 },
    sw => { dx => -1, dy =>  1 },
    nw => { dx => -1, dy =>  0 },
);

while( <> ){
    my($x, $y) = (0, 0);
    for( / \b ( n | ne | se | s | sw | nw ) \b /gx ){
        $x += $dir{ $_ }{ dx };
        $y += $dir{ $_ }{ dy };
    }
    print "x: $x   y: $y\n" if $ENV{VERBOSE};
    printf "Answer: %d\n",
        abs(                            # manhattan distance of a hex grided manhattan...
            $x * $y >= 0                # both positive or both negative?
            ? $x + $y                   # if yes
            : $x**2 > $y**2 ? $x : $y   # if no, largest of x or y
        )
}

# time perl 2017_day_11_part_1.pl 2017_day_11_example.txt      # 0.009 seconds
# Answer: 3
# Answer: 0
# Answer: 2
# Answer: 3

# time perl 2017_day_11_part_1.pl 2017_day_11_input.txt        # 0.011 seconds
# Answer: 818

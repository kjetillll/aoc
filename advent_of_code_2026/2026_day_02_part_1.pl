my $s = 'roygbv';
while(<>){
    chomp;
    my @program = split //;
    my $sum = 0;
    my $color = substr $colors, 0, 1;
    for my $next_color (@program){
        "$s$s" =~ / $color .*? $next_color /x;
        my $jump = length($&) - 1;
        $sum += $jump;
        print "color: $color   next_color: $next_color   jump: $jump   sum: $sum\n" if $ENV{VERBOSE};
        $color = $next_color;
    }
    print "Answer: $sum\n";
}

# perl 2026_day_02_part_1.pl 2026_day_02_example.txt
# Answer: 5
# Answer: 30
# Answer: 35

# perl 2026_day_02_part_1.pl 2026_day_02_input.txt
# Answer: 3701

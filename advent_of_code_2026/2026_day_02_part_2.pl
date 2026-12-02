while(<>){
    chomp;
    my $c = 'r';
    printf "Answer: %d\n",
        eval
        join '+',
        map { "roygbvroygbv" =~ / ($c.*?)$_ /x; $c = $_; length $1 }
        map $$_[1],
        sort { $$b[0] <=> $$a[0] }
        map [ {qw(r 999  o 1  y 2  g 3  b 4  v 5)}->{$_}, $_ ],
        split //
}

# https://adventofcode.com/2026/day/2#part2

# perl 2026_day_02_part_2.pl 2026_day_02_example2.txt
# Answer: 33
# Answer: 55
# Answer: 103

# perl 2026_day_02_part_2.pl 2026_day_02_input.txt
# Answer: 6091

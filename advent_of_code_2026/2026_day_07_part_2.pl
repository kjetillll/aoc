open my $fh, '>', my $fn = '/tmp/aoc_2026_day_07_part_2.z3' or die;
my @con = map {
    /^(\w+) is at (-?\d+),(-?\d+)/ ? do {
        "(assert (= $1x $2))",
        "(assert (= $1y $3))"
    }
    :/^(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/ ? do{
        map s/\+(\d+)/$1/gr,
        map s/\-(\d+)/(- $1)/gr,
        "(assert (= $1x (+ $4x $2)))",
        "(assert (= $1y (+ $4y $3)))"
    }
    :/^(\w+) is between (\w+) and (\w+)/ ? do{
        "(assert (= (* 2 $1x) (+ $2x $3x)))",
        "(assert (= (* 2 $1y) (+ $2y $3y)))"
    }
    :die
} <>;
print $fh "$_\n" for
    (map "(declare-const $_ Real)", sort grep !$seen{$_}++, "@con" =~ /[A-Z]+[xy]/g),
    "(set-logic QF_LRA)",
    @con,
    "(check-sat)",
    "(get-value (Xx Xy))";
close($fh);
printf "Answer: %s\n", join ",", qx( z3 "$fn" ) =~ / \b(?:Xx|Xy)\b \s+ (\d+) /xg;

# sudo apt install z3                                         # ubuntu 22.04, 24.04 and more
# time perl 2026_day_07_part_2_z3.pl 2026_day_07_input.txt    # 0.093 seconds
# Answer: 15163,11709

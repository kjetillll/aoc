my $padding = 1000; #enough?
my $pots = <> =~ /init.*? ([.#]+)/ ? '.' x $padding . $1 . '.' x $padding : die;
my %rule = map /[.#]+/g, grep /=>/, <>;
my($gen, @lst) = (1);

while(  @lst < 10  or  grep $lst[-$_][1] != $lst[-1][1], 2 .. 10  ){
    my $new = $pots;
    for my $i ( 2 .. length($pots) - 3 ){
        my $five = substr($pots, $i - 2, 5);
        substr($new, $i, 1) = $rule{ $five } // '.'
    }
    $pots = $new;

    my $sum = 0; $sum += $_ - $padding for grep substr($pots, $_, 1) eq '#', 0 .. length($pots) - 1;
    my $diff = $sum - ( @lst ? $lst[-1][2] : 0 );
    push @lst, [$gen, $diff, $sum];
    $ENV{VERBOSE} and printf "gen: %d   diff: %d   sum: %d\n", @{ $lst[-1] };
    $gen++
}

my($gen, $diff, $last_sum) = @{ $lst[-1] };
my $steps = 50000000000 - $gen;
printf "Answer: %d\n", $last_sum + $steps * $diff;

# time perl 2018_day_12_part_2.pl 2018_day_12_input.txt    # 0.065 seconds
# Answer: 5450000001166

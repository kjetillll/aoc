my $padding = 2 * 20;
my $pots = <> =~ /init.*? ([.#]+)/ ? '.' x $padding . $1 . '.' x $padding : die;
my %rule = map /[.#]+/g, grep /=>/, <>;
my $sum;
sub info { $ENV{VERBOSE} and printf "%2d: $pots   sum: $sum\n", shift() }
info(0);
for my $gen ( 1 .. 20 ){
    my $new = $pots;
    for my $i ( 2 .. length($pots) - 3 ){
        my $five = substr($pots, $i - 2, 5);
        substr($new, $i, 1) = $rule{ $five } // '.' # if exists$rule{$five}; #die"pos: $pos   substr: ".substr($pots,$i-2,5);
    }
    $pots = $new;
    $sum = 0; $sum += $_ - $padding for grep substr($pots, $_, 1) eq '#', 0 .. length($pots) - 1;
    info($gen);
}
print "Answer: $sum\n";

# time VERBOSE=0 perl 2018_day_12_part_1.pl 2018_day_12_example.txt   # 0.007 seconds
# Answer: 325

# time VERBOSE=0 perl 2018_day_12_part_1.pl 2018_day_12_input.txt     # 0.008 seconds
# Answer: 4386

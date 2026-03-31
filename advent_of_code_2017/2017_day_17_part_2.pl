my $step = <> =~ /\d+/ ? 1 + $& : die;
my $pos_0 = 0;
my $after_0;
my $pos = 1;
my $n = 1;
while( $n <= 50_000_000 ){
    if(    $pos <= $pos_0    ){ $pos_0++ }
    elsif( $pos == $pos_0 + 1){ $after_0 = $n }
    $pos += $step;
    $pos %= ++$n;

    print "$n\r" if $n % 10000 == 0 and $ENV{VERBOSE};
}

printf "Answer: %d\n", $after_0;

# time perl 2017_day_17_part_1.pl 2017_day_17_example.txt
# Answer: 1222153

# time perl 2017_day_17_part_1.pl 2017_day_17_input.txt      # 4.86 seconds
# Answer: 21066990



# todo speedup: multiple steps at a time

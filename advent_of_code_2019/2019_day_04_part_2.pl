my($from, $to) = <> =~ /\d+/g;
my $re_same_two = join '|', map "([^$_]|^)$_$_([^$_]|\$)", 0 .. 9;
my $re_decrease = join '|', grep /(.)(.)/ && $1 > $2, 10 .. 98;
printf "Answer: %d\n", 0 + grep !/$re_decrease/ && /$re_same_two/, $from .. $to;

# time perl 2019_day_04_part_1.pl 2019_day_04_input.txt      # 0.243 seconds
# Answer: 1515

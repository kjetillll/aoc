use v5.10;
my @inp = <>;
my @pat = shift(@inp)=~/\w+/g;
my $re = join'|',@pat;
say "regex: /$re/";
say "Answer: " . grep /^($re)+$/, @inp;

# time perl 2024_day_19_part_1.pl 2024_day_19_example.txt
# time perl 2024_day_19_part_1.pl 2024_day_19_input.txt       # 0.01 sec
# Answer: 369

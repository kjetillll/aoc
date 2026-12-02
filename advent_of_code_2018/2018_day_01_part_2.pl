my @list = <>;
my $sum = 0;
my $i = 0;
my %seen;
1 while not $seen{ $sum += $list[ $i++ % @list ] }++;
print "Answer: $sum\n";

# time perl 2018_day_01_part_2.pl  2018_day_01_input.txt     # 0.094 seconds
# Answer: 413

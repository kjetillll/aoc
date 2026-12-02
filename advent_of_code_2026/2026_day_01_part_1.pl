$count{$_}++ for <>;
printf "Answer: %d\n", eval join '*', ( sort { $count{$b} <=> $count{$a} } keys %count )[0,1,2];

# perl 2026_day_01_part_1.pl 2026_day_01_input.txt
# Answer: 11420235

$count{$_}++ for <>;
printf "Answer: %d\n", eval join '*', ( sort { $count{$a} <=> $count{$b} } keys %count )[0,1,2];

# perl 2026_day_01_part_2.pl 2026_day_01_input.txt
# Answer: 54025476

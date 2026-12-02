my @id = map s/\n//r, <>;
// and " @{[map substr($_,0,$').substr($_,$'+1),@id]}"=~/ (\w+) .*\1/ and print "Answer: $1\n" and exit for 0 .. length($id[0])-1;

# time perl 2018_day_02_part_2_alternative.pl  2018_day_02_input.txt     # 0.26 seconds, more than 10 times slower
# Answer: ymdrchgpvwfloluktajxijsqb

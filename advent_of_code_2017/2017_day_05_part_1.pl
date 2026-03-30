my @jump = <>;
my $pos = 0;
my $steps = 0;
while( 0 <= $pos <= $#jump ){
    $pos += $jump[$pos]++;
    $steps++;
}
print "Answer: $steps\n";

# time perl 2017_day_05_part_1.pl 2017_day_05_input.txt     # 0.031 seconds
# Answer: 372139

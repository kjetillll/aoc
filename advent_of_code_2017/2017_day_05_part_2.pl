my @jump = <>;
my $pos = 0;
my $steps = 0;
while( 0 <= $pos <= $#jump ){
    my $jumpr = \$jump[$pos];
    $pos += $$jumpr;
    $$jumpr += $$jumpr >= 3 ? -1 : 1;
    $steps++;
}
print "Answer: $steps\n";


# perl 2017_day_05_part_2.pl 2017_day_05_example.txt
# Answer: 10

# time perl 2017_day_05_part_2.pl 2017_day_05_input.txt     # 4.52 seconds
# Answer: 29629538

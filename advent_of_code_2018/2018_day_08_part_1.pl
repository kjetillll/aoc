use List::Util 'sum';
my @i = <> =~ /\d+/g;
sub metasum {
    my($children, $metas) = splice @i, 0, 2;
    sum( (map metasum(), 1 .. $children), splice @i, 0, $metas );
}
printf "Answer: %d\n", metasum();



# time perl 2018_day_08_part_1.pl  2018_day_08_example.txt     # 0.008 seconds
# Answer: 138

# time perl 2018_day_08_part_1.pl  2018_day_08_input.txt       # 0.014 seconds
# Answer: 42196

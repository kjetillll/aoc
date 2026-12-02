my $input = <> =~ s/\n//r;
my $regex_pairs = join '|', map { ( "$_\u$_", "\u$_$_" ) } 'a' .. 'z';
my $min;

1 while $input =~ s/$regex_pairs//g; #unnecessary, but 3 x speedup

for my $remove ( 'a' .. 'z' ){
    my $str = $input =~ s/$remove//gir;
    1 while $str =~ s/$regex_pairs//g;
    printf "remove: $remove   len: %d\n", length $str;
    $min = length($str) if !defined($min) or length($str) < $min;
}
printf "Answer: %d\n", $min;


# time perl 2018_day_05_part_2.pl  2018_day_05_example.txt  # 0.002 seconds
# Answer: 4

# time perl 2018_day_05_part_2.pl  2018_day_05_input.txt    # 0.397 seconds
# Answer: 4098

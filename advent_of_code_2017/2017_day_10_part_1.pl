my @lst = $ARGV[0] =~ /example/ ? (0..4) : (0..255);
my @len = <> =~ /\d+/g;
my $skip = 0;
my $pos = 0;
for my $len ( @len ) {
    push @lst, shift @lst for 1..$pos;
    my @sublst = splice @lst, 0, $len;
    unshift @lst, reverse(@sublst);
    unshift @lst, pop @lst for 1..$pos;
    $pos += $len + $skip++;
    $pos %= @lst;
}
printf "Answer: %d\n", $lst[0] * $lst[1];

# time perl 2017_day_10_part_1.pl 2017_day_10_input.txt        # 0.006 seconds
# Answer: 23715

use List::Util qw(sum);
my @input = <> =~ /\d+/g;
my %children;
my %val_node;
my $id = 'A';
sub walk {
    my $parent = shift;
    my $node = $id++;
    push @{ $children{$parent} }, $node if $parent;
    my($children, $metas) = splice @input, 0, 2;
    walk($node) for 1 .. $children;
    $val_node{$node}
      = sum map $children{$node} ? $val_node{ $children{$node}[$_-1] } : $_,
            splice @input, 0, $metas
}
printf "Answer: %d\n", walk();

# time perl 2018_day_08_part_1.pl  2018_day_08_example.txt     # 0.008 seconds
# Answer: 66

# time perl 2018_day_08_part_1.pl  2018_day_08_input.txt       # 0.017 seconds
# Answer: 33649

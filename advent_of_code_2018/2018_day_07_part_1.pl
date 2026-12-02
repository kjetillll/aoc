sub graph_toposort { #Khan's topological sort algorithm
    my %seen;
    my @n = sort grep !$seen{$_}++, map @$_, @_; #all uniques nodes sorted
    my %incoming; $incoming{ $$_[1] }{ $$_[0] }++ for @_;
    my %outgoing; push @{ $outgoing{ $$_[0] } }, $$_[1] for @_;
    my @s = grep ! exists $incoming{$_}, @n;
    my(@l, %l_seen);
    while( @s ){
        @s = sort @s;
        my $n = shift @s;
        push @l, $n if !$l_seen{$n}++;
        push @s, grep { delete $incoming{$_}{$n}; !keys %{ $incoming{$_} } } @{ $outgoing{$n} };
    }
    die "ERROR: circular graph! so no toposort exists" if grep { keys %$_ } values %incoming;
    @l
}

my @edge = map [ /\b[A-Z]\b/g ], <>;
printf "Answer: %s\n", join '', graph_toposort(@edge);

# time perl 2018_day_07_part_1.pl 2018_day_07_example.txt   # 0.002 seconds
# Answer: CABDFE

# time perl 2018_day_07_part_1.pl 2018_day_07_input.txt     # 0.002 seconds
# Answer: CFMNLOAHRKPTWBJSYZVGUQXIDE

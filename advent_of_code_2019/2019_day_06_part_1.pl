while(<>){
    my($parent, $child) = /\w+/g;
    $parent{$child} = $parent;
}

sub orbit_count {
    my $child = shift;
    $memoize{$child} //= exists $parent{$child} ? 1 + orbit_count( $parent{$child} ) : 0
}

printf "Answer: %d\n", eval join '+', map orbit_count($_), keys %parent;

# time perl 2019_day_06_part_1.pl 2019_day_06_input.txt     # 0.009 seconds
# Answer: 234446
    

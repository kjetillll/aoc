my %parent = reverse map /\w+/g, <>;

sub orbit_count {
    my $child = shift;
    $memoize{$child} //= exists $parent{$child} ? 1 + orbit_count( $parent{$child} ) : 0
}

sub transfers {
    my($from, $to) = @_;
    $from eq $to                          ? 0
  : orbit_count($from) > orbit_count($to) ? 1 + transfers( $parent{$from}, $to          )
  : orbit_count($from) < orbit_count($to) ? 1 + transfers( $from,          $parent{$to} )
  :                                         2 + transfers( $parent{$from}, $parent{$to} )
}

printf "Answer: %d\n", transfers( 'YOU', 'SAN' ) - 2;

# time perl 2019_day_06_part_2.pl 2019_day_06_input.txt     # 0.005 seconds
# Answer: 385
    

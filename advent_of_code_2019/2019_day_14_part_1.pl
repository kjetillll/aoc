use strict; use warnings; use v5.10; use POSIX 'ceil'; my $V=$ENV{VERBOSE}//0;

my(%qt, %parts) = (ORE => 1);
while(<>){
    my($parts_str, $get) = split/ => /;
    $get =~ /(\d+) (\w+)/;
    $qt{$2} = $1;
    $parts{$2} = [ map [/(\d+) (\w+)/], split/, /, $parts_str ];
}

sub ore {
    my $rest = ref $_[0] ? shift : {};
    my %gimme; $gimme{ shift() } += shift() while @_;
    join(',', keys %gimme) eq 'ORE'
    ? $gimme{ORE}
    : ore( $rest,
         map{
           my($chemical, $quantity) = ($_, $gimme{$_});
           say "chemical: $chemical   q: $quantity" if $V>1;
           my $batches = ceil( ( $quantity - ($$rest{$chemical} // 0) ) / $qt{$chemical} );
           $$rest{$chemical} += $batches * $qt{$chemical} - $quantity;
           $chemical eq 'ORE' ? ( ORE => $quantity )
                              : map { $$_[1] => $batches * $$_[0] } @{ $parts{$chemical} }
         }
         keys %gimme )
}

say "Answer: ", ore(FUEL => 1);

# for E in 2019_day_14_example_{1..5}.txt; do perl 2019_day_14_part_1.pl $E; done
# Answer: 31
# Answer: 165
# Answer: 13312
# Answer: 180697
# Answer: 2210736

# time VERBOSE=2 perl 2019_day_14_part_1.pl 2019_day_14_input.txt
# time perl 2019_day_14_part_1.pl 2019_day_14_input.txt           # 0.011 seconds
# Answer: 198984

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

say "Answer part 1: ", ore(FUEL => 1);
my $goal = 1e12;
my $mid = int $goal / ore(FUEL => 1);
my($from, $to)= ( $mid>>1, $mid<<1 );
while( $mid != $from and $mid != $to ){
    my $ore = ore(FUEL=>$mid);
    printf "from: $from   mid: $mid   to: $to   ore: %15d (%.9g)   %.9f%%\n", $ore, $ore, 100*($ore/$goal) if $V;
    ($from, $to) = $ore > $goal ? ($from, $mid) : ($mid, $to);
    $mid = ( $from + $to ) >> 1;
}
say "Answer part 2: $mid";

# time VERBOSE=0 perl 2019_day_14_part_2.pl 2019_day_14_input.txt          # 0.017 seconds
# Answer part 1: 198984
# Answer part 2: 7659732

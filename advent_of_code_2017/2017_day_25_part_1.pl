use strict; use warnings; use v5.10;

my( $begin_state, $steps, $state, $currval );
my( %write, %move, %next );

#----read blueprint
 /Begin in state ([A-Z])/            ? ( $begin_state = $1 )
:/Perform .* (\d+) steps/            ? ( $steps = $1    )
:/In state ([A-Z])/                  ? ( $state = $1    )
:/If the current value is ([01])/    ? ( $currval = $1  )
:/Write the value ([01])/            ? ( $write{ $state, $currval } = $1 )
:/Move one slot to the (left|right)/ ? ( $move{ $state, $currval } = $1 eq 'left' ? -1 : 1 )
:/Continue with state ([A-Z])/       ? ( $next{ $state, $currval } = $1)
:die "ERROR: cannot parse line $."
for grep /\S/, <>;

#----run the thing
$state = $begin_state;
my $cursor = 0;
my %tape;

for( 1 .. $steps ){
    print "step $_ of $steps\r" if $_ % 2000 == 0;
    $currval = $tape{ $cursor } // 0;
    $tape{ $cursor }  = $write{ $state, $currval };
    $cursor          += $move{ $state, $currval };
    $state            = $next{ $state, $currval };
}
my $checksum = 0 + grep $_ == 1, values %tape;
my @k = sort { $a <=> $b } keys %tape;
say "tape length: ".@k."   from: $k[0]   to: $k[-1]";
say "Answer: $checksum";


# time perl 2017_day_25_part_1.pl 2017_day_25_input.txt         # 5.61 seconds
# tape length: 4095   from: -3993   to: 101
# Answer: 2794

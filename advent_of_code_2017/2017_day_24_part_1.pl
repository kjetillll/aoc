use strict; use warnings; use v5.10; use List::Util qw(uniq);

my @components = map s/\n//r,<>;
my %has;
my %opposite;
for my $c (@components){
    my($port1, $port2) = $c =~ /\d+/g;
    push @{ $has{$port1} },"$port1/$port2";
    push @{ $has{$port2} },"$port2/$port1";
    $opposite{"$port1/$port2"} = "$port2/$port1";
    $opposite{"$port2/$port1"} = "$port1/$port2";
}
say "has $_: @{[join', ',@{$has{$_}}]}" for sort{$a<=>$b}keys%has;

my @work = map [ $_, 0 ], @{ $has{0} };
my($steps, $max, $max_bridge) = (0, 0, '');
sub info { say "steps: $steps   max sum: $max   work: ".@work."   max_bridge: $max_bridge"}
sub bridge_string{ my %u = @_; join'--', sort { $u{$a} <=> $u{$b} } keys %u }
while( @work ){
    my( $last, $sum, %used ) = @{ shift @work };
    my($port1, $port2) = split '/', $last;
    $sum += $port1 + $port2;
    $used{ $last } = $sum; #mark unavailable, use sum for sort in bridge_string()
    my %seen;
    my @cand = uniq grep !$used{$_} && !$used{ $opposite{$_} }, @{ $has{$port2} };
    push @work, map [ $_, $sum, %used], @cand;
    ($max, $max_bridge) = ($sum, bridge_string(%used)) and info() if $sum > $max;
    info() if $ENV{VERBOSE} || ++$steps % 50000 == 0;
}
info();
say "Answer: $max";


# time perl 2017_day_24_part_1.pl 2017_day_24_example.txt         # 0.009 seconds
# Answer: 31

# time perl 2017_day_24_part_1.pl 2017_day_24_input.txt           # 4.75 seconds
# Answer: 1940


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

my @work = map [ $_, 0, 0, () ], @{ $has{0} };
my($steps, $max_length, $max_sum, $max_bridge) = (0, 0, '');
sub info { say "steps: $steps   max_length: $max_length   max_sum\@max_length: $max_sum   work: ".@work."   max_bridge: $max_bridge"}
sub bridge_string{ my %u = @_; join'--', sort { $u{$a} <=> $u{$b} } keys %u }
while( @work ){
    my( $last, $length, $sum, %used ) = @{ shift @work };
    my($port1, $port2) = split '/', $last;
    $sum += $port1 + $port2;
    $length++;
    $used{ $last } = $sum; #mark unavailable, use sum for sort in bridge_string()
    my %seen;
    my @cand = uniq grep !$used{$_} && !$used{ $opposite{$_} }, @{ $has{$port2} };
    push @work, map [ $_, $length, $sum, %used], @cand;
    ($max_length, $max_sum, $max_bridge) = ($length, $sum, bridge_string(%used)) and info()
        if $length > $max_length
        or $length == $max_length and $sum > $max_sum;
    ++$steps % 50000 == 0 and $ENV{VERBOSE} && info();
}
info();
say "Answer: $max_sum";


# time perl 2017_day_24_part_1.pl 2017_day_24_example.txt         # 0.009 seconds
# Answer: 31

# time perl 2017_day_24_part_1.pl 2017_day_24_input.txt           # 4.79 seconds
# Answer: 1940


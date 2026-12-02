use strict; use warnings; use v5.10;

my($x, $y, %memo, $mx, $my, %max_detect);
my @a = map { my @r = /#|X/ ? ([$x//0,$y//0]) : (); $x++; ($x, $y) = (0, ($y//0)+1) if /\n/; @r } join('',<>) =~ /./gs;
sub gcd { my($a,$b)=@_; $memo{$a,$b} //= $b==0 ? $a : gcd($b, $a % $b) }
sub deg { my($dx, $dy) = (@_==2 ? (@_) : (split($;,$_[0]))); my $a = atan2($dx,-$dy) * (180 / 3.141592653589); $a < 0 ? 360 + $a : $a }

for(@a){
    my($ax, $ay) = @$_;
    my %detect;
    for(@a){
        my($x, $y) = @$_;
        my($dx, $dy) = ($x-$ax, $y-$ay);
        next if $dx==0 and $dy==0;
        my $gcd = gcd( abs($dx), abs($dy) );
        push @{ $detect{ $dx/$gcd, $dy/$gcd } }, [$x, $y, abs($ax-$x)+abs($ay-$y)];
    }
    if( !keys(%max_detect) or 0+keys(%detect) > 0+keys(%max_detect) ){
        ($mx, $my, %max_detect) = ($ax, $ay, %detect);
        $ENV{VERBOSE} and say "max_detect: ".keys(%max_detect)."   ax: $ax   ay: $ay";
    }
}

$_ = [ sort { $$a[2] <=> $$b[2] } @$_ ] for values %max_detect;

my @k = sort { deg($a) <=> deg($b) } keys %max_detect;

my $vap = 0;

while( my @rest = grep { @{ $max_detect{$_} } > 0 } @k ){
    for(@rest){
        my($ax, $ay) = @{ shift @{ $max_detect{$_} } };
        $vap++;
        $ENV{VERBOSE} and say "vap: $vap   $ax,$ay   deg: ".deg($ax-$mx,$ay-$my) if $vap <= 10 or $vap % 10 == 0;
        say "Answer: ", $ax * 100 + $ay and exit if $vap == 200;
    }
}

# time VERBOSE=0 perl 2019_day_10_part_2.pl 2019_day_10_example_3.txt          # 0.145 seconds
# Answer: 802

# time VERBOSE=0 perl 2019_day_10_part_2.pl 2019_day_10_input.txt              # 0.210 seconds
# Answer: 616

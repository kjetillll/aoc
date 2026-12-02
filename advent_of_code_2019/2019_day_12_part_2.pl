use strict; use warnings; use v5.10;

my @c = 0..2; #x,y,x
my @m = 0..3; #moons
my @vel = ( map [0,0,0,0], @c );
my @pos;
while(<>){
    my @n = /-?\d+/g;
    push @{ $pos[$_] }, shift @n for @c;
}

my $steps = 0;
my @freq;
my @seen = map {{}} @c;
my @c_upd;
while( @freq < 3){
    for my $c ( @c ) {
        my($seen, $pos, $vel) = ( $seen[$c], $pos[$c], $vel[$c] );
        if( $$seen{"@$pos @$vel"}++ ){
            push @freq, $steps;
            @c_upd = grep $_ != $c, @c_upd ? @c_upd : @c;
        }
        for my $m (@m) {
            $$vel[$m] += $$pos[$_] <=> $$pos[$m] for @m;
        }
        $$pos[$_] += $$vel[$_] for @m;
    }
    @c = @c_upd and @c_upd = () if @c_upd;
    $steps++;
}

sub gcd { my($a,$b,@r)=@_; @r ? gcd($a,gcd($b,@r)) : $b==0 ? $a : gcd($b, $a % $b) }
sub lcm { my($a,$b,@r)=@_; @r ? lcm($a,lcm($b,@r)) : $a*$b/gcd($a,$b) }
my $mul = $freq[0] * $freq[1] * $freq[2];
my $lcm = lcm(@freq);
printf "%d * %d * %d = %s = %g\n", @freq, $mul, $mul;
printf "lcm(%s,%s,%s) = %s = %g\n", @freq, $lcm, $lcm;

say "Answer: ", $lcm;

# time perl 2019_day_12_part_2.pl 2019_day_12_example.txt                # 0.004 seconds => 2772
# time perl 2019_day_12_part_2.pl 2019_day_12_input.txt                  # 1.43 seconds
# Answer: 380635029877596

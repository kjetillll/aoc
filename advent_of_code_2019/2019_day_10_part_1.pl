my @a = map{my @r = /#/?([$x,$y//0]):();$x++;($x,$y)=(0,$y+1) if /\n/;@r}join('',<>)=~/./gs;
sub gcd { my($a,$b)=@_; $memo{$a,$b} //= $b==0 ? $a : gcd($b, $a % $b) }
printf "Answer: %d\n",
(sort{$b<=>$a}
map {
    my($ax, $ay) = @$_;
    my %detect;
    for(@a){
        my($x, $y) = @$_;
        my($dx, $dy) = ($x-$ax, $y-$ay);
        next if $dx==0 and $dy==0;
        my $gcd = gcd( abs($dx), abs($dy) );
        $detect{$dx/$gcd, $dy/$gcd}++;
    }
    0 + keys %detect;
}
@a
)[0];

# time perl 2019_day_10_part_1.pl 2019_day_10_input.txt       # 0.164 seconds
# Answer: 288

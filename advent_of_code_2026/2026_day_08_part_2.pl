use v5.10; use strict; use warnings;

my($str, $start, $pwlen) = "@{[<>]}" =~ /:\s+(\w+)/g;

sub     trinum { my $n = pop; $n ** 2 / 2 - $n / 2 } # triangular numbers: 1   1+2   1+2+3   1+2+3+4   1+2+3+4+5
sub inv_trinum { .5 - sqrt .5 ** 2 + 2 * pop       } # inverse trinum, solves quadratic (second-degree) polynomial equation, a=.5  b=-.5  c=param

my $strlen = length $str;

sub extra_char_no {
    my $p = shift;
    $p < 0
    ? substr($str, $p + $strlen, 1)               # before first (0th) extra char -> pick char from input string
    : extra_char_no( $p + copy_from_jump($p, 0) ) # else recurse back, jump cpj back, cpj is negative
}

sub copy_from_jump { #cpj
    my $c = shift;
    my $vb = shift;
    my $n = inv_trinum($c);
    my $in = -int$n;
    my $cp =  1 - $strlen - trinum($in-1);
    my $j = $c - ( ( $in ** 2 - $in ) / 2 + $in );
    my $cpj = $cp - 2 * $j;
    printf "   c: %d   n: %.7f   in: %d   cp: %d   j: %s   cpj: %s\n", $c, $n, $in, $cp, $j, $cpj if $vb;
    $cpj
}

$start += 100000000000000;

if( $ENV{VERBOSE} ){
    for(0..60){ copy_from_jump($_, 'vb') }
    for(0..65){ print extra_char_no($_) } print "\n";
    say "abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc";
    say "str: $str   strlen: $strlen   start: $start   pwlen: $pwlen";
}

printf "Answer: %s\n", join '', map extra_char_no($_ - $strlen), $start-1 .. $start-2 + $pwlen;

# time perl 2026_day_08_part_2.pl  2026_day_08_input.txt    # 0.007 seconds
# Answer: kfpvdhtpvkbdhtfp












__END__

step 16   120: 0 1 2 3 4 5 6 7 0 2 1 4 3 2 6 5 4 3 0 7 6 5 4 1 2 0 7 6 5 3 4 1 2 0 7 6 6 2 3 4 1 2 0 7 4 5 6 2 3 4 1 2 0 0 3 4 5 6 2 3 4 1 2 6 7 0 3 4 5 6 2 3 4 1 4 5 6 7 0 3 4 5 6 2 3 4 2 1 4 5 6 7 0 3 4 5 6 2 3 7 0 2 1 4 5 6 7 0 3 4 5 6 2 5 6 7 0 2 1 4 5 6 7 0 3 4 5 6

0 1 2 3 4 5 6 7
0
2 1
4 3 2
6 5 4 3
0 7 6 5 4
1 2 0 7 6 5
3 4 1 2 0 7 6
6 2 3 4 1 2 0 7
4 5 6 2 3 4 1 2 0
0 3 4 5 6 2 3 4 1 2
6 7 0 3 4 5 6 2 3 4 1
4 5 6 7 0 3 4 5 6 2 3 4
2 1 4 5 6 7 0 3 4 5 6 2 3
7 0 2 1 4 5 6 7 0 3 4 5 6 2
5 6 7 0 2 1 4 5 6 7 0 3 4 5 6

   
-5
-4 -6
-4 -6 -8
-5 -7 -9 -11
-7
-10
-14
-19
-25
-32
-40


01234567
^       v
012345670     -8
 ^^      vv
01234567021   -7
  ^^^      vvv
01234567021432  -7
   ^^^^       vvvv
012345670214326543  -8
    ^^^^^         vvvvv
01234567021432654307654 -10
     ^^^^^^            vvvvvv
01234567021432654307654120765 -13
      ^^^^^^^                vvvvvvv
012345670214326543076541207653412076 -17



0
1

(n^2 - n) / 2
-1 1
0  0
1  0
2  1
3  3
4  6
5  10
6  15
7  21
8  28

a: 1
b: -1
c: -28

(-b +- sqrt 1-4*c) / 2
(-1 +- sqrt 1+4*28) / 2
(-1 +- sqrt 113) / 2



1
2
3
5
8
13
21
30


use v5.10; use strict; use warnings;
while(<>){

    s|\n||;
    $ENV{VERBOSE} and say "----line: $_";
    my @c = /./g;
    my @w = map 1, @c;
    my($l, $i) = (0, 0);

    while( s/^ ( ([A-Z]) | \( (\d+) x (\d+) \) ) //x ){
        my($c, $char, $o, $t ) = map $_ // '', length($1), $2, $3, $4;
        $ENV{VERBOSE} and print "i: $i   len read: $c   char: $char   offset: $o   times: $t   ";

        if( $char ){
            $l += $w[ $i ];
        }
        else {
            $w[ $i + $c + $_ - 1 ] *= $t for 1 .. $o;
        }
        $i += $c;

        $ENV{VERBOSE} and print "l: $l   wlen: ".@w."   @w\n";
    }

    say "Answer: $l";

}


# time perl 2016_day_09_part_2.pl 2016_day_09_input.txt           # 0.033 seconds
# Answer: 10931789799

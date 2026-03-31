use strict; use warnings;

my @in = map [ /\S+/g, '' ], <>;
my @times_send = (0, 0);
my @ip = (0, 0);
my @q = ( [], [] );
my @reg = ( {a=>1, b=>2, c=>1, p=>0},
            {a=>1, b=>2, c=>0, p=>1} );
my @jmp = (1, 1);
while( defined $jmp[0] or
       defined $jmp[1] )
{
    for my $p ( 0, 1 ){
        my $reg = $reg[ $p ];
        my($in, $o1, $o2) = @{ $in[ $ip[ $p ] ] };
        my $val1 = $$reg{ $o1 } // $o1;
        my $val2 = $$reg{ $o2 } // $o2;
        $jmp[ $p ] = 1;
        if   ( $in eq 'snd' ){ push @{ $q[ 1 - $p ] }, $val1; $times_send[ $p ]++ }
        elsif( $in eq 'set' ){ $$reg{ $o1 }  = $val2 }
        elsif( $in eq 'add' ){ $$reg{ $o1 } += $val2 }
        elsif( $in eq 'mul' ){ $$reg{ $o1 } *= $val2 }
        elsif( $in eq 'mod' ){ $$reg{ $o1 } %= $val2 }
        elsif( $in eq 'jgz' ){ $jmp[ $p ] = $val2 if $val1 > 0 }
        elsif( $in eq 'rcv' ){
            my $q = $q[ $p ];
            @$q and $$reg{ $o1 } = shift(@$q) or $jmp[ $p ] = undef
        }
        else{ die }
        $ip[ $p ] += $jmp[ $p ] // 0;
    }
}
print "Answer: $times_send[1]\n";

# time perl 2017_day_18_part_2.pl 2017_day_18_input.txt       # 0.09 seconds
# Answer: 7239

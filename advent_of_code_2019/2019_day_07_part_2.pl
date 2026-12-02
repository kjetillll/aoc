use strict; use warnings; use v5.10; use List::Util 'max';

sub new_amp {
    my($phase, @program) = @_;
    my($phase_used, $pos, $output) = (0, 0);
    sub {
        my $input = shift;
        while(1){
            my @instr = @program[ $pos .. $pos+3 ];
            my($mode3, $mode2, $mode1, $op) = sprintf("%05d",$instr[0]) =~ /^(.)(.)(.)0?(.+)$/;
            my $val1 = sub { $mode1 ? $instr[1] : $program[$instr[1]] };
            my $val2 = sub { $mode2 ? $instr[2] : $program[$instr[2]] };
	    my $new_pos;
            if   ( $op == 1 ){ $program[ $instr[3] ] = &$val1 + &$val2 }
            elsif( $op == 2 ){ $program[ $instr[3] ] = &$val1 * &$val2 }
            elsif( $op == 3 ){ $program[ $instr[1] ] = !$phase_used++ ? $phase : $input }
            elsif( $op == 4 ){ $pos += 2; return ($output = &$val1, 0) }
            elsif( $op == 5 ){ $new_pos = &$val2 if &$val1 != 0 }
            elsif( $op == 6 ){ $new_pos = &$val2 if &$val1 == 0 }
            elsif( $op == 7 ){ $program[ $instr[3] ] = &$val1 <  &$val2 ? 1 : 0 }
            elsif( $op == 8 ){ $program[ $instr[3] ] = &$val1 == &$val2 ? 1 : 0 }
            elsif( $op == 99){ return ($output, 'STOP') }
	    $pos = $new_pos // $pos + {qw(1 4  2 4  3 2  5 3  6 3  7 4  8 4)}->{$op};
        }
    }
}

sub permutations{@_?map{my$i=$_;map[$_[$i],@$_],permutations(@_[0..$i-1,$i+1..$#_])}0..$#_:[]}

my @program = <> =~ /-?\d+/g;
say "Answer: ", max map {
    my @amp = map new_amp($_, @program), @$_; #A..E
    my($signal, $halt) = (0, 0);
    map { ($signal, $halt) = $_->($signal) } @amp until $halt;
    $signal
}
permutations( 5 .. 9 )

# time perl 2019_day_07_part_2.pl 2019_day_07_input.txt   # 0.099 seconds
# Answer: 39016654

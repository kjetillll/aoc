use strict; use warnings; use v5.10; use List::Util qw(min max);

my @program = <> =~ /-?\d+/g;
$program[0] = 2;
my $game = new_game(@program);
my($score, $xo, $x_, $joy, %grid) = (0, 0, 0, 0);

sub new_game {
    my %program; @program{ 0 .. $#_ } = @_;
    my($pos, $rel_base) = (0, 0);
    sub {
        my $input = shift;
        while(1){
            my($op, $instr1, $instr2, $instr3) = @program{ $pos .. $pos+3 };
            my($mode3, $mode2, $mode1) = ( int$op/1e4, int$op%1e4/1e3, int$op%1e3/1e2);
            $op %= 100;
            my $addr1 = $mode1 < 2 ? $instr1 : $instr1 + $rel_base;
            my $addr2 = $mode2 < 2 ? $instr2 : $instr2 + $rel_base;
            my $addr3 = $mode3 < 2 ? $instr3 : $instr3 + $rel_base;
            my $val1 = $mode1 == 1 ? $instr1 : $program{ $addr1 } // 0;
            my $val2 = $mode2 == 1 ? $instr2 : $program{ $addr2 } // 0;
            if   ( $op == 1 ){ $pos += 4; $program{ $addr3 } = $val1 + $val2 }
            elsif( $op == 2 ){ $pos += 4; $program{ $addr3 } = $val1 * $val2 }
            elsif( $op == 3 ){ $pos += 2; $program{ $addr1 } = $input }
            elsif( $op == 4 ){ $pos += 2; return ($val1, 0) }
            elsif( $op == 5 ){ $pos = !$val1 ? $pos+3 : $val2 }
            elsif( $op == 6 ){ $pos = $val1  ? $pos+3 : $val2 }
            elsif( $op == 7 ){ $pos += 4; $program{ $addr3 } = $val1 <  $val2 ? 1 : 0 }
            elsif( $op == 8 ){ $pos += 4; $program{ $addr3 } = $val1 == $val2 ? 1 : 0 }
            elsif( $op == 9 ){ $pos += 2; $rel_base += $val1 }
            elsif( $op == 99){ return (0, 'STOP') }
        }
    }
}

sub board {
    my(@x,@y); /$;/, push(@x,$`), push(@y,$') for keys %grid;
    my($minx,$maxx,$miny,$maxy) = ( min(@x), max(@x), min(@y), max(@y) );
    my $g = '';
    for my $y ($miny .. $maxy){
    for my $x ($minx .. $maxx){ $g .= $grid{$x,$y} // ' ' } $g .= "\n" }
    $g
}

while( 1 ){
    my($x, $y, $id, $halt) = ( map &$game($joy), 1..3 )[0, 2, 4,5];
    if( $x == -1 and $y == 0 ){
        $score = $id;
    }
    else {
        my $tile = substr '.#U_o', $id, 1;
        $grid{$x, $y} = $tile;
        $xo = $x, $joy = $xo <=> $x_ if $tile eq 'o';
        $x_ = $x, $joy = $xo <=> $x_ if $tile eq '_';
    }
    say board() . "score: $score\n" if $ENV{VERBOSE} // 0;
    say "Answer: $score" and last if $halt;
}

# time VERBOSE=1 perl 2019_day_13_part_2.pl 2019_day_13_input.txt    # 540253 lines, view game!
# time VERBOSE=0 perl 2019_day_13_part_2.pl 2019_day_13_input.txt    # 0.857 seconds
# Answer: 14747

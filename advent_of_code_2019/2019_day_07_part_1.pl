use strict; use warnings; use v5.10;

sub run {
    my($input, @program) = @_;
    my($pos, $output) = (0);
    while(1){
        my @instr = @program[ $pos .. $pos+3 ];
        my($mode3, $mode2, $mode1, $op) = sprintf("%05d",$instr[0]) =~ /^(.)(.)(.)0?(.+)$/;
        my $val1 = sub { $mode1 ? $instr[1] : $program[$instr[1]] };
        my $val2 = sub { $mode2 ? $instr[2] : $program[$instr[2]] };
	my $new_pos;
        if   ( $op == 1 ){ $program[ $instr[3] ] = &$val1 + &$val2 }
        elsif( $op == 2 ){ $program[ $instr[3] ] = &$val1 * &$val2 }
        elsif( $op == 3 ){ $program[ $instr[1] ] = shift(@$input)//die }
        elsif( $op == 4 ){ $output  = &$val1 }
        elsif( $op == 5 ){ $new_pos = &$val2 if &$val1 != 0 }
        elsif( $op == 6 ){ $new_pos = &$val2 if &$val1 == 0 }
        elsif( $op == 7 ){ $program[ $instr[3] ] = &$val1 <  &$val2 ? 1 : 0 }
        elsif( $op == 8 ){ $program[ $instr[3] ] = &$val1 == &$val2 ? 1 : 0 }
        elsif( $op == 99){ last }
        else { die"op: $op   pos: $pos\n" }
	$pos = $new_pos // $pos + {qw(1 4  2 4  3 2  4 2  5 3  6 3  7 4  8 4  99 0)}->{$op};
    }
    die if @$input;
    $output
}

sub permutations{@_?map{my$i=$_;map[$_[$i],@$_],permutations(@_[0..$i-1,$i+1..$#_])}0..$#_:[]}

sub max_signal {
    my @program = @_;
    my $max_signal;
    for my $p ( permutations( 0 .. 4 ) ){
        my $signal = 0;
        $signal = run( [$$p[$_], $signal], @program ) for 0 .. 4; #A..E;
        $max_signal = $signal and $ENV{VERBOSE} and say "phases: @$p   signal: $signal"
            if !defined($max_signal) or $signal > $max_signal;
    }
    $max_signal
}

if( $ENV{TEST} ){
    say shift(@$_) == max_signal(@$_) ? "ok" : "ERROR" for
    [ 43210 => 3,15,3,16,1002,16,10,16,1,16,15,15,4,15,99,0,0],
    [ 54321 => 3,23,3,24,1002,24,10,24,1002,23,-1,23,101,5,23,23,1,24,23,23,4,23,99,0,0],
    [ 65210 => 3,31,3,32,1002,32,10,32,1001,31,-2,31,1007,31,0,33,1002,33,7,33,1,33,31,31,1,32,31,31,4,31,99,0,0,0]
}

my @program = <> =~ /-?\d+/g;
say "Answer: ", max_signal(@program);

# time TEST=0 VERBOSE=0 perl 2019_day_07_part_1.pl 2019_day_07_input.txt   # 0.045 seconds
# Answer: 567045
    

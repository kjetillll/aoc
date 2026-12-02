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
        elsif( $op == 3 ){ $program[ $instr[1] ] = $input }
        elsif( $op == 4 ){ $output  = &$val1 }
        elsif( $op == 5 ){ $new_pos = &$val2 if &$val1 != 0 }
        elsif( $op == 6 ){ $new_pos = &$val2 if &$val1 == 0 }
        elsif( $op == 7 ){ $program[ $instr[3] ] = &$val1 <  &$val2 ? 1 : 0 }
        elsif( $op == 8 ){ $program[ $instr[3] ] = &$val1 == &$val2 ? 1 : 0 }
        elsif( $op == 99){ last }
        else { die"op: $op   pos: $pos\n" }
        $pos = $new_pos // $pos + [undef,4,4,2,2,3,3,4,4]->[$op];
    }
    $output
}

if( $ENV{TEST} ){
    say shift(@$_) == run(@$_) ? "ok" : "ERROR" for
       #[exp,inp,program]
        [1,  8,  3,9,8,9,10,9,4,9,99,-1,8],     #== 8
        [0,  7,  3,9,8,9,10,9,4,9,99,-1,8],     #== 8
        [0,  9,  3,9,8,9,10,9,4,9,99,-1,8],     #== 8
        [1,  7,  3,9,7,9,10,9,4,9,99,-1,8],     #<  8
        [0,  8,  3,9,7,9,10,9,4,9,99,-1,8],     #<  8
        [0,  9,  3,9,7,9,10,9,4,9,99,-1,8],     #<  8
        [1,  8,  3,3,1108,-1,8,3,4,3,99],       #== 8
        [0, 88,  3,3,1108,-1,8,3,4,3,99],       #== 8
        [1,  7,  3,3,1107,-1,8,3,4,3,99],       #<  8
        [0,  8,  3,3,1107,-1,8,3,4,3,99],       #<  8
        [0,  9,  3,3,1107,-1,8,3,4,3,99],       #<  8
        [0,  0,  3,12,6,12,15,1,13,14,13,4,13,99,-1,0,1,9],   #jmp
        [1,  2,  3,12,6,12,15,1,13,14,13,4,13,99,-1,0,1,9],   #jmp
        [0,  0,  3,3,1105,-1,9,1101,0,0,12,4,12,99,1],   #jmp
        [1,  2,  3,3,1105,-1,9,1101,0,0,12,4,12,99,1],   #jmp
        map [@$_, 3,21,1008,21,8,20,1005,20,22,107,8,21,20,1006,20,31,1106,0,36,98,0,0,1002,21,
                  125,20,4,20,1105,1,46,104,999,1105,1,46,1101,1000,1,20,4,20,1105,1,46,98,99],
            [ 999, 7],
            [1000, 8],
            [1001, 9]
}

my @program = <> =~ /-?\d+/g;
say "Answer part 1: ", run(1, @program);
say "Answer part 2: ", run(5, @program);

# time perl 2019_day_05_part_2.pl 2019_day_05_input.txt      # 0.007 seconds
# Answer part 1: 13547311
# Answer part 2: 236453
    

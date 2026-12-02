use strict; use warnings; use v5.10;

sub run_input {
    my $input = shift;
    my %program; @program{ 0 .. $#_ } = @_;
    my($pos, $rel_base) = (0, 0);

    my(@instr, $mode3, $mode2, $mode1, $op);
    my $val1   = sub { $mode1 == 1 ? $instr[1] : $program{ $instr[1] + ( $rel_base * ($mode1 == 2) ) } };
    my $val2   = sub { $mode2 == 1 ? $instr[2] : $program{ $instr[2] + ( $rel_base * ($mode2 == 2) ) } };
    my $write1 = sub { $instr[1] + ( $rel_base * ($mode1 == 2) ) };
    my $write3 = sub { $instr[3] + ( $rel_base * ($mode3 == 2) ) };

    while(1){
        @instr = @program{ $pos .. $pos+3 };
        ($mode3, $mode2, $mode1, $op) = sprintf("%05d",$instr[0]) =~ /^(.)(.)(.)0?(.+)$/;
        my $new_pos;
        if   ( $op == 1 ){ $program{ &$write3 } = &$val1 + &$val2 }
        elsif( $op == 2 ){ $program{ &$write3 } = &$val1 * &$val2 }
        elsif( $op == 3 ){ $program{ &$write1 } = $input }
        elsif( $op == 4 ){ return &$val1 }
        elsif( $op == 5 ){ $new_pos = &$val2 if &$val1 != 0 }
        elsif( $op == 6 ){ $new_pos = &$val2 if &$val1 == 0 }
        elsif( $op == 7 ){ $program{ &$write3 } = &$val1 <  &$val2 ? 1 : 0 }
        elsif( $op == 8 ){ $program{ &$write3 } = &$val1 == &$val2 ? 1 : 0 }
        elsif( $op == 9 ){ $rel_base += &$val1 }
        elsif( $op == 99){ die } #no need
        $pos = $new_pos // $pos + {qw(1 4  2 4  3 2  5 3  6 3  7 4  8 4  9 2)}->{$op};
    }
}

my @program = <> =~ /-?\d+/g;
say "Answer part $_: ", run_input($_, @program) for 1, 2;

# time perl 2019_day_09_part_2.pl 2019_day_09_input.txt    # 1.13 seconds
# Answer part 1: 3638931938
# Answer part 2: 86025

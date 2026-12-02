my @program = <> =~ /-?\d+/g;
my($pos, $input) = (0, 1);
my $output;
sub val { my($i, $m) = @_; $m ? $i : $program[$i] }
while(1){
    my @instr = @program[ $pos .. $pos+3 ];
    my($mode3, $mode2, $mode1, $op) = sprintf("%05d",$instr[0]) =~ /^(.)(.)(.)0?(.+)$/;
    if   ( $op == 1 ){ $program[ $instr[3] ] = val( $instr[1], $mode1 ) + val( $instr[2], $mode2 ) }
    elsif( $op == 2 ){ $program[ $instr[3] ] = val( $instr[1], $mode1 ) * val( $instr[2], $mode2 ) }
    elsif( $op == 3 ){ $program[ $instr[1] ] = $input }
    elsif( $op == 4 ){ $output = val( $instr[1], $mode1 ) }
    elsif( $op == 99){ last }
    $pos += $op < 3 ? 4 : 2;
}
print "Answer: $output\n";

# time perl 2019_day_05_part_1.pl 2019_day_05_input.txt      # 0.006 seconds
# Answer: 13547311

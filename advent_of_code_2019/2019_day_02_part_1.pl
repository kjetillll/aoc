my @program = <> =~ /\d+/g;
@program[1, 2] = (12, 2);
my $pos = 0;
while(1){
    my($op, $input1, $input2, $output) = @program[ $pos .. $pos+3 ];
    if   ($op == 1){ $program[$output] = $program[$input1] + $program[$input2] }
    elsif($op == 2){ $program[$output] = $program[$input1] * $program[$input2] }
    elsif($op == 99){ print "Answer: $program[0]\n"; exit }
    $pos += 4;
}

# time perl 2019_day_02_part_1.pl 2019_day_02_input.txt      # 0.005 seconds
# Answer: 7594646

my @input = <> =~ /\d+/g;

for my $noun (0..99){
for my $verb (0..99){
    my @program = @input;
    @program[1, 2] = ($noun, $verb);
    my $pos = 0;
    while(1){
	my($op, $input1, $input2, $output) = @program[ $pos .. $pos+3 ];
	if   ($op == 1){ $program[$output] = $program[$input1] + $program[$input2] }
	elsif($op == 2){ $program[$output] = $program[$input1] * $program[$input2] }
	elsif($op == 99){ last }
	$pos += 4;
    }
    printf "Answer: %d\n", 100 * $noun + $verb and exit if $program[0] == 19690720;
}}    

# time perl 2019_day_02_part_2.pl 2019_day_02_input.txt      # 0.088 seconds
# Answer: 3376


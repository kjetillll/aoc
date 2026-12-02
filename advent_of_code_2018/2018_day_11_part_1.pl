sub power {
    my($x, $y, $sn) = @_;
    int((((($x+10)*$y+$sn) * ($x+10))%1000)/100) - 5
}
die if power(3,5,8) != 4 or power( 122,79, 57) != -5 or power( 217,196, 39) != 0 or power( 101,153, 71) != 4;

while(<>){
    my($sn, $xe, $ye) = /\d+/g;
    my($x_max, $y_max, $max);
    for my $x0 (1..300-2){
    for my $y0 (1..300-2){
	my $p = 0;
	for my $x ($x0 .. $x0+2){
	for my $y ($y0 .. $y0+2){
	    $p += power($x,$y,$sn);
	}}
	($x_max, $y_max, $max) = ($x0, $y0, $p) if !defined($max) or $p > $max
    }}
    printf"Answer: %d,%d  (total power %d)  %s\n", $x_max, $y_max, $max,
	!defined($xe) ? '' : $x_max==$xe && $y_max==$ye ? "ok" : "ERROR";
}

# time perl 2018_day_11_part_1.pl 2018_day_11_example.txt  # 0.531 seconds
# Answer: 33,45  (total power 29)  ok
# Answer: 21,61  (total power 30)  ok

# time perl 2018_day_11_part_1.pl 2018_day_11_input.txt    # 0.271 seconds
# Answer: 233,36  (total power 29)




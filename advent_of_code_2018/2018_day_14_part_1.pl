while(<>){
    my($after, $expected) = /\d+/g;
    my $s = '37';
    my @e = (0,1);
    while(length($s) < $after+10){
	my @ed = map substr($s,$_,1), @e;
	my $sum = $ed[0] + $ed[1];
	$s .= $sum;
	$e[$_] = ($e[$_] + 1 + $ed[$_]) % length($s) for 0..1;
	if($ENV{VERBOSE}>1){
	    my $so;
	    for(0..length($s)-1){
		my $c=substr($s,$_,1);
		$c="($c)" if $_ == $e[0];
		$c="[$c]" if $_ == $e[1];
		$c=" $c " if length($c)==1;
		$so.=$c;
	    }
	    print "$so\n\n";
	}
    }
    my $got = substr $s, $after, 10;
    printf "Answer: %s      %s\n", $got, !defined$expected ? '' : $expected eq $got ? 'ok' : "ERROR, expected $expected got $got";
}

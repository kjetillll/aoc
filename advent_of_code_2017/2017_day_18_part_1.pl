my @op = map s/\n//gr, <>;
my $ip = 0;
my %reg;
sub val { my $param = shift; $param =~ /[a-z]/ ? $reg{$param} : $param }
while($ip < @op){
    my $op = $op[$ip];
    my $jmp = 1;
    if(    $op =~ /snd (.)/         ){ $play = $reg{$1} }
    elsif( $op =~ /set (.) (.+)/ ){ $reg{$1} = val($2) }
    elsif( $op =~ /add (.) (.+)/ ){ $reg{$1} += val($2) }
    elsif( $op =~ /mul (.) (.+)/ ){ $reg{$1} *= val($2) }
    elsif( $op =~ /mod (.) (.+)/ ){ $reg{$1} %= val($2) }
    elsif( $op =~ /rcv (.)/         ){ print "Answer: $play\n" and exit if $reg{$1} }
    elsif( $op =~ /jgz (.) (.+)/ ){ $jmp = val($2) if $reg{$1} > 0 }
    else{ die "ERROR   ip: $ip   op: $op\n"}
    $ip += $jmp;
    use Acme::Tools;
    printf "ip: %-6s   op: %-10s   play: %-6s   jmp: $jmp   ".srlz(\%reg,'reg'), $ip, $op, $play;
}


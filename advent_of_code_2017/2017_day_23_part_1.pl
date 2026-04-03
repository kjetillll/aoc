use strict; use warnings;

my @op = map [/\S+/g], <>;
my $ip = 0;
my %reg;
my $jmp;
my %times;

sub val { my $param = shift; $param =~ /[a-z]/ ? $reg{$param} : $param }
sub info {
    my $reg_str = join'   ', map "$_: ".($reg{$_}//''), 'a' .. 'h';
    my $op_str = join' ',$ip<@op?@{$op[$ip]}:();
    printf "ip: %-6s   op: %-10s   jmp: $jmp   $reg_str\n", $ip, $op_str;
}

while($ip < @op){
    my($op,$x,$y) = @{ $op[$ip] };
    $jmp = 1;
    if   ( $op eq 'set' ){ $reg{$x} = val($y) }
    elsif( $op eq 'sub' ){ $reg{$x} -= val($y) }
    elsif( $op eq 'mul' ){ $reg{$x} *= val($y) }
    elsif( $op eq 'jnz' ){ $jmp = val($y) if val($x) }
    else{ die "ERROR   ip: $ip   op: $op\n"}
    $times{$op}++;
    $ip += $jmp;
    $ENV{VERBOSE} and info();
}
info();
print "Answer: $times{mul}\n";

# time VERBOSE=0 perl 2017_day_23_part_1.pl 2017_day_23_input.txt      # 0.043 seconds
# Answer: 6241

    

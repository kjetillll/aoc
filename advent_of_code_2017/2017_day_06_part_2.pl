my @b = <> =~ /\d+/g;
my $cycle = 0;
my @look_for;
while( "@b" ne "@look_for" ){

    ($cycle, @look_for) = (0, @b) if $seen{"@b"}++ and !@look_for;
    
    my $i;
    for ( 0 .. $#b ){
        $i = $_ if !defined$i or $b[$_] > $b[$i];
    }

    my $b = $b[$i];
    $b[$i] = 0;
    for( 1 .. $b ){
        $i = ($i + 1) % @b;
        $b[$i]++
    }
    
    $cycle++;
}
print "Answer: $cycle\n";


# time perl 2017_day_06_part_2.pl 2017_day_06_example.txt
# Answer: 4

# time perl 2017_day_06_part_2.pl 2017_day_06_input.txt        # 0.037 seconds
# Answer: 2392

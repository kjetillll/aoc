my @b = <> =~ /\d+/g;
my $cycle = 0;
while( ! $seen{"@b"}++ ){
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


# perl 2017_day_06_part_1.pl 2017_day_06_example.txt
# Answer: 5
    
# perl 2017_day_06_part_1.pl 2017_day_06_input.txt       # 0.026 seconds
# Answer: 6681

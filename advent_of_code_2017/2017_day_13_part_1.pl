my $severity = 0;
my($max_depth, %scanner, %dir, %range);

while(<>){
    my($depth, $range) = /\d+/g;
    $range{$depth} = $range;
    $scanner{$depth} = 0;
    $dir{$depth} = 1;
    $max_depth = $depth;
}

for my $ps ( 0 .. $max_depth ){ #ps = picosecond (or pos)
    if( exists $scanner{$ps} and $scanner{$ps} == 0 ){
        my $s = $ps * $range{$ps};
        $severity += $s;
        print "caught at: $ps   severity: $ps*$range{$ps} = $s   total severity: $severity\n" if $ENV{VERBOSE};
    }
    for my $s ( keys %scanner ){
        $scanner{$s} += $dir{$s};
        if   ( $scanner{$s} <  0          ){ $dir{$s} *= -1; $scanner{$s} = 1              }
        elsif( $scanner{$s} >= $range{$s} ){ $dir{$s} *= -1; $scanner{$s} = $range{$s} - 2 }
    }
}

print "Answer: $severity\n";

# time perl 2017_day_13_part_1.pl 2017_day_13_input.txt      # 0.007 seconds
# Answer: 2508

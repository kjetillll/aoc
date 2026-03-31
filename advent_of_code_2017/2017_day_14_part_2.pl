sub knot_hash {   # copy from 2017_day_10_part_2.pl
    my @len = map ord($_), shift() =~ /./gs;
    push @len, 17, 31, 73, 47, 23;
    my @lst = 0 .. 255;
    my $skip = 0;
    my $pos = 0;
    for( 1 .. 64 ){
        for my $len ( @len ) {
            push @lst, splice @lst, 0, $pos;
            unshift @lst, reverse splice @lst, 0, $len;
            unshift @lst, splice @lst, -$pos;
            $pos = ( $pos + $len + $skip++ ) % @lst;
        }
    }
    sprintf "%02x" x 16, map eval( join'^', @lst[ 16 * $_ .. 16 * $_ + 15 ] ), 0 .. 15;
}

my $inp = <> =~ s/\n//gr;
my $count = 0;
my %grid;
for my $y ( 0 .. 127 ){
    my $kh = knot_hash("$inp-$y");
    my $bits = $kh =~ s/./ sprintf "%04b", hex $& /ger;
    print "$inp-$y   kh: $kh   bits: $bits\n" if $ENV{VERBOSE};
    for my $x ( 0 .. 127 ){
        $grid{$x,$y} = 1 if substr($bits, $x, 1) == 1;
    }
}

my $groups = 0;
while( keys %grid ){
    my @work = ( keys %grid )[0]; #pick random '#'
    my %seen;
    while( @work ){
        my($x, $y) = split $;, shift @work;
        next if $seen{$x, $y}++;
        push @work, grep $grid{$_},
                    map join( $;, $x + $$_[0], $y + $$_[1] ),
                    [-1,0], [0,1], [1,0], [0,-1];
    }
    delete @grid{ keys %seen };
    $groups++;
}
print "Answer: $groups\n";


# time VERBOSE=1 perl 2017_day_14_part_1.pl 2017_day_14_example.txt   # 1.15 seconds
# Answer: 1242

# time VERBOSE=0 perl 2017_day_14_part_1.pl 2017_day_14_input.txt   # 1.14 seconds
# Answer: 1139


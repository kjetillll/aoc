for( split /\n\n+/, join '', <> ){ #example file have more than one input
    
    #---- read current input
    my %grid;
    my @xy;
    my @lines = split /\n/;
    my $maxx = length( $lines[0] ) - 1;
    my $maxy = @lines - 1;
    for my $y ( 0 .. $maxy){
    for my $x ( 0 .. $maxx){
        if( substr($lines[$y], $x, 1) eq '#' ){
            push @xy, [$x, $y];
            $grid{$x, $y} = 1;
        }
    }}

    #---- count squares
    my $count = 0;
    for( @xy ){
        my($x, $y) = @$_;
        for( @xy ){
            my($nx, $ny) = @$_;
            $count++ if  $grid{ $x - $ny +$y,            $y + $nx - $x            }
                     and $grid{ $x - $ny +$y + $nx - $x, $y + $nx - $x + $ny - $y };
        }
    }
    printf "Answer: %d\n", ($count - @xy) / 4; #minus one point "squares" and div by 4 since every square is counted four times
}

# time perl 2026_day_03_part_2.pl 2026_day_03_example2.txt    # 0.005 seconds
# Answer: 1
# Answer: 1
# Answer: 1
# Answer: 1
# Answer: 6
# Answer: 6
# Answer: 5
# Answer: 196

# time perl 2026_day_03_part_2.pl 2026_day_03_input.txt       # 0.592 seconds
# Answer: 1920

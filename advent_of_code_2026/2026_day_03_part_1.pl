for( split /\n\n+/, join '', <> ){
    my %grid;
    my $y = 0;
    my $maxx;
    for( split /\n/ ){
        $maxx //= length($_)-1;
        my $x = 0;
        for( split // ){
            $grid{$x, $y} = $_ if /\#/;
            $x++;
        }
        $y++
    }
    my $count = 0;
    for( sort keys %grid ){
        my($x, $y) = split$;;
        for my $nx ( $x+1 .. $maxx){
            $count++ if $grid{ $nx, $y        }
                    and $grid{ $x,  $y+$nx-$x }
                    and $grid{ $nx, $y+$nx-$x }
        }
    }
    print "Answer: $count\n";
}

# time perl 2026_day_03_part_1.pl 2026_day_03_example.txt
# Answer: 1
# Answer: 1
# Answer: 1
# Answer: 1
# Answer: 2
# Answer: 2
# Answer: 2
# Answer: 2
# Answer: 5
# Answer: 30

# time perl 2026_day_03_part_1.pl 2026_day_03_input.txt       # 0.024 seconds
# Answer: 374

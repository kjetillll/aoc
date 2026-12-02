# https://en.wikipedia.org/wiki/Summed-area_table

my $cpus = 4;
while(<>){
    my($sn) = /\d+/g; #serial number
    my @sa;           #sum power area 0,0 -> x,y
    for my $y ( 1 .. 300 ){
    for my $x ( 1 .. 300 ){
        my $power = int( ( ( ( ($x+10) * $y + $sn ) * ($x+10) ) % 1000 ) / 100 ) - 5;
        $sa[$y][$x] = $power + $sa[$y-1][$x] + $sa[$y][$x-1] - $sa[$y-1][$x-1];
    }}
    my($max, $x_max, $y_max, $s_max) = (-9e9);

    my @pid;
    for my $j ( 0  .. $cpus - 1 ){ next if push @pid, fork and $pid[-1];
    for my $s ( 1  .. 300       ){ next if $s % $cpus != $j;
    for my $y ( $s .. 300       ){ my($sa_y, $sa_ys) = @sa[$y, $y-$s];
    for my $x ( $s .. 300       ){
        my $sa = $$sa_y[$x] - $$sa_ys[$x] - $$sa_y[$x-$s] + $$sa_ys[$x-$s];
        ($max, $x_max, $y_max, $s_max) = ($sa, $x-$s+1, $y-$s+1, $s) if $sa > $max;
    }}}
                                   writef( fn($$), "$max, $x_max, $y_max, $s_max\n" );
                                   exit;
    }
    1 while wait != -1;
    my @r; @r = readf(fn($_)) =~ /\S+/g and unlink fn($_) and $r[0] > $max and ($max, $x_max, $y_max, $s_max) = @r for @pid;
    printf "Answer: %d,%d,%d   (total power %d)\n", $x_max, $y_max, $s_max, $max;
}

sub writef { open my $fh, '>', shift() or die; print $fh shift();    close $fh     }
sub readf  { open my $fh, '<', shift() or die; my $c = join'',<$fh>; close $fh; $c }
sub fn     { my $pid = shift; "/tmp/fasterer.$pid" }

# time perl 2018_day_11_part_2_fasterer.pl 2018_day_11_example.txt  # 0.89 seconds
# Answer: 90,269,16  (total power 113)
# Answer: 232,251,12  (total power 119)
    

# time perl 2018_day_11_part_2_fasterer.pl 2018_day_11_input.txt    # 0.45 seconds
# Answer: 231,107,14  (total power 156)

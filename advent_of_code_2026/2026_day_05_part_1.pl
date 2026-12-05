my @button = <> =~ /\[(.*?)\]/g;
my @work = ( [0, 1] );
my %seen;
while( @work ){
    my($n, $step) = @{ shift @work };
    $seen{$n} = 1;
    push @work,
        map [ f($n, $_), $step+1 ],
        @button
        if $step <= 3;
}
sub f {
    my($n, $b) = @_;
    $b =~ /^\d$/         ? $n ? $n . $b : $b
   :$b =~ /^\*(\d)$/     ? $n * $1
   :$b =~ /^\/(\d)$/     ? int($n / $1)
   :$b =~ /^(\d)->(\d)$/ ? do{ my($f, $t) = ($1, $2); $n =~ s/$f/$t/gr }
   :$b eq 'oct'          ? sprintf("%o", $n)
   :$b eq 'bksp'         ? $n =~ s/.$//r || 0
                         : die "unknown button: $b"
}
printf "Answer: %d\n", eval join '+', keys %seen;

# time perl 2026_day_05_part_1.pl 2026_day_05_example.txt       # 0.005 seconds
# Answer: 4268

# time perl 2026_day_05_part_1.pl 2026_day_05_input.txt         # 0.006 seconds
# Answer: 25282

my @button = <> =~ /\[(.*?)\]/g;
my @work = ( 0 );
my %seen;
while( @work ){
    my $n = shift @work;
    push @work,
        grep $_ < 10000,
        map f($n, $_),
        @button
        if !$seen{$n}++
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

# time perl 2026_day_05_part_2.pl 2026_day_05_example.txt       # 0.049 seconds
# Answer: 35332647

# time perl 2026_day_05_part_2.pl 2026_day_05_input.txt         # 0.098 seconds
# Answer: 43083850

my @barcode = map /^\S+/ ? $& : die, <>;
printf "Answer: %d\n", eval join '+', map minin($_), @barcode;


sub minin {
    my @barcode = split//,shift;
    M:
    for my $m ( 1 .. @barcode ){
        my @mustbe;
        for my $pos ( 0 .. $#barcode ){
            next if $barcode[$pos] eq '?';
            my $i = $pos % $m;
            next M if $mustbe[$i] and $mustbe[$i] ne $barcode[$pos];
            $mustbe[$i] = $barcode[$pos];
        }
        return $m
    }
}

# time perl 2026_day_04_part_1.pl 2026_day_04_example.txt   # 0.005 seconds
# Answer: 16

# time perl 2026_day_04_part_1.pl 2026_day_04_input.txt     # 0.017 seconds
# Answer: 8142

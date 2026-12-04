my @barcode = map /^\S+/ ? $& : die, <>;
printf "Answer part 1: %d\n", eval join '+', map minin($_), @barcode;
printf "Answer part 2: %d\n", minin( join '', @barcode ); # minimum instructions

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

# time perl 2026_day_04_part_2.pl 2026_day_04_example2.txt   # 0.005 seconds
# Answer part 1: 31
# Answer part 2: 16

# time perl 2026_day_04_part_2.pl 2026_day_04_input.txt     # 0.177 seconds
# Answer part 1: 8142
# Answer part 2: 1799   <---

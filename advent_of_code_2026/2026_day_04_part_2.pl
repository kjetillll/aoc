use v5.10;
my @barcode = map /^\S+/ ? $& : die, <>;
say "Answer part 1: ", eval join '+', map minin($_), @barcode;
say "Answer part 2: ", minin( join '', @barcode );

sub minin {
    my $barcode = shift;
    M:
    for my $m ( 1 .. length $barcode ){
        my @mustbe;
        for my $pos ( 0 .. length($barcode)-1){
            my $char = substr $barcode, $pos, 1;
            next if $char eq '?';
            my $i = $pos % $m;
            next M if $mustbe[$i] and $mustbe[$i] ne $char;
            $mustbe[$i] = $char;
        }
        return $m
    }
}

# time perl 2026_day_04_part_2.pl 2026_day_04_example2.txt   # 0.005 seconds
# Answer part 1: 31
# Answer part 2: 16

# time perl 2026_day_04_part_2.pl 2026_day_04_input.txt     # 0.273 seconds
# Answer part 1: 8142
# Answer part 2: 1799   <---

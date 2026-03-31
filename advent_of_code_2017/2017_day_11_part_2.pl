my %dir = (
    n  => { dx =>  0, dy => -1 },
    ne => { dx =>  1, dy => -1 },
    se => { dx =>  1, dy =>  0 },
    s  => { dx =>  0, dy =>  1 },
    sw => { dx => -1, dy =>  1 },
    nw => { dx => -1, dy =>  0 },
);

my($x, $y) = (0, 0);
printf "Answer: %d\n",
    ( sort { $b <=> $a }
      map {
          $x += $dir{ $_ }{ dx };
          $y += $dir{ $_ }{ dy };
          hexdist( $x, $y )
      }
      <> =~ /\w+/g
    )[0];

sub hexdist {
    my($x, $y) = @_;
    abs(                            # manhattan distance of a hex grided manhattan...
        $x * $y >= 0                # both positive or both negative?
        ? $x + $y                   # if yes
        : $x**2 > $y**2 ? $x : $y   # if no, largest of x or y
    )
}

# time perl 2017_day_11_part_2.pl 2017_day_11_input.txt        # 0.011 seconds
# Answer: 1596

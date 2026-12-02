use v5.10; use strict; use warnings;

sub decomp {
    my($s,$so_far)=(@_,'');
    $s =~ s/^\w+//             ? decomp($s, $so_far . $&)
   :$s =~ s/^\((\d+)x(\d+)\)// ? decomp(substr($s, $1), $so_far . substr($s, 0, $1) x $2)
                               : $so_far
}
#say "Answer: ", length
    say decomp(<>);

# time perl 2016_day_09_part_1.pl 2016_day_09_input.txt       # 0.009 seconds
# Answer: 112830

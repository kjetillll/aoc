use v5.10;
my($width, $height) = (25, 6);
my @layer = map [/./g], <> =~ /.{@{[$width*$height]}}/g;
say map join('',map shift(@$_), @layer) =~ /^2*1/ ? '@' : ' ', 1..$width for 1..$height;

# time perl 2019_day_08_part_2.pl 2019_day_08_input.txt       # 0.011 seconds
# Answer:  CFCUG
#
#  @@  @@@@  @@  @  @  @@
# @  @ @    @  @ @  @ @  @
# @    @@@  @    @  @ @
# @    @    @    @  @ @ @@
# @  @ @    @  @ @  @ @  @
#  @@  @     @@   @@   @@@
  
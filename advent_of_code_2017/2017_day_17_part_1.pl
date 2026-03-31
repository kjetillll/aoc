my $inp = <> =~ /\d+/ ? $& : die;
my @buf = ( 0 );
my $pos = 1;
for( 1 .. 2017 ){
    splice @buf, $pos, 0, $_;
    ( $pos += 1 + $inp ) %= @buf;
    print "pos: $pos buf: @buf\n\n" if $ENV{VERBOSE};
}

printf "Answer: %d\n", "@buf" =~ /2017 (\d+)/ ? $1 : die;

# time perl 2017_day_17_part_1.pl 2017_day_17_example.txt    # 0.007 seconds
# Answer: 638

# time perl 2017_day_17_part_1.pl 2017_day_17_input.txt      # 0.007 seconds
# Answer: 1912

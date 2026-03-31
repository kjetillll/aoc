my $last = $ARGV[0] =~ /example/ ? 'e' : 'p';
my $str = join'', 'a' .. $last;
my @moves = map { s/^[sxp]//; [ $&, split '/' ] } <> =~ s/\n//gr =~ /[^,]+/g;

while( $str ne $str[0] ){
    push @str, $str;
    for( @moves ){
        my($op, $param1, $param2) = @$_;
        if( $op eq 's' ){
            $str = substr($str, -$param1)
                 . substr($str, 0, length($str) - $param1)
        }
        elsif( $op eq 'x' ){
            my $a = substr($str, $param1, 1);
            my $b = substr($str, $param2, 1);
            substr( $str, $param1, 1) = $b;
            substr( $str, $param2, 1) = $a;
        }
        elsif( $op eq 'p' ){
            my $a = index $str, $param1;
            my $b = index $str, $param2;
            substr( $str, $a, 1 ) = $param2;
            substr( $str, $b, 1 ) = $param1;
        }
    }
}

$ENV{VERBOSE} and print "times: ".@str."\n";
$ENV{VERBOSE} and print "@str\n";

printf "Answer: %s\n", $str[ 1_000_000_000 % @str];

# time VERBOSE=1 perl 2017_day_16_part_1.pl  2017_day_16_example.txt
# Answer: abcde

# time perl 2017_day_16_part_2.pl  2017_day_16_input.txt      # 0.24 seconds
# Answer: pogbjfihclkemadn

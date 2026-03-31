my $last = $ARGV[0] =~ /example/ ? 'e' : 'p';
my $str = join'', 'a' .. $last;
my @moves = <>=~s/\n//gr=~/[^,]+/g;
for(@moves){
    if( m,^s(\d+), ){
        $str =~ s/^(.*)(.{$1})$/$2$1/;
    }
    elsif( m,^x(\d+)/(\d+), ){
        my($a,$b)=map substr($str,$_,1), $1, $2;
        substr( $str, $1, 1) = $b;
        substr( $str, $2, 1) = $a;
    }
    elsif( m,p(.)/(.), ){
        my($a,$b)=($1,$2);
        $str =~ s/^(.*)$a(.*)$b(.*)/$1$b$2$a$3/ or
        $str =~ s/^(.*)$b(.*)$a(.*)/$1$a$2$b$3/ or die
    }
    else{ die "ERR: $_" }
    print "str: $str\n" if $ENV{VERBOSE};
}
print "Answer: $str\n";

# time VERBOSE=1 perl 2017_day_16_part_1.pl  2017_day_16_example.txt
# Answer: baedc

# time perl 2017_day_16_part_1.pl  2017_day_16_input.txt      # 0.038 seconds
# Answer: pkgnhomelfdibjac

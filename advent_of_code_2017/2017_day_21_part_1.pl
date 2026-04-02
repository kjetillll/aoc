#same 2017_day_21_part_1.pl
#and  2017_day_21_part_2.pl

use strict; use warnings;

my $str = <<'' =~ s/\n//gr;
.#.
..#
###

my $iterations = $ARGV[0] =~ /example/ ?  2 : 18;

my %rule = map { map s|/|\n|gr, ( /\S+/g )[0,2] } <>;
my %apply_rule_memoize;

sub apply_rule {
    my $blk_str = shift;
    $apply_rule_memoize{ $blk_str } //= do {
        my $ret;
        my $s = $blk_str;
        my $w = sqrt length $s;
        $s = join "\n", $s =~ /.{$w}/g;
        for( 1 .. 4 * 2 ){
            $ret = $rule{ $s } and last;
            $s = rotate_cw( $s ); #clockwise
            $s = flip_h( $s ) if $_ == 4;
        }
        $ret =~ s/\n//gr
    }
}

sub rotate_cw {my@l=reverse split/\n/,pop;my@r;my$i=0;while(length$l[0]){s/^.//,$r[$i].=$&for@l;$i++}join"\n",@r}
sub flip_h {join"\n",reverse split"\n",$_[0]}

sub str2blk {
    my $s = shift;
    my @b;
    my $len = length $s;
    my $sqrt_len = sqrt $len;
    my $w = 2 + $sqrt_len % 2;
    my $bw = $sqrt_len / $w;
    my $c = 0;
    my $o = -$w;
    $b[ int( $c / $sqrt_len ) * $bw  +  $c++ % $bw ] .= substr($s, $o, $w) while ( $o += $w ) < $len;
    @b;
}

sub blk2str {
    my @blk = @_;
    my $bw = sqrt @blk;
    my $w = sqrt length $blk[0];
    my @blk_2d;
    my $r = 0;
    for( @blk ){
        push @blk_2d, [] if $r++ % $bw == 0;
        push @{ $blk_2d[-1] }, $_;
    }
    my $s = '';
    for my $row ( @blk_2d ){
        for( 1 .. $w ){
            for( @$row ){
                $s .= substr $_, 0, $w;
                substr($_, 0, $w) = '';
            }
        }
    }
    $s    
}

sub prs {
    my $s = shift;
    my $w = sqrt length $s;
    for( 1 .. $w ){ print $s =~ s/^.{$w}// ? $& : die; print"\n" }
}

my @pix = ( $str=~y/#/#/);
sub info {
    my($str, $i) = @_;
    printf "iteration: %2d   str len: %7d   pixels_on: %7d   memoized: %2d\n",
        $i, length($$str), $pix[$i]//0, 0+keys(%apply_rule_memoize);
}

info(\$str, 0);

for my $i ( 1 .. $iterations ){
    $str = blk2str( map apply_rule( $_ ), str2blk( $str ) );
    $pix[$i] = $str =~ y/#/#/;
    info(\$str, $i);
    $ENV{VERBOSE} and prs($str);
}
if($iterations==2){ #example
    print "Answer example: $pix[2]\n";
}
else{
    print "Answer part 1: $pix[5]\n";
    print "Answer part 2: $pix[18]\n";
}

__END__

time perl 2017_day_21_part_2.pl 2017_day_21_example.txt
Answer example: 12

time perl 2017_day_21_part_2.pl 2017_day_21_input.txt         # 1.27 seconds
iteration:  0   str len:       9   pixels_on:       0   memoized:  0
iteration:  1   str len:      16   pixels_on:       5   memoized:  1
iteration:  2   str len:      36   pixels_on:      22   memoized:  5
iteration:  3   str len:      81   pixels_on:      47   memoized: 11
iteration:  4   str len:     144   pixels_on:      64   memoized: 16
iteration:  5   str len:     324   pixels_on:     179   memoized: 20
iteration:  6   str len:     729   pixels_on:     424   memoized: 22
iteration:  7   str len:    1296   pixels_on:     568   memoized: 23
iteration:  8   str len:    2916   pixels_on:    1612   memoized: 23
iteration:  9   str len:    6561   pixels_on:    3799   memoized: 23
iteration: 10   str len:   11664   pixels_on:    5122   memoized: 23
iteration: 11   str len:   26244   pixels_on:   14528   memoized: 23
iteration: 12   str len:   59049   pixels_on:   34168   memoized: 23
iteration: 13   str len:  104976   pixels_on:   46133   memoized: 23
iteration: 14   str len:  236196   pixels_on:  130825   memoized: 23
iteration: 15   str len:  531441   pixels_on:  307431   memoized: 23
iteration: 16   str len:  944784   pixels_on:  415321   memoized: 23
iteration: 17   str len: 2125764   pixels_on: 1177630   memoized: 23
iteration: 18   str len: 4782969   pixels_on: 2766750   memoized: 23
Answer part 1: 179
Answer part 2: 2766750

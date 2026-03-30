while(<>){
    my($p, $w, @lst) = /\w+/g;
    $is_in_list{$_}++ for @lst;
    $lst{$p} = \@lst;
    $w{$p} = $w;
}

sub wa {
    my $p = shift;
    my @wa = map wa($_), @{ $lst{$p} };
    my %freq;
    $freq{$_}++ for @wa;
    for( grep $freq{ $wa[$_] } == 1, 0 .. $#wa ){
        my $delta = ( $wa[$_] - $wa[ ($_+1) % @wa ] );
        my $riktig_w = $w{ $lst{$p}[$_] } - $delta; #juster gammel vekt med diff
        print "Answer: $riktig_w\n";
        exit;
    }
    eval join '+', $w{$p}, @wa;
}

my $bottom = (grep !$is_in_list{$_}, keys %lst)[0];

print "bottom program: $bottom\n";

wa( $bottom );


# time perl 2017_day_07_part_2.pl  2017_day_07_input.txt     # 0.009 seconds
# Answer: 391

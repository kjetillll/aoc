my %claim;
my %overlap;
my @id;
while( <> ){
    my( $id, $l, $t, $w, $h ) = /\d+/g;
    push @id, $id;
    for my $x ( $l .. $l + $w - 1 ){
    for my $y ( $t .. $t + $h - 1 ){
        my $c_id = $claim{ $x, $y };
        if( defined $c_id){
            @overlap{ $c_id, $id  } = (1, 1)
        }
        else {
            $claim{ $x, $y } = $id
        }
    }}
}
printf "Answer: %d\n", ( grep ! $overlap{ $_ }, @id )[ 0 ];


# time perl 2018_day_03_part_2.pl  2018_day_03_input.txt    # 0.415 seconds
# Answer: 658

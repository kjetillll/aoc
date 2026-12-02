my @id = map [ split// ], <>;

for my $i ( 0   ..   @id - 2 ){
    my $id_i = $id[ $i ];
    my $len = @$id_i;
    
    J:
    for my $j ( $i + 1   ..   @id - 1 ){
        my $id_j = $id[ $j ];
        my $diff_index;
        for( 0 .. $len-1 ){
            if( $$id_i[$_] ne $$id_j[$_] ) {
                next J if defined $diff_index;
                $diff_index = $_;
            }
        }
        next if not defined $diff_index;
        $$id_i[ $diff_index ] = '';
        print "Answer: " . join('', @$id_i) . "\n";
        exit;
    }
}

# time perl 2018_day_02_part_2.pl  2018_day_02_input.txt     # 0.016 seconds
# Answer: ymdrchgpvwfloluktajxijsqb

my $is_example = $ARGV[0] =~ /example/;
while(<>){
    my($lst, $expected) = reverse( /\d+/g );
    $cap = $is_example ? 5 : length($lst);
    substr($lst,$cap) = '';
    $ENV{VERBOSE} and print "Find: $lst\n";
    my($s, $e1, $e2, $i) = (37, 0, 1, 0);
    while(1){
        my $ed1 = substr $s, $e1, 1;
        my $ed2 = substr $s, $e2, 1;
        $s .= $ed1 + $ed2;
        if( ++$i % 100 == 0){
            $ENV{VERBOSE} and $i % 1e3 == 0 and print length($s),"\r";
            if( substr($s, -200) =~ /$lst/ and $s =~ /$lst/){
                my $before = length $`;
                printf "Answer: %d        %s\n",
                    $before,
                    ! defined $expected ? '' : $expected == $before ? 'ok' : 'ERROR';
                last;
            }
        }
        ( $e1 += 1 + $ed1 ) %= length $s;
        ( $e2 += 1 + $ed2 ) %= length $s;
    }
}

# time VERBOSE=0 perl 2018_day_14_part_2.pl 2018_day_14_example.txt  # 0.008 seconds
# Answer: 9        ok
# Answer: 5        ok
# Answer: 18        ok
# Answer: 2018        ok

    
# time VERBOSE=1 perl 2018_day_14_part_2.pl 2018_day_14_input.txt    # 5.57 seconds
# Answer: 20258123

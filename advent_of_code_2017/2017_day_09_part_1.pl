while( chomp( my $inp = <> ) ){
    $inp =~ s/!.//g;
    $inp =~ s/<.*?>//g;
    printf "%-60s     ", $inp if $ENV{VERBOSE};
    my $level = 0;
    my $score = 0;
    for( $inp =~ /./g){
        if(/\{/){
            $level++;
            $score += $level;
        }
        elsif( /\}/ ){
            $level--
        }
    }
    print "Answer: $score\n";
}

# VERBOSE=1 perl 2017_day_09_part_1.pl 2017_day_09_example.txt
# Answer: 1 6 5 16 1 9 9 3
    
# time perl 2017_day_09_part_1.pl 2017_day_09_input.txt     # 0.007 seconds
# Answer: 10616

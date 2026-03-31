while( <> ){
    printf "%-60s         ", s/\n//r if $ENV{VERBOSE};
    my $garbage = 0;
    s/!.//g;
    s/<(.*?)>/ $garbage += length($1); ''/ge;
    print "Answer: $garbage\n";
}

# time perl 2017_day_09_part_2.pl 2017_day_09_example_part_2.txt
# Answer: 0 17 3 2 0 0 10

# time perl 2017_day_09_part_2.pl 2017_day_09_input.txt     # 0.006 seconds
# Answer: 5101

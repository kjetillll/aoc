while( <> ){
    my($from, @to) = /\d+/g;
    $pipe{ $from } = \@to;
}
my $grupper = 0;
while( keys %pipe ){
    my @work = ( keys %pipe )[0];
    my %in_group;
    push @work, grep !$in_group{ $_ }++, @{ $pipe{ shift @work } } while @work;
    delete @pipe{ keys %in_group };
    $grupper++;
    printf "gruppe %d: %d programmer     %s\n", $grupper, 0+keys(%in_group), join(',',sort {$a<=>$b} keys %in_group) if $ENV{VERBOSE};
}
print "Answer: $grupper\n";


# time perl 2017_day_12_part_2.pl  2017_day_12_example.txt
# Answer: 2
    
# time perl 2017_day_12_part_2.pl  2017_day_12_input.txt      # 0.010 seconds
# Answer: 189

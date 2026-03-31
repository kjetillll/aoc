while(<>){
    my($from, @to) = /\d+/g;
    $pipe{ $from } = \@to;
}
my @work = ( 0 );
my %in_group;
push @work, grep !$in_group{ $_ }++, @{ $pipe{ shift @work } } while @work;
printf "Answer: %d\n", 0 + keys %in_group;


# time perl 2017_day_12_part_1.pl  2017_day_12_example.txt
# Answer: 6
    
# time perl 2017_day_12_part_1.pl  2017_day_12_input.txt      # 0.009 seconds
# Answer: 130

use List::Util 'min';

my @inp = map [ /\d+/g ], <>;

while( @inp > 1 ){
    my %count;
    for( @inp ){
        my($from, @to) = @$_;
        for( @to ){
            $count{$_}++;
            $count{$from}++;
        }
    }
    my $least = min values %count;
    @inp = grep $count{$$_[0]} > $least, @inp;
    $_ = [ grep $count{$_} > $least, @$_ ] for @inp;
}
print "Answer: $inp[0][0]\n";

# time perl 2026_day_06_part_1.pl 2026_day_06_example.txt      # 0.008 seconds
# Answer: 6

# time perl 2026_day_06_part_1.pl 2026_day_06_input.txt        # 0.058 seconds
# Answer: 1631

my @rec = map [@$_[-2,-1]], map [/\d+|falls|wakes/g], sort <>;
my( $guard, %min, %sleep, $start, $stop );

for( @rec ){
    my( $min, $last ) = @$_;
    if($last =~ /\d/){
        $guard = $last;
    }
    elsif($last eq 'falls'){
        $start = $min;
    }
    elsif($last eq 'wakes'){
        $stop = $min;
        $min{ $guard }{ $_ }++, $sleep{ $guard }++ for $start .. $stop-1;
    }
}

my $id_sleepiest = has_max( \%sleep );
my $sleepiest_minute = has_max( $min{$id_sleepiest} );
printf "Answer: %d\n", $id_sleepiest * $sleepiest_minute;

sub has_max {
    my $h = shift;
    my($max, $key);
    !defined($max) || $$h{$_} > $max and ($key, $max) = ($_, $$h{$_}) for sort keys %$h;
    $key
}

# time perl 2018_day_04_part_1.pl  2018_day_04_input.txt    # 0.008 seconds
# Answer: 3212

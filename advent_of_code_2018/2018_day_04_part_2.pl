my @rec = map [@$_[-2,-1]], map [/\d+|falls|wakes/g], sort <>;
my( $guard, %count, $start, $stop );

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
        $count{ $guard, $_ }++ for $start .. $stop-1;
    }
}

my( $max_guard, $max_minute ) = split $;, has_max( \%count );
printf "Answer: %d\n", $max_guard * $max_minute;
    
sub has_max {
    my $h = shift;
    my($max, $key);
    !defined($max) || $$h{$_} > $max and ($key, $max) = ($_, $$h{$_}) for sort keys %$h;
    $key
}

# time perl 2018_day_04_part_2.pl  2018_day_04_input.txt    # 0.008 seconds
# Answer: 4966

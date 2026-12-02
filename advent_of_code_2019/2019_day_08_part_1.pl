my($width, $height) = (25, 6);
my $pixels = $width * $height;
my @layers = <> =~ /.{$pixels}/g;
my $layer_min_zero = (sort {$$a[1] <=> $$b[1] } map [$_, s/0/0/g], @layers)[0][0];
printf "Answer: %d\n",   ($layer_min_zero =~ s/1/1/g)
                       * ($layer_min_zero =~ s/2/2/g);

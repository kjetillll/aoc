my $str = <> =~ s/\n//r;
my $regex = join '|', map { ( "$_\u$_", "\u$_$_" ) } 'a' .. 'z';
1 while $str =~ s/$regex//g;
print "$str\n";
printf "Answer: %d\n", length $str;

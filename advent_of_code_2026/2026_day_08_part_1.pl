my($str, $start, $len) = "@{[<>]}" =~ /:\s+(\w+)/g;
my $step = 1;
$str .= reverse substr $str, $step-1, $step++ while length($str) < $start + $len;
printf "Answer: %s\n", substr $str, $start-1, $len;


# time perl 2026_day_08_part_1.pl  2026_day_08_example.txt       # 0.005 seconds
# Answer: dceacbed

# time perl 2026_day_08_part_1.pl  2026_day_08_input.txt         # 0.005 seconds
# Answer: dfkhtpfbdhtpvkpf

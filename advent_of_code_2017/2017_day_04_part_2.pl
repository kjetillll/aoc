printf "Answer: %d\n", 0 + grep {
    s{ \w+ }{ join('',sort $& =~ /./g) }gex;
    !/\b(\w+)\b.*\b\1\b/
} <>

# perl 2017_day_04_part_2.pl 2017_day_04_input.txt    # Answer: 265

printf "Answer: %d\n", ( sort { $b <=> $a } map {
    s{\w+}{
      my $token = $&;
      $token eq 'inc' ? '+='
     :$token eq 'dec' ? '-='
     :$token eq 'if'  ? 'if'
     :$token =~ /\d/  ? $token
     :                  "\$reg{'$token'}"
    }xeg;
    eval;
    ( sort { $b <=> $a } values %reg )[0]
}
<>
)[0]


# time perl 2017_day_08_part_2.pl 2017_day_08_input.txt    # 0.019 seconds
# Answer: 9819

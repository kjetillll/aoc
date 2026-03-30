while(<>){
    s{\w+}{
      my $token = $&;
      $token eq 'inc' ? '+='
     :$token eq 'dec' ? '-='
     :$token eq 'if'  ? 'if'
     :$token =~ /\d/  ? $token
     :                  "\$reg{'$token'}"
    }xeg;
    eval
}

printf"Answer: %d\n", (sort{$b<=>$a}values%reg)[0]


# time perl 2017_day_08_part_2.pl 2017_day_08_input.txt     # 0.017 seconds
# Answer: 8022

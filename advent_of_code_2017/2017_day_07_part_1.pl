while( <> ){
    my($p, $w, @lst) = /\w+/g;
    $has_list{ $p }++ if @lst;
    $is_in_list{ $_ }++ for @lst;
}
printf "Answer: %s\n", grep !$is_in_list{ $_ }, keys %has_list;

# time perl 2017_day_07_part_1.pl  2017_day_07_input.txt     # 0.007 seconds
# Answer: gmcrj
#
# https://adventofcode.com/2017/day/7

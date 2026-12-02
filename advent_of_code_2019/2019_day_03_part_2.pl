my @wire = map [/\w+/g], <>;

my(%grid, $min_sum_steps);
my %dx = qw(R 1  L -1  D 0  U  0);
my %dy = qw(R 0  L  0  D 1  U -1);
my $wire_id = 0;
for(@wire){
    my($x, $y, $steps) = (0, 0, 0);
    for(@$_){
        my($dir, $len) = /([RULD])(\d+)/ or die;
        for( 1 .. $len ){
            $x += $dx{$dir};
            $y += $dy{$dir};
            $steps++;
            $grid{$x,$y}[$wire_id] ||= $steps;
        }
    }
    $wire_id++;
}

printf "Answer: %d\n", (
    sort { $a <=> $b }
    map $$_[0] + $$_[1],
    grep $$_[0] * $$_[1],
    values %grid
   )[0];

# time perl 2019_day_03_part_2.pl 2019_day_03_input.txt      # 0.467 seconds
# Answer: 27306

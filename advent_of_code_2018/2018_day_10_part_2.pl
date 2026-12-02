use List::Util qw(min max);
my @p = map[/-?\d+/g],<>;
my($area_last, $sec);
while(++$sec){
    my($minx,$maxx,$miny,$maxy)=(9e9,-9e9,9e9,-9e9);
    for(@p){
        $$_[0] += $$_[2];
        $$_[1] += $$_[3];
        $minx = $$_[0] if $$_[0] < $minx;
        $maxx = $$_[0] if $$_[0] > $maxx;
        $miny = $$_[1] if $$_[1] < $miny;
        $maxy = $$_[1] if $$_[1] > $maxy;
    }
    my $area = ($maxx - $minx) * ($maxy - $miny);
    $ENV{VERBOSE} and print "------------- minx-maxx: $minx - $maxx    miny-maxy: $miny - $maxy   area: $area\n";
    last if $area > $area_last and defined $area_last;
    $area_last = $area;
}
$$_[0]-=$$_[2], $$_[1]-=$$_[3] for @p;
my %grid; $grid{$$_[0], $$_[1]} = '#' for @p;
print gridstr(%grid), "\n";
printf "Answer: %d\n", $sec - 1;

sub gridstr {
    my %grid=@_;
    my $minx = min map { /$;/; $` } keys %grid;
    my $maxx = max map { /$;/; $` } keys %grid;
    my $miny = min map { /$;/; $' } keys %grid;
    my $maxy = max map { /$;/; $' } keys %grid;
    my $str='';
    for my $y ($miny..$maxy){
    for my $x ($minx..$maxx){
        $str.=$grid{$x,$y}//'.';
    }$str.="\n"}
    $str
}

__END__

time perl 2018_day_10_part_1.pl 2018_day_10_example.txt     # 0.009 seconds
#...#..###
#...#...#.
#...#...#.
#####...#.
#...#...#.
#...#...#.
#...#...#.
#...#..###
Answer: 3


time perl 2018_day_10_part_1.pl 2018_day_10_input.txt       # 0.71 seconds
#####...#####...#....#..#....#..#....#..######..######..#####.
#....#..#....#..##...#..##...#..#....#..#............#..#....#
#....#..#....#..##...#..##...#...#..#...#............#..#....#
#....#..#....#..#.#..#..#.#..#...#..#...#...........#...#....#
#####...#####...#.#..#..#.#..#....##....#####......#....#####.
#..#....#.......#..#.#..#..#.#....##....#.........#.....#..#..
#...#...#.......#..#.#..#..#.#...#..#...#........#......#...#.
#...#...#.......#...##..#...##...#..#...#.......#.......#...#.
#....#..#.......#...##..#...##..#....#..#.......#.......#....#
#....#..#.......#....#..#....#..#....#..#.......######..#....#
Answer: 10946

my @wire = map [/\w+/g], <>;

my(%grid, $min_mandist);
my %dx = qw(R 1  L -1  D 0  U  0);
my %dy = qw(R 0  L  0  D 1  U -1);
my $wire_no = 1;
for(@wire){
    my($x, $y) = (0, 0);
    for(@$_){
        my($dir, $len) = /([RULD])(\d+)/ or die;
        for( 1 .. $len ){
            $x += $dx{$dir};
            $y += $dy{$dir};
            $grid{$x,$y} |= $wire_no;
            if( $grid{$x,$y} == 3 ){
                my $mandist = abs($x) + abs($y);
                $min_mandist = $mandist if !defined($min_mandist) or $mandist < $min_mandist;
            }
        }
    }
    $wire_no <<= 1;
}
print "Answer: $min_mandist\n";

# time perl 2019_day_03_part_1.pl 2019_day_03_input.txt      # 0.262 seconds
# Answer: 293

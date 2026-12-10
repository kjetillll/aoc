use v5.10; use strict; use warnings; use List::Util qw(min max);
my $vb = $ENV{VERBOSE};
my @inp = map [ /\d+/g ], <>;
say "inp count: ".@inp if $vb;

my %ne;     #key: ID, value: arrayref to neigbours IDs
for( @inp ){
    my($from, @to) = @$_;
    for( @to ){
        push @{ $ne{$_} }, $from;
        push @{ $ne{$from} }, $_;
    }
}
print srlzv(\%ne,'ne','',1);

my $corner = min( grep @{$ne{$_}}==2, keys %ne ); #could start with any corner, but start with lowest id to be deterministic
my %coord = ( $corner => {x=>0, y=>0} ); #marks first corner at x,y = 0,0
my %occ; $occ{0,0} = $corner;   #occupied at 0,0 is the first corner
my($x,$y, $dir) = (0, 0, 0);    #walking $dir
my @dir = ( {dx=>1,dy=>0}, {dx=>0,dy=>1}, {dx=>-1,dy=>0}, {dx=>0, dy=>-1} ); #delta x and y for direction 0-3
print srlzv(\%coord,'coord','',1);

sub mn { 0 + grep $coord{$_}, @{ $ne{ pop() } } } #count of marked neighbours

my $pos = $corner; #start walk from first corner
while( # to find the next walk position (cell id) pick the unmarked neigbour of the last pos
       # with the lowest neighbour count, and if equal the one with highest number of marked neighbours
    $pos =
    ( sort { ( @{$ne{$a}} - mn($a) / 10 ) <=>
             ( @{$ne{$b}} - mn($b) / 10 )     }
      grep !$coord{$_},
      @{ $ne{$pos} }
    )[0]
){
    say "pos: $pos   dir: $dir   x: $x   y: $y" if $vb;
    if( @{ $ne{$pos} } <= 3 ){       #<=3 neighbours means edge or corner
        $x += $dir[$dir]{dx};        #step delta-x in current direction
        $y += $dir[$dir]{dy};        #step delta-y in current direction
        $dir++ if @{$ne{$pos}} == 2; #found corner, only 2 neighbours, so turn right
    }
    else{
        my @unc = map $coord{$_}, grep $coord{$_}, @{ $ne{$pos} }; #usable neighbours coord are those of the neighbours that have coords
        print srlzv(\@unc,'unc');
        die "ERROR: ".srlzv(\@unc,'unc').grid()."\n".srlzv($ne{$pos},"neig_$pos") if @unc < 2;
        my($minx, $maxx) = ( min( map $$_{x}, @unc ), max( map $$_{x}, @unc ) );
        my($miny, $maxy) = ( min( map $$_{y}, @unc ), max( map $$_{y}, @unc ) );
        for my $yy ($miny..$maxy){
        for my $xx ($minx..$maxx){
            ($x, $y) = ($xx, $yy) if not $occ{$xx, $yy}; #scan neighbourhood and pick the unoccupied cell
        }}
    }
    $coord{$pos} = {x=>$x,y=>$y};
    $occ{$x, $y} = $pos;
}
print srlzv(\%coord,'coord','',1);
print srlzv(\%occ,'occ','',1);
say grid() if $vb;


# realizing we dont need to transpose, rotate, flip and such, just find the ratios of the ID2026 x,y along the line
# between ID1 and ID2 and apply those ratios on the coordinates introdused in the task description (inter-/extrapolate)

my $x2026 = $coord{2026}{x};
my $y2026 = $coord{2026}{y};
my $ratio_1_2_x = ratio($x2026, $coord{1}{x}, $coord{2}{x});
my $ratio_1_2_y = ratio($y2026, $coord{1}{y}, $coord{2}{y});
#the 56,35 coords in the challenge for ID 3 is not needed info, need only two ID 1 and 2
#problem: if ID1 and ID2 has the same x or the same y, swap with ID3, corner case not handled: same x for ID1 and ID2, same y for ID1 and ID3, 90 deg upright triangle...
say "ratio x,y: $ratio_1_2_x, $ratio_1_2_y" if $vb;

say "Answer: ", join ",", along($ratio_1_2_x, 47, 29),
                          along($ratio_1_2_y, 30, 59);
sub ratio { my($x, $from, $to) = @_; ( $x - $from ) / ($to - $from) }
sub along { my($ratio, $from, $to) = @_; $from + $ratio * ($to - $from) }
sub col { require Term::ANSIColor; Term::ANSIColor::color(shift) }
sub srlz { require Acme::Tools ? Acme::Tools::srlz(@_) : '' }
sub srlzv{ $vb > 1 ? srlz(@_) : '' }
sub grid {
    my $grid = '';
    my @k = keys%occ;
    my @x = map/$;/?$`:die,@k;
    my @y = map/$;/?$':die,@k;
    my($minx,$maxx,$miny,$maxy) = (min(@x),max(@x),min(@y),max(@y));
    for my $y ($miny .. $maxy){
    for my $x ($minx .. $maxx){
        $grid .= sprintf"%5s", $occ{$x,$y}//'';
    } $grid .= "\n" }
    $grid =~ s/\b(1|2|3|2026)\b/col('red') . $& . col('reset')/ger;
}

# time VERBOSE=0 perl 2026_day_06_part_1.pl 2026_day_06_input.txt        #  0.020 seconds
# Answer: 33,50

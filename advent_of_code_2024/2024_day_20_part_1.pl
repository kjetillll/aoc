use v5.10; use List::Util qw(sum uniq); use Acme::Tools qw(ansicolor cart);
my($x,$y,%grid)=(0,0); while(<>){ $grid{$x++,$y} = $_ for /./g; $y++; $x=0 } #read input
my @x=sort{$a<=>$b}uniq(map/^\d+/?$&:die,keys%grid);
my @y=sort{$a<=>$b}uniq(map/\d+$/?$&:die,keys%grid);
my($w,$h)=(0+@x,0+@y);
showgrid();
my($sx,$sy)=(grep$grid{$_} eq 'S',keys%grid)[0]=~/\d+/g;
my($ex,$ey)=(grep$grid{$_} eq 'E',keys%grid)[0]=~/\d+/g;
say"sx: $sx   sy: $sy   ex: $ex   ey: $ey";
sub showgrid{my%gr=@_?@_:%grid;for$y(@y){for$x(@x){print$gr{$x,$y}//'_'}print"\n"}1}
my @dir = ([1,0],[0,1],[-1,0],[0,-1]);

my($step,%run)=mazerun(1);

for(keys%run){
    my($x,$y)=/\d+/g;
    for(@dir){
        my($gx,$gy) = ($x +   $$_[0], $y +   $$_[1]);
        my($rx,$ry) = ($x + 2*$$_[0], $y + 2*$$_[1]);
        $ch{$gx,$gy}='C' if $grid{$gx,$gy} eq '#' and $run{$rx,$ry};
    }
}
show(\%grid,\%run);


my @ch=keys%ch;

for(0..$#ch){
    $|=print "cheat no $_ of ".@ch."             runtime: ".(time-$^T)."s\r";

    $grid{$ch[$_]}=~s/\#/./ or die;

    my($step_now)=mazerun(0);

    my$save=$step-$step_now;
    next if!$save;
    push @cheats,$save;
    $grid{$ch[$_]}=~s/\./#/ or die;
}
say "mazerun, steps: $step   runlen: ".keys(%run)."   cheat posibilities: ".keys%ch;

sub mazerun {
    my $return_run=shift;
    my @work=([$sx,$sy,0,0]);
    my %steps;
    my %stepsc;
    while(@work){
        my($wx,$wy,$step,$cheats_left,$run)=@{shift@work};
        my $g=$grid{$wx,$wy};
        next if !defined$g;
        next if $g eq '#';
        $run.=" $wx$;$wy";
        return ($step,map{$_=>1}split/ /,$run) if $g eq 'E' or $step>9922 and say"#work: ".@work;
        next if  $step >= ($steps{$wx,$wy}//9e9);
        $steps{$wx,$wy}=$step;
        if($return_run){ push@work,map [ $wx+$$_[0], $wy+$$_[1], $step+1, $cheats, $run ], @dir }
        else           { push@work,map [ $wx+$$_[0], $wy+$$_[1], $step+1, $cheats       ], @dir }
    }
}

sub freq{my%f;@f{$_}++for@_;%f}
sub show{
    my($gr,$be)=@_;
    my%g=%grid;
    $g{$_}=~s/./ansicolor("¤b$&¤¤")/eg for keys%ch;
    $g{$_}=~s/\./ansicolor("¤g*¤¤")/eg for keys%$be;
    $g{$_}=~s/\#/ansicolor("¤rC¤¤")/eg for keys%$be;
    showgrid(%g);
    say"end: @end   count: ".@end;
    1;
}

my %c = freq(@cheats);
say "There are $c{$_} cheats that save $_ picoseconds." for sort{$a<=>$b}keys%c;
for my $limit (1, 100){
    my $ans=0; $_>=$limit and $ans += $c{$_} for sort{$a<=>$b}keys%c;
    say "Answer: $ans cheats saves at least $limit picoseconds";
}

# Answer: 1518 cheats saves at least 100 picoseconds  # 3 min 6 sec

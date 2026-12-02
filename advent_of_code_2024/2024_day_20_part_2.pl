#use strict; use warnings; no warnings 'recursion';
use v5.10;
use Acme::Tools qw(cart ansicolor);
use List::Util qw(sum uniq);

my($x,$y,%grid)=(0,0); while(<>){ $grid{$x++,$y} = $_ for /./g; $y++; $x=0 } #read input
my @x=sort{$a<=>$b}uniq(map/^\d+/?$&:die,keys%grid);
my @y=sort{$a<=>$b}uniq(map/\d+$/?$&:die,keys%grid);
my($w,$h)=(0+@x,0+@y);
showgrid();
my($sx,$sy)=(grep$grid{$_} eq 'S',keys%grid)[0]=~/\d+/g;
sub showgrid{my%gr=@_?@_:%grid;for$y(@y){for$x(@x){print$gr{$x,$y}//'_'}print"\n"}1}

my($step,$run,%steps) = mazerun(); my %run=%$run;

show(\%grid,\%run);

my $scan = $ENV{SCAN} // 20; # manhattan distance, grid distance, default 20
my @scan = grep 2 <= $$_[2] && $$_[2] <= $scan,
           map[@$_,sum(map abs(),@$_)],
           cart( ( [ -$scan .. $scan ] ) x 2 );
for( keys %run ){ #fastest track through maze from S to E without cheat
    print ++$r," av ".keys(%run)."\r";
    my($x,$y)=/\d+/g;
    for(@scan){
        my($dx,$dy,$cheatdist) = @$_;
        my($cx,$cy) = ($x+$dx, $y+$dy);
        next if $grid{$cx,$cy} !~ /\.|E/;
        my $save = $steps{$cx,$cy} - $steps{$x,$y} - $cheatdist;
        push @cheats, $save if $save > 0;
    }
}

my %c = freq(@cheats);
print "There are $c{$_} cheats that save $_ picoseconds.\n" for sort { $a<=>$b } keys %c;
for my $limit (1, 50, 100){
    my $ans=0; $_>=$limit and $ans += $c{$_} for sort{$a<=>$b}keys%c;
    say "Answer: $ans cheats saves at least $limit picoseconds  ".($limit==100?"<--":"");
}

sub mazerun {
    my %steps;
    my @work = ( [$sx, $sy, 0, ""] );
    while(@work){ #bfs
        my($wx,$wy,$step,$run) = @{ shift @work };
        my $g = $grid{$wx,$wy};
        next if $g eq '#';
        next if exists $steps{$wx,$wy};
        $run.=" $wx$;$wy";
        $steps{$wx,$wy} = $step;
        return (
            $step,
            { map {$_=>1} $run =~ /\S+/g },
            %steps
            ) if $g eq 'E';
        push@work, map [ $wx+$$_[0], $wy+$$_[1], $step+1, $run ], [1,0], [0,1], [-1,0], [0,-1];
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


__END__

time perl 2024_day_20_part_2.pl 2024_day_20_input.txt  # 5.4 sec
Answer: 1032257 cheats saves at least 100 picoseconds 

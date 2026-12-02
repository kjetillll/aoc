use strict; use warnings; use v5.10; use List::Util qw(sum); #use Term::ANSIColor; use Acme::Tools;

my @pos = map [ /-?\d+/g ], <>;
my @vel = ([0,0,0], [0,0,0], [0,0,0], [0,0,0]);
my $steps = 0;
my($V, $S) = map $ENV{$_} // 0, qw(VERBOSE STEPS);

sub energy {
    sum map { my $m = $_; sum( map abs( $pos[$m][$_] ), 0..2)
                        * sum( map abs( $vel[$m][$_] ), 0..2) } 0..3
}

sub info {
    my $p = '<x=%3d, z=%3d, z=%3d>';
    $V > 1 and say "After $steps steps:";
    $V > 1 and say join"\n",map sprintf("pos=$p, vel=$p", @{$pos[$_]}, @{$vel[$_]}), 0..3;
    $V > 0 and say "Sum of total energy: ", energy(), "\n";
}

info();

while( ++$steps <= ($S || 1000) ){
    for my $m1 (0..3){ for my $m2 (0..3){ for(0..2){
        $vel[$m1][$_] += $pos[$m2][$_] <=> $pos[$m1][$_];
    }}}

    for my $m (0..3){
        $pos[$m][$_] += $vel[$m][$_] for 0..2;
    }
    info();
}
say "Answer: ", energy();

# time VERBOSE=2 STEPS=100 perl 2019_day_12_part_1.pl 2019_day_12_example_2.txt    # 1940

# time VERBOSE=0 perl 2019_day_12_part_1.pl 2019_day_12_input.txt                  # 0.016 seconds
# Answer: 12351

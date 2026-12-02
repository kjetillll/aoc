use strict; use warnings; use v5.10; use List::Util qw(min max); use Term::ANSIColor;

sub new_robot {
    my %program; @program{ 0 .. $#_ } = @_;
    my($pos, $rel_base) = (0, 0);
    sub {
        my $input = shift;
        while(1){
            my($op, $instr1, $instr2, $instr3) = @program{ $pos .. $pos+3 };
            my($mode3, $mode2, $mode1) = ( int$op/1e4, int$op%1e4/1e3, int$op%1e3/1e2);
            $op %= 100;
            my $addr1 = $mode1 < 2 ? $instr1 : $instr1 + $rel_base;
            my $addr2 = $mode2 < 2 ? $instr2 : $instr2 + $rel_base;
            my $addr3 = $mode3 < 2 ? $instr3 : $instr3 + $rel_base;
            my $val1 = $mode1 == 1 ? $instr1 : $program{ $addr1 } // 0;
            my $val2 = $mode2 == 1 ? $instr2 : $program{ $addr2 } // 0;
            if   ( $op == 1 ){ $pos += 4; $program{ $addr3 } = $val1 + $val2 }
            elsif( $op == 2 ){ $pos += 4; $program{ $addr3 } = $val1 * $val2 }
            elsif( $op == 3 ){ $pos += 2; $program{ $addr1 } = $input }
            elsif( $op == 4 ){ $pos += 2; return ($val1, 0) }
            elsif( $op == 5 ){ $pos = !$val1 ? $pos+3 : $val2 }
            elsif( $op == 6 ){ $pos = $val1  ? $pos+3 : $val2 }
            elsif( $op == 7 ){ $pos += 4; $program{ $addr3 } = $val1 <  $val2 ? 1 : 0 }
            elsif( $op == 8 ){ $pos += 4; $program{ $addr3 } = $val1 == $val2 ? 1 : 0 }
            elsif( $op == 9 ){ $pos += 2; $rel_base += $val1 }
            elsif( $op == 99){ return (0, 'STOP') }
        }
    }
}

sub grid {
    my %grid = @_;
    my(@x,@y); /$;/, push(@x,$`), push(@y,$') for keys %grid;
    my($minx,$maxx,$miny,$maxy) = (min(@x),max(@x),min(@y),max(@y));
    my $g = '';
    for my $y ($miny-1 .. $maxy+1){
    for my $x ($minx-1 .. $maxx+1){ $g .= $grid{$x,$y} // '.' } $g .= "\n" }
    $g =~ s/0/-/gr
       =~ s/1+    /colored(['on_white'],$&)/xger
       =~ s/[<>v^]/colored(['on_magenta'],$&)/ger
}

my @program = <> =~ /-?\d+/g;
my $r = new_robot(@program);
my($x,$y,$dir,$halt,$turn, %grid) = (0, 0, 0, 0);
$grid{0, 0} = 1;
while( not $halt or say "Answer:\n" . grid(%grid) and last ){
    ($grid{$x,$y}, $halt, $turn, $halt) = map $r->( $grid{$x,$y} // 0 ), 1..2;
    $dir += $turn || 3;
    $ENV{VERBOSE}>0 and say"output: $grid{$x,$y}   halt: $halt   x: $x   y: $y   dir: $dir   turn: $turn   painted: ".keys%grid;
    $x += [0,1,0,-1]->[$dir%4];
    $y += [-1,0,1,0]->[$dir%4];
    $ENV{VERBOSE}>1 and say grid(%grid, "$x$;$y" => substr('^>v<',$dir%4,1));
}

# time VERBOSE=2 perl 2019_day_11_part_2.pl 2019_day_11_input.txt
# time VERBOSE=1 perl 2019_day_11_part_2.pl 2019_day_11_input.txt
# time VERBOSE=0 perl 2019_day_11_part_2.pl 2019_day_11_input.txt    # 0.022 seconds
# Answer: PZRFPRKC    (drawed letters)
# .............................................
# .-111--1111-111--1111-111--111--1--1--11---..
# ..1--1----1-1--1-1----1--1-1--1-1-1--1--1---.
# ..1--1---1--1--1-111--1--1-1--1-11---1------.
# .-111---1---111--1----111--111--1-1--1-----..
# .-1----1----1-1--1----1----1-1--1-1--1--1-1..
# ..1----1111-1--1-1----1----1--1-1--1--11--...
# .............................................
    

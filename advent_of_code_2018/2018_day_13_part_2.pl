my($w, @map);
while(<>){ s/\n//; $w//=length; die if length!=$w; push @map, /./g }
my @c = map { $map[$_] =~ /[<>v^]/ ? { pos => $_, dir => $&, turns=>0, crashed => 0 } : () } 0 .. $#map;
y/<>/--/, y/v^/||/ for @map;
my %dn = qw(< 0 ^ 1 > 2 v 3); %dn = (%dn, reverse %dn);
my %ch;
$ch{">","\\"} = $ch{"<","/" } = 'v';
$ch{"^","\\"} = $ch{"v","/" } = '<';
$ch{"^","/" } = $ch{"v","\\"} = '>';
$ch{">","/" } = $ch{"<","\\"} = '^';
my $t = 0;
while(++$t){
    $ENV{VERBOSE} and draw();
    for my $c ( @c ){
        next if $$c{crashed};
        $$c{pos} += { '<' => -1,
                      '>' =>  1,
                      '^' => -$w,
                      'v' => $w }->{ $$c{dir} };
        if( 1 < grep $$_{pos} == $$c{pos}, @c ){
            $ENV{VERBOSE} and printf "crash at pos $$c{pos} at %d,%d\n", $$c{pos}%$w, $$c{pos}/$w;
            $$_{pos} == $$c{pos} and $$_{crashed} = 1 for @c;
        }
        my $m = $map[ $$c{pos} ];
        $$c{dir} = $ch{ $$c{dir}, $m } // $$c{dir};
        $$c{dir} = $dn{ ( $dn{ $$c{dir} } - 1 + $$c{turns}++ % 3 ) % 4 } if $m eq '+';
    }
    @c = sort { $$a{pos} <=> $$b{pos} } grep !$$_{crashed}, @c;
    last if @c == 1;
}
printf "Answer: %d,%d         ($t ticks)\n", $c[0]{pos} % $w, $c[0]{pos} / $w;

sub draw{
    my @m = @map;
    $m[$$_{pos}]=$$_{dir} for @c;
    for(0..@m){
        print "\n" if $_%$w==0;
        print $m[$_];
    }
}

# time VERBOSE=1 perl 2018_day_13_part_2.pl 2018_day_13_example_part_2.txt     # 0.008 seconds
# Answer: 6,4         (3 ticks)

# time perl 2018_day_13_part_2.pl 2018_day_13_input.txt                        # 0.094 seconds
# Answer: 132,26         (10759 ticks)


sub mdistpoints {
    my $n = shift;
    my %seen;
    grep!$seen{$$_[0],$$_[1]}++,
    map { [-$n+$_, $_],
	  [ $n-$_, $_],
	  [-$n+$_, -$_],
	  [ $n-$_, -$_],
    } 0 .. $n
}

sub mdist {
    my($p1,$p2)=@_;
    abs($$p1[0]-$$p2[0]) + abs($$p1[1]-$$p2[1])
}

my @p = map[/\d+/g],<>;

my $max_mdist;
for my $a (@p){
for my $b (@p){
    $max_mdist = mdist($a,$b) if !defined$max_mdist or mdist($a,$b) > $max_mdist;
}}
print "max_mdist: $max_mdist\n";

my $md = 0;
my %o; #is occupied
my %area;
my @area;
for my $md ( 0 .. 1 + int($max_mdist / 2) ){
    my @md = mdistpoints($md);
    my %om; #occupied with mdist
    for my $id ( 0 .. $#p ){
	my($px, $py) = @{ $p[$id] };
	for ( @md ){
	    my $xy = join $;, $px + $$_[0], $py + $$_[1];
	    next if exists $o{$xy}; #by smaller md
	    if( exists $om{$xy} ){ #by eq md
		$om{$xy} = -1; #then by none
	    }
	    else{
		$om{$xy} = $id; #by id so far
	    }
	}
    }
    $o{$_} = 1 for keys %om;
    $area{$_}++ for grep $_ >= 0, values %om;
    my %didnt_grew = map {$_=>1} 0 .. $#p;
    delete @didnt_grew{ values %om };
    print "md: $md   md: ".@md."   didnt_grew: @{[sort keys %didnt_grew]}\n";
    @area=sort{$b<=>$a}map$area{$_},keys%didnt_grew;
    printf "largest area didnt grew: %s\n", $area[0];
}

print "Answer: $area[0]\n";

# time perl 2018_day_06_part_1.pl 2018_day_06_example.txt     # 0.038 seconds
# Answer: 17

# time perl 2018_day_06_part_1.pl 2018_day_06_input.txt     # 4.92 seconds
# Answer: 4290

# todo: bedre stopp-betingelser eksisterer, evige voksere har punkter utenfor min-max-boksen til alle startpunkter, strip vekk de => raskere
#       stoppede punkter stopper på alle forsøk på å vokse i samme mdist, ingen vits i å prøve mdist+1 for det punktet da

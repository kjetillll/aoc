use Acme::Tools;
my @r = map [/-?\d+/g] ,<>;  #the robots
my $w = @r == 12 ? 11 : 101; #width, 12 robots in 2024_day_14_example.txt
my $h = @r == 12 ? 7  : 103; #height
my $s = 0;                   #seconds so far
my $grid_empty = ( "." x $w ."\n" ) x $h; #grid of periods
while(1){
    my $grid = $grid_empty;
    my $r = 0;
    for(@r){
        my $x = ( $$_[0] + $$_[2] * $s) % $w;
        my $y = ( $$_[1] + $$_[3] * $s) % $h;
        substr($grid, $x + $y * ($w + 1), 1) = 'r';#$r++ % 10;
    }
    writefile("r$s.gr",$grid);
    if( $grid =~ /r{6}/ ){ # xmas tree very AI pattern matching...
        print $grid."Answer: $s sekunder\n";
        #exit
    }
    $s++;
    last if $s>40000;
}
system("$_ r*.gr")==0 and last for qw(pigz gzip);
system("ls -Sl r*.gr.gz|tail");
#Answer: 6752

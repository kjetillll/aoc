@r = map[/-?\d+/g],<>;  #@r obots
$w = @r==12 ? 11 : 101; #width 12 for 2024_day_14_example.txt
$h = @r==12 ?  7 : 103; #height
$s = 100;               #seconds
$q[ do{                 #@q uadrants counts
    $x = ( $$_[0] + $$_[2] * $s) % $w;
    $y = ( $$_[1] + $$_[3] * $s) % $h;
    $x < $w>>1 && $y < $h>>1 ? 0
  : $x > $w>>1 && $y < $h>>1 ? 1
  : $x < $w>>1 && $y > $h>>1 ? 2
  : $x > $w>>1 && $y > $h>>1 ? 3 : next}
]++ for @r;
print "Answer: " . eval join '*', @q;
#Answer: 225810288

use Math::Matrix; $\=$/; $/=$/.$/;
print "Answer: ".eval join '+', map {
    my($ax,$ay,$bx,$by,$cx,$cy) = /\d+/g;
    $_ += 10000000000000 for $cx, $cy;
    my $ab = Math::Matrix->new( [$ax,$bx, $cx ],
                                [$ay,$by, $cy ] ) -> solve;
    my($a,$b) = ( $$ab[0][0],
		  $$ab[1][0] );
    s/\d+\.(0|9)\1{8}.*/int$&+.1/e for $a, $b;  #fix .000001 | .999999, need kun for part_1
    print "a: $a   b: $b";
    "$a$b"!~/\./  ?  $a*3 + $b*1  :  0          #sum kun for ints
}<>
    
# Answer: 104140871044942

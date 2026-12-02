$\=$/; $/=$/.$/;
print "Answer: ".eval join '+', map {
    my($ax,$ay,$bx,$by,$cx,$cy) = /\d+/g;
    my $b = ((1e13+$cy)-$ay*(1e13+$cx)/$ax)/($by-$ay*$bx/$ax);
    my $a = ((1e13+$cx)-$bx*$b)/$ax;
    "$a$b"!~/\./  ?  $a*3 + $b*1  :  0   #sum kun for ints
}<>
    
# Answer: 104140871044942

__END__

Button A: X+99, Y+37
Button B: X+18, Y+26
Prize: X=9441, Y=5051

99a + 18b = 9441
37a + 26b = 5051

99a = 9441 - 18b
a   = (9441 - 18b)/99

37*(9441 - 18b)/99 + 26b = 5051

37/99 * (9441 - 18b) + 26b = 5051

37*9441/99 - (37*18/99)b + 26b = 5051

(26-37*18/99)b = 5051-37*9441/99
b = (5051-37*9441/99)/(26-37*18/99)

$b = ($cy-$ay*$cx/$ax)/($by-$ay*$bx/$ax)
$a = ($cx-$bx*$b)/$ax

  a: 41928721255.0042   b: 324947589177.533

perl -0pe'$_=eval join"+",map{($ax,$ay,$bx,$by,$cx,$cy)=/\d+/g;die"$ax,$ay,$bx,$by,$cx,$cy";$b=((1e13+$cy)-$ay*(1e13+$cx)/$ax)/($by-$ay*$bx/$ax);$a=((1e13+$cx)-$bx*$b)/$ax;"$a$b"!~/\./?$a*3+$b*1:0}split/\n\n/' 2024_day_13_input.txt

cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",eval"map{(O,P,Q,R,S,T)=/\d+/g;B=((1e13+T)-P*(1e13+S)/O)/(R-P*Q/O);A=((1e13+S)-Q*B)/O;(A.B)!~/\./?A*3+B*1:0}<>"=~s/[A-Z]/\$$&/gr'

cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{($O,$P,$Q,$R,$S,$T)=/\d+/g;$B=((1e13+$T)-$P*(1e13+$S)/$O)/($R-$P*$Q/$O);$A=((1e13+$S)-$Q*$B)/$O;"$A$B"!~/\./?$A*3+$B*1:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{($O,$P,$Q,$R,$S,$T)=/\d+/g;$B=((1e13+$T)-$P*(1e13+$S)/$O)/($R-$P*$Q/$O);$A=((1e13+$S)-$Q*$B)/$O;("$A$B"!~/\./)*($A*3+$B)}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{($O,$P,$Q,$R,$S,$T)=/\d+/g;$_+=1e13for$S,$T;$B=($T-$P*$S/$O)/($R-$P*$Q/$O);$A=($S-$Q*$B)/$O;("$A$B"!~/\./)*($A*3+$B)}<>'
cat 2024_day_13_input.txt|perl -00plE'$_=eval join"+",map{($O,$P,$Q,$R,$S,$T)=/\d+/g;$_+=1e13for$S,$T;$B=($T-$P*$S/$O)/($R-$P*$Q/$O);$A=($S-$Q*$B)/$O;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'eval q($_=eval join"+",map{($O,$P,$Q,$R,$S,$T)=/\d+/g;$_+=1e13for$S,$T;$B=($T-$P*$S/$O)/($R-$P*$Q/$O);$A=($S-$Q*$B)/$O;"$A$B"!~/\./?$A*3+$B:0}<>)=~s/[A-Z]/\$$&/gr'
cat 2024_day_13_input.txt|perl -00pE'say eval q(eval join"+",map{(O,P,Q,R,S,T)=/\d+/g;_+=1e13forS,T;B=(T-P*S/O)/(R-P*Q/O);A=(S-Q*B)/O;"AB"!~/\./?A*3+B:0}<>)=~s/[A-Z]/\$$&/gr'

cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{($O,$P,$Q,$R,$S,$T)=/\d+/g;$_+=1e13for$S,$T;$B=($T-$P*$S/$O)/($R-$P*$Q/$O);$A=($S-$Q*$B)/$O;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{$r="(\d+).*"x6;/$r/g;$_+=1e13for$5,$6;$B=($6-$2*$5/$1)/($4-$2*$3/$1);$A=($5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{$r="(\d+).*"x6;/$r/g;($x,$y)=map$_+1e13,$5,$6;$B=($6-$2*$5/$1)/($4-$2*$3/$1);$A=($5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{$r="\\D+(\\d+).*"x6;/$r/;say"$1,$2,$3,$4,$5,$6";$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{$r="\\D+(\\d+).*"x6;/$r/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{$r="\\D+(\\d+).*"x6;/$r/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pE'$_=eval join"+",map{$r="(\\d+).*"x6;die"<$r>";/$r/g;$B=((1e13+$6)-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=((1e13+$5)-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pe'$_=eval join"+",map{/@{[q(\D+(\d+))x6]}/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pe'$_=eval join"+",map{/@{[q(\D+(\d+))x6]}/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pe'$_=eval join"+",map{/@{[q(\D+(\d+))x6]}/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat 2024_day_13_input.txt|perl -00pe'map{/@{[q(\D+(\d+))x6]}/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;$a+="$A$B"!~/\./?$A*3+$B:0}<>;$_=$a'
cat 2024_day_13_input.txt|perl -00pe'/@{[q(\D+(\d+))x6]}/,$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1),$A=(1e13+$5-$3*$B)/$1,$a+="$A$B"!~/\./?$A*3+$B:0for<>;$_=$a'
cat input_dag13.txt|perl -00pe'/@{[q(\D+(\d+))x6]}/,$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1),$A=(1e13+$5-$3*$B)/$1,$a+="$A$B"!~/\./?$A*3+$B:0for<>;$_=$a'
cat input_dag13.txt|perl -00pe'/@{[q(\D+(\d+))x6]}/,$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1),$A=$B+3*(1e13+$5-$3*$B)/$1,$a+=$A!~/\./?$A:0for<>;$_=$a'

cat input_d13.txt|perl -00pe'$_=eval join"+",map{/@{[q(\D+(\d+))x6]}/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;"$A$B"!~/\./?$A*3+$B:0}<>'
cat input_d13.txt|perl -00pe'$_=eval join"+",map{/@{[q(\D+(\d+))x6]}/;$B=(1e13+$6-$2*(1e13+$5)/$1)/($4-$2*$3/$1);$A=(1e13+$5-$3*$B)/$1;($A*3+$B)=~s/.*\..*/0/r}<>'

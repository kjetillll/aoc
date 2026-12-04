#!/usr/bin/perl
# Usage:
# export AOC_COOKIE=see below
# mkdir -p advent_of_code_2019 && cd $_   #if that's your year
# for d in {13..26};do perl ../get_input.pl 2019 $d; done
# perl ../get_input.pl 2019 1   #day 1, gets file 2019_day_01_input.txt
# for DAY in {1..25}; do perl ../get_input.pl 2019 $DAY && sleep 12s; done #every day, takes ~5 minutes

die <<"" if not exists $ENV{AOC_SESSION};
---------- vvv ERROR vvv ----------
Provide env var AOC_COOKIE
In chrome, go to: https://adventofcode.com/2019/day/12/input (for example) after you have logged in there.
Then > F12 > network > F5 to reload > right-click 'input' > copy as bash.
Paste to editor and then copy the string after -b including the two ' chars.
Then run in terminal:
export AOC_COOKIE=paste that string including the two ' chars
perl ../get_input.pl 2019 12  #for example
---------- ^^^ ERROR ^^^ ----------

my($year, $day) = @ARGV;
$year //= 1900 + (localtime)[5];
$day //= (localtime)[3] - ( (localtime)[2] < 6 ? 1 : 0 ); #i går før 6am norsk tid
$year += 2000 if $year < 100;
die if $year!~/^20\d\d$/ or $day<1 or $day>31;
my $file = sprintf "%04d_day_%02d_input.txt", $year, $day;
die "File $file exists, skips!\n" if -s $file and !$ENV{OVERWRITE};
my $url = "https://adventofcode.com/$year/day/$day/input";
my $cmd = sprintf <<'', $url, $ENV{AOC_SESSION}, $file;
   curl --url '%s' -b 'session=%s' > '%s'

$ENV{VERBOSE} and print $cmd;
system($cmd) == 0 or die"ERROR: $! $?\n";
$ENV{VERBOSE} and print qx(cat '$file');
print qx(ls -l '$file');

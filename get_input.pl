#!/usr/bin/perl
# Usage:
# export AOC_COOKIE=see below
# mkdir -p advent_of_code_2019 && cd $_   #if that's your year
# for d in {13..26};do perl ../get_input.pl 2019 $d; done
# perl ../get_input.pl 2019 1   #day 1, gets file 2019_day_01_input.txt
# for DAY in {1..25}; do perl ../get_input.pl 2019 $DAY && sleep 12s; done #every day, takes ~5 minutes

die <<"" if not exists $ENV{AOC_COOKIE};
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
$year += 2000 if $year < 100;
die if $year!~/^20\d\d$/ or $day<1 or $day>31;
my $file = sprintf "%04d_day_%02d_input.txt", $year, $day;
die "File $file exists, skips!\n" if -s $file and !$ENV{OVERWRITE};
my $url = "https://adventofcode.com/$year/day/$day/input";

qx(curl "$url" > $file.tmp);
#    https://adventofcode.com/2019/day/12/input
my $cmd = sprintf <<'', $url, $ENV{AOC_COOKIE}, $file;
  curl --silent --url '%s' \
  -H 'accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.7' \
  -H 'accept-language: en-GB,en-US;q=0.9,en;q=0.8,no;q=0.7' \
  -H 'cache-control: max-age=0' \
  -b '%s' \
  -H 'priority: u=0, i' \
  -H 'referer: https://adventofcode.com/2019/day/12' \
  -H 'sec-ch-ua: "Not=A?Brand";v="99", "Google Chrome";v="151", "Chromium";v="151"' \
  -H 'sec-ch-ua-mobile: ?0' \
  -H 'sec-ch-ua-platform: "Windows"' \
  -H 'sec-fetch-dest: document' \
  -H 'sec-fetch-mode: navigate' \
  -H 'sec-fetch-site: same-origin' \
  -H 'sec-fetch-user: ?1' \
  -H 'upgrade-insecure-requests: 1' \
  -H 'user-agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36' \
  > '%s'

$ENV{VERBOSE} and print $cmd;
system($cmd) == 0 or die"ERROR: $! $?\n";
qx(mv '$file.tmp' '$file');
$ENV{VERBOSE} and print qx(cat '$file');
print qx(ls -l '$file');


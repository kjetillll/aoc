use strict; use warnings; use List::Util qw(min);
my( $add_sec, $workers ) = $ARGV[0] =~ /example/ ? (0, 2) : (60, 5);
my @edge = map [ /\b [A-Z] \b/gx ], <>;
my %unfinished = map { $_ => 1 } map @$_, @edge;
my( $sec, $done) = ( 0, '' );
my %task_sec;
while( keys %unfinished ){
    my @todo = sort
               grep { my $task = $_; !grep { $task eq $$_[1] } @edge   }  # has no incoming
               grep ! $task_sec{$_},                                      # not being worked on
               keys %unfinished;
    $ENV{VERBOSE} and printf "Todo: %-8s\n", "@todo";
    while( @todo and keys(%task_sec) < $workers ){ #while work to be done and a worker available
        my $task = shift @todo;
        $task_sec{$task} = $sec + $add_sec + ord($task) - 64;
    }
    $sec = min values %task_sec;  #finished first at
    for my $task ( grep $task_sec{$_}==$sec, keys %task_sec ){ #those finished first
        $ENV{VERBOSE} and $done .= $task and print "sec: $sec   done: $done\n";
        @edge = grep $$_[0] ne $task, @edge; #del from graph
        delete $unfinished{$task};
        delete $task_sec{$task};
    }
}
print "Answer: $sec\n";

# time perl 2018_day_07_part_2.pl 2018_day_07_example.txt   # 0.009 seconds
# Answer: 15

# time perl 2018_day_07_part_2.pl 2018_day_07_input.txt     # 0.011 seconds
# Answer: 971

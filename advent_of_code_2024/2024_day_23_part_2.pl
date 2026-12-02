use strict; use warnings; use v5.10;

my %graph;
while(<>){
    /(\w+)-(\w+)/;
    $graph{ $1 }{ $2 } = 1;
    $graph{ $2 }{ $1 } = 1;
}

# A clique is a subgraph where all nodes are connected to all others in that subgraph.
# The Bron-Kerbosch algorithm finds all max cliques in undirected graphs.

sub bron_kerbosch {
    my( $graph, $r, $p, $x) = @_;
    ($r, $p, $x) = ( [], [keys %$graph], [] ) if @_ == 1;
    return [ @$r ] if !@$p and !@$x;  # found a maximal clique, add it to the result
    my @cliques;
    for my $v ( @$p ) { # for all vertices in P
        my $graph_v = $$graph{$v};
        push @cliques,
            bron_kerbosch( $graph,
                           [ @$r, $v],
                           [ grep exists $$graph_v{$_}, @$p ],
                           [ grep exists $$graph_v{$_}, @$x ] ); # expand the clique
        @$p = grep { $_ ne $v } @$p; # move v from P to X
        push @$x, $v;
    }
    my $space = ' ' x (reclev()*4);
    say "$space  r: @$r";
    say "$space  p: @$p";
    say "$space  x: @$x";
    @cliques;
}

sub graph_largest_clique {
    my $graph = shift;
    my @cliques = bron_kerbosch($graph);     # find all max cliques
    my @largest_clique;
    @$_ > @largest_clique and @largest_clique = @$_ for @cliques;
    @largest_clique;
}
say "Answer: " . join ',', sort( graph_largest_clique(\%graph) );

# Answer: ar,cd,hl,iw,jm,ku,qo,rz,vo,xe,xm,xv,ys
# time perl 2024_day_23_part_2.pl 2024_day_23_input.txt # 0.28 sec

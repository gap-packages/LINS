#############################################################################
# G = C_2 * C_1023
# index = 1 047 552 = 1023 * 2 ^ 10
#
# The kernel H of G -> C_1023 is a free product of 1023 copies of C_2,
# so its abelian 2-quotient has rank 1023 (issue #66).
# LINS_MustCheckP selects H for p = 2, as 1023 divides |GL(10, 2)|.
# The options restrict the search to the nodes leading to H, and skip
# constructing the 107 subgroups K of H with elementary abelian H/K.
#############################################################################

gap> F := FreeGroup("a", "b");;
gap> G := F / [F.1 ^ 2, F.2 ^ 1023];;
gap> opts := rec(
>     FilterTQuotients := {gr, targets} -> [],
>     DoPQuotient := {gr, rH, p} -> (Index(rH) = 1 and p in [3, 11, 31])
>                                   or (Index(rH) = 1023 and p = 2),
>     DoPModule := {gr, rH, p, index} -> p <> 2);;
gap> gr := LowIndexNormalSubgroupsSearch(G, 1023 * 2 ^ 10, opts);;
gap> List(List(gr), Index);
[ 1, 3, 11, 31, 33, 93, 341, 1023 ]
gap> LinsNodeTriedPrimes(List(gr)[8]);
[ 2 ]

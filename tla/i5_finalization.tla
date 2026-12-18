---- MODULE i5_finalization ----
EXTENDS Naturals, Sequences

VARIABLES blocks, finalized, stark_verified, signatures

Init ==
    /\ blocks = {}
    /\ finalized = {}
    /\ stark_verified = {}
    /\ signatures = [b \in {} |-> 0]

Finalize(b) ==
    /\ stark_verified[b] = TRUE
    /\ signatures[b] >= 2 * 3 / 3
    /\ finalized' = finalized \cup {b}
    /\ UNCHANGED <<blocks, stark_verified, signatures>>

Invariant ==
    /\ \A b \in finalized: stark_verified[b] = TRUE
    /\ \A b \in finalized: signatures[b] * 3 >= 2 * Cardinality(Validators)

====

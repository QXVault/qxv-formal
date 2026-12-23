---- MODULE i1_balance ----
EXTENDS Naturals

Users == {1, 2}

VARIABLES
  \* @type: Int -> Int;
  balances,
  \* @type: Int;
  burn

Init ==
    /\ balances = [u \in Users |-> IF u = 1 THEN 100 ELSE 0]
    /\ burn = 0

Next ==
    \/ \E from, to \in Users:
        \E amount \in 1..5:
            (from # to) /\ balances[from] >= amount /\
            balances' = [balances EXCEPT
                ![from] = @ - amount,
                ![to] = @ + amount] /\
            UNCHANGED burn
    \/ \E from \in Users:
        \E amount \in 1..5:
            balances[from] >= amount /\
            balances' = [balances EXCEPT ![from] = @ - amount] /\
            burn' = burn + amount

Invariant ==
    /\ \A u \in Users: balances[u] >= 0
    /\ balances[1] + balances[2] + burn = 100

====

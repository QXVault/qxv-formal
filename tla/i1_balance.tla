---- MODULE i1_balance ----
EXTENDS Naturals, Sequences

VARIABLES balances, totalSupply, burn

Init ==
    /\ balances = [u \in Users |-> 0]
    /\ totalSupply = 0
    /\ burn = 0

Transfer(from, to, amount) ==
    /\ balances[from] >= amount
    /\ balances' = [balances EXCEPT
        ![from] = @ - amount,
        ![to] = @ + amount]
    /\ UNCHANGED <<totalSupply, burn>>

Burn(from, amount) ==
    /\ balances[from] >= amount
    /\ balances' = [balances EXCEPT ![from] = @ - amount]
    /\ burn' = burn + amount
    /\ UNCHANGED totalSupply

Invariant ==
    /\ \A u \in Users: balances[u] >= 0
    /\ Sum(balances) + burn = totalSupply

====

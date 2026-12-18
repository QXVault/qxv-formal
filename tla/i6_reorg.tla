---- MODULE i6_reorg ----
EXTENDS Naturals, Sequences

VARIABLES chain, finalized_blocks, max_reorg_depth

Init ==
    /\ chain = <<>>
    /\ finalized_blocks = {}
    /\ max_reorg_depth = 6

AppendBlock(b) ==
    /\ chain' = Append(chain, b)
    /\ UNCHANGED <<finalized_blocks, max_reorg_depth>>

FinalizeBlock(b) ==
    /\ b \in {chain[i] : i \in 1..Len(chain)}
    /\ finalized_blocks' = finalized_blocks \cup {b}
    /\ UNCHANGED <<chain, max_reorg_depth>>

Reorg(newChain) ==
    /\ newChain # chain
    /\ Len(chain) - Len(newChain) <= max_reorg_depth
    /\ chain' = newChain
    /\ finalized_blocks' = finalized_blocks
    /\ UNCHANGED max_reorg_depth

Invariant ==
    /\ \A b \in finalized_blocks: b \in {chain[i] : i \in 1..Len(chain)}
    /\ \A b \in finalized_blocks: b \notin {newChain[j] : j \in 1..Len(newChain)} -> FALSE

====

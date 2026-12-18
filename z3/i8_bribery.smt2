; I8: Bribery is economically unprofitable
; Checks that a rational attacker never chooses bribery
; when bribe reward is less than slashed stake plus reputation loss.
;
; Expected result: unsat (no counterexample exists)

(declare-fun bribe_reward () Int)
(declare-fun slashed_stake () Int)
(declare-fun reputation_loss () Int)
(declare-fun rational_attacker () Bool)
(declare-fun chooses_bribe () Bool)

; Axiom 1: rational attacker chooses bribe only if reward >= cost
(assert (=> (and rational_attacker chooses_bribe)
            (>= bribe_reward (+ slashed_stake reputation_loss))))

; Axiom 2: by protocol design, reward < cost
(assert (< bribe_reward (+ slashed_stake reputation_loss)))

; Negation of I8: rational attacker chooses bribe
(assert (and rational_attacker chooses_bribe))

(check-sat)
; Expected: unsat

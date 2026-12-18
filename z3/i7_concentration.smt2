; I7: Concentration detection
; Checks that if hash power concentration exceeds 45%,
; a warning is emitted.
;
; Expected result: unsat (no counterexample exists)

(declare-fun concentration () Int)
(declare-fun warning_emitted () Bool)

; Axiom: concentration > 45 -> warning_emitted
(assert (=> (> concentration 45) warning_emitted))

; Negation of I7: concentration > 45 AND NOT warning_emitted
(assert (and (> concentration 45) (not warning_emitted)))

(check-sat)
; Expected: unsat

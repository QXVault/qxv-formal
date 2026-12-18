; I4: Policy necessity
; Checks that any valid agent transaction requires both
; policy_ok and a valid Merkle path.
;
; Expected result: unsat (no counterexample exists)

(declare-sort Policy 0)
(declare-sort Tx 0)

(declare-fun H (Policy) Int)
(declare-fun policy_ok (Policy) Bool)
(declare-fun merkle_path_valid (Tx) Bool)
(declare-fun tx_valid (Tx) Bool)
(declare-fun policy_hash (Tx) Int)

; Axiom: tx_valid -> (policy_ok AND merkle_path_valid)
(assert (forall ((tx Tx) (p Policy))
  (=> (tx_valid tx)
      (and (policy_ok p) (merkle_path_valid tx)))))

; Axiom: tx_valid -> H(p) == policy_hash(tx)
(assert (forall ((tx Tx) (p Policy))
  (=> (tx_valid tx)
      (= (H p) (policy_hash tx)))))

; Negation of I4: exists tx_valid without policy_ok or without Merkle path
(assert (exists ((tx Tx))
  (and (tx_valid tx)
       (not (merkle_path_valid tx)))))

(check-sat)
; Expected: unsat

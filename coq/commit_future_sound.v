(* I2: Non-disclosure + single reveal
 *
 * Statement: for any commitment C, there exists at most one accepted
 * preimage r in any epoch e, and the preimage never appears in on-chain data.
 *
 * Dependencies: A2 (hash resistance), A5 (commitment binding).
 *
 * Status: skeleton. Full proof to be completed in Stage 5.
 *)

Require Import Coq.Lists.List.
Require Import Coq.Arith.Arith.

Definition Commitment := list byte.
Definition Preimage := list byte.
Definition Epoch := nat.

Parameter H : Preimage -> Commitment.
Parameter used_commitments : Commitment -> Epoch -> bool.

Definition Accepted (C : Commitment) (r : Preimage) (e : Epoch) : Prop :=
  H r = C /\ used_commitments C e = false.

(* A5: binding — H is injective on the relevant domain *)
Axiom hash_binding :
  forall (r1 r2 : Preimage),
    H r1 = H r2 -> r1 = r2.

(* Main lemma: at most one preimage is accepted for a given commitment *)
Lemma commit_future_sound :
  forall (C : Commitment) (e : Epoch) (r1 r2 : Preimage),
    Accepted C r1 e ->
    Accepted C r2 e ->
    r1 = r2.
Proof.
  intros C e r1 r2 H1 H2.
  unfold Accepted in *.
  destruct H1 as [Hr1 _].
  destruct H2 as [Hr2 _].
  rewrite Hr1 in Hr2.
  apply hash_binding.
  exact Hr2.
Qed.

(* Corollary: repeated reveal in a later epoch is rejected by protocol
 * (used_commitments is monotonic). Formalized in Stage 5. *)

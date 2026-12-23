# Cryptographic Assumptions for QXV Formal Verification

This document lists the explicit cryptographic assumptions on which the formal proofs of QXV invariants (I1-I8) depend. Each assumption is referenced by its identifier (A1-A5).

> Rule: an invariant is considered proven only relative to the assumptions listed here. If an assumption is invalidated, all invariants depending on it must be re-verified.

## A1: VRF Security

**Statement:** The NTRU-VRF construction used in MVP consensus is unique and pseudorandom under the SIS problem on NTRU lattices.

**Used in:** I3 (seed unpredictability).

**Status:** NTRU-VRF (July 2026). Our construction instantiates on Falcon-512. Not a NIST standard.

**Notes:** Qiskit Aer is NOT an entropy source — it is a reference model only.

## A2: Hash Resistance

**Statement:** The hash function H (SHA-3 / Keccak, 256-bit output) is collision-resistant and preimage-resistant at 128-bit classical and 128-bit quantum security levels.

**Used in:** I2, I3, I4, I6, I7, I8.

**Status:** NIST FIPS 202.

## A3: PQC Signature Unforgeability

**Statement:** ML-DSA (FIPS 204) and Falcon (FIPS 206) are EUF-CMA secure against a quantum adversary.

**Used in:** I2, I4.

**Status:**
- ML-DSA (FIPS 204) — finalized 13 August 2024. Production.
- Falcon (FIPS 206) — draft, submitted 28 August 2025. Final expected late 2026 / early 2027. Used in test/hybrid mode only until finalization.

**Critical rule:** Mainnet does not launch with Falcon as the sole signature scheme before FIPS 206 finalization.

## A4: STARK Soundness

**Statement:** The zk-STARK proof system has soundness error at most 2^-128 and is quantum-safe (relies only on hash functions, no pairing-friendly curves).

**Used in:** I3, I6, I7, I8.

## A5: Commitment Binding

**Statement:** The commitment C = H(pubkey || policy_hash || expiry || nonce) is computationally binding.

**Used in:** I2.

**Status:** Follows from A2.

## Dependency map

| Invariant | Depends on |
|-----------|------------|
| I1 (balance) | — |
| I2 (non-disclosure + single reveal) | A2, A5 |
| I3 (seed unpredictability) | A1, A2, A4 |
| I4 (policy necessity) | A2, A3 |
| I5 (finalization) | A2, A4 |
| I6 (reorg resistance) | A2, A4 |
| I7 (concentration detection) | A2, A4 |
| I8 (bribery not profitable) | A2, A4 |

## Out of scope

The following are explicitly outside the formal threat model:

- Private key leakage from the user device (mitigated by L2 + L3 + quantum safe, but not a blockchain property).
- Quantum computer breaking ML-DSA (assumption A3).
- Compromise of SHA-3 (assumption A2).
- Partner network compromise (mitigated by multisig and reserves).
- Regulatory prohibitions in specific jurisdictions (mitigated by jurisdiction selection).


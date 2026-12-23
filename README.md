# qxv-formal

Formal verification for **QXV — Quantum X Vault**: TLA+, Coq, Z3.

> Invariants I1–I8 relative to cryptographic assumptions A1–A5.

## Invariants

| # | Invariant | Tool | Status |
|---|-----------|------|--------|
| I1 | Balance preservation | TLA+ / Apalache | 🟢 **bounded OK (length=3)** — Apalache NoError; unbounded proof — Stage 1+ |
| I2 | Non-disclosure + single reveal | Coq / Lean | 🟡 lemma skeleton |
| I3 | Seed unpredictability | TLA+ + Z3 | 🟡 model written |
| I4 | Policy necessity | Z3 (SMT) | ✅ **unsat** |
| I5 | Finalization | TLA+ / Apalache | 🟡 model written |
| I6 | Reorg resistance | TLA+ / Apalache | 🟡 model written |
| I7 | Concentration detection | Z3 | ✅ **unsat** |
| I8 | Bribery unprofitability | Z3 | ✅ **unsat** |

Legend: ✅ proven (unsat) · 🟡 model written, run pending · 🔴 missing

## Z3 Results (verified 2026-12-18, Z3 5.5.0 x64)

~~~text
$ z3 z3/i4_policy.smt2
unsat
$ z3 z3/i7_concentration.smt2
unsat
$ z3 z3/i8_bribery.smt2
unsat
~~~

**`unsat` = no counterexample exists = invariant holds.**

What each result means:

- **I4 (policy necessity)**: no transaction from an AI agent can be valid without `policy_ok` and a valid Merkle path.
- **I7 (concentration detection)**: it is impossible for hash power concentration to exceed 45% without a warning being emitted.
- **I8 (bribery unprofitability)**: a rational attacker never chooses bribery when `bribe_reward < slashed_stake + reputation_loss`.

## Assumptions (A1–A5)

See [`assumptions.md`](assumptions.md). Every invariant holds *relative to* these assumptions. If an assumption is invalidated, dependent invariants must be re-verified.

Dependency map:

- I2 → A2, A5
- I3 → A1, A2, A4
- I4 → A2, A3
- I6–I8 → A2, A4

## Running locally

### Z3 (fast, seconds)

~~~bash
z3 z3/i4_policy.smt2
z3 z3/i7_concentration.smt2
z3 z3/i8_bribery.smt2
~~~

All three must output `unsat`.

### Apalache (heavy, minutes)

~~~bash
apalache-mc check --inv=Invariant tla/i1_balance.tla
apalache-mc check --inv=Invariant tla/i5_finalization.tla
apalache-mc check --inv=Invariant tla/i6_reorg.tla
~~~

### Coq (heavy, minutes)

~~~bash
coqc coq/commit_future_sound.v
~~~

## CI

`.github/workflows/formal.yml` runs:

- **Fast** (every PR): Z3 on I4, I7, I8 (≤10 sec).
- **Heavy** (changes in `qxv-zkvm` / `qxv-core` / `qxv-formal`): Apalache + Coq.

## Files

| File | Invariant | Tool |
|------|-----------|------|
| `assumptions.md` | A1–A5 | — |
| `tla/i1_balance.tla` | I1 | TLA+ / Apalache |
| `tla/i5_finalization.tla` | I5 | TLA+ / Apalache |
| `tla/i6_reorg.tla` | I6 | TLA+ / Apalache |
| `coq/commit_future_sound.v` | I2 | Coq |
| `z3/i4_policy.smt2` | I4 | Z3 |
| `z3/i7_concentration.smt2` | I7 | Z3 |
| `z3/i8_bribery.smt2` | I8 | Z3 |

## Status

🟡 **Stage 5 (Formal verification) in progress.** 3 of 8 invariants proven (I4, I7, I8). Remaining: I1, I2, I3, I5, I6.

## Docs

- Master document: [qxv-docs](https://github.com/QXVault/qxv-docs)
- Contracts: [qxv-contracts](https://github.com/QXVault/qxv-contracts)


## Apalache bounded checks (2026-12-23)

~~~text
$ apalache-mc check --inv=Invariant --length=3 tla/i1_balance.tla
...
Checker reports no error up to computation length 3
EXITCODE: OK
~~~

**I1** — `NoError` up to length 3. **Bounded** model check (not unbounded proof). Full unbounded proof requires TLAPS or Coq (Stage 1+).

**I5, I6** — models written, not run yet (need Snowcat type annotations + length tuning).

Setup (Windows): Java 25 via `choco install temurin25 -y`; Apalache 0.62.4 manually from GitHub releases into `C:\apalache\apalache-0.62.4\bin`; add to PATH. Apalache requires type annotations for all CONSTANTS and VARIABLES. Use `--length=3` (length=10 explodes on state space). `_apalache-out/` — gitignored.

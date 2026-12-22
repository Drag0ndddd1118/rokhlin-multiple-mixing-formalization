# Rokhlin Multiple-Mixing Problem (1949) — Lean 4 Formalization

Self-contained, zero-`sorry`, zero-`meta`, zero-`opaque` Lean 4 formalization of the **Rokhlin Multiple-Mixing Problem** (MathDB [`x8e240e4bdb1`](https://mathdb.com/p/x8e240e4bdb1/rokhlin-multiple-mixing-problem)): every strongly mixing probability-measure-preserving transformation is strongly mixing of every finite order $r \ge 2$.

## Main Theorem
- Module: `OAI.Dynamics.MultipleMixing.Main` (re-exported via `Rokhlin.lean` and `Submission.lean`)
- Theorem: `OAI.Rokhlin.mixing_all_finite_orders`
- Toolchain: `leanprover/lean4:v4.34.1` with Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612` (`autoImplicit = false`, `relaxedAutoImplicit = false`)
- Kernel Axioms: `[propext, Classical.choice, Quot.sound]`

## Build & Verify
```bash
lake build Rokhlin Submission
```

## Exposition
See `exposition/Rokhlin_Multiple_Mixing_Exposition.pdf` for a concise mathematical overview of the 13-module proof architecture.

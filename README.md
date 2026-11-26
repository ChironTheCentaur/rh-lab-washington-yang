# Washington–Yang's odd Robin criterion in Lean 4: the converse, and RH ⇒ the inequality at large height

Author: Sky ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-26.

> **AI disclosure.** The Lean proofs and this package were written with AI assistance (Claude, by Anthropic), under
> the author's direction. A theorem is listed only because the Lean kernel checks it here and `#print axioms`
> shows nothing beyond Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## The theorems

Washington and Yang (arXiv:2008.04787, Theorem 1.2): RH holds if and only if σ(n) < (e^γ/2) n log log n for every
odd n ≥ c₀, where c₀ = 3⁴·5³·7²·11·13·…·67 = 18565284664427130919514350125. In Lean
(`WashingtonYang/Converse.lean`): `OddIneq n` is that inequality, `Statement` is "for every odd n ≥ c₀".

| declaration | says | hypotheses |
|---|---|---|
| `WashingtonYang.riemannHypothesis_of_statement` | `Statement → RiemannHypothesis` (the odd inequality implies RH) | none |
| `WashingtonYang.riemannHypothesis_of_statementWeak` | the same from the non-strict inequality ≤ | none |
| `WashingtonYang.oddIneq_of_RH_large_log` | RH ⇒ `OddIneq n` for every odd n with log n ≥ 100000 | Mathlib's `RiemannHypothesis` |
| `WashingtonYang.c0_eq` | c₀ equals the decimal value printed in the paper | none |

**Not proved here:** RH ⇒ the inequality for odd n with c₀ ≤ n and log n < 100000. So the full equivalence is not
claimed. (It is equivalent to RH, so it can never be proved without assuming RH or proving it.)

The converse uses Robin's 1984 machinery as formalised in kimihiro64/Robin1984 (Nicolas' Ω₋ oscillation when RH
fails) and transfers it to odd numbers through the odd part of lcm(1..125). The large-height direction is Robin1984's
RH ⇒ Robin bound with the prime 2 removed.

## Other Lean proofs we know of (searched 2026-11-26)

| where | what it has |
|---|---|
| kimihiro64/Robin1984 | Robin 1984 for all n (constant e^γ), which this package builds on; not the odd-n form |
| this package | Washington–Yang's converse (no hypothesis) and the large-height direction under RH |

Searched by GitHub code search (default branches only) for Washington–Yang / odd Robin statement keywords.
"None found" is a search result with those limits, not proof that nothing exists.

## What is in the package

The import closure of these results, cut out of a larger development so it builds on its own: 166 modules
(70000 lines of Lean) under their original module names. `WashingtonYang/` is ours. `Robin1984/` is
kimihiro64/Robin1984 (Apache-2.0, `LICENSE.Robin1984`) and `PrimeNumberTheoremAnd/` is PrimeNumberTheoremAnd
(Apache-2.0, `LICENSE.PrimeNumberTheoremAnd`), both ported to Lean v4.35.0; only the files this closure imports are
included. Mathlib (pinned at `56a005855ea17e0b0958f73ec801ae140b0a1679`), LeanCert and LeanArchitect are fetched at build time. Source commit:
`7dddb4c7d09f4b384a01517d87bfd95ea13ab0e4`.

## Verify it

```
python3 check.py
```

It runs `lake exe cache get` and `lake build` (every module), then:

* `AxiomAudit.lean`: 18 `#print axioms` lines. PASS needs every one to report only standard axioms, and the
  set of reported names to equal the set listed.
* `PlantedSorry.lean`: a planted `sorry` that the audit must report as `sorryAx`.
* `controls/*.lean`: mutated statements (c₀ dividing lcm(1..124), c₀ without 67, a weaker odd-part hypothesis, the
  converse negated, wrong cutoffs for the large-height direction) that must fail at exactly the lines in
  `controls/EXPECT.json`.
* `MANIFEST.sha256`: every checked file hashes to the shipped bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS.

On Windows, clone with `git clone -c core.autocrlf=false ...` when checking a pinned older commit; `main` carries a .gitattributes that keeps exact bytes.

/-
Copyright (c) 2026 Skyler Niedzielski.
Upstream RH formalization: Copyright (c) 2026 OpenAI (`openai/math` @ `0a7d702ba75db81ba09de7600adeefcd637588c1`, Apache-2.0).

Licensed under the Apache License, Version 2.0 (see `LICENSE`).
-/
import WashingtonYangOddRobin
import OAI.NumberTheory.ExtendedRiemannHypothesis.FormalConjectures

/-!
# Washington–Yang Odd Robin Inequality at Large Height via `openai/math` RH

Discharges `RiemannHypothesis` in `WashingtonYang.oddIneq_of_RH_large_log` using
`OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis` (`openai/math` @ `0a7d702ba75db81ba09de7600adeefcd637588c1`).
-/

namespace WashingtonYang

/-- **Washington–Yang odd Robin inequality for all odd `n` with `log n ≥ 100000`**,
discharged via `openai/math` RH. -/
theorem oddIneq_large_log_via_oai_rh {n : ℕ} (hodd : Odd n)
    (hH : 100000 ≤ Real.log (n : ℝ)) : OddIneq n :=
  oddIneq_of_RH_large_log OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis hodd hH

end WashingtonYang

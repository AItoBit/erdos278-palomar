/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import CongruenceCovering

@[expose] public section

namespace Erdos278
open CongruenceCovering
variable {ι : Type*} [Fintype ι]

theorem erdos_278_min (n : ι → ℕ) (hn : ∀ i, 0 < n i) :
    ∃ δ : (ι → ℤ) → ℝ,
      (∀ a, HasNatDensity {x : ℕ | Covered n a x} (δ a)) ∧
      (∀ a, δ 0 ≤ δ a) ∧
      (∀ c : ℤ, δ (fun _ => c) = δ 0) ∧
      δ 0 = ∑ t ∈ (Finset.univ : Finset ι).powerset.filter (·.Nonempty),
        (-1 : ℝ) ^ (t.card + 1) / ((t.lcm n : ℕ) : ℝ) := by
  exact rogers_min_density n hn

end Erdos278

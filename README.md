# Erdős Problem 278: Minimum density of a finite union of residue classes

This formalizes the minimum-density result of Rogers and Simpson. For a finite family of positive moduli, every choice of residues yields a union with natural density. Equal residues attain its minimum; inclusion–exclusion gives the exact alternating sum of reciprocal least common multiples. Repeated moduli are allowed. The open maximum-density problem is outside the scope.

The proof compresses the residue classes prime by prime, uses periodicity to compute the natural densities, and applies inclusion–exclusion at zero. The Lean proof was supplied by the contributor to [Formal Conjectures PR #6840](https://github.com/google-deepmind/formal-conjectures/pull/6840), extracted from commit `8bb9fb5dfa11e46f59469021dde9d85487681d59`. Codex helped with integration and packaging. The original Formal Conjectures Authors attribution and Apache-2.0 license are retained.

Sources: [Erdős Problem 278](https://www.erdosproblems.com/278); Halberstam and Roth, *Sequences*, Chapter V.3 (Rogers’ result); see the problem page for Simpson’s formulation.

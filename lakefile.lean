import Lake
open Lake DSL

package «discrete-scale-birefringence» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.38.0-rc2"

@[default_target]
lean_lib «DiscreteBirefringenceCore» where

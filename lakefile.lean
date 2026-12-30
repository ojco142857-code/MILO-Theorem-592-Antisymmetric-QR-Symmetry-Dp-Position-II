import Lake
open Lake DSL

package «Teorema592SimetriaDp» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib «Teorema592SimetriaDp» where

lean_lib «Teorema592SimetriaDpVerificado» where

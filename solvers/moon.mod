name = "moonbitlang/hol_light_solvers"

version = "0.1.0"

import {
  "moonbitlang/hol_light_kernel@0.1.0",
  "moonbitlang/hol_light@0.1.0",
  "moonbitlang/hol_light_library@0.1.0",
}

repository = "https://github.com/moonbitlang/hol-light.mbt"

license = "BSD-2-Clause"

keywords = [ "theorem-prover", "hol", "logic", "sat", "smt" ]

preferred_target = "wasm-gc"

description = "External and standalone solvers (MiniSat, CaDiCaL, Boyer-Moore, RQE, SOS, Prover9, GL, LP) for HOL Light in MoonBit"

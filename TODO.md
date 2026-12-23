# TODO

State on 2026-12-22. PLAN.md has the design and history. This file lists
what to do next.

## Done

- Core: every file hol.ml loads (13 hand-ported, 32 translated).
- Library/: every file except `tactician_light.ml`.
- Multivariate/: all 32 theory files (make.ml/make_complex.ml order, plus the
  12 others loaded after their anchor).
- 100/: 66 of 67 files (e_is_transcendental fails upstream).
- The directories README.md lists, each in its make.ml's order.
- 395 theories have checked-in, human-readable `.holi` interfaces in
  `<pkg>/interface.mbt`. Verification is incremental: each test proves
  its target theory from scratch, fast-loads dependencies where registered,
  and compares the exported `.holi` interface byte for byte with
  `<pkg>/interface.mbt`. Core and zero-theorem support packages keep their
  inline reference tests.
- `@testkit.check_axioms` allows only upstream's three axioms:
  `moon run tools/test.mbtx -- all` for the suite or select a tier
  (`core`, `library`, `multivariate`, `100`).
- OCaml `int` is exact 63-bit `Int64`; native (debug) passes too.

## Porting is closed

The translator (tools/translator and its drivers) was retired in October
2026: the `.mbt` files are the source and are edited directly. What was not
ported stays unported unless done by hand: files that need a program that
is not here (QBF: squolem; zChaff's half of Minisat/test.ml), the theorem
search databases, the Proofrecording kernel, loaders and test scripts.

## Fixed syntax (issue #140)

1. Remove ambient syntax mutation (lexer, constant hiding, toggles, direct
   interface writes): done (#141-#145). Proof-script languages (miz3,
   Mizar, Mizar Light, Isabelle Light) removed; the MoonBit proof API is
   `proof`. RichterHilbertAxiomGeometry's readable-format proofs are MoonBit
   programs (`@readable.prove`), and the text format's parser is gone. Left: overload priorities (`prioritize_*`,
   `override_interface`) and type abbreviations, decided with step 2.
2. A sub-MoonBit term syntax (`term_syntax`: `∀ x : _, body`,
   `∃ x : _, body`, `→`), with a printer, checked by round-trip over the
   library's theorems: done.
3. Migrate every quotation to it and remove the old parser: done (#434).

## Open issues

- **Publishing**: mooncakes caps a module at 100 MB unpacked (over it, the
  server answers "Invalid ZIP archive"). `bobzhang/hol_light` 0.1.0 has the
  core and Library/ with their tests (71 MB). Multivariate/ now takes
  about 78 MiB (73 MiB of source, 4.3 MiB of `.holi` interfaces, 11 KiB of
  tests), while the combined `theories/` module still exceeds the 100 MB cap.
  Split `theories/` further to publish Multivariate/ and 100/ (which needs
  it), and update imports under `moonbitlang/hol_light_theories/`.

- **csdp**: REAL_SOS in Examples/sos.ml replays recorded solver answers
  on wasm (`core/lib/gp.mbt`). New inputs still need a run of csdp to
  record the answer. Ask before building it from COIN-OR source.
- **CI**: `.github/workflows/ci.yml` runs `moon check --deny-warn`, the core
  tier, and `.holi` interface checks on wasm and native on every push and
  merge request. Full suite (`.github/workflows/full.yml`) runs nightly after
  changes and by hand, in 20 shards per toolchain. `tools/test_times.tsv`
  still carries pre-`fast_load` weights; refresh it from the shard artifacts
  of a complete post-`.holi` Full suite run. Not done: skipping tests whose
  package and dependencies have not changed.
- **Warnings**: CI enforces `moon check --deny-warn` on latest and
  pre-release. Translated packages still carry package-level warning
  suppressions in `moon.pkg` for properties of machine-generated code.
- **cbv_conv stack depth on Wasm**: `compute.cbv_conv` grows the Wasm call
  stack on deep recursive reductions (e.g. `PTree` traversals and postorder
  transitions in downstream `wasmcert/compcert`). Because of this, downstream
  currently calls `@compute.assoc_clause`, `@compute.reduce_cst`, and the
  `Db`/`Fterm`/`CstRec` internals to drive single-step constant reduction
  externally. Making `cbv_conv` iterative (or adding a small public single-step
  reduction API) would fix the overflow and allow hiding those `compute`
  internals.
- **Native release**: `moon test --release --target native` hits a moonc
  C-backend miscompile; repro in tools/moonbit_bugs/. Retry after a compiler
  update (debug native passes).
- **Not ported**: Jordan/tactics_refine.ml's `dump_thm` and `load_thm`
  (both fail here, and upstream leaves this OCaml Marshal path off),
  GL/tests.ml (an interactive script: `e GL_TAC` fails on
  purpose to show a countermodel, so the file cannot be loaded upstream
  either), tactician_light.ml (needs a tactic-expression interpreter
  to replace `loadt` of OCaml strings), help.ml/database.ml and the
  Multivariate `*_database.ml` search tables (interactive),
  100/e_is_transcendental.ml (fails upstream).
- **Known limitations**: see PLAN.md (Num representation history,
  non-ASCII byte strings, float-array hashing, let rec groups with
  ambiguous initialization order are rejected).

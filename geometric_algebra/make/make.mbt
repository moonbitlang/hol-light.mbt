// Geometric_Algebra/make.ml loads its directory's files in order; this package's tests
// check each file as it loads (tools/ocaml_ref/chain_test.py).

///|
// Keep this package dependency for theory initialization.
using @quaternions {}

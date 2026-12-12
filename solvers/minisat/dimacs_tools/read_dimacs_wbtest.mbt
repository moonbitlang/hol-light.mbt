///|
test "read_dimacs skips the preamble and retains the final clause at EOF" {
  load()
  let file = "clauses.cnf"
  let expected = dimacstoterm(@list.List([3L, 0L, 1L, -12L, 0L]))
  for ending in ["", " 0\n"] {
    @lib.file_of_string(file, "c comment\np cnf 12 2\n1\t-12 0\n3" + ending)
    assert_eq(read_dimacs(file), expected)
  }
}

///|
test "read_dimacs rejects incomplete preambles and invalid literals" {
  load()
  for input in ["", "c unfinished", "p cnf 1 1\n", "-", "1 x"] {
    @lib.file_of_string("invalid.cnf", input)
    let rejected = try {
      ignore(read_dimacs("invalid.cnf"))
      false
    } catch {
      Read_dimacs_error => true
      e => raise e
    }
    assert_true(rejected)
  }
}

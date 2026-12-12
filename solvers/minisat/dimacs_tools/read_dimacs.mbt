// Minisat/dimacs_tools.ml's readDimacs, written by hand (named in
// tools/translator/main.ml's manifest): upstream reads the file through
// OCaml's Stream and Genlex libraries (dropLine, stripPreamble,
// getIntClause, getTerms, readTerms), which this port does not have.

///|
/// `readDimacs filename`: the CNF term of a DIMACS file. The comment and
/// problem lines at its start are dropped; each clause is the numbers up
/// to a `0`; the term is the conjunction of the clauses, the last one
/// first (as upstream accumulates them). `Read_dimacs_error` for a file
/// without clauses, a preamble line that does not end, or anything that
/// is not a number.
pub fn read_dimacs(filename : String) -> @kernel.Term raise {
  let ic = @lib.open_in(filename)
  let chars : Array[Char] = []
  while true {
    let c = @lib.input_char(ic) catch { _ => break }
    chars.push(c)
  }
  @lib.close_in(ic)
  let n = chars.length()
  // stripPreamble: lines starting with `c` or `p`
  let start = for i = 0; i < n && (chars[i] == 'c' || chars[i] == 'p'); {
    let end = for j in i..<n {
      if chars[j] == '\n' {
        break j
      }
    } nobreak {
      raise Read_dimacs_error
    }
    continue end + 1
  } nobreak {
    i
  }
  // the numbers, clause by clause (each clause's numbers last first)
  fn add(term : @kernel.Term?, ns : @list.List[Int64]) -> @kernel.Term raise {
    let c = buildclause(ns)
    match term {
      None => c
      Some(t) => @bool.mk_conj(c, t)
    }
  }

  let empty : @list.List[Int64] = Default::default()
  for i = start, clause = empty, term = None; i < n; {
    let c = chars[i]
    if c == ' ' || c == '\n' || c == '\t' || c == '\r' || c == '\u{0c}' {
      continue i + 1, clause, term
    }
    let neg = c == '-'
    let first = if neg { i + 1 } else { i }
    let (next, v) = for j = first, v = 0L; j < n && chars[j] is ('0'..<='9'); {
      let digit = (chars[j].to_int() - '0'.to_int()).to_int64()
      continue j + 1, v * 10L + digit
    } nobreak {
      if j == first {
        raise Read_dimacs_error
      }
      (j, if neg { -v } else { v })
    }
    if v == 0L {
      continue next, empty, Some(add(term, clause))
    }
    continue next, clause.prepend(v), term
  } nobreak {
    if !clause.is_empty() {
      add(term, clause)
    } else if term is Some(t) {
      t
    } else {
      raise Read_dimacs_error
    }
  }
}

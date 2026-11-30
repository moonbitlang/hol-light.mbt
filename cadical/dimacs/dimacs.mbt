// Translated from upstream Cadical/dimacs.ml; edit this file directly.

///|
/// list_conjuncts
fn step_1() -> Unit raise {
  fn aux(x1 : @list.List[@kernel.Term], x2 : @kernel.Term) -> @list.List[@kernel.Term] raise {
    let acc = x1
    let tm = x2
    match tm {
      @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), l), t) => aux(acc.prepend(l), t)
      _ => acc.prepend(tm)
    }
  }
  list_conjuncts_c.set(fn(x3 : @kernel.Term) -> @list.List[@kernel.Term] raise {
    let tm_1 = x3
    @lib.rev(aux(@list.List([]), tm_1))
  })
}

///|
let list_conjuncts_c : @lib.Cell[(@kernel.Term) -> @list.List[@kernel.Term] raise] = @lib.Cell::new("list_conjuncts")

///|
/// `list_conjuncts`
pub fn list_conjuncts(x : @kernel.Term) -> @list.List[@kernel.Term] raise {
  (list_conjuncts_c.get())(x)
}

///|
/// `count_conjuncts`
pub fn count_conjuncts(x4 : Int64, x5 : @kernel.Term) -> Int64 raise {
  let n = x4
  let tm = x5
  match tm {
    @kernel.Term::Comb(@kernel.Term::Comb(@kernel.Term::Const("/\\", _), _), t) => count_conjuncts((n + 1L), t)
    _ => n
  }
}

///|
/// `stripcomments`
pub fn stripcomments(x6 : String) -> String raise {
  let s = x6
  match @lib.string_index_opt(s, 'c') {
    Some(i) => @lib.string_sub(s, 0, @lib.int64_to_int(i))
    None => s
  }
}

///|
/// `process_lines`
pub fn[TA] process_lines(x7 : (String) -> @list.List[TA] raise, x8 : (@list.List[TA]) -> Bool raise, x9 : String) -> @list.List[TA] raise {
  let f = x7
  let p = x8
  let fname = x9
  let fd = try {
    @lib.open_in(fname)
  } catch {
    @lib.SysError(_) => raise Failure(("read_dimacs: can't open " + fname))
    e => raise e
  }
  fn suck_lines(x10 : @list.List[@list.List[TA]]) -> @list.List[TA] raise {
    let acc = x10
    let l = try {
      @list.List([@lib.input_line(fd)])
    } catch {
      @lib.EndOfFile => @list.List([])
      e => raise e
    }
    if @list.List::is_empty(l) {
      @lib.rev_itlist(fn(x13 : @list.List[TA], x14 : @list.List[TA]) -> @list.List[TA] raise {
        let s15 = (fn(x11 : @list.List[TA]) -> ((@list.List[TA]) -> @list.List[TA] raise) raise {
          fn(x12 : @list.List[TA]) -> @list.List[TA] raise {
            x11.concat(x12)
          }
        })(x13)
        s15(x14)
      }, acc, @list.List([]))
    } else {
      let y = f(@lib.hd(l))
      suck_lines(if p(y) {
        acc.prepend(y)
      } else {
        acc
      })
    }
  }
  let data = suck_lines(@list.List([]))
  @lib.close_in(fd)
  data
}

///|
/// `parse_clauses`
pub fn parse_clauses(x16 : @list.List[@list.List[Int64]], x17 : @list.List[Int64], x18 : @list.List[String]) -> @list.List[@list.List[Int64]] raise {
  let acc = x16
  let cur = x17
  let l = x18
  match l {
    More("", tail=t) => parse_clauses(acc, cur, t)
    More("0", tail=t_1) => parse_clauses(acc.prepend(@lib.rev(cur)), @list.List([]), t_1)
    More(n, tail=t_2) => parse_clauses(acc, cur.prepend(@lib.int64_of_string(n)), t_2)
    Empty => @lib.rev(acc)
  }
}

///|
/// `read_dimacs`
pub fn read_dimacs(x19 : String) -> @list.List[@list.List[Int64]] raise {
  let fname = x19
  let l = process_lines(fn(x24 : String) -> @list.List[String] raise {
    (fn(x23 : String) -> @list.List[String] raise {
      (fn(x20 : String) -> @list.List[String] raise {
        @lib.string_split_on_char(' ', x20)
      })((fn(x22 : String) -> String raise {
        @lib.string_map(fn(x21 : Char) -> Char raise {
          match x21 {
            '\u{9}' => ' '
            c => c
          }
        }, x22)
      })(x23))
    })(stripcomments(x24))
  }, fn(x25 : @list.List[String]) -> Bool raise {
    match x25 {
      More("p", tail=_) => false
      _ => true
    }
  }, fname)
  parse_clauses(@list.List([]), @list.List([]), l)
}

///|
/// write_dimacs
fn step_2() -> Unit raise {
  let string_of_clause : (@list.List[Int64]) -> String raise = fn(x26 : @list.List[Int64]) -> String raise {
    let cl = x26
    @lib.itlist(fn(x27 : Int64, x28 : String) -> String raise {
      let t = x27
      let s = x28
      let t29 = (" " + s)
      (Int64::to_string(t) + t29)
    }, cl, "0\n")
  }
  write_dimacs_c.set(fn(x30 : String) -> ((@list.List[@list.List[Int64]]) -> Unit raise) raise {
    let fname = x30
    fn(x31 : @list.List[@list.List[Int64]]) -> Unit raise {
      let cls = x31
      let fd = try {
        @lib.open_out(fname)
      } catch {
        @lib.SysError(_) => raise Failure(("write_dimacs: can't open " + fname))
        e => raise e
      }
      let n = @lib.rev_itlist((x37 : @list.List[Int64], x38 : Int64) => @lib.rev_itlist(fn(x35 : Int64, x36 : Int64) -> Int64 raise {
        (fn(x32 : Int64) -> ((Int64) -> Int64 raise) raise {
          fn(x33 : Int64) -> Int64 raise {
            if (x32 >= x33) {
              x32
            } else {
              x33
            }
          }
        })((fn(x34 : Int64) -> Int64 raise {
          Int64::abs(x34)
        })(x35))(x36)
      }, x37, x38), cls, 0L)
      let m = @lib.rev_itlist(fn(x39 : @list.List[Int64], x40 : Int64) -> Int64 raise {
        let n_1 = x40
        (n_1 + 1L)
      }, cls, 0L)
      let t41 = (" " + (Int64::to_string(m) + "\n"))
      @lib.output_string(fd, ("p cnf " + (Int64::to_string(n) + t41)))
      @lib.do_list(fn(x43 : @list.List[Int64]) -> Unit raise {
        (fn(x42 : String) -> Unit raise {
          @lib.output_string(fd, x42)
        })(string_of_clause(x43))
      }, cls)
      @lib.close_out(fd)
    }
  })
}

///|
let write_dimacs_c : @lib.Cell[(String) -> ((@list.List[@list.List[Int64]]) -> Unit raise) raise] = @lib.Cell::new("write_dimacs")

///|
/// `write_dimacs`
pub fn write_dimacs(x : String) -> ((@list.List[@list.List[Int64]]) -> Unit raise) raise {
  (write_dimacs_c.get())(x)
}

///|
/// `clauses_of_term`
pub fn clauses_of_term(x44 : (@kernel.Term) -> Int64 raise, x45 : @kernel.Term) -> @list.List[@list.List[Int64]] raise {
  let vmap = x44
  let tm = x45
  let cnf_of_literal : (@kernel.Term) -> Int64 raise = fn(x46 : @kernel.Term) -> Int64 raise {
    let t = x46
    match t {
      @kernel.Term::Comb(@kernel.Term::Const("~", _), s) => (-(vmap(s)))
      _ => vmap(t)
    }
  }
  @lib.map(fn(x49 : @kernel.Term) -> @list.List[Int64] raise {
    ((x47 : @list.List[@kernel.Term]) => @lib.map(cnf_of_literal, x47))((fn(x48 : @kernel.Term) -> @list.List[@kernel.Term] raise {
      @basics.disjuncts(x48)
    })(x49))
  }, list_conjuncts(tm))
}

///|
/// `term_of_literal`
pub fn term_of_literal(x50 : (Int64) -> @kernel.Term raise, x51 : Int64) -> @kernel.Term raise {
  let amap = x50
  let n = x51
  if (n < 0L) {
    @bool.mk_neg(amap((-(n))))
  } else {
    amap(n)
  }
}

///|
/// term_of_clause
fn step_3() -> Unit raise {
  let false_tm = @term_syntax.parse_term("false")
  term_of_clause_c.set(fn(x52 : (Int64) -> @kernel.Term raise) -> ((@list.List[Int64]) -> @kernel.Term raise) raise {
    let amap = x52
    fn aux(x54 : @kernel.Term, x55 : @list.List[Int64]) -> @kernel.Term raise {
      let tm = x54
      let l = x55
      match l {
        More(h, tail=t) => aux(@bool.mk_disj(term_of_literal(amap, h), tm), t)
        Empty => tm
      }
    }
    fn(x56 : @list.List[Int64]) -> @kernel.Term raise {
      let l_1 = x56
      match @lib.rev(l_1) {
        Empty => false_tm
        More(h_1, tail=t_1) => aux(term_of_literal(amap, h_1), t_1)
      }
    }
  })
}

///|
let term_of_clause_c : @lib.Cell[((Int64) -> @kernel.Term raise) -> ((@list.List[Int64]) -> @kernel.Term raise) raise] = @lib.Cell::new("term_of_clause")

///|
/// `term_of_clause`
pub fn term_of_clause(x : (Int64) -> @kernel.Term raise) -> ((@list.List[Int64]) -> @kernel.Term raise) raise {
  (term_of_clause_c.get())(x)
}

///|
/// term_of_clauses
fn step_4() -> Unit raise {
  let true_tm = @term_syntax.parse_term("true")
  term_of_clauses_c.set(fn(x57 : (Int64) -> @kernel.Term raise) -> ((@list.List[@list.List[Int64]]) -> @kernel.Term raise) raise {
    let amap = x57
    fn aux(x59 : @kernel.Term, x60 : @list.List[@list.List[Int64]]) -> @kernel.Term raise {
      let tm = x59
      let l = x60
      match l {
        More(h, tail=t) => aux(@bool.mk_conj(term_of_clause(amap)(h), tm), t)
        Empty => tm
      }
    }
    fn(x61 : @list.List[@list.List[Int64]]) -> @kernel.Term raise {
      let l_1 = x61
      match @lib.rev(l_1) {
        Empty => true_tm
        More(h_1, tail=t_1) => aux(term_of_clause(amap)(h_1), t_1)
      }
    }
  })
}

///|
let term_of_clauses_c : @lib.Cell[((Int64) -> @kernel.Term raise) -> ((@list.List[@list.List[Int64]]) -> @kernel.Term raise) raise] = @lib.Cell::new("term_of_clauses")

///|
/// `term_of_clauses`
pub fn term_of_clauses(x : (Int64) -> @kernel.Term raise) -> ((@list.List[@list.List[Int64]]) -> @kernel.Term raise) raise {
  (term_of_clauses_c.get())(x)
}

///|
/// `dimacs_of_hol`
pub fn dimacs_of_hol(x62 : String, x63 : @kernel.Term) -> Unit raise {
  let fname = x62
  let tm = x63
  let m = count_conjuncts(1L, tm)
  let ats = @basics.atoms(tm)
  let n = Int::to_int64(@lib.length(ats))
  let (_, vmap) = @lib.rev_itlist(fn(x64 : @kernel.Term, x65 : (Int64, @lib.Func[@kernel.Term, Int64])) -> (Int64, @lib.Func[@kernel.Term, Int64]) raise {
    let a = x64
    let (n_1, f) = x65
    let t66 = @lib.update(a, n_1, f)
    ((n_1 + 1L), t66)
  }, ats, (1L, @lib.undefined()))
  let cnf_of_literal : (@kernel.Term) -> Int64 raise = fn(x67 : @kernel.Term) -> Int64 raise {
    let t = x67
    match t {
      @kernel.Term::Comb(@kernel.Term::Const("~", _), s) => (-(@lib.apply(vmap, s)))
      _ => @lib.apply(vmap, t)
    }
  }
  let string_of_clause : (@kernel.Term) -> String raise = fn(x68 : @kernel.Term) -> String raise {
    let cl = x68
    @lib.itlist(fn(x69 : @kernel.Term, x70 : String) -> String raise {
      let t_1 = x69
      let s_1 = x70
      let t71 = (" " + s_1)
      (Int64::to_string(cnf_of_literal(t_1)) + t71)
    }, @basics.disjuncts(cl), "0\n")
  }
  let fd = try {
    @lib.open_out(fname)
  } catch {
    @lib.SysError(_) => raise Failure(("dimacs_of_hol: can't open " + fname))
    e => raise e
  }
  let t72 = (" " + (Int64::to_string(m) + "\n"))
  @lib.output_string(fd, ("p cnf " + (Int64::to_string(n) + t72)))
  @lib.do_list(fn(x74 : @kernel.Term) -> Unit raise {
    (fn(x73 : String) -> Unit raise {
      @lib.output_string(fd, x73)
    })(string_of_clause(x74))
  }, list_conjuncts(tm))
  @lib.close_out(fd)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}

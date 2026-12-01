// Translated from upstream Rqe/util.ml; edit this file directly.

///|
/// `string_of_char`
pub fn string_of_char(x1 : Char) -> String raise {
  let c = x1
  @lib.string_make(1L, c)
}

///|
/// gensort
fn step_1() -> Unit raise {
  gensort_c.set((x7 : @list.List[(String, @kernel.HolType)]) => @lib.sort(fn(x4 : (String, @kernel.HolType), x5 : (String, @kernel.HolType)) -> Bool raise {
    let s6 = (fn(x2 : (String, @kernel.HolType)) -> (((String, @kernel.HolType)) -> Bool raise) raise {
      fn(x3 : (String, @kernel.HolType)) -> Bool raise {
        (@lib.compare(x2, x3) < 0)
      }
    })(x4)
    s6(x5)
  }, x7))
}

///|
let gensort_c : @lib.Cell[(@list.List[(String, @kernel.HolType)]) -> @list.List[(String, @kernel.HolType)] raise] = @lib.Cell::new("gensort")

///|
/// `gensort`
pub fn gensort(x : @list.List[(String, @kernel.HolType)]) -> @list.List[(String, @kernel.HolType)] raise {
  (gensort_c.get())(x)
}

///|
/// suppress
fn step_2() -> Unit raise {
  suppress_c.set(Ref::{ val: @list.List([]) })
}

///|
let suppress_c : @lib.Cell[Ref[@list.List[String]]] = @lib.Cell::new("suppress")

///|
/// `suppress`
pub fn suppress() -> Ref[@list.List[String]] {
  suppress_c.get()
}

///|
/// Rqe/util.ml:17
fn step_3() -> Unit raise {
  {
    suppress().val = @list.List(["==>", "?", "forall", "/\\", "\\/", ",", "~", "APPEND", "CONS", "HD", "LAST", "NIL", "=", "real_lt", "real_gt", "real_le", "real_ge", "BIT0", "BIT1", "NUMERAL", "real_of_num", "_0", "_1", "real_div", "real_mul", "real_pow", "COND"])
    ()
  }
}

///|
/// `get_type_list`
pub fn get_type_list(x8 : @kernel.Term) -> @list.List[(String, @kernel.HolType)] raise {
  let tm = x8
  match tm {
    @kernel.Term::Var(s, t) => {
      if @lib.mem(s, suppress().val) {
        @list.List([])
      } else {
        @list.List([(s, t)])
      }
    }
    @kernel.Term::Const(s_1, t_1) => {
      if @lib.mem(s_1, suppress().val) {
        @list.List([])
      } else {
        @list.List([(s_1, t_1)])
      }
    }
    @kernel.Term::Comb(t1, t2) => {
      let t9 = get_type_list(t2)
      get_type_list(t1).concat(t9)
    }
    @kernel.Term::Abs(t1_1, t2_1) => {
      let t10 = get_type_list(t2_1)
      get_type_list(t1_1).concat(t10)
    }
  }
}

///|
/// `my_print_type`
pub fn my_print_type(x11 : String, x12 : @kernel.HolType) -> Unit raise {
  let (s, t) = (x11, x12)
  @pp.std_formatter.print_string(("(\"" + (s + "\", ")))
  @printer.print_qtype(t)
  @pp.std_formatter.print_string(")\n")
}

///|
/// `my_print_typel`
pub fn my_print_typel(x13 : @list.List[(String, @kernel.HolType)]) -> Unit raise {
  let l = x13
  match l {
    Empty => ()
    More(h, tail=t) => {
      my_print_type(h.0, h.1)
      my_print_typel(t)
    }
  }
}

///|
/// `set_types`
pub fn set_types(x14 : @kernel.Term) -> @list.List[(String, @kernel.HolType)] raise {
  let tm = x14
  (fn(x16 : @list.List[(String, @kernel.HolType)]) -> @list.List[(String, @kernel.HolType)] raise {
    gensort((fn(x15 : @list.List[(String, @kernel.HolType)]) -> @list.List[(String, @kernel.HolType)] raise {
      @lib.setify(x15)
    })(x16))
  })(get_type_list(tm))
}

///|
/// print_term_types
fn step_4() -> Unit raise {
  print_term_types_c.set(fn(x17 : @kernel.Term) -> Unit raise {
    my_print_typel(set_types(x17))
  })
}

///|
let print_term_types_c : @lib.Cell[(@kernel.Term) -> Unit raise] = @lib.Cell::new("print_term_types")

///|
/// `print_term_types`
pub fn print_term_types(x : @kernel.Term) -> Unit raise {
  (print_term_types_c.get())(x)
}

///|
/// `print_thm_types`
pub fn print_thm_types(x18 : @kernel.Thm) -> Unit raise {
  let tm = x18
  print_term_types(@kernel.concl(tm))
}

///|
/// `goal_types`
pub fn goal_types(x19 : Unit) -> Unit raise {
  let _ = x19
  (fn(x21 : (@list.List[@kernel.Term], @kernel.Term)) -> Unit raise {
    print_term_types((fn(x20 : (@list.List[@kernel.Term], @kernel.Term)) -> @kernel.Term raise {
      x20.1
    })(x21))
  })((fn(_ : Unit) -> (@list.List[@kernel.Term], @kernel.Term) raise {
    @tactics.top_goal()
  })(()))
}

///|
/// `assum`
pub fn assum(x23 : Int64) -> @kernel.Term raise {
  let i = x23
  (fn(x26 : (@list.List[@kernel.Term], @kernel.Term)) -> @kernel.Term raise {
    ((x24 : @list.List[@kernel.Term]) => @rqe_lib.rev_ith(i, x24))((fn(x25 : (@list.List[@kernel.Term], @kernel.Term)) -> @list.List[@kernel.Term] raise {
      x25.0
    })(x26))
  })((fn(_ : Unit) -> (@list.List[@kernel.Term], @kernel.Term) raise {
    @tactics.top_goal()
  })(()))
}

///|
/// `assum_types`
pub fn assum_types(x28 : Int64) -> Unit raise {
  let i = x28
  (fn(x32 : (@list.List[@kernel.Term], @kernel.Term)) -> Unit raise {
    (fn(x30 : @list.List[@kernel.Term]) -> Unit raise {
      print_term_types(((x29 : @list.List[@kernel.Term]) => @rqe_lib.rev_ith(i, x29))(x30))
    })((fn(x31 : (@list.List[@kernel.Term], @kernel.Term)) -> @list.List[@kernel.Term] raise {
      x31.0
    })(x32))
  })((fn(_ : Unit) -> (@list.List[@kernel.Term], @kernel.Term) raise {
    @tactics.top_goal()
  })(()))
}

///|
/// `get_type`
pub fn get_type(x34 : String, x35 : @kernel.Thm) -> @kernel.HolType raise {
  let s = x34
  let thm = x35
  @lib.assoc(s, get_type_list(@kernel.concl(thm)))
}

///|
/// `exception Empty_stack`
pub(all) suberror Empty_stack {
  Empty_stack
}

///|
/// proof_stack
fn step_5() -> Unit raise {
  proof_stack_c.set(Ref::{ val: @list.List([]) })
}

///|
let proof_stack_c : @lib.Cell[Ref[@list.List[@tactics.Goalstack]]] = @lib.Cell::new("proof_stack")

///|
/// `proof_stack`
pub fn proof_stack() -> Ref[@list.List[@tactics.Goalstack]] {
  proof_stack_c.get()
}

///|
/// `push_proof`
pub fn push_proof(x36 : @kernel.Term) -> @tactics.Goalstack raise {
  let t = x36
  let t37 = proof_stack().val
  {
    proof_stack().val = (@list.List([@tactics.current_goalstack.val])).concat(t37)
    ()
  }
  @tactics.g(t)
}

///|
/// `pop_proof`
pub fn pop_proof(x38 : Unit) -> @tactics.Goalstack raise {
  let _ = x38
  match proof_stack().val {
    Empty => raise Empty_stack::Empty_stack
    More(h, tail=t) => {
      {
        @tactics.current_goalstack.val = h
        ()
      }
      {
        proof_stack().val = t
        ()
      }
      @tactics.p()
    }
  }
}

///|
/// `print_thm_no_hyps`
pub fn print_thm_no_hyps(x39 : @kernel.Thm) -> Unit raise {
  let th = x39
  let (asl, tm) = @kernel.dest_thm(th)
  if !@list.List::is_empty(asl) {
    @pp.std_formatter.print_string("...")
  } else {
    ()
  }
  {
    @pp.std_formatter.open_hbox()
  }
  @pp.std_formatter.print_string("|- ")
  @printer.print_term(tm)
  {
    @pp.std_formatter.close_box()
  }
}

///|
/// `print_trace_thm`
pub fn print_trace_thm(x40 : Bool, x41 : String, x42 : @kernel.Thm) -> Unit raise {
  let hyps = x40
  let msg = x41
  let th = x42
  let (_, _) = @kernel.dest_thm(th)
  {
    @pp.std_formatter.open_hbox()
  }
  @pp.std_formatter.print_string("------------------------\n ")
  @pp.std_formatter.print_string((msg + "\n"))
  if hyps {
    @printer.print_thm(th)
  } else {
    print_thm_no_hyps(th)
  }
  @pp.std_formatter.print_string("\n========================\n ")
  {
    @pp.std_formatter.close_box()
  }
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
}

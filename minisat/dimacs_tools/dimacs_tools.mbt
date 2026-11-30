// Translated from upstream Minisat/dimacs_tools.ml; edit this file directly.

///|
/// sat_var_map
fn step_1() -> Unit raise {
  sat_var_map_c.set(Ref::{ val: (1L, @sat_common_tools.empty()) })
}

///|
let sat_var_map_c : @lib.Cell[Ref[(Int64, @omap.T[@kernel.Term, (@kernel.Term, Int64)])]] = @lib.Cell::new("sat_var_map")

///|
/// `sat_var_map`
pub fn sat_var_map() -> Ref[(Int64, @omap.T[@kernel.Term, (@kernel.Term, Int64)])] {
  sat_var_map_c.get()
}

///|
/// sat_var_arr
fn step_2() -> Unit raise {
  sat_var_arr_c.set(Ref::{ val: @lib.array_make(0L, @sat_common_tools.t_tm()) })
}

///|
let sat_var_arr_c : @lib.Cell[Ref[FixedArray[@kernel.Term]]] = @lib.Cell::new("sat_var_arr")

///|
/// `sat_var_arr`
pub fn sat_var_arr() -> Ref[FixedArray[@kernel.Term]] {
  sat_var_arr_c.get()
}

///|
/// `initSatVarMap`
pub fn initsatvarmap(x1 : Int64) -> Unit raise {
  let var_count = x1
  {
    sat_var_map().val = (1L, @sat_common_tools.empty())
    ()
  }
  {
    sat_var_arr().val = @lib.array_make((var_count + 1L), @sat_common_tools.t_tm())
    ()
  }
}

///|
/// `lookup_sat_var`
pub fn lookup_sat_var(x2 : @kernel.Term) -> Int64 raise {
  let s = x2
  let (c, svm) = sat_var_map().val
  (try {
    @sat_common_tools.find(s, svm)
  } catch {
    @lib.NotFound => {
      let svm_p = @sat_common_tools.add(s, (s, c), svm)
      let _ = {
        sat_var_map().val = ((c + 1L), svm_p)
        ()
      }
      let _ = try {
        @lib.array_set(sat_var_arr().val, @lib.int64_to_int(c), s)
      } catch {
        @num.InvalidArgument(_) => {
          let t3 = ("::" + (Int64::to_string(c) + "\n"))
          raise Failure(("lookup_sat_varError: " + (@printer.string_of_term(s) + t3)))
        }
        e => raise e
      }
      (@sat_common_tools.t_tm(), c)
    }
    e => raise e
  }).1
}

///|
/// `lookup_sat_num`
pub fn lookup_sat_num(x4 : Int64) -> @kernel.Term raise {
  let n = x4
  try {
    @lib.array_get(sat_var_arr().val, @lib.int64_to_int(n))
  } catch {
    @num.InvalidArgument(_) => raise Failure(("lookup_sat_numError: " + (Int64::to_string(n) + "\n")))
    e => raise e
  }
}

///|
/// `showSatVarMap`
pub fn showsatvarmap(x5 : Unit) -> ((Int64, @list.List[(@kernel.Term, Int64)])) raise {
  let _ = x5
  let (c, st) = sat_var_map().val
  (c, @lib.map(fn(x6 : (@kernel.Term, (@kernel.Term, Int64))) -> (@kernel.Term, Int64) raise {
    x6.1
  }, @sat_common_tools.tm_listitems(st)))
}

///|
/// `all_string_of_term`
pub fn all_string_of_term(x7 : @kernel.Term) -> String raise {
  let t = x7
  let t8 = (" : " + @printer.string_of_type(@kernel.type_of(t)))
  (@printer.string_of_term(t) + t8)
}

///|
/// `print_all_term`
pub fn print_all_term(x9 : @kernel.Term) -> Unit raise {
  let t = x9
  @pp.std_formatter.print_string(all_string_of_term(t))
}

///|
/// `exception Lit_to_int_err`
pub(all) suberror Lit_to_int_err {
  Lit_to_int_err(String)
}

///|
/// `literalToInt`
pub fn literaltoint(x10 : @kernel.Term) -> ((Bool, Int64)) raise {
  let t = x10
  let (sign, v) = if @basics.is_neg(t) {
    let t1 = @basics.dest_neg(t)
    if (@kernel.type_of(t1) == @kernel.bool_ty) {
      (true, t1)
    } else {
      raise Lit_to_int_err::Lit_to_int_err(all_string_of_term(t))
    }
  } else {
    if (@kernel.type_of(t) == @kernel.bool_ty) {
      (false, t)
    } else {
      raise Lit_to_int_err::Lit_to_int_err(all_string_of_term(t))
    }
  }
  let v_num = lookup_sat_var(v)
  (sign, v_num)
}

///|
/// `intToLiteral`
pub fn inttoliteral(x11 : Int64) -> @kernel.Term raise {
  let n = x11
  let t = lookup_sat_num(Int64::abs(n))
  if (n >= 0L) {
    t
  } else {
    @bool.mk_neg(t)
  }
}

///|
/// `termToDimacs`
pub fn termtodimacs(x12 : @kernel.Term) -> @list.List[@list.List[(Bool, Int64)]] raise {
  let t = x12
  @lib.itlist(fn(x13 : @kernel.Term, x14 : @list.List[@list.List[(Bool, Int64)]]) -> @list.List[@list.List[(Bool, Int64)]] raise {
    let c = x13
    let d = x14
    d.prepend(@lib.map(literaltoint, @basics.disjuncts(c)))
  }, @basics.conjuncts(t), @list.List([]))
}

///|
/// prefix
fn step_3() -> Unit raise {
  prefix_c.set(Ref::{ val: "v" })
}

///|
let prefix_c : @lib.Cell[Ref[String]] = @lib.Cell::new("prefix")

///|
/// `prefix`
pub fn prefix() -> Ref[String] {
  prefix_c.get()
}

///|
/// `intToPrefixedLiteral`
pub fn inttoprefixedliteral(x15 : Int64) -> @kernel.Term raise {
  let n = x15
  if (n >= 0L) {
    let t16 = Int64::to_string(n)
    @kernel.mk_var((prefix().val + t16), @kernel.bool_ty)
  } else {
    let t17 = Int64::to_string(Int64::abs(n))
    @bool.mk_neg(@kernel.mk_var((prefix().val + t17), @kernel.bool_ty))
  }
}

///|
/// `buildClause`
pub fn buildclause(x18 : @list.List[Int64]) -> @kernel.Term raise {
  let l = x18
  let t21 = @lib.tl(l)
  @lib.fold_left(fn(x19 : @kernel.Term, x20 : Int64) -> @kernel.Term raise {
    let t = x19
    let n = x20
    @bool.mk_disj(inttoprefixedliteral(n), t)
  }, inttoprefixedliteral(@lib.hd(l)), t21)
}

///|
/// `dimacsToTerm_aux`
pub fn dimacstoterm_aux(x22 : @list.List[Int64], x23 : @list.List[Int64]) -> ((@kernel.Term, @list.List[Int64])) raise {
  let acc = x22
  match x23 {
    Empty => (buildclause(acc), @list.List([]))
    More(0L, tail=l) => (buildclause(acc), l)
    More(x, tail=l_1) => dimacstoterm_aux(acc.prepend(x), l_1)
  }
}

///|
/// `dimacsToTerm`
pub fn dimacstoterm(x24 : @list.List[Int64]) -> @kernel.Term raise {
  let l = x24
  let (t, l1) = dimacstoterm_aux(@list.List([]), l)
  if (Int::to_int64(@lib.length(l1)) == 0L) {
    t
  } else {
    @bool.mk_conj(t, dimacstoterm(l1))
  }
}

///|
/// `literalToString`
pub fn literaltostring(x25 : Bool, x26 : Int64) -> String raise {
  let b = x25
  let n = x26
  if b {
    ("-" + Int64::to_string(n))
  } else {
    Int64::to_string(n)
  }
}

///|
/// tmp_name
fn step_4() -> Unit raise {
  tmp_name_c.set(Ref::{ val: "undefined" })
}

///|
let tmp_name_c : @lib.Cell[Ref[String]] = @lib.Cell::new("tmp_name")

///|
/// `tmp_name`
pub fn tmp_name() -> Ref[String] {
  tmp_name_c.get()
}

///|
/// `termToDimacsFile`
pub fn termtodimacsfile(x27 : String?, x28 : @kernel.Term, x29 : Int64) -> String raise {
  let fname = x27
  let t = x28
  let var_count = x29
  let clause_count = Int::to_int64(@lib.length(@basics.conjuncts(t)))
  let _ = initsatvarmap(var_count)
  let dlist = termtodimacs(t)
  let tmp = @lib.temp_file("sat", "")
  let tmpname = match fname {
    Some(fname_1) => (fname_1 + ".cnf")
    None => (tmp + ".cnf")
  }
  let outstr = @lib.open_out(tmpname)
  let out : (String) -> Unit raise = fn(x30 : String) -> Unit raise {
    let s = x30
    @lib.output_string(outstr, s)
  }
  out("c File ")
  out(tmpname)
  out(" generated by HolSatLib\n")
  out("c\n")
  out("p cnf ")
  out(Int64::to_string(var_count))
  out(" ")
  out(Int64::to_string(clause_count))
  out("\n")
  @lib.do_list(fn(x31 : @list.List[(Bool, Int64)]) -> Unit raise {
    let l = x31
    @lib.do_list(fn(x32 : (Bool, Int64)) -> Unit raise {
      let (x, y) = x32
      out(literaltostring(x, y))
      out(" ")
    }, l)
    out("\n0\n")
  }, dlist)
  @lib.close_out(outstr)
  {
    tmp_name().val = tmp
    ()
  }
  let res = match fname {
    Some(_) => tmpname
    None => tmp
  }
  res
}

///|
/// `exception Read_dimacs_error`
pub(all) suberror Read_dimacs_error {
  Read_dimacs_error
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
}

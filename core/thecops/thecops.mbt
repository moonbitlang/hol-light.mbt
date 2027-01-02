// Translated from upstream thecops.ml; edit this file directly.

///|
using @list {type List}

///|
let thm_store : @theory.Store = @theory.store("thecops")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// hashek_def
fn step_1() -> Unit raise {
  thm_store.set(
    "hashek_def",
    @drule.new_definition(@term_syntax.parse_term("(hashek : Bool) == true")),
  )
}

///|
/// hashek_tm
fn step_2() -> Unit raise {
  hashek_tm_c.set(@term_syntax.parse_term("hashek"))
}

///|
let hashek_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("hashek_tm")

///|
/// `hashek_tm`
fn hashek_tm() -> @kernel.Term {
  hashek_tm_c.get()
}

///|
/// hashek_thm
fn step_3() -> Unit raise {
  let t1 = @simp.simp_tac(@list.singleton(thm_store.get("hashek_def")))
  thm_store.set(
    "hashek_thm",
    @tactics.prove(@term_syntax.parse_term("hashek"), t1),
  )
}

///|
/// hashek_prop
fn step_4() -> Unit raise {
  let t2 = @simp.simp_tac(@list.singleton(thm_store.get("hashek_def")))
  thm_store.set(
    "hashek_prop",
    @tactics.prove(
      @term_syntax.parse_term(
        "((x : Bool) && hashek → (y : Bool) && hashek) → x → y",
      ),
      t2,
    ),
  )
}

///|
/// hashek_eq
fn step_5() -> Unit raise {
  let t3 = @simp.simp_tac(@list.singleton(thm_store.get("hashek_def")))
  thm_store.set(
    "hashek_eq",
    @tactics.prove(@term_syntax.parse_term("!hashek == false"), t3),
  )
}

///|
/// `MARK_CONCL`
fn mark_concl(label : String) -> @tactics.Tactic raise {
  let t36 = @class.refute_then(th => @tactics.assume_tac(th))
  let t32 = @tactics.disch_then(fn(
    th_1 : @kernel.Thm,
  ) -> @tactics.Tactic raise {
    @tactics.every(@bool.conjuncts_rule(th_1).map(@tactics.assume_tac))
  })
  let t26 = @tactics.match_mp_tac(thm_store.get("hashek_prop"))
  let t13 = @tactics.pop_assum_list(fn(
    l : List[@kernel.Thm],
  ) -> @tactics.Tactic raise {
    @tactics.assume_tac(
      if l.is_empty() {
        @bool.thm("TRUTH")
      } else {
        @lib.end_itlist(@bool.conj, l)
      },
    )
  })
  let t10 = @simp.rewrite_tac(
    @list.singleton(
      @class.taut(@term_syntax.parse_term("∀ t : Bool, (!t → false) == t")),
    ),
  )
  @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.use_then(label, fn(
                    th : @kernel.Thm,
                  ) -> @tactics.Tactic {
                    @tactics.undisch_tac(@kernel.concl(th))
                  }),
                  fn(g : @tactics.Goal) -> @tactics.Goalstate raise {
                    if @basics.is_imp(g.1) {
                      ()
                    } else {
                      raise @lib.AssertFailure("tscript.ml:27:5")
                    }
                    let t9 = @term_syntax.parse_term("false")
                    if @basics.dest_imp(g.1).1 == t9 {
                      ()
                    } else {
                      raise @lib.AssertFailure("tscript.ml:30:5")
                    }
                    @tactics.all_tac(g)
                  },
                ),
                t10,
              ),
              t13,
            ),
            fn(g_1 : @tactics.Goal) -> @tactics.Goalstate raise {
              if Int32::to_int64(g_1.0.length()) == 1L {
                ()
              } else {
                raise @lib.AssertFailure("tscript.ml:36:12")
              }
              @tactics.all_tac(g_1)
            },
          ),
          fn(x25 : @tactics.Goal) -> @tactics.Goalstate raise {
            (fn(x24 : @tactics.Goal) -> @tactics.Tactic {
              ((x22 : List[(String, @kernel.Thm)]) => {
                @tactics.map_every(
                  fn(x21 : (String, @kernel.Thm)) -> @tactics.Tactic {
                    (fn(x19 : @kernel.Thm) -> @tactics.Tactic {
                      @tactics.undisch_tac(@kernel.concl(x19))
                    })(x21.1)
                  },
                  x22,
                )
              })(x24.0)
            })(x25)(x25)
          },
        ),
        t26,
      ),
      t32,
    ),
    t36,
  )
}

///|
/// MARK_ASSUMS
fn step_6() -> Unit raise {
  let t37 = @term_syntax.parse_term("hashek")
  mark_assums_c.set(
    @tactics.rule_assum_tac((x38 : @kernel.Thm) => @bool.disch(t37, x38)),
  )
}

///|
let mark_assums_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("MARK_ASSUMS")

///|
/// `MARK_ASSUMS`
fn mark_assums(x : @tactics.Goal) -> @tactics.Goalstate raise {
  mark_assums_c.get()(x)
}

///|
/// `strom`
type Strom[TA] = (Unit) -> TA raise

///|
/// `exception End_of_strom`
priv suberror End_of_strom {
  End_of_strom
}

///|
/// `nil`
fn[TA] nil(_ : Unit) -> TA raise {
  raise End_of_strom::End_of_strom
}

///|
/// `cons`
fn[TA] cons(x : TA, l : (Unit) -> TA raise) -> (Unit) -> TA raise {
  let past = Ref::{ val: false, }
  fn(_ : Unit) -> TA raise {
    if past.val {
      l(())
    } else {
      {
        past.val = true
        ()
      }
      x
    }
  }
}

///|
/// `append`
fn[TA] append(
  xs : (Unit) -> TA raise,
  ys : (Unit) -> TA raise,
) -> (Unit) -> TA raise {
  let past = Ref::{ val: false, }
  fn(_ : Unit) -> TA raise {
    if past.val {
      ys(())
    } else {
      xs(()) catch {
        End_of_strom::End_of_strom => {
          {
            past.val = true
            ()
          }
          ys(())
        }
        e => raise e
      }
    }
  }
}

///|
/// `of_list`
fn[TA] of_list(l : List[TA]) -> (Unit) -> TA raise {
  let r = Ref::{ val: l, }
  fn(_ : Unit) -> TA raise {
    match r.val {
      Empty => raise End_of_strom::End_of_strom
      More(x, tail=xs) => {
        {
          r.val = xs
          ()
        }
        x
      }
    }
  }
}

///|
/// `map`
fn[TA, TB] map(
  f : (TB) -> TA raise,
  l : (Unit) -> TB raise,
  _ : Unit,
) -> TA raise {
  f(l(()))
}

///|
/// `filter`
fn[TA] filter(
  p : (TA) -> Bool raise,
  l : (Unit) -> TA raise,
  _ : Unit,
) -> TA raise {
  let x = l(())
  if p(x) {
    x
  } else {
    filter(p, l, ())
  }
}

///|
/// `filter_map`
fn[TA, TB] filter_map(
  f : (TB) -> TA? raise,
  l : (Unit) -> TB raise,
  _ : Unit,
) -> TA raise {
  match f(l(())) {
    None => filter_map(f, l, ())
    Some(y) => y
  }
}

///|
/// `concat_map`
fn[TA, TB] concat_map(
  f : (TB) -> ((Unit) -> TA raise) raise,
  l : (Unit) -> TB raise,
) -> (Unit) -> TA raise {
  let last = Ref::{ val: nil, }
  fn concat_map_1(_ : Unit) -> TA raise {
    (last.val)(()) catch {
      End_of_strom::End_of_strom => {
        {
          last.val = f(l(()))
          ()
        }
        concat_map_1(())
      }
      e => raise e
    }
  }
  concat_map_1
}

///|
/// `next_opt`
fn[TA] next_opt(l : (Unit) -> TA raise) -> TA? raise {
  Some(l(())) catch {
    End_of_strom::End_of_strom => None
    e => raise e
  }
}

///|
/// `cache`
fn[TA] cache(f : (Unit) -> ((Unit) -> TA raise) raise) -> (Unit) -> TA raise {
  let result = Ref::{ val: None, }
  fn(_ : Unit) -> TA raise {
    match result.val {
      None => {
        let l : (Unit) -> TA raise = f(())
        {
          result.val = Some(l)
          ()
        }
        l(())
      }
      Some(l_1) => l_1(())
    }
  }
}

///|
/// `cut`
fn[TA] cut(
  xs : (Unit) -> TA raise,
  ys : (Unit) -> TA raise,
) -> (Unit) -> TA raise {
  let cut_1 = Ref::{ val: false, }
  let past = Ref::{ val: false, }
  fn(_ : Unit) -> TA raise {
    if past.val {
      ys(())
    } else if cut_1.val {
      nil(())
    } else {
      try {
        let x = xs(())
        {
          cut_1.val = true
          ()
        }
        x
      } catch {
        End_of_strom::End_of_strom => {
          {
            past.val = true
            ()
          }
          ys(())
        }
        e => raise e
      }
    }
  }
}

///|
/// `var`
fn var_(v : Int64) -> @meson.FolTerm {
  @meson.FolTerm::Fvar(v)
}

///|
/// `negate_lit`
fn[TA] negate_lit(x95 : Int64, x96 : TA) -> (Int64, TA) {
  let (i, l) = (x95, x96)
  (-i, l)
}

///|
/// `term_max_var`
fn term_max_var(acc : Int64, x98 : @meson.FolTerm) -> Int64 raise {
  match x98 {
    @meson.FolTerm::Fvar(x) => if acc >= x { acc } else { x }
    @meson.FolTerm::Fnapp(_, l) => l.fold(init=acc, term_max_var)
  }
}

///|
/// `lit_max_var`
fn[TA] lit_max_var(
  acc : Int64,
  x100 : (TA, List[@meson.FolTerm]),
) -> Int64 raise {
  let (_, a) = x100
  a.fold(init=acc, term_max_var)
}

///|
/// `map_term_vars`
fn map_term_vars(
  f : (Int64) -> @meson.FolTerm raise,
  x102 : @meson.FolTerm,
) -> @meson.FolTerm raise {
  match x102 {
    @meson.FolTerm::Fvar(v) => f(v)
    @meson.FolTerm::Fnapp(p, t) =>
      @meson.FolTerm::Fnapp(
        p,
        t.map((x103 : @meson.FolTerm) => map_term_vars(f, x103)),
      )
  }
}

///|
/// `map_lit_vars`
fn[TA] map_lit_vars(
  f : (Int64) -> @meson.FolTerm raise,
  x105 : (TA, List[@meson.FolTerm]),
) -> (TA, List[@meson.FolTerm]) raise {
  let (p, a) = x105
  (p, a.map((x106 : @meson.FolTerm) => map_term_vars(f, x106)))
}

///|
/// `map_term`
fn[TA] map_term(
  fv : (Int64) -> TA raise,
  fa : ((Int64, List[@meson.FolTerm])) -> TA raise,
  x109 : @meson.FolTerm,
) -> TA raise {
  match x109 {
    @meson.FolTerm::Fvar(v) => fv(v)
    @meson.FolTerm::Fnapp(p, a) => fa((p, a))
  }
}

///|
/// `term_ground`
fn term_ground(t : @meson.FolTerm) -> Bool raise {
  map_term(
    (x111 : Int64) => @firstorder.const_(false, x111),
    fn(x112 : (Int64, List[@meson.FolTerm])) -> Bool raise {
      lit_ground(x112.0, x112.1)
    },
    t,
  )
}

///|
/// `lit_ground`
fn lit_ground(x113 : Int64, x114 : List[@meson.FolTerm]) -> Bool raise {
  let (_, a) = (x113, x114)
  a.all(term_ground)
}

///|
/// `pp_interleave`
fn[TA, TB, TC] pp_interleave(
  sep : (TB) -> TA raise,
  fn_ : (TB) -> ((TC) -> Unit raise) raise,
  f : TB,
  x118 : List[TC],
) -> Unit raise {
  match x118 {
    More(x, tail=More(_, tail=_) as xs) => {
      fn_(f)(x)
      ignore(sep(f))
      pp_interleave(sep, fn_, f, xs)
    }
    More(x_1, tail=Empty) => fn_(f)(x_1)
    Empty => ()
  }
}

///|
/// `pp_iter`
fn[TA] pp_iter(
  sep : String,
) -> ((@pp.Formatter) -> ((TA) -> Unit raise) raise) -> ((@pp.Formatter) -> ((
  List[TA],
) -> Unit raise) raise) raise {
  fn(
    x125 : (@pp.Formatter) -> ((TA) -> Unit raise) raise,
  ) -> (@pp.Formatter) -> ((List[TA]) -> Unit raise) raise {
    fn(x126 : @pp.Formatter) -> (List[TA]) -> Unit raise {
      fn(x127 : List[TA]) -> Unit raise {
        ((
          x122 : (@pp.Formatter) -> ((TA) -> Unit raise) raise,
          x123 : @pp.Formatter,
          x124 : List[TA],
        ) => {
          pp_interleave(
            fn(f : @pp.Formatter) -> Unit {
              @pp.Formatter::print_string(f, sep)
            },
            x122,
            x123,
            x124,
          )
        })(x125, x126, x127)
      }
    }
  }
}

///|
/// `pp_iter_sp`
fn[TA] pp_iter_sp(
  sep : String,
  fn_ : (@pp.Formatter) -> ((TA) -> Unit raise) raise,
) -> (@pp.Formatter) -> ((List[TA]) -> Unit raise) raise {
  let sep_1 : (@pp.Formatter) -> Unit raise = fn(f : @pp.Formatter) -> Unit {
    @pp.Formatter::print_string(f, Char::to_string(' '))
    @pp.Formatter::print_string(f, sep)
    @pp.Formatter::print_space(f)
  }
  fn(x134 : @pp.Formatter) -> (List[TA]) -> Unit raise {
    fn(x135 : List[TA]) -> Unit raise {
      ((x132 : @pp.Formatter, x133 : List[TA]) => {
        pp_interleave(sep_1, fn_, x132, x133)
      })(x134, x135)
    }
  }
}

///|
/// `pp_enclose`
fn[TA, TB] pp_enclose(
  start : String,
  stop : String,
  fn_ : (@pp.Formatter) -> ((TB) -> TA raise) raise,
  f : @pp.Formatter,
  x : TB,
) -> Unit raise {
  @pp.Formatter::print_string(f, start)
  ignore(fn_(f)(x))
  @pp.Formatter::print_string(f, stop)
}

///|
/// `pp_enclose_cut`
fn[TA, TB] pp_enclose_cut(
  start : String,
  stop : String,
  fn_ : (@pp.Formatter) -> ((TA) -> TB raise) raise,
) -> (@pp.Formatter) -> ((TA) -> Unit raise) raise {
  fn(x149 : @pp.Formatter) -> (TA) -> Unit raise {
    fn(x150 : TA) -> Unit raise {
      ((x147 : @pp.Formatter, x148 : TA) => {
        pp_enclose(
          start,
          stop,
          fn(f : @pp.Formatter) -> (TA) -> Unit raise {
            fn(x : TA) -> Unit raise {
              ignore(fn_(f)(x))
              @pp.Formatter::print_cut(f)
            }
          },
          x147,
          x148,
        )
      })(x149, x150)
    }
  }
}

///|
/// `pp_enum`
fn[TA] pp_enum(
  sep : String,
  start : String,
  stop : String,
  fn_ : (@pp.Formatter) -> ((TA) -> Unit raise) raise,
) -> ((@pp.Formatter) -> ((List[TA]) -> Unit raise) raise) raise {
  let t156 = pp_iter(sep)(fn_)
  fn(x159 : @pp.Formatter) -> (List[TA]) -> Unit raise {
    fn(x160 : List[TA]) -> Unit raise {
      ((x157 : @pp.Formatter, x158 : List[TA]) => {
        pp_enclose(start, stop, t156, x157, x158)
      })(x159, x160)
    }
  }
}

///|
/// `pp_with_box`
fn[TA, TB] pp_with_box(
  i : Int64,
  fn_ : (@pp.Formatter) -> ((TB) -> TA raise) raise,
  f : @pp.Formatter,
  x : TB,
) -> Unit raise {
  @pp.Formatter::open_box(f, @lib.int64_to_int(i))
  ignore(fn_(f)(x))
  @pp.Formatter::close_box(f)
}

///|
/// `pp_nl`
fn[TA, TB] pp_nl(
  fn_ : (@pp.Formatter) -> ((TB) -> TA raise) raise,
  f : @pp.Formatter,
  x : TB,
) -> Unit raise {
  ignore(fn_(f)(x))
  @pp.Formatter::print_newline(f)
}

///|
/// `pp_print_null`
fn[TA, TB] pp_print_null(_ : TA, _ : TB) -> Unit {
  ()
}

///|
/// `pp_print_var`
fn pp_print_var(f : @pp.Formatter, i : Int64) -> Unit raise {
  @pp.Formatter::print_string(
    f,
    Char::to_string(
      @lib.char_chr(@lib.int64_to_int(65L + @lib.mod_int64(i, 26L))),
    ),
  )
  if i > 25L {
    @pp.Formatter::print_string(f, Int64::to_string(@lib.div_int64(i, 26L)))
  } else {
    ()
  }
}

///|
/// `pp_print_fterm`
fn pp_print_fterm(f : @pp.Formatter, x173 : @meson.FolTerm) -> Unit raise {
  match x173 {
    @meson.FolTerm::Fvar(i) => pp_print_var(f, i)
    @meson.FolTerm::Fnapp(i_1, l) => {
      @printer.pp_print_term(f, @meson.hol_of_const(i_1))
      if !l.is_empty() {
        pp_enum(",", "(", ")", fn(
          x174 : @pp.Formatter,
        ) -> (@meson.FolTerm) -> Unit raise {
          fn(x175 : @meson.FolTerm) -> Unit raise { pp_print_fterm(x174, x175) }
        })(f)(l)
      } else {
        ()
      }
    }
  }
}

///|
/// `pp_print_lit`
fn pp_print_lit(
  f : @pp.Formatter,
  x177 : (Int64, List[@meson.FolTerm]),
) -> Unit raise {
  let (i, l) = x177
  if i < 0L {
    @pp.Formatter::print_string(f, Char::to_string('~'))
  } else {
    ()
  }
  @printer.pp_print_term(f, @meson.hol_of_const(Int64::abs(i)))
  if !l.is_empty() {
    pp_enum(",", "(", ")", fn(
      x178 : @pp.Formatter,
    ) -> (@meson.FolTerm) -> Unit raise {
      fn(x179 : @meson.FolTerm) -> Unit raise { pp_print_fterm(x178, x179) }
    })(f)(l)
  } else {
    ()
  }
}

///|
/// string_of_fterm
fn step_7() -> Unit raise {
  string_of_fterm_c.set(
    @printer.print_to_string(fn(
      x180 : @pp.Formatter,
    ) -> (@meson.FolTerm) -> Unit raise {
      fn(x181 : @meson.FolTerm) -> Unit raise { pp_print_fterm(x180, x181) }
    }),
  )
}

///|
let string_of_fterm_c : @lib.Cell[(@meson.FolTerm) -> String raise] = @lib.Cell::new(
  "string_of_fterm",
)

///|
/// `string_of_fterm`
fn string_of_fterm(x : @meson.FolTerm) -> String raise {
  string_of_fterm_c.get()(x)
}

///|
/// string_of_lit
fn step_8() -> Unit raise {
  string_of_lit_c.set(
    @printer.print_to_string(fn(
      x182 : @pp.Formatter,
    ) -> ((Int64, List[@meson.FolTerm])) -> Unit raise {
      fn(x183 : (Int64, List[@meson.FolTerm])) -> Unit raise {
        pp_print_lit(x182, x183)
      }
    }),
  )
}

///|
let string_of_lit_c : @lib.Cell[((Int64, List[@meson.FolTerm])) -> String raise] = @lib.Cell::new(
  "string_of_lit",
)

///|
/// `string_of_lit`
fn string_of_lit(x : (Int64, List[@meson.FolTerm])) -> String raise {
  string_of_lit_c.get()(x)
}

///|
/// string_of_lits
fn step_9() -> Unit raise {
  string_of_lits_c.set(
    @printer.print_to_string(
      pp_iter(", ")(fn(
        x184 : @pp.Formatter,
      ) -> ((Int64, List[@meson.FolTerm])) -> Unit raise {
        fn(x185 : (Int64, List[@meson.FolTerm])) -> Unit raise {
          pp_print_lit(x184, x185)
        }
      }),
    ),
  )
}

///|
let string_of_lits_c : @lib.Cell[
  (List[(Int64, List[@meson.FolTerm])]) -> String raise,
] = @lib.Cell::new("string_of_lits")

///|
/// `string_of_lits`
fn string_of_lits(x : List[(Int64, List[@meson.FolTerm])]) -> String raise {
  string_of_lits_c.get()(x)
}

///|
/// `contrapositive`
type Contrapositive = (
  List[@meson.FolTerm],
  List[@meson.FolAtom],
  Int64,
  (Int64, @kernel.Thm),
)

///|
/// `clause_max_var`
fn[TA] clause_max_var(cl : List[(TA, List[@meson.FolTerm])]) -> Int64 raise {
  1L + cl.fold(init=-1L, lit_max_var)
}

///|
/// `mapentry`
fn[TA, TB] mapentry(
  x187 : (List[(TA, List[@meson.FolTerm])], (TA, List[@meson.FolTerm])),
  x188 : TB,
) -> (List[@meson.FolTerm], List[(TA, List[@meson.FolTerm])], Int64, TB) raise {
  let ((cl_rest, (p, args)), th) = (x187, x188)
  (args, cl_rest, clause_max_var(cl_rest.prepend((p, args))), th)
}

///|
let db_map : Map[Int64, List[Contrapositive]] = Map([], capacity=10017)

///|
/// `db`
fn db() -> Map[Int64, List[Contrapositive]] {
  db_map
}

///|
/// `axioms2db`
fn axioms2db(ths : List[@kernel.Thm]) -> Unit raise {
  db().clear()
  ((
    x193 : List[
      (
        Int64,
        List[
          (
            (List[@meson.FolAtom], (Int64, List[@meson.FolTerm])),
            (Int64, @kernel.Thm),
          ),
        ],
      ),
    ],
  ) => {
    x193.each(fn(
      x190 : (
        Int64,
        List[
          (
            (List[@meson.FolAtom], (Int64, List[@meson.FolTerm])),
            (Int64, @kernel.Thm),
          ),
        ],
      ),
    ) -> Unit raise {
      let (p, l) = x190
      let t192 = l.map(fn(
        x191 : (
          (List[@meson.FolAtom], (Int64, List[@meson.FolTerm])),
          (Int64, @kernel.Thm),
        ),
      ) -> (
        List[@meson.FolTerm],
        List[@meson.FolAtom],
        Int64,
        (Int64, @kernel.Thm),
      ) raise {
        mapentry(x191.0, x191.1)
      })
      db().set(-p, t192)
    })
  })(@firstorder.fol_of_hol_clauses(ths))
}

///|
/// `db_entries`
fn[TA] db_entries(lit : (Int64, TA)) -> List[Contrapositive] {
  try {
    match db().get(lit.0) {
      Some(v) => v
      None => raise @lib.NotFound
    }
  } catch {
    @lib.NotFound => List([])
  }
}

///|
/// `lit`
type Lit = (Int64, List[@meson.FolTerm])

///|
/// `iterm`
type Iterm = @meson.FolTerm

///|
/// `offset_term`
fn offset_term(off : Int64, tm : @meson.FolTerm) -> @meson.FolTerm raise {
  match tm {
    @meson.FolTerm::Fvar(v) => @meson.FolTerm::Fvar(v + off)
    @meson.FolTerm::Fnapp(f, a) =>
      @meson.FolTerm::Fnapp(
        f,
        a.map((x197 : @meson.FolTerm) => offset_term(off, x197)),
      )
  }
}

///|
/// `offset_lit`
fn[TA] offset_lit(
  off : Int64,
  x199 : (TA, List[@meson.FolTerm]),
) -> (TA, List[@meson.FolTerm]) raise {
  let (p, pa) = x199
  (p, pa.map((x200 : @meson.FolTerm) => offset_term(off, x200)))
}

///|
/// `exception Unify`
priv suberror Unify {
  Unify
}

///|
/// `istriv`
fn istriv(
  sub : List[(Int64, @meson.FolTerm)],
  x : Int64,
  x203 : @meson.FolTerm,
) -> Bool raise {
  match x203 {
    @meson.FolTerm::Fvar(y) =>
      y == x ||
      (match sub.lookup(y) {
        Some(t) => istriv(sub, x, t)
        None => false
      })
    @meson.FolTerm::Fnapp(_, a) =>
      a.any((x204 : @meson.FolTerm) => istriv(sub, x, x204)) &&
      @lib.raise_error(Unify::Unify)
  }
}

///|
/// `add_subst`
fn add_subst(
  sub : List[(Int64, @meson.FolTerm)],
  x : Int64,
  t : @meson.FolTerm,
) -> List[(Int64, @meson.FolTerm)] raise {
  if istriv(sub, x, t) {
    sub
  } else {
    sub.prepend((x, t))
  }
}

///|
/// `unify_tm`
fn unify_tm(
  sub : List[(Int64, @meson.FolTerm)],
  tm1 : @meson.FolTerm,
  tm2 : @meson.FolTerm,
) -> List[(Int64, @meson.FolTerm)] raise {
  match (tm1, tm2) {
    (@meson.FolTerm::Fnapp(f, fargs), @meson.FolTerm::Fnapp(g, gargs)) =>
      if f != g {
        raise Unify::Unify
      } else {
        unify_tms(sub, fargs, gargs)
      }
    (tm, @meson.FolTerm::Fvar(x)) | (@meson.FolTerm::Fvar(x), tm) =>
      match sub.lookup(x) {
        Some(t) => unify_tm(sub, tm, t)
        None => add_subst(sub, x, tm)
      }
  }
}

///|
/// `unify_tms`
fn unify_tms(
  sub_1 : List[(Int64, @meson.FolTerm)],
  l1 : List[@meson.FolTerm],
  l2 : List[@meson.FolTerm],
) -> List[(Int64, @meson.FolTerm)] raise {
  @lib.list_fold_left2(unify_tm, sub_1, l1, l2)
}

///|
/// `unify_tm_off`
fn unify_tm_off(
  off : Int64,
  sub : List[(Int64, @meson.FolTerm)],
  t1 : @meson.FolTerm,
  t2 : @meson.FolTerm,
) -> List[(Int64, @meson.FolTerm)] raise {
  match (t1, t2) {
    (@meson.FolTerm::Fnapp(f, fargs), @meson.FolTerm::Fnapp(g, gargs)) =>
      if f != g {
        raise Unify::Unify
      } else {
        unify_tms_off(off)(sub)(fargs)(gargs)
      }
    (_, @meson.FolTerm::Fvar(x)) => {
      let x_1 = x + off
      match sub.lookup(x_1) {
        Some(t) => unify_tm_off(0L, sub, t1, t)
        None => add_subst(sub, x_1, t1)
      }
    }
    (@meson.FolTerm::Fvar(x_2), _) =>
      match sub.lookup(x_2) {
        Some(t_1) => unify_tm_off(off, sub, t_1, t2)
        None => add_subst(sub, x_2, offset_term(off, t2))
      }
  }
}

///|
/// `unify_tms_off`
fn unify_tms_off(
  off_1 : Int64,
) -> (List[(Int64, @meson.FolTerm)]) -> ((List[@meson.FolTerm]) -> ((
  List[@meson.FolTerm],
) -> List[(Int64, @meson.FolTerm)] raise) raise) raise {
  fn(
    x229 : List[(Int64, @meson.FolTerm)],
  ) -> (List[@meson.FolTerm]) -> ((List[@meson.FolTerm]) -> List[
    (Int64, @meson.FolTerm),
  ] raise) raise {
    fn(
      x230 : List[@meson.FolTerm],
    ) -> (List[@meson.FolTerm]) -> List[(Int64, @meson.FolTerm)] raise {
      fn(x231 : List[@meson.FolTerm]) -> List[(Int64, @meson.FolTerm)] raise {
        ((x226, x227, x228) => {
          @lib.list_fold_left2(
            (
              x223 : List[(Int64, @meson.FolTerm)],
              x224 : @meson.FolTerm,
              x225 : @meson.FolTerm,
            ) => unify_tm_off(off_1, x223, x224, x225),
            x226,
            x227,
            x228,
          )
        })(x229, x230, x231)
      }
    }
  }
}

///|
/// `eq_var_tm`
fn eq_var_tm(
  sub : List[(Int64, @meson.FolTerm)],
  x : Int64,
  x234 : @meson.FolTerm,
) -> Bool raise {
  match x234 {
    @meson.FolTerm::Fvar(y) =>
      y == x ||
      (match sub.lookup(y) {
        Some(t) => eq_var_tm(sub, x, t)
        None => false
      })
    @meson.FolTerm::Fnapp(_, _) => false
  }
}

///|
/// `eq_term`
fn eq_term(
  sub : List[(Int64, @meson.FolTerm)],
  tm1 : @meson.FolTerm,
  tm2 : @meson.FolTerm,
) -> Bool raise {
  match (tm1, tm2) {
    (@meson.FolTerm::Fnapp(f, fa), @meson.FolTerm::Fnapp(g, ga)) =>
      f == g && eq_terms(sub)(fa)(ga)
    (_, @meson.FolTerm::Fvar(x)) =>
      match sub.lookup(x) {
        Some(t) => eq_term(sub, tm1, t)
        None => eq_var_tm(sub, x, tm1)
      }
    (@meson.FolTerm::Fvar(x_1), _) =>
      match sub.lookup(x_1) {
        Some(t_1) => eq_term(sub, t_1, tm2)
        None => eq_var_tm(sub, x_1, tm2)
      }
  }
}

///|
/// `eq_terms`
fn eq_terms(
  sub_1 : List[(Int64, @meson.FolTerm)],
) -> (List[@meson.FolTerm]) -> ((List[@meson.FolTerm]) -> Bool raise) raise {
  fn(x244 : List[@meson.FolTerm]) -> (List[@meson.FolTerm]) -> Bool raise {
    fn(x245 : List[@meson.FolTerm]) -> Bool raise {
      ((x242, x243) => {
        @lib.list_for_all2(
          (x240 : @meson.FolTerm, x241 : @meson.FolTerm) => {
            eq_term(sub_1, x240, x241)
          },
          x242,
          x243,
        )
      })(x244, x245)
    }
  }
}

///|
/// `t`
type T1 = ((FixedArray[Iterm?], Ref[List[Int64]]), List[Int64])

///|
/// `exception Unify`
priv suberror Unify1 {
  Unify
}

///|
/// `restore_subst`
fn[TA] restore_subst(
  x263 : (FixedArray[TA?], Ref[List[Int64]]),
  x264 : List[Int64],
) -> Unit raise {
  let ((suba, env), subl) = (x263, x264)
  while true {
    if !physical_equal(env.val, subl) {
      ()
    } else {
      break
    }
    match env.val {
      More(h, tail=t) => {
        @lib.array_set(suba, @lib.int64_to_int(h), None)
        env.val = t
        ()
      }
      Empty => raise Failure("restore_subst")
    }
    ()
  }
  ()
}

///|
/// `istriv`
fn istriv_v1(
  suba : FixedArray[@meson.FolTerm?],
  x : Int64,
  x267 : @meson.FolTerm,
) -> Bool raise {
  match x267 {
    @meson.FolTerm::Fvar(y) =>
      y == x ||
      (match @lib.array_get(suba, @lib.int64_to_int(y)) {
        Some(t) => istriv_v1(suba, x, t)
        None => false
      })
    @meson.FolTerm::Fnapp(_, a) =>
      a.any((x268 : @meson.FolTerm) => istriv_v1(suba, x, x268)) &&
      @lib.raise_error(Unify1::Unify)
  }
}

///|
/// `add_subst`
fn add_subst_v1(
  x269 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  x : Int64,
  tm : @meson.FolTerm,
) -> ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]) raise {
  let ((suba, env), _) as sub = x269
  if istriv_v1(suba, x, tm) {
    sub
  } else {
    @lib.array_set(suba, @lib.int64_to_int(x), Some(tm))
    {
      env.val = env.val.prepend(x)
      ()
    }
    ((suba, env), env.val)
  }
}

///|
/// `unify_tm`
fn unify_tm_v1(
  x272 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  tm1 : @meson.FolTerm,
  tm2 : @meson.FolTerm,
) -> ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]) raise {
  let ((suba, _), _) as sub = x272
  match (tm1, tm2) {
    (@meson.FolTerm::Fnapp(f, fargs), @meson.FolTerm::Fnapp(g, gargs)) =>
      if f != g {
        raise Unify1::Unify
      } else {
        @lib.list_fold_left2(unify_tm_v1, sub, fargs, gargs)
      }
    (tm, @meson.FolTerm::Fvar(x)) | (@meson.FolTerm::Fvar(x), tm) =>
      match @lib.array_get(suba, @lib.int64_to_int(x)) {
        Some(t) => unify_tm_v1(sub, tm, t)
        None => add_subst_v1(sub, x, tm)
      }
  }
}

///|
/// `unify_tms`
fn unify_tms_v1(
  sub : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  l1 : List[@meson.FolTerm],
  l2 : List[@meson.FolTerm],
) -> ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]) raise {
  restore_subst(sub.0, sub.1)
  @lib.list_fold_left2(unify_tm_v1, sub, l1, l2)
}

///|
/// `unify_lit`
fn unify_lit_v1(
  env : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  x279 : (Int64, List[@meson.FolTerm]),
  x280 : (Int64, List[@meson.FolTerm]),
) -> ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]) raise {
  let (_ as h1, l1) = x279
  let (h2, l2) = x280
  if h1 != h2 {
    raise Unify1::Unify
  } else {
    unify_tms_v1(env, l1, l2)
  }
}

///|
/// `offset_vars`
fn offset_vars(off : Int64, x282 : @meson.FolTerm) -> @meson.FolTerm raise {
  match x282 {
    @meson.FolTerm::Fvar(x) => @meson.FolTerm::Fvar(x + off)
    @meson.FolTerm::Fnapp(x_1, l) =>
      @meson.FolTerm::Fnapp(
        x_1,
        l.map((x283 : @meson.FolTerm) => offset_vars(off, x283)),
      )
  }
}

///|
/// `unify_tm_off`
fn unify_tm_off_v1(
  off : Int64,
  x285 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  t1 : @meson.FolTerm,
  t2 : @meson.FolTerm,
) -> ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]) raise {
  let ((suba, _), _) as sub = x285
  match (t1, t2) {
    (@meson.FolTerm::Fnapp(f, fargs), @meson.FolTerm::Fnapp(g, gargs)) =>
      if f != g {
        raise Unify1::Unify
      } else {
        @lib.list_fold_left2(
          (
            x288 : (
              (FixedArray[@meson.FolTerm?], Ref[List[Int64]]),
              List[Int64],
            ),
            x289 : @meson.FolTerm,
            x290 : @meson.FolTerm,
          ) => unify_tm_off_v1(off, x288, x289, x290),
          sub,
          fargs,
          gargs,
        )
      }
    (_, @meson.FolTerm::Fvar(x)) => {
      let x_1 = x + off
      match @lib.array_get(suba, @lib.int64_to_int(x_1)) {
        Some(t) => unify_tm_off_v1(0L, sub, t1, t)
        None => add_subst_v1(sub, x_1, t1)
      }
    }
    (@meson.FolTerm::Fvar(x_2), _) =>
      match @lib.array_get(suba, @lib.int64_to_int(x_2)) {
        Some(t_1) => unify_tm_off_v1(off, sub, t_1, t2)
        None => {
          let t2_p = offset_vars(off, t2)
          add_subst_v1(sub, x_2, t2_p)
        }
      }
  }
}

///|
/// `unify_tms_off`
fn unify_tms_off_v1(
  off : Int64,
  sub : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  l1 : List[@meson.FolTerm],
  l2 : List[@meson.FolTerm],
) -> ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]) raise {
  restore_subst(sub.0, sub.1)
  @lib.list_fold_left2(
    (
      x295 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
      x296 : @meson.FolTerm,
      x297 : @meson.FolTerm,
    ) => unify_tm_off_v1(off, x295, x296, x297),
    sub,
    l1,
    l2,
  )
}

///|
/// `eq_var_tm`
fn eq_var_tm_v1(
  suba : FixedArray[@meson.FolTerm?],
  x : Int64,
  x300 : @meson.FolTerm,
) -> Bool raise {
  match x300 {
    @meson.FolTerm::Fvar(y) =>
      y == x ||
      (match @lib.array_get(suba, @lib.int64_to_int(y)) {
        Some(t) => eq_var_tm_v1(suba, x, t)
        None => false
      })
    @meson.FolTerm::Fnapp(_, _) => false
  }
}

///|
/// `eq_tm`
fn eq_tm(
  suba : FixedArray[@meson.FolTerm?],
  tm1 : @meson.FolTerm,
  tm2 : @meson.FolTerm,
) -> Bool raise {
  match (tm1, tm2) {
    (@meson.FolTerm::Fnapp(f, fargs), @meson.FolTerm::Fnapp(g, gargs)) =>
      f == g &&
      @lib.list_for_all2(
        (x304 : @meson.FolTerm, x305 : @meson.FolTerm) => {
          eq_tm(suba, x304, x305)
        },
        fargs,
        gargs,
      )
    (_, @meson.FolTerm::Fvar(x)) =>
      match @lib.array_get(suba, @lib.int64_to_int(x)) {
        Some(t) => eq_tm(suba, tm1, t)
        None => eq_var_tm_v1(suba, x, tm1)
      }
    (@meson.FolTerm::Fvar(x_1), _) =>
      match @lib.array_get(suba, @lib.int64_to_int(x_1)) {
        Some(t_1) => eq_tm(suba, t_1, tm2)
        None => eq_var_tm_v1(suba, x_1, tm2)
      }
  }
}

///|
/// `eq_lit`
fn[TA : Compare] eq_lit_v1(
  x306 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  x307 : (TA, List[@meson.FolTerm]),
  x308 : (TA, List[@meson.FolTerm]),
) -> Bool raise {
  let ((suba, _), _) as sub = x306
  let (p1, args1) = x307
  let (p2, args2) = x308
  if p1 == p2 {
    restore_subst(sub.0, sub.1)
    @lib.list_for_all2(
      (x309 : @meson.FolTerm, x310 : @meson.FolTerm) => eq_tm(suba, x309, x310),
      args1,
      args2,
    )
  } else {
    false
  }
}

///|
/// `empty`
fn[TA, TB] empty_v1(
  n : Int64,
) -> ((FixedArray[Iterm?], Ref[List[TA]]), List[TB]) raise {
  let suba = @lib.array_make(n, None)
  let env = Ref::{ val: List([]), }
  let subl = List([])
  ((suba, env), subl)
}

///|
/// `inst_term`
fn inst_term(
  suba : FixedArray[@meson.FolTerm?],
  x316 : @meson.FolTerm,
) -> @meson.FolTerm raise {
  match x316 {
    @meson.FolTerm::Fvar(x) =>
      match @lib.array_get(suba, @lib.int64_to_int(x)) {
        Some(t) => inst_term(suba, t)
        None => @meson.FolTerm::Fvar(x)
      }
    @meson.FolTerm::Fnapp(f, a) =>
      @meson.FolTerm::Fnapp(
        f,
        a.map((x317 : @meson.FolTerm) => inst_term(suba, x317)),
      )
  }
}

///|
/// `inst_tm`
fn inst_tm_v1(
  x318 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  t : @meson.FolTerm,
) -> @meson.FolTerm raise {
  let ((suba, _), _) as sub = x318
  restore_subst(sub.0, sub.1)
  inst_term(suba, t)
}

///|
/// `inst_lit`
fn[TA] inst_lit_v1(
  x320 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  x321 : (TA, List[@meson.FolTerm]),
) -> (TA, List[@meson.FolTerm]) raise {
  let ((suba, _), _) as sub = x320
  let (p, l) = x321
  restore_subst(sub.0, sub.1)
  (p, l.map((x322 : @meson.FolTerm) => inst_term(suba, x322)))
}

///|
/// `ground_tm`
fn ground_tm_v1(
  suba : FixedArray[@meson.FolTerm?],
  x324 : @meson.FolTerm,
) -> Bool raise {
  match x324 {
    @meson.FolTerm::Fvar(x) =>
      match @lib.array_get(suba, @lib.int64_to_int(x)) {
        Some(t) => ground_tm_v1(suba, t)
        None => false
      }
    @meson.FolTerm::Fnapp(_, a) =>
      a.all((x325 : @meson.FolTerm) => ground_tm_v1(suba, x325))
  }
}

///|
/// `ground_lit`
fn[TA] ground_lit_v1(
  x326 : ((FixedArray[@meson.FolTerm?], Ref[List[Int64]]), List[Int64]),
  x327 : (TA, List[@meson.FolTerm]),
) -> Bool raise {
  let ((suba, _), _) as sub = x326
  let (_, l) = x327
  restore_subst(sub.0, sub.1)
  l.all((x328 : @meson.FolTerm) => ground_tm_v1(suba, x328))
}

///|
/// `eq`
fn[TA] eq(
  x329 : (T1, TA),
  l1 : (Int64, List[@meson.FolTerm]),
  l2 : (Int64, List[@meson.FolTerm]),
) -> Bool raise {
  let (sub, _) = x329
  eq_lit_v1(sub, l1, l2)
}

///|
/// `unify`
fn[TA] unify(
  x332 : (T1, TA),
  l1 : (Int64, List[@meson.FolTerm]),
  l2 : (Int64, List[@meson.FolTerm]),
) -> (T1, TA)? raise {
  let (sub, off) = x332
  Some((unify_lit_v1(sub, l1, l2), off)) catch {
    Unify1::Unify => None
    e => raise e
  }
}

///|
/// `unify_rename_subst`
fn[TA] unify_rename_subst(
  off : Int64,
  l1 : List[@meson.FolTerm],
  l2 : List[@meson.FolTerm],
  sub : T1,
  list : List[(TA, List[@meson.FolTerm])],
) -> (T1, List[(TA, List[@meson.FolTerm])]) raise {
  let t341 = list.map((x340 : (TA, List[@meson.FolTerm])) => {
    offset_lit(off, x340)
  })
  (unify_tms_off_v1(off, sub, l1, l2), t341)
}

///|
/// `unify_rename`
fn[TA, TB] unify_rename(
  x342 : (T1, Int64),
  args1 : List[@meson.FolTerm],
  x344 : (List[@meson.FolTerm], List[(TA, List[@meson.FolTerm])], Int64, TB),
) -> ((T1, Int64), List[(TA, List[@meson.FolTerm])])? raise {
  let (s, off) = x342
  let (args2, rest, vars, _) = x344
  Some(
    if vars == 0L {
      ((unify_tms_v1(s, args1, args2), off), rest)
    } else {
      let (s_1, rest_1) = unify_rename_subst(off, args1, args2, s, rest)
      ((s_1, off + vars), rest_1)
    },
  ) catch {
    Unify1::Unify => None
    e => raise e
  }
}

///|
/// `search_opts`
priv struct SearchOpts {
  cut1 : Bool
  cut2 : Bool
  cut3 : Bool
  comp : Int64
  improved_lemmas : Bool
  improved_regularity : Bool
  add_eq_symmetry : Bool
}

///|
let search_opts_val : SearchOpts = SearchOpts::{
  cut1: true,
  cut2: true,
  cut3: true,
  comp: 7L,
  improved_lemmas: true,
  improved_regularity: true,
  add_eq_symmetry: true,
}

///|
/// `search_opts`
fn search_opts() -> SearchOpts {
  search_opts_val
}

///|
/// `deepen`
fn[TA] deepen(f : (Int64) -> TA? raise, i : Int64) -> TA raise {
  match f(i) {
    Some(x) => x
    None => deepen(f, i + 1L)
  }
}

///|
/// `deepen_to`
fn[TA] deepen_to(n : Int64, f : (Int64) -> TA? raise, i : Int64) -> TA? raise {
  if i > n {
    None
  } else {
    match f(i) {
      None => deepen_to(n, f, i + 1L)
      s => s
    }
  }
}

///|
/// `strategy`
fn[TA] strategy(
  opt : SearchOpts,
  f : (SearchOpts) -> ((Int64) -> TA? raise) raise,
) -> TA raise {
  if opt.cut1 || opt.cut2 || opt.cut3 {
    let t352 = f(opt)
    match deepen_to(opt.comp, t352, 0L) {
      None =>
        deepen(
          f(SearchOpts::{ ..opt, cut1: false, cut2: false, cut3: false, }),
          0L,
        )
      Some(prf) => prf
    }
  } else {
    deepen(f(opt), 0L)
  }
}

///|
/// create_equality_axioms
fn step_12() -> Unit raise {
  let t356 = @tactics.conv_tac(@class.taut)
  let t355 = @simp.asm_rewrite_tac(List([]))
  let t354 = @class.asm_cases_tac(@term_syntax.parse_term("(x : A) == (y : A)"))
  let t357 = @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(@simp.rewrite_tac(List([])), t354),
      t355,
    ),
    t356,
  )
  let t358 = (
    @term_syntax.parse_term(
      "(x : A) == x && (!(x == (y : A)) || y == x) && (!(x == y) || !(x == (z : A)) || y == z)",
    ),
    t357,
  )
  let eq_thms = @bool.conjuncts_rule(
    (fn(x353 : (@kernel.Term, @tactics.Tactic)) -> @kernel.Thm raise {
      @tactics.prove(x353.0, x353.1)
    })(t358),
  )
  let imp_elim_conv : @equal.Conv = @simp.rewr_conv(
    @class.taut(
      @term_syntax.parse_term("((a : Bool) → (b : Bool)) == (!a || b)"),
    ),
  )
  let eq_elim_rule : (@kernel.Thm) -> @kernel.Thm raise = @drule.match_mp(
    @class.taut(@term_syntax.parse_term("(a : Bool) == (b : Bool) → b || !a")),
  )
  let veq_tm = @kernel.rator(@kernel.rator(@kernel.concl(@lib.hd(eq_thms))))
  fn tm_consts(
    tm : @kernel.Term,
    acc : List[(@kernel.Term, Int64)],
  ) -> List[(@kernel.Term, Int64)] raise {
    let (fn_, args) = @basics.strip_comb(tm)
    if args.is_empty() {
      acc
    } else {
      @lib.itlist(
        tm_consts,
        args,
        @lib.insert((fn_, Int32::to_int64(args.length())), acc),
      )
    }
  }
  fn fm_consts(
    tm_1 : @kernel.Term,
    x367 : (List[(@kernel.Term, Int64)], List[(@kernel.Term, Int64)]),
  ) -> (List[(@kernel.Term, Int64)], List[(@kernel.Term, Int64)]) raise {
    let (preds, funs) as acc_1 = x367
    fm_consts(@basics.dest_forall(tm_1).1, acc_1) catch {
      Failure(_) =>
        fm_consts(@basics.dest_exists(tm_1).1, acc_1) catch {
          Failure(_) =>
            try {
              let (l, r) = @basics.dest_conj(tm_1)
              fm_consts(l, fm_consts(r, acc_1))
            } catch {
              Failure(_) =>
                try {
                  let (l_1, r_1) = @basics.dest_disj(tm_1)
                  fm_consts(l_1, fm_consts(r_1, acc_1))
                } catch {
                  Failure(_) =>
                    try {
                      let (l_2, r_2) = @basics.dest_imp(tm_1)
                      fm_consts(l_2, fm_consts(r_2, acc_1))
                    } catch {
                      Failure(_) =>
                        fm_consts(@basics.dest_neg(tm_1), acc_1) catch {
                          Failure(_) =>
                            try {
                              let (l_3, r_3) = @kernel.dest_eq(tm_1)
                              if @kernel.type_of(l_3) == @kernel.bool_ty {
                                fm_consts(r_3, fm_consts(l_3, acc_1))
                              } else {
                                raise Failure("atomic equality")
                              }
                            } catch {
                              Failure(_) => {
                                let (pred, args_1) = @basics.strip_comb(tm_1)
                                if args_1.is_empty() {
                                  acc_1
                                } else {
                                  let t368 = @lib.itlist(
                                    tm_consts, args_1, funs,
                                  )
                                  (
                                    @lib.insert(
                                      (pred, Int32::to_int64(args_1.length())),
                                      preds,
                                    ),
                                    t368,
                                  )
                                }
                              }
                              e => raise e
                            }
                          e => raise e
                        }
                      e => raise e
                    }
                  e => raise e
                }
              e => raise e
            }
          e => raise e
        }
      e => raise e
    }
  }
  let create_congruence_axiom : (Bool) -> (((@kernel.Term, Int64)) -> @kernel.Thm raise) raise = fn(
    pflag : Bool,
  ) -> ((@kernel.Term, Int64)) -> @kernel.Thm raise {
    fn(x370 : (@kernel.Term, Int64)) -> @kernel.Thm raise {
      let (tm_2, len) = x370
      let (atys, _) = @lib.splitlist(
        fn(ty : @kernel.HolType) -> (@kernel.HolType, @kernel.HolType) raise {
          let (op, l_4) = @kernel.dest_type(ty)
          if op == "fun" {
            let t372 = @lib.hd(@lib.tl(l_4))
            (@lib.hd(l_4), t372)
          } else {
            @lib.failure()
          }
        },
        @kernel.type_of(tm_2),
      )
      let ctys = @lib.chop_list(@lib.int64_to_int(len), atys).0
      let largs = ctys.map(fn(x373 : @kernel.HolType) -> @kernel.Term {
        @basics.genvar(x373)
      })
      let rargs = ctys.map(fn(x374 : @kernel.HolType) -> @kernel.Term {
        @basics.genvar(x374)
      })
      let t384 = @kernel.refl(tm_2)
      let th1 = @lib.zip(largs, rargs)
        .map(fn(x383 : (@kernel.Term, @kernel.Term)) -> @kernel.Thm raise {
          @kernel.assume_rule(
            (fn(x382 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
              @basics.mk_eq(x382.0, x382.1)
            })(x383),
          )
        })
        .fold(init=t384, fn(
          x381 : @kernel.Thm,
          x380 : @kernel.Thm,
        ) -> @kernel.Thm raise {
          (fn(x378 : @kernel.Thm) -> (@kernel.Thm) -> @kernel.Thm raise {
            fn(x379 : @kernel.Thm) -> @kernel.Thm raise {
              ((x376 : @kernel.Thm, x377 : @kernel.Thm) => {
                @lib.curry(
                  fn(x375 : (@kernel.Thm, @kernel.Thm)) -> @kernel.Thm raise {
                    @kernel.mk_comb_rule(x375.0, x375.1)
                  },
                  x376,
                  x377,
                )
              })(x378, x379)
            }
          })(x381)(x380)
        })
      let th2 = if pflag { eq_elim_rule(th1) } else { th1 }
      @lib.itlist(
        fn(e : @kernel.Term, th : @kernel.Thm) -> @kernel.Thm raise {
          @equal.conv_rule(imp_elim_conv, @bool.disch(e, th))
        },
        @kernel.hyp(th2),
        th2,
      )
    }
  }
  create_equality_axioms_c.set(fn(
    tms : List[@kernel.Term],
  ) -> List[@kernel.Thm] raise {
    let (preds_1, funs_1) = @lib.itlist(fm_consts, tms, (List([]), List([])))
    let (eqs0, noneqs) = @lib.partition(
      fn(x388 : (@kernel.Term, Int64)) -> Bool raise {
        let (t, _) = x388
        @kernel.is_const(t) && @kernel.dest_const(t).0 == "="
      },
      preds_1,
    )
    if eqs0.is_empty() {
      List([])
    } else {
      let pcongs = noneqs.map(create_congruence_axiom(true))
      let fcongs = funs_1.map(create_congruence_axiom(false))
      let (preds1, _) = @lib.itlist(
        fm_consts,
        pcongs
        .concat(fcongs)
        .map(fn(x389 : @kernel.Thm) -> @kernel.Term { @kernel.concl(x389) }),
        (List([]), List([])),
      )
      let eqs1 = @lib.filter(
        fn(x390 : (@kernel.Term, Int64)) -> Bool raise {
          let (t_1, _) = x390
          @kernel.is_const(t_1) && @kernel.dest_const(t_1).0 == "="
        },
        preds1,
      )
      let eqs = @lib.union(eqs0, eqs1)
      let equivs = @lib.itlist(
        fn(
          x398 : (@kernel.Term, Int64),
          x399 : List[@kernel.Thm],
        ) -> List[@kernel.Thm] raise {
          (fn(
            x395 : List[@kernel.Thm],
          ) -> (List[@kernel.Thm]) -> List[@kernel.Thm] raise {
            fn(x396 : List[@kernel.Thm]) -> List[@kernel.Thm] {
              ((x393 : List[@kernel.Thm], x394 : List[@kernel.Thm]) => {
                @lib.union_eq(
                  fn(x391 : @kernel.Thm, x392 : @kernel.Thm) -> Bool {
                    @basics.equals_thm(x391, x392)
                  },
                  x393,
                  x394,
                )
              })(x395, x396)
            }
          })(
            (fn(x397 : (@kernel.Term, Int64)) -> List[@kernel.Thm] raise {
              ((x359, x360) => {
                create_equivalence_axioms_l(veq_tm, eq_thms, x359, x360)
              })(x397.0, x397.1)
            })(x398),
          )(x399)
        },
        eqs,
        List([]),
      )
      equivs.concat(pcongs.concat(fcongs))
    }
  })
}

///|
let create_equality_axioms_c : @lib.Cell[
  (List[@kernel.Term]) -> List[@kernel.Thm] raise,
] = @lib.Cell::new("create_equality_axioms")

///|
/// `create_equality_axioms`
fn create_equality_axioms(x : List[@kernel.Term]) -> List[@kernel.Thm] raise {
  create_equality_axioms_c.get()(x)
}

///|
fn[TA] create_equivalence_axioms_l(
  veq_tm : @kernel.Term,
  eq_thms : List[@kernel.Thm],
  x359 : @kernel.Term,
  x360 : TA,
) -> List[@kernel.Thm] raise {
  let (eq_1, _) = (x359, x360)
  let t361 = @kernel.type_of(eq_1)
  let tyins = @basics.type_match(@kernel.type_of(veq_tm), t361, List([]))
  eq_thms.map(fn(x363 : @kernel.Thm) -> @kernel.Thm {
    ((x362 : @kernel.Thm) => @kernel.inst_type(tyins, x362))(x363)
  })
}

///|
/// `create_eq_axs`
fn create_eq_axs(sym : Bool) -> (List[@kernel.Term]) -> List[@kernel.Thm] raise {
  match sym {
    true => create_equality_axioms
    false => @meson.create_equality_axioms
  }
}

///|
/// `PREPARE_COP_TAC`
fn prepare_cop_tac(ths : List[@kernel.Thm]) -> @tactics.Tactic raise {
  let t435 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.choose_tac))
  let t432 = @equal.thenc(@canon.nnf_conv, @canon.skolem_conv)
  let t434 = @tactics.rule_assum_tac((x433 : @kernel.Thm) => {
    @equal.conv_rule(t432, x433)
  })
  let t431 = @class.refute_then(th => @tactics.assume_tac(th))
  let t427 = @tactics.repeat_tac(
    @tactics.orelse_tac(@tactics.gen_tac, @tactics.disch_tac),
  )
  let t426 = @tactics.conv_tac(
    @equal.thenc(
      @equal.thenc(
        @equal.thenc(
          @equal.thenc(
            @canon.presimp_conv,
            @equal.top_depth_conv(@equal.beta_conv),
          ),
          @canon.lambda_elim_conv,
        ),
        @canon.conds_celim_conv,
      ),
      @meson.quant_bool_conv,
    ),
  )
  let t409 = @tactics.orelse_tac(mark_concl("copconcl"), mark_assums)
  let t408 = @meson.poly_assume_tac(ths.map(@bool.gen_all))
  @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(
          @tactics.then_tac(
            @tactics.then_tac(
              @tactics.then_tac(
                @tactics.then_tac(
                  @tactics.then_tac(
                    @tactics.then_tac(
                      @tactics.then_tac(
                        @class.refute_then(th => {
                          @tactics.label_tac("copconcl", th)
                        }),
                        t408,
                      ),
                      t409,
                    ),
                    fn(x420 : @tactics.Goal) -> @tactics.Goalstate raise {
                      (fn(x419 : @tactics.Goal) -> @tactics.Tactic {
                        ((x417 : List[(String, @kernel.Thm)]) => {
                          @tactics.map_every(
                            fn(
                              x416 : (String, @kernel.Thm),
                            ) -> @tactics.Tactic {
                              (fn(x414 : @kernel.Thm) -> @tactics.Tactic {
                                @tactics.undisch_tac(@kernel.concl(x414))
                              })(x416.1)
                            },
                            x417,
                          )
                        })(x419.0)
                      })(x420)(x420)
                    },
                  ),
                  @canon.select_elim_tac,
                ),
                fn(x425 : @tactics.Goal) -> @tactics.Goalstate raise {
                  (fn(x421 : @tactics.Goal) -> @tactics.Tactic {
                    let (_, w) = x421
                    @tactics.map_every(
                      fn(v : @kernel.Term) -> @tactics.Tactic {
                        @tactics.spec_tac(v, v)
                      },
                      @kernel.frees(w),
                    )
                  })(x425)(x425)
                },
              ),
              t426,
            ),
            t427,
          ),
          t431,
        ),
        t434,
      ),
      t435,
    ),
    @canon.asm_fol_tac,
  )
}

///|
/// `proof`
#derive(Eq, Compare, Hash, Debug)
priv enum Proof[TA, TB] {
  Lemma
  Reduction
  Extension(TB, List[(TA, Proof[TA, TB])])
}

///|
/// `cut`
fn[TA] cut_v1(
  p : Bool,
  xs : (Unit) -> TA raise,
  ys : (Unit) -> TA raise,
) -> (Unit) -> TA raise {
  if p {
    cut(xs, ys)
  } else {
    append(xs, ys)
  }
}

///|
/// `prove_lit`
fn prove_lit(
  opt : SearchOpts,
  sub : (T1, Int64),
  x442 : (
    List[(Int64, List[@meson.FolTerm])],
    List[(Int64, List[@meson.FolTerm])],
    Int64,
  ),
  lit : (Int64, List[@meson.FolTerm]),
) -> Strom[
  (
    (T1, Int64),
    List[Lit],
    Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
  ),
] raise {
  let (path, lem, lim) = x442
  if @firstorder.copverb().val {
    let t445 = string_of_lit(inst_lit_v1(sub.0, lit))
    @pp.std_formatter.print_string("Lit: " + t445 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  if @firstorder.copverb().val {
    let t447 = string_of_lits(
      path.map((x446 : (Int64, List[@meson.FolTerm])) => {
        inst_lit_v1(sub.0, x446)
      }),
    )
    @pp.std_formatter.print_string("Path: " + t447 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  if @firstorder.copverb().val {
    let t449 = string_of_lits(
      lem.map((x448 : (Int64, List[@meson.FolTerm])) => inst_lit_v1(sub.0, x448)),
    )
    @pp.std_formatter.print_string("Lemmas: " + t449 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let neglit = negate_lit(lit.0, lit.1)
  let lemmas : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof[_, _],
  ) raise = if opt.improved_lemmas {
    if lem.any((x450 : (Int64, List[@meson.FolTerm])) => eq(sub, lit, x450)) {
      if @firstorder.copverb().val {
        @pp.std_formatter.print_string("lemma\n")
        @pp.std_formatter.print_flush()
        ()
      } else {
        ()
      }
      cons((sub, lem, Proof::Lemma), nil)
    } else {
      nil
    }
  } else {
    ((x459 : (Unit) -> (Int64, List[@meson.FolTerm]) raise) => {
      (x460 : Unit) => {
        ((x457 : (Unit) -> (Int64, List[@meson.FolTerm]) raise, x458 : Unit) => {
          map(
            (_ : (Int64, List[@meson.FolTerm])) => {
              if @firstorder.copverb().val {
                @pp.std_formatter.print_string("lemma\n")
                @pp.std_formatter.print_flush()
                ()
              } else {
                ()
              }
              (sub, lem.prepend(lit), Proof::Lemma)
            },
            x457,
            x458,
          )
        })(x459, x460)
      }
    })(
      (fn(
        x454 : (Unit) -> (Int64, List[@meson.FolTerm]) raise,
      ) -> (Unit) -> (Int64, List[@meson.FolTerm]) raise {
        fn(x455 : Unit) -> (Int64, List[@meson.FolTerm]) raise {
          ((x452 : (Unit) -> (Int64, List[@meson.FolTerm]) raise, x453 : Unit) => {
            filter(
              (x451 : (Int64, List[@meson.FolTerm])) => eq(sub, lit, x451),
              x452,
              x453,
            )
          })(x454, x455)
        }
      })(of_list(lem)),
    )
  }
  let t465 = of_list(path)
  let reductions : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof[_, _],
  ) raise = (x466 : Unit) => {
    filter_map(
      (p : (Int64, List[@meson.FolTerm])) => {
        if @firstorder.copverb().val {
          let t462 = string_of_lit(inst_lit_v1(sub.0, lit))
          let t463 = string_of_lit(p)
          @pp.std_formatter.print_string(
            "Reduction try " +
            t463 +
            " (for lit " +
            t462 +
            ", lim " +
            Int64::to_string(lim) +
            ")\n",
          )
          @pp.std_formatter.print_flush()
          ()
        } else {
          ()
        }
        @firstorder.op_gt_gt_eq(unify(sub, neglit, p), (sub1 : (T1, Int64)) => {
          if @firstorder.copverb().val {
            @pp.std_formatter.print_string("Reduction works\n")
            @pp.std_formatter.print_flush()
            ()
          } else {
            ()
          }
          Some((sub1, lem.prepend(lit), Proof::Reduction))
        })
      },
      t465,
      x466,
    )
  }
  let extensions : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
  ) raise = ((
    x474 : (Unit) -> (
      List[@meson.FolTerm],
      List[@meson.FolAtom],
      Int64,
      (Int64, @kernel.Thm),
    ) raise,
  ) => {
    concat_map(
      fn(
        x467 : (
          List[@meson.FolTerm],
          List[@meson.FolAtom],
          Int64,
          (Int64, @kernel.Thm),
        ),
      ) -> ((Unit) -> (
        (T1, Int64),
        List[(Int64, List[@meson.FolTerm])],
        Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
      ) raise) raise {
        let (_, _, vars, hsh) as contra = x467
        if lim < 0L && vars > 0L {
          nil
        } else {
          match unify_rename(sub, lit.1, contra) {
            Some((sub1_1, cla1)) =>
              (fn(
                x472 : (Unit) -> (
                  (T1, Int64),
                  List[
                    (
                      (Int64, List[@meson.FolTerm]),
                      Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
                    ),
                  ],
                ) raise,
              ) -> (Unit) -> (
                (T1, Int64),
                List[(Int64, List[@meson.FolTerm])],
                Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
              ) raise {
                fn(
                  x473 : Unit,
                ) -> (
                  (T1, Int64),
                  List[(Int64, List[@meson.FolTerm])],
                  Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
                ) raise {
                  ((
                    x470 : (Unit) -> (
                      (T1, Int64),
                      List[
                        (
                          (Int64, List[@meson.FolTerm]),
                          Proof[
                            (Int64, List[@meson.FolTerm]),
                            (Int64, @kernel.Thm),
                          ],
                        ),
                      ],
                    ) raise,
                    x471 : Unit,
                  ) => {
                    map(
                      fn(
                        x469 : (
                          (T1, Int64),
                          List[
                            (
                              (Int64, List[@meson.FolTerm]),
                              Proof[
                                (Int64, List[@meson.FolTerm]),
                                (Int64, @kernel.Thm),
                              ],
                            ),
                          ],
                        ),
                      ) -> (
                        (T1, Int64),
                        List[(Int64, List[@meson.FolTerm])],
                        Proof[
                          (Int64, List[@meson.FolTerm]),
                          (Int64, @kernel.Thm),
                        ],
                      ) {
                        let (sub2, prfs) = x469
                        (sub2, lem.prepend(lit), Proof::Extension(hsh, prfs))
                      },
                      x470,
                      x471,
                    )
                  })(x472, x473)
                }
              })(
                prove_clause(
                  opt,
                  sub1_1,
                  (path.prepend(lit), lem, lim - 1L),
                  (cla1, hsh),
                ),
              )
            None => nil
          }
        }
      },
      x474,
    )
  })(of_list(db_entries(neglit)))
  let t475 = cut_v1(opt.cut3, extensions, nil)
  let t476 = cut_v1(opt.cut2, reductions, t475)
  cut_v1(opt.cut1, lemmas, t476)
}

///|
/// `prove_clause`
fn prove_clause(
  opt_1 : SearchOpts,
  sub_1 : (T1, Int64),
  x479 : (
    List[(Int64, List[@meson.FolTerm])],
    List[(Int64, List[@meson.FolTerm])],
    Int64,
  ),
  x480 : (List[(Int64, List[@meson.FolTerm])], (Int64, @kernel.Thm)),
) -> Strom[
  (
    (T1, Int64),
    List[
      (
        (Int64, List[@meson.FolTerm]),
        Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
      ),
    ],
  ),
] raise {
  let (path_1, lem_1, lim_1) = x479
  let (cl, cl_hsh) = x480
  match cl {
    More(lit_1, tail=lits) =>
      if cl.any(fn(x : (Int64, List[@meson.FolTerm])) -> Bool raise {
          path_1.any((x483 : (Int64, List[@meson.FolTerm])) => {
            eq(sub_1, x, x483)
          })
        }) {
        if @firstorder.copverb().val {
          @pp.std_formatter.print_string("regularity\n")
          @pp.std_formatter.print_flush()
          ()
        } else {
          ()
        }
        nil
      } else {
        ((
          x491 : (Unit) -> (
            (T1, Int64),
            List[(Int64, List[@meson.FolTerm])],
            Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
          ) raise,
        ) => {
          concat_map(
            fn(
              x484 : (
                (T1, Int64),
                List[(Int64, List[@meson.FolTerm])],
                Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
              ),
            ) -> ((Unit) -> (
              (T1, Int64),
              List[
                (
                  (Int64, List[@meson.FolTerm]),
                  Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
                ),
              ],
            ) raise) raise {
              let (sub1_2, lem1, prf1) = x484
              (fn(
                x489 : (Unit) -> (
                  (T1, Int64),
                  List[
                    (
                      (Int64, List[@meson.FolTerm]),
                      Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
                    ),
                  ],
                ) raise,
              ) -> (Unit) -> (
                (T1, Int64),
                List[
                  (
                    (Int64, List[@meson.FolTerm]),
                    Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
                  ),
                ],
              ) raise {
                fn(
                  x490 : Unit,
                ) -> (
                  (T1, Int64),
                  List[
                    (
                      (Int64, List[@meson.FolTerm]),
                      Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
                    ),
                  ],
                ) raise {
                  ((
                    x487 : (Unit) -> (
                      (T1, Int64),
                      List[
                        (
                          (Int64, List[@meson.FolTerm]),
                          Proof[
                            (Int64, List[@meson.FolTerm]),
                            (Int64, @kernel.Thm),
                          ],
                        ),
                      ],
                    ) raise,
                    x488 : Unit,
                  ) => {
                    map(
                      fn(
                        x486 : (
                          (T1, Int64),
                          List[
                            (
                              (Int64, List[@meson.FolTerm]),
                              Proof[
                                (Int64, List[@meson.FolTerm]),
                                (Int64, @kernel.Thm),
                              ],
                            ),
                          ],
                        ),
                      ) -> (
                        (T1, Int64),
                        List[
                          (
                            (Int64, List[@meson.FolTerm]),
                            Proof[
                              (Int64, List[@meson.FolTerm]),
                              (Int64, @kernel.Thm),
                            ],
                          ),
                        ],
                      ) {
                        let (sub2_1, prfs_1) = x486
                        (sub2_1, prfs_1.prepend((lit_1, prf1)))
                      },
                      x487,
                      x488,
                    )
                  })(x489, x490)
                }
              })(
                prove_clause(
                  opt_1,
                  sub1_2,
                  (path_1, lem1, lim_1),
                  (lits, cl_hsh),
                ),
              )
            },
            x491,
          )
        })(prove_lit(opt_1, sub_1, (path_1, lem_1, lim_1), lit_1))
      }
    Empty => cons((sub_1, List([])), nil)
  }
}

///|
/// `hol_negate`
fn hol_negate(tm : @kernel.Term) -> @kernel.Term raise {
  @basics.dest_neg(tm) catch {
    Failure(_) => @bool.mk_neg(tm)
    e => raise e
  }
}

///|
/// `hashek_of_proof`
fn hashek_of_proof(
  sub : T1,
  lem : List[@kernel.Thm],
  lit : (Int64, List[@meson.FolTerm]),
) -> ((Proof[Lit, (Int64, @kernel.Thm)]) -> @kernel.Thm raise) raise {
  let t497 = inst_lit_v1(sub, lit)
  let liti = @firstorder.hol_of_literal(t497.0, t497.1)
  fn(
    x498 : Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
  ) -> @kernel.Thm raise {
    match x498 {
      Proof::Lemma =>
        @lib.find(fn(x : @kernel.Thm) -> Bool { @kernel.concl(x) == liti }, lem)
      Proof::Reduction => @kernel.assume_rule(liti)
      Proof::Extension(contra, prfs) => {
        let (_, ths) = @firstorder.fold_map(
          fn(
            lem_1 : List[@kernel.Thm],
          ) -> (
            (
              (Int64, List[@meson.FolTerm]),
              Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
            ),
          ) -> (List[@kernel.Thm], @kernel.Thm) raise {
            fn(
              x501 : (
                (Int64, List[@meson.FolTerm]),
                Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
              ),
            ) -> (List[@kernel.Thm], @kernel.Thm) raise {
              let (lit_1, prf) = x501
              let p = hashek_of_proof(sub, lem_1, lit_1)(prf)
              (lem_1.prepend(p), p)
            }
          },
          lem,
          prfs,
        )
        let cth = @meson.make_hol_contrapos(contra)
        let hth = if ths.is_empty() {
          cth
        } else {
          let t502 = @lib.end_itlist(@bool.conj, ths)
          @drule.match_mp(cth)(t502)
        }
        let ith = @drule.part_match(
          fn(x503 : @kernel.Term) -> @kernel.Term { x503 },
          hth,
        )(liti)
        @meson.finish_rule(@bool.disch(hol_negate(@kernel.concl(ith)), ith))
      }
    }
  }
}

///|
/// `start`
fn start(
  opt : SearchOpts,
  lim : Int64,
) -> (T1, Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)])? raise {
  if @firstorder.copverb().val {
    let t506 = lim + 1L
    @pp.std_formatter.print_string("Start " + Int64::to_string(t506) + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let sub0 = empty_v1(1000000L)
  let hashek = @firstorder.fol_of_literal(List([]), List([]), hashek_tm())
  let hashek_neg = negate_lit(hashek.0, hashek.1)
  let prfs : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
  ) raise = prove_lit(opt, (sub0, 0L), (List([]), List([]), lim), hashek_neg)
  match next_opt(prfs) {
    Some((sub, _, prf)) => Some((sub.0, prf))
    None => None
  }
}

///|
/// `LEANCOP_DEEPEN`
fn leancop_deepen(
  opt : SearchOpts,
  ths : List[@kernel.Thm],
) -> @kernel.Thm raise {
  @meson.clear_contrapos_cache(())
  @firstorder.reset_vars(())
  @firstorder.reset_consts(())
  let t510 = ths.map(fn(x509 : @kernel.Thm) -> @kernel.Term {
    @kernel.concl(x509)
  })
  let ths_p = ths.concat(create_eq_axs(opt.add_eq_symmetry)(t510))
  axioms2db(ths_p)
  let (sub, prf) = strategy(opt, fn(
    x511 : SearchOpts,
  ) -> (Int64) -> (
    T1,
    Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)],
  )? raise {
    fn(
      x512 : Int64,
    ) -> (T1, Proof[(Int64, List[@meson.FolTerm]), (Int64, @kernel.Thm)])? raise {
      start(x511, x512)
    }
  })
  let hashek = @firstorder.fol_of_literal(List([]), List([]), hashek_tm())
  let hashek_neg = negate_lit(hashek.0, hashek.1)
  let th = hashek_of_proof(sub, List([]), hashek_neg)(prf)
  @kernel.eq_mp(thm_store.get("hashek_eq"), th)
}

///|
/// `PREPARE_LEAN_TAC`
fn prepare_lean_tac(ths : List[@kernel.Thm]) -> @tactics.Tactic raise {
  let t529 = @tactics.repeat_tac(@tactics.first_x_assum(@tactics.subst_var_tac))
  let t526 = @canon.assoc_conv(@theorems.thm("DISJ_ASSOC"))
  let t528 = @tactics.rule_assum_tac((x527 : @kernel.Thm) => {
    @equal.conv_rule(t526, x527)
  })
  let t525 = @tactics.repeat_tac(
    @tactics.first_x_assum((x524 : @kernel.Thm) => {
      @meson.conjuncts_then_p(th => @tactics.assume_tac(th), x524)
    }),
  )
  let t520 = @tactics.rule_assum_tac((x519 : @kernel.Thm) => {
    @lib.repeat(
      fn(th : @kernel.Thm) -> @kernel.Thm raise {
        @bool.spec(
          @basics.genvar(
            @kernel.type_of(@basics.dest_forall(@kernel.concl(th)).0),
          ),
          th,
        )
      },
      x519,
    )
  })
  let t515 = @equal.thenc(@canon.prenex_conv, @canon.weak_cnf_conv)
  let t517 = @tactics.rule_assum_tac((x516 : @kernel.Thm) => {
    @equal.conv_rule(t515, x516)
  })
  @tactics.then_tac(
    @tactics.then_tac(
      @tactics.then_tac(
        @tactics.then_tac(@tactics.then_tac(prepare_cop_tac(ths), t517), t520),
        t525,
      ),
      t528,
    ),
    t529,
  )
}

///|
/// `PURE_LEANCOP`
fn pure_leancop(
  opt : SearchOpts,
  gl : @tactics.Goal,
) -> @tactics.Goalstate raise {
  @tactics.orelse_tac(@tactics.first_assum(th => @tactics.contr_tac(th)), fn(
    x545 : @tactics.Goal,
  ) -> @tactics.Goalstate raise {
    (fn(x544 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x542 : List[(String, @kernel.Thm)]) -> @tactics.Tactic raise {
        (fn(x539 : List[@kernel.Thm]) -> @tactics.Tactic raise {
          @tactics.accept_tac(
            ((x538 : List[@kernel.Thm]) => leancop_deepen(opt, x538))(x539),
          )
        })(
          ((x541 : List[(String, @kernel.Thm)]) => {
            x541.map(fn(x540 : (String, @kernel.Thm)) -> @kernel.Thm { x540.1 })
          })(x542),
        )
      })(x544.0)
    })(x545)(x545)
  })(gl)
}

///|
/// `GEN_LEANCOP_TAC`
fn gen_leancop_tac(
  opt : SearchOpts,
  ths : List[@kernel.Thm],
) -> @tactics.Tactic raise {
  @tactics.then_tac(prepare_lean_tac(ths), (x549 : @tactics.Goal) => {
    pure_leancop(opt, x549)
  })
}

///|
/// `LEANCOP_TAC`
pub fn leancop_tac(ths : List[@kernel.Thm]) -> @tactics.Tactic raise {
  gen_leancop_tac(search_opts(), ths)
}

///|
/// `LEANCOP`
pub fn leancop(ths : List[@kernel.Thm], tm : @kernel.Term) -> @kernel.Thm raise {
  @tactics.prove(tm, leancop_tac(ths))
}

///|
/// `litmat`
#derive(Eq, Compare, Hash, Debug)
priv enum Litmat[TA] {
  Lit(Lit)
  Mat(Imatrix[TA])
}

///|
/// `imatrix`
type Imatrix[TA] = (TA, Matrix[TA])

///|
/// `matrix`
type Matrix[TA] = List[Iclause[TA]]

///|
/// `iclause`
type Iclause[TA] = ((TA, List[Int64]), Clause[TA])

///|
/// `clause`
type Clause[TA] = List[Litmat[TA]]

///|
/// `map_litmat`
fn[TA, TB] map_litmat(
  fl : ((Int64, List[@meson.FolTerm])) -> TA raise?,
  fm : ((TB, List[((TB, List[Int64]), List[Litmat[TB]])])) -> TA raise,
  x556 : Litmat[TB],
) -> TA raise {
  match x556 {
    Litmat::Lit(lit) => fl(lit)
    Litmat::Mat(mat) => fm(mat)
  }
}

///|
/// `lit`
fn[TA] lit(x : (Int64, List[@meson.FolTerm])) -> Litmat[TA] {
  Litmat::Lit(x)
}

///|
/// `mat`
fn[TA] mat(x : (TA, List[((TA, List[Int64]), List[Litmat[TA]])])) -> Litmat[TA] {
  Litmat::Mat(x)
}

///|
/// `lit_of_litmat`
fn[TA] lit_of_litmat(x559 : Litmat[TA]) -> Lit? {
  match x559 {
    Litmat::Lit(l) => Some(l)
    Litmat::Mat(_) => None
  }
}

///|
/// `clause_lits`
fn[TA] clause_lits(c : List[Litmat[TA]]) -> List[Lit] {
  @firstorder.filter_map(lit_of_litmat, c)
}

///|
/// `strip_disj`
fn strip_disj(x562 : @meson.FolForm) -> List[@meson.FolForm] raise {
  match x562 {
    @meson.FolForm::Disj(l, r) => {
      let t563 = strip_disj(r)
      strip_disj(l).concat(t563)
    }
    x => @list.singleton(x)
  }
}

///|
/// `strip_conj`
fn strip_conj(x564 : @meson.FolForm) -> List[@meson.FolForm] raise {
  match x564 {
    @meson.FolForm::Conj(l, r) => {
      let t565 = strip_conj(r)
      strip_conj(l).concat(t565)
    }
    x => @list.singleton(x)
  }
}

///|
/// `strip_forallq`
fn strip_forallq(
  acc : List[Int64],
  x567 : @meson.FolForm,
) -> (List[Int64], @meson.FolForm) raise {
  match x567 {
    @meson.FolForm::Forallq(x, t) => strip_forallq(acc.prepend(x), t)
    t_1 => (acc.rev(), t_1)
  }
}

///|
/// `litmat_of_form`
fn litmat_of_form(x568 : @meson.FolForm) -> Litmat[Unit] raise {
  match x568 {
    @meson.FolForm::Atom(t) => Litmat::Lit(t)
    (@meson.FolForm::Conj(_, _) as t_1)
    | (@meson.FolForm::Forallq(_, _) as t_1) =>
      Litmat::Mat(((), matrix_of_form(t_1)))
    _ => raise Failure("litmat_of_form")
  }
}

///|
/// `matrix_of_form`
fn matrix_of_form(t_2 : @meson.FolForm) -> Matrix[Unit] raise {
  strip_conj(t_2).map(iclause_of_form)
}

///|
/// `clause_of_form`
fn clause_of_form(t_3 : @meson.FolForm) -> Clause[Unit] raise {
  strip_disj(t_3).map(litmat_of_form)
}

///|
/// `iclause_of_form`
fn iclause_of_form(t_4 : @meson.FolForm) -> Iclause[Unit] raise {
  let (univ, t_p) = strip_forallq(List([]), t_4)
  (((), univ), clause_of_form(t_p))
}

///|
/// `litmat_max_var`
fn[TA] litmat_max_var(acc : Int64) -> (Litmat[TA]) -> Int64 raise {
  (x576 : Litmat[TA]) => {
    map_litmat(
      (x574 : (Int64, List[@meson.FolTerm])) => lit_max_var(acc, x574),
      (x575 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])])) => {
        imatrix_max_var(acc, x575)
      },
      x576,
    )
  }
}

///|
/// `imatrix_max_var`
fn[TA] imatrix_max_var(
  acc_1 : Int64,
  x578 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])]),
) -> Int64 raise {
  let (_, m) = x578
  matrix_max_var(acc_1, m)
}

///|
/// `iclause_max_var`
fn[TA] iclause_max_var(
  acc_2 : Int64,
  x580 : ((TA, List[Int64]), List[Litmat[TA]]),
) -> Int64 raise {
  let (_, c) = x580
  clause_max_var_v1(acc_2, c)
}

///|
/// `matrix_max_var`
fn[TA] matrix_max_var(
  acc_3 : Int64,
  m_1 : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> Int64 raise {
  m_1.fold(init=acc_3, iclause_max_var)
}

///|
/// `clause_max_var`
fn[TA] clause_max_var_v1(acc_4 : Int64, c_1 : List[Litmat[TA]]) -> Int64 raise {
  c_1.fold(init=acc_4, fn(x585 : Int64, x586 : Litmat[TA]) -> Int64 raise {
    litmat_max_var(x585)(x586)
  })
}

///|
/// `clause_ground`
fn[TA] clause_ground(c : List[Litmat[TA]]) -> Bool raise {
  c.all(fn(x591 : Litmat[TA]) -> Bool raise {
    match x591 {
      Litmat::Lit(l) => lit_ground(l.0, l.1)
      Litmat::Mat(_) => false
    }
  })
}

///|
/// `index_imatrix`
fn[TA] index_imatrix(
  i : Int64,
  x593 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])]),
) -> (Int64, Imatrix[Int64]) raise {
  let (_, m) = x593
  let (j, m_p) = index_matrix(i + 1L, m)
  (j, (i, m_p))
}

///|
/// `index_matrix`
fn[TA] index_matrix(
  i_1 : Int64,
  m_1 : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> (Int64, Matrix[Int64]) raise {
  @firstorder.fold_map(
    fn(
      x596 : Int64,
    ) -> (((TA, List[Int64]), List[Litmat[TA]])) -> (
      Int64,
      ((Int64, List[Int64]), List[Litmat[Int64]]),
    ) raise {
      fn(
        x597 : ((TA, List[Int64]), List[Litmat[TA]]),
      ) -> (Int64, ((Int64, List[Int64]), List[Litmat[Int64]])) raise {
        index_iclause(x596, x597)
      }
    },
    i_1,
    m_1,
  )
}

///|
/// `index_iclause`
fn[TA] index_iclause(
  i_2 : Int64,
  x599 : ((TA, List[Int64]), List[Litmat[TA]]),
) -> (Int64, Iclause[Int64]) raise {
  let ((_, v), c) = x599
  let (j_1, c_p) = index_clause(i_2 + 1L, c)
  (j_1, ((i_2, v), c_p))
}

///|
/// `index_clause`
fn[TA] index_clause(
  i_3 : Int64,
  c_1 : List[Litmat[TA]],
) -> (Int64, Clause[Int64]) raise {
  @firstorder.fold_map(
    fn(x602 : Int64) -> (Litmat[TA]) -> (Int64, Litmat[Int64]) raise {
      fn(x603 : Litmat[TA]) -> (Int64, Litmat[Int64]) raise {
        index_litmat(x602, x603)
      }
    },
    i_3,
    c_1,
  )
}

///|
/// `index_litmat`
fn[TA] index_litmat(
  i_4 : Int64,
  x605 : Litmat[TA],
) -> (Int64, Litmat[Int64]) raise {
  match x605 {
    Litmat::Lit(l) => (i_4, Litmat::Lit(l))
    Litmat::Mat(m_2) => {
      let (j_2, m_p_1) = index_imatrix(i_4, m_2)
      (j_2, Litmat::Mat(m_p_1))
    }
  }
}

///|
/// `index_matrix`
fn[TA] index_matrix_v1(
  m : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> Matrix[Int64] raise {
  index_matrix(0L, m).1
}

///|
/// `map_imatrix`
fn[TA, TB] map_imatrix(
  f : (TB) -> TA raise,
  x608 : (TB, List[((TB, List[Int64]), List[Litmat[TB]])]),
) -> Imatrix[TA] raise {
  let (t, m) = x608
  let t609 = map_matrix(f)(m)
  (f(t), t609)
}

///|
/// `map_matrix`
fn[TA, TB] map_matrix(
  f_1 : (TB) -> TA raise,
) -> (Matrix[TB]) -> Matrix[TA] raise {
  x613 => {
    x613.map((x612 : ((TB, List[Int64]), List[Litmat[TB]])) => {
      map_iclause(f_1, x612)
    })
  }
}

///|
/// `map_iclause`
fn[TA, TB] map_iclause(
  f_2 : (TB) -> TA raise,
  x615 : ((TB, List[Int64]), List[Litmat[TB]]),
) -> Iclause[TA] raise {
  let ((t_1, v), c) = x615
  let t616 = map_clause(f_2)(c)
  ((f_2(t_1), v), t616)
}

///|
/// `map_clause`
fn[TA, TB] map_clause(
  f_3 : (TB) -> TA raise,
) -> (Clause[TB]) -> Clause[TA] raise {
  x622 => {
    x622.map((x621 : Litmat[TB]) => {
      map_litmat(
        lit,
        (x620 : (TB, List[((TB, List[Int64]), List[Litmat[TB]])])) => {
          @firstorder.op_percent(
            x => mat(x),
            (x619 : (TB, List[((TB, List[Int64]), List[Litmat[TB]])])) => {
              map_imatrix(f_3, x619)
            },
            x620,
          )
        },
        x621,
      )
    })
  }
}

///|
/// `copy_matrix`
fn[TA, TB] copy_matrix(k : TB) -> (Matrix[TA]) -> Matrix[(TA, TB)] raise {
  map_matrix(fn(i : TA) -> (TA, TB) { (i, k) })
}

///|
/// `copy_clause`
fn[TA, TB] copy_clause(k : TB) -> (Clause[TA]) -> Clause[(TA, TB)] raise {
  map_clause(fn(i : TA) -> (TA, TB) { (i, k) })
}

///|
/// `break_map`
fn[TA, TB] break_map(f : (TB) -> TA? raise, x630 : List[TB]) -> List[TA]? raise {
  match x630 {
    Empty => Some(List([]))
    More(x, tail=xs) =>
      @firstorder.op_gt_gt_eq(f(x), fn(y : TA) -> List[TA]? raise {
        @firstorder.op_gt_gt_eq(break_map(f, xs), fn(
          ys : List[TA],
        ) -> List[TA]? {
          Some(ys.prepend(y))
        })
      })
  }
}

///|
/// `litmat_positive`
fn[TA] litmat_positive(lm : Litmat[TA]) -> Litmat[TA]? raise {
  map_litmat(
    fn(x634 : (Int64, List[@meson.FolTerm])) -> Litmat[TA]? {
      lit_positive(x634.0, x634.1)
    },
    fn(
      x635 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])]),
    ) -> Litmat[TA]? raise {
      imatrix_positive(x635.0, x635.1)
    },
    lm,
  )
}

///|
/// `lit_positive`
fn[TA] lit_positive(x636 : Int64, x637 : List[@meson.FolTerm]) -> Litmat[TA]? {
  let (p, a) = (x636, x637)
  if p < 0L {
    Some(Litmat::Lit((p, a)))
  } else {
    None
  }
}

///|
/// `imatrix_positive`
fn[TA] imatrix_positive(
  x638 : TA,
  x639 : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> Litmat[TA]? raise {
  let (i, m) = (x638, x639)
  match matrix_positive(m) {
    Empty => None
    m_p => Some(Litmat::Mat((i, m_p)))
  }
}

///|
/// `matrix_positive`
fn[TA] matrix_positive(
  m_1 : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> Matrix[TA] raise {
  @firstorder.filter_map(
    fn(
      x641 : ((TA, List[Int64]), List[Litmat[TA]]),
    ) -> ((TA, List[Int64]), List[Litmat[TA]])? raise {
      iclause_positive(x641.0, x641.1)
    },
    m_1,
  )
}

///|
/// `iclause_positive`
fn[TA] iclause_positive(
  x642 : (TA, List[Int64]),
  x643 : List[Litmat[TA]],
) -> Iclause[TA]? raise {
  let (i_1, c) = (x642, x643)
  @firstorder.op_gt_gt_eq(clause_positive(c), fn(
    c_p : List[Litmat[TA]],
  ) -> ((TA, List[Int64]), List[Litmat[TA]])? {
    Some((i_1, c_p))
  })
}

///|
/// `clause_positive`
fn[TA] clause_positive(c_1 : List[Litmat[TA]]) -> Clause[TA]? raise {
  break_map(litmat_positive, c_1)
}

///|
/// `map_litmat_vars`
fn[TA] map_litmat_vars(
  f : (Int64) -> Int64 raise,
) -> (Litmat[TA]) -> Litmat[TA] raise {
  (x653 : Litmat[TA]) => {
    map_litmat(
      (x650 : (Int64, List[@meson.FolTerm])) => {
        @firstorder.op_percent(
          x => lit(x),
          (x649 : (Int64, List[@meson.FolTerm])) => {
            map_lit_vars(
              (x648 : Int64) => @firstorder.op_percent(x => var_(x), f, x648),
              x649,
            )
          },
          x650,
        )
      },
      (x652 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])])) => {
        @firstorder.op_percent(
          x => mat(x),
          (x651 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])])) => {
            map_imatrix_vars(f, x651)
          },
          x652,
        )
      },
      x653,
    )
  }
}

///|
/// `map_imatrix_vars`
fn[TA] map_imatrix_vars(
  f_1 : (Int64) -> Int64 raise,
  x655 : (TA, List[((TA, List[Int64]), List[Litmat[TA]])]),
) -> Imatrix[TA] raise {
  let (i, m) = x655
  (i, map_matrix_vars(f_1, m))
}

///|
/// `map_matrix_vars`
fn[TA] map_matrix_vars(
  f_2 : (Int64) -> Int64 raise,
  m_1 : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> Matrix[TA] raise {
  m_1.map((x658 : ((TA, List[Int64]), List[Litmat[TA]])) => {
    map_iclause_vars(f_2, x658)
  })
}

///|
/// `map_iclause_vars`
fn[TA] map_iclause_vars(
  f_3 : (Int64) -> Int64 raise,
  x660 : ((TA, List[Int64]), List[Litmat[TA]]),
) -> Iclause[TA] raise {
  let ((i_1, v), c) = x660
  let t661 = map_clause_vars(f_3, c)
  ((i_1, v.map(f_3)), t661)
}

///|
/// `map_clause_vars`
fn[TA] map_clause_vars(
  f_4 : (Int64) -> Int64 raise,
  c_1 : List[Litmat[TA]],
) -> Clause[TA] raise {
  c_1.map(map_litmat_vars(f_4))
}

///|
/// `offset_clause`
fn[TA] offset_clause(off : Int64) -> (Clause[TA]) -> Clause[TA] raise {
  (x671 : List[Litmat[TA]]) => {
    map_clause_vars(fn(x670 : Int64) -> Int64 { off + x670 }, x671)
  }
}

///|
/// `offset_matrix`
fn[TA] offset_matrix(off : Int64) -> (Matrix[TA]) -> Matrix[TA] raise {
  (x675 : List[((TA, List[Int64]), List[Litmat[TA]])]) => {
    map_matrix_vars(fn(x674 : Int64) -> Int64 { off + x674 }, x675)
  }
}

///|
/// `pp_print_litmat`
fn[TA, TB] pp_print_litmat(
  fi : (@pp.Formatter) -> ((TB) -> TA raise) raise,
  f : @pp.Formatter,
  x678 : Litmat[TB],
) -> Unit raise {
  match x678 {
    Litmat::Lit(l) => pp_print_lit(f, l)
    Litmat::Mat(m) => pp_print_imatrix(fi, f, m)
  }
}

///|
/// `pp_print_imatrix`
fn[TA, TB] pp_print_imatrix(
  fi_1 : (@pp.Formatter) -> ((TB) -> TA raise) raise,
  f_1 : @pp.Formatter,
  x681 : (TB, List[((TB, List[Int64]), List[Litmat[TB]])]),
) -> Unit raise {
  let (i, m_1) = x681
  @pp.Formatter::open_box(f_1, 1)
  ignore(fi_1(f_1)(i))
  pp_print_matrix(fi_1)(f_1)(m_1)
  @pp.Formatter::close_box(f_1)
}

///|
/// `pp_print_matrix`
fn[TA, TB] pp_print_matrix(
  fi_2 : (@pp.Formatter) -> ((TA) -> TB raise) raise,
) -> (@pp.Formatter) -> ((Matrix[TA]) -> Unit raise) raise {
  let t688 = pp_enclose_cut(
    "[",
    "]",
    pp_iter_sp("&", fn(
      x686 : @pp.Formatter,
    ) -> (((TA, List[Int64]), List[Litmat[TA]])) -> Unit raise {
      fn(x687 : ((TA, List[Int64]), List[Litmat[TA]])) -> Unit raise {
        ((x684 : @pp.Formatter, x685 : ((TA, List[Int64]), List[Litmat[TA]])) => {
          pp_print_iclause(fi_2, x684, x685)
        })(x686, x687)
      }
    }),
  )
  fn(
    x691 : @pp.Formatter,
  ) -> (List[((TA, List[Int64]), List[Litmat[TA]])]) -> Unit raise {
    fn(x692 : List[((TA, List[Int64]), List[Litmat[TA]])]) -> Unit raise {
      ((
        x689 : @pp.Formatter,
        x690 : List[((TA, List[Int64]), List[Litmat[TA]])],
      ) => pp_with_box(1L, t688, x689, x690))(x691, x692)
    }
  }
}

///|
/// `pp_print_iclause`
fn[TA, TB] pp_print_iclause(
  fi_3 : (@pp.Formatter) -> ((TB) -> TA raise) raise,
  f_2 : @pp.Formatter,
  x695 : ((TB, List[Int64]), List[Litmat[TB]]),
) -> Unit raise {
  let ((i_1, v), c) = x695
  @pp.Formatter::open_box(f_2, 1)
  ignore(fi_3(f_2)(i_1))
  pp_enum(",", "{", "}", fn(x696 : @pp.Formatter) -> (Int64) -> Unit raise {
    fn(x697 : Int64) -> Unit raise { pp_print_var(x696, x697) }
  })(f_2)(v)
  @pp.Formatter::print_string(f_2, Char::to_string(':'))
  @pp.Formatter::print_space(f_2)
  pp_print_nclause(fi_3)(f_2)(c)
  @pp.Formatter::close_box(f_2)
}

///|
/// `pp_print_nclause`
fn[TA, TB] pp_print_nclause(
  fi_4 : (@pp.Formatter) -> ((TA) -> TB raise) raise,
) -> (@pp.Formatter) -> ((Clause[TA]) -> Unit raise) raise {
  let t704 = pp_enclose_cut(
    "[",
    "]",
    pp_iter_sp("|", fn(x702 : @pp.Formatter) -> (Litmat[TA]) -> Unit raise {
      fn(x703 : Litmat[TA]) -> Unit raise {
        ((x700 : @pp.Formatter, x701 : Litmat[TA]) => {
          pp_print_litmat(fi_4, x700, x701)
        })(x702, x703)
      }
    }),
  )
  fn(x707 : @pp.Formatter) -> (List[Litmat[TA]]) -> Unit raise {
    fn(x708 : List[Litmat[TA]]) -> Unit raise {
      ((x705 : @pp.Formatter, x706 : List[Litmat[TA]]) => {
        pp_with_box(1L, t704, x705, x706)
      })(x707, x708)
    }
  }
}

///|
/// `pp_print_index`
fn pp_print_index(fmt : @pp.Formatter) -> (Int64) -> Unit raise {
  i => {
    pp_enclose(
      "<",
      ">",
      f => n => @pp.Formatter::print_string(f, Int64::to_string(n)),
      fmt,
      i,
    )
  }
}

///|
/// `string_of_litmat`
fn[TA] string_of_litmat(c : Litmat[TA]) -> String raise {
  @printer.print_to_string(fn(
    x720 : @pp.Formatter,
  ) -> (Litmat[TA]) -> Unit raise {
    fn(x721 : Litmat[TA]) -> Unit raise {
      ((x718 : @pp.Formatter, x719 : Litmat[TA]) => {
        pp_print_litmat(
          fn(x716 : @pp.Formatter) -> (TA) -> Unit raise {
            fn(x717 : TA) -> Unit { pp_print_null(x716, x717) }
          },
          x718,
          x719,
        )
      })(x720, x721)
    }
  })(c)
}

///|
/// `string_of_nclause`
fn[TA] string_of_nclause(c : List[Litmat[TA]]) -> String raise {
  @printer.print_to_string(
    pp_print_nclause(fn(x734 : @pp.Formatter) -> (TA) -> Unit raise {
      fn(x735 : TA) -> Unit { pp_print_null(x734, x735) }
    }),
  )(c)
}

///|
/// `print_matrix_i`
fn print_matrix_i(x : Matrix[Int64]) -> Unit raise {
  pp_nl(pp_print_matrix(f => pp_print_index(f)), @pp.std_formatter, x)
}

///|
/// `proof`
#derive(Eq, Compare, Hash, Debug)
priv enum Proof1[TA, TB, TC, TD] {
  Lemma
  Reduction
  Decomposition(TB, TC, List[(TA, Proof1[TA, TB, TC, TD])])
  Extension(TB, TD, List[(TA, Proof1[TA, TB, TC, TD])])
}

///|
/// `pp_print_proof`
fn[TA, TB, TC, TD, TE] pp_print_proof(
  x760 : ((TB) -> ((TA) -> String raise) raise, (TC) -> String raise),
  sub : TB,
  f : @pp.Formatter,
  x763 : (TA, Proof1[TA, TC, TD, TE]),
) -> Unit raise {
  let (fl, fc) = x760
  let (lit_1, prf) = x763
  @pp.Formatter::open_vbox(f, 2)
  @pp.Formatter::print_string(f, fl(sub)(lit_1))
  @pp.Formatter::print_string(f, Char::to_string(' '))
  pp_print_prf((fl, fc), sub, f, prf)
  @pp.Formatter::close_box(f)
}

///|
/// `pp_print_prf`
fn[TA, TB, TC, TD, TE] pp_print_prf(
  x764 : ((TB) -> ((TA) -> String raise) raise, (TC) -> String raise),
  sub_1 : TB,
  f_1 : @pp.Formatter,
  x767 : Proof1[TA, TC, TD, TE],
) -> Unit raise {
  let (fl_1, fc_1) = x764
  match x767 {
    Proof1::Reduction => @pp.Formatter::print_string(f_1, "Red")
    Proof1::Lemma => @pp.Formatter::print_string(f_1, "Lem")
    Proof1::Decomposition(cl, _, prfs) => {
      @pp.Formatter::print_string(f_1, "Dec " + fc_1(cl))
      pp_print_proofs((fl_1, fc_1), sub_1, f_1)(prfs)
    }
    Proof1::Extension(cl_1, _, prfs_1) => {
      @pp.Formatter::print_string(f_1, "Ext " + fc_1(cl_1))
      pp_print_proofs((fl_1, fc_1), sub_1, f_1)(prfs_1)
    }
  }
}

///|
/// `pp_print_proofs`
fn[TA, TB, TC, TD, TE] pp_print_proofs(
  x768 : ((TE) -> ((TA) -> String raise) raise, (TB) -> String raise),
  sub_2 : TE,
  f_2 : @pp.Formatter,
) -> (List[(TA, Proof1[TA, TB, TC, TD])]) -> Unit raise {
  let (fl_2, fc_2) = x768
  x773 => {
    x773.each(fn(x : (TA, Proof1[TA, TB, TC, TD])) -> Unit raise {
      @pp.Formatter::print_cut(f_2)
      pp_print_proof((fl_2, fc_2), sub_2, f_2, x)
    })
  }
}

///|
/// `string_of_inst_litmat`
fn[TA, TB] string_of_inst_litmat(_ : TA, litmat : Litmat[TB]) -> String raise {
  string_of_litmat(litmat)
}

///|
/// `print_proofa`
fn[TA, TB, TC, TD, TE] print_proofa(
  x776 : ((TB) -> ((TA) -> String raise) raise, (TC) -> String raise),
  sub : TB,
  prf : (TA, Proof1[TA, TC, TD, TE]),
) -> Unit raise {
  let (fl, fc) = x776
  pp_nl(
    fn(x781 : @pp.Formatter) -> ((TA, Proof1[TA, TC, TD, TE])) -> Unit raise {
      fn(x782 : (TA, Proof1[TA, TC, TD, TE])) -> Unit raise {
        ((x779 : @pp.Formatter, x780 : (TA, Proof1[TA, TC, TD, TE])) => {
          pp_print_proof((fl, fc), sub, x779, x780)
        })(x781, x782)
      }
    },
    @pp.std_formatter,
    prf,
  )
}

///|
/// `print_proof_def`
fn[TA, TB, TC, TD, TE] print_proof_def(
  sub : TA,
  prf : (Litmat[TB], Proof1[Litmat[TB], List[Litmat[TC]], TD, TE]),
) -> Unit raise {
  print_proofa(
    (
      fn(x785 : TA) -> (Litmat[TB]) -> String raise {
        fn(x786 : Litmat[TB]) -> String raise {
          string_of_inst_litmat(x785, x786)
        }
      },
      string_of_nclause,
    ),
    sub,
    prf,
  )
}

///|
/// `litmat_ext`
#derive(Eq, Compare, Hash, Debug)
priv enum LitmatExt[TA] {
  Litext((Clause[TA], Clause[TA]), Clause[TA])
  Matext(Int64, (Clause[TA], Clause[TA]), ClauseExt[TA])
}

///|
/// `clause_ext`
type ClauseExt[TA] = (
  (Int64, List[TA]),
  (Matrix[TA], Matrix[TA]),
  LitmatExt[TA],
)

///|
/// `offset_iv`
fn[TA] offset_iv(off : Int64, x788 : (TA, List[Int64])) -> (TA, List[Int64]) {
  let (i, v) = x788
  (i, v.map(fn(x789 : Int64) -> Int64 { off + x789 }))
}

///|
/// `offset_litmat_ext`
fn offset_litmat_ext(
  off : Int64,
  x791 : LitmatExt[Int64],
) -> LitmatExt[Int64] raise {
  match x791 {
    LitmatExt::Litext(clab, clac) => {
      let t792 = offset_clause(off)(clac)
      LitmatExt::Litext(@firstorder.mapn(offset_clause(off), clab), t792)
    }
    LitmatExt::Matext(j, clalr, clext) => {
      let t793 = offset_clause_ext(off, clext)
      LitmatExt::Matext(j, @firstorder.mapn(offset_clause(off), clalr), t793)
    }
  }
}

///|
/// `offset_clause_ext`
fn offset_clause_ext(
  off_1 : Int64,
  x795 : (
    (Int64, List[Int64]),
    (
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
    ),
    LitmatExt[Int64],
  ),
) -> ClauseExt[Int64] raise {
  let (iv, matlr, lmext) = x795
  let t796 = offset_litmat_ext(off_1, lmext)
  let t797 = @firstorder.mapn(offset_matrix(off_1), matlr)
  (offset_iv(off_1, iv), t797, t796)
}

///|
/// `claBC_of_litmat_ext`
fn clabc_of_litmat_ext(
  x798 : LitmatExt[Int64],
) -> (List[Litmat[Int64]], Clause[Int64]) raise {
  match x798 {
    LitmatExt::Litext((clal, clar), clac) => (clal.rev_concat(clar), clac)
    LitmatExt::Matext(j, (clal_1, clar_1), clext) => {
      let (matb, matc) = matbc_of_clause_ext(clext.0, clext.1, clext.2)
      let clalr = clal_1.rev_concat(clar_1)
      (matb.concat(clalr), clalr.prepend(Litmat::Mat((j, matc))))
    }
  }
}

///|
/// `matBC_of_clause_ext`
fn matbc_of_clause_ext(
  x799 : (Int64, List[Int64]),
  x800 : (
    List[((Int64, List[Int64]), List[Litmat[Int64]])],
    List[((Int64, List[Int64]), List[Litmat[Int64]])],
  ),
  x801 : LitmatExt[Int64],
) -> (List[Litmat[Int64]], Matrix[Int64]) raise {
  let (iv, (matl, matr), lmext) = (x799, x800, x801)
  let (clab, clac_1) = clabc_of_litmat_ext(lmext)
  (clab, matl.rev_concat(matr).prepend((iv, clac_1)))
}

///|
/// `litext_of_litmat_ext`
fn[TA] litext_of_litmat_ext(
  x802 : LitmatExt[TA],
) -> ((Clause[TA], Clause[TA]), Clause[TA]) raise {
  match x802 {
    LitmatExt::Litext(clab, clac) => (clab, clac)
    LitmatExt::Matext(_, _, clext) =>
      litext_of_clause_ext(clext.0, clext.1, clext.2)
  }
}

///|
/// `litext_of_clause_ext`
fn[TA] litext_of_clause_ext(
  x803 : (Int64, List[TA]),
  x804 : (
    List[((TA, List[Int64]), List[Litmat[TA]])],
    List[((TA, List[Int64]), List[Litmat[TA]])],
  ),
  x805 : LitmatExt[TA],
) -> ((Clause[TA], Clause[TA]), Clause[TA]) raise {
  let (_, _, lmext) = (x803, x804, x805)
  litext_of_litmat_ext(lmext)
}

///|
/// `assert_iclause`
fn assert_iclause(
  matlr : (
    List[((Int64, List[Int64]), List[Litmat[Int64]])],
    List[((Int64, List[Int64]), List[Litmat[Int64]])],
  ),
  x807 : ((Int64, List[Int64]), List[Litmat[Int64]]),
) -> List[(Lit, ClauseExt[Int64])] raise {
  let (iv, _ as c) = x807
  ((x813 : List[_]) => {
    x813.map(fn(
      x812 : ((Int64, List[@meson.FolTerm]), LitmatExt[Int64]),
    ) -> (
      (Int64, List[@meson.FolTerm]),
      (
        (Int64, List[Int64]),
        (
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
        ),
        LitmatExt[Int64],
      ),
    ) {
      let (lit_2, lmext) = x812
      (lit_2, (iv, matlr, lmext))
    })
  })(
    ((x811 : List[(Litmat[Int64], (List[Litmat[Int64]], List[Litmat[Int64]]))]) => {
      @firstorder.concat_map(
        fn(
          x808 : (Litmat[Int64], (List[Litmat[Int64]], List[Litmat[Int64]])),
        ) -> List[((Int64, List[@meson.FolTerm]), LitmatExt[Int64])] raise {
          let (lm, clalr) = x808
          map_litmat(
            fn(
              lit_1 : (Int64, List[@meson.FolTerm]),
            ) -> List[((Int64, List[@meson.FolTerm]), LitmatExt[Int64])] {
              @list.singleton((lit_1, LitmatExt::Litext(clalr, c)))
            },
            (x810 : (Int64, List[((Int64, List[Int64]), List[Litmat[Int64]])])) => {
              assert_imatrix(clalr, x810)
            },
            lm,
          )
        },
        x811,
      )
    })(@firstorder.list_rest(c)),
  )
}

///|
/// `assert_imatrix`
fn assert_imatrix(
  clalr_1 : (List[Litmat[Int64]], List[Litmat[Int64]]),
  x815 : (Int64, List[((Int64, List[Int64]), List[Litmat[Int64]])]),
) -> List[(Lit, LitmatExt[Int64])] raise {
  let (j, mat_1) = x815
  ((x819 : List[_]) => {
    x819.map(fn(
      x818 : (
        (Int64, List[@meson.FolTerm]),
        (
          (Int64, List[Int64]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
          LitmatExt[Int64],
        ),
      ),
    ) -> ((Int64, List[@meson.FolTerm]), LitmatExt[Int64]) {
      let (lit_3, claext) = x818
      (lit_3, LitmatExt::Matext(j, clalr_1, claext))
    })
  })(
    ((
      x817 : List[
        (
          ((Int64, List[Int64]), List[Litmat[Int64]]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
        ),
      ],
    ) => {
      @firstorder.concat_map(
        fn(
          x816 : (
            ((Int64, List[Int64]), List[Litmat[Int64]]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
          ),
        ) -> List[
          (
            (Int64, List[@meson.FolTerm]),
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ] raise {
          let (cla, matlr_1) = x816
          assert_iclause(matlr_1, cla)
        },
        x817,
      )
    })(@firstorder.list_rest(mat_1)),
  )
}

///|
/// `assert_matrix`
fn assert_matrix(
  mat_1 : List[((Int64, List[Int64]), List[Litmat[Int64]])],
) -> List[(Lit, ClauseExt[Int64])] raise {
  ((
    x822 : List[
      (
        ((Int64, List[Int64]), List[Litmat[Int64]]),
        (
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
        ),
      ),
    ],
  ) => {
    @firstorder.concat_map(
      fn(
        x821 : (
          ((Int64, List[Int64]), List[Litmat[Int64]]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
        ),
      ) -> List[
        (
          (Int64, List[@meson.FolTerm]),
          (
            (Int64, List[Int64]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
            LitmatExt[Int64],
          ),
        ),
      ] raise {
        let (cla, matlr) = x821
        assert_iclause(matlr, cla)
      },
      x822,
    )
  })(@firstorder.list_rest(mat_1))
}

///|
/// `contrapositive`
type Contrapositive1[TA] = (ClauseExt[TA], List[@meson.FolTerm], Bool, Int64)

///|
let db_v1_map : Map[Int64, List[Contrapositive1[Int64]]] = Map(
  [],
  capacity=10000,
)

///|
/// `db`
fn db_v1() -> Map[Int64, List[Contrapositive1[Int64]]] {
  db_v1_map
}

///|
/// `insert_db`
fn[TA : Compare + Hash, TB] insert_db(
  db_1 : Map[
    TA,
    List[
      (
        (
          (Int64, List[Int64]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
          LitmatExt[Int64],
        ),
        TB,
        Bool,
        Int64,
      ),
    ],
  ],
  x824 : (
    (TA, TB),
    (
      (Int64, List[Int64]),
      (
        List[((Int64, List[Int64]), List[Litmat[Int64]])],
        List[((Int64, List[Int64]), List[Litmat[Int64]])],
      ),
      LitmatExt[Int64],
    ),
  ),
) -> Unit raise {
  let ((p, a), clext) = x824
  let matc = matbc_of_clause_ext(clext.0, clext.1, clext.2).1
  let off = 1L + matrix_max_var(-1L, matc)
  let ground = clause_ground(litext_of_clause_ext(clext.0, clext.1, clext.2).1)
  let v = (clext, a, ground, off)
  (fn(
    x827 : List[
      (
        (
          (Int64, List[Int64]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
          LitmatExt[Int64],
        ),
        TB,
        Bool,
        Int64,
      ),
    ],
  ) -> Unit {
    db_1.set(p, x827)
  })(
    (fn(
      l : List[
        (
          (
            (Int64, List[Int64]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
            LitmatExt[Int64],
          ),
          TB,
          Bool,
          Int64,
        ),
      ],
    ) -> List[
      (
        (
          (Int64, List[Int64]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
          LitmatExt[Int64],
        ),
        TB,
        Bool,
        Int64,
      ),
    ] {
      l.prepend(v)
    })(
      match db_1.get(p) {
        Some(v) => v
        None => raise @lib.NotFound
      },
    ),
  ) catch {
    @lib.NotFound => db_1.set(p, @list.singleton(v))
  }
}

///|
/// `matrix2db`
fn matrix2db(
  m : List[((Int64, List[Int64]), List[Litmat[Int64]])],
) -> Unit raise {
  let predb = assert_matrix(m)
  db_v1().clear()
  predb
  .rev()
  .each((
    x829 : (
      (Int64, List[@meson.FolTerm]),
      (
        (Int64, List[Int64]),
        (
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
        ),
        LitmatExt[Int64],
      ),
    ),
  ) => insert_db(db_v1(), x829))
}

///|
/// `db_entries`
fn[TA] db_entries_v1(lit_1 : (Int64, TA)) -> List[Contrapositive1[Int64]] {
  try {
    match db_v1().get(lit_1.0) {
      Some(v) => v
      None => raise @lib.NotFound
    }
  } catch {
    @lib.NotFound => List([])
  }
}

///|
/// `unify_vars`
fn[TA] unify_vars(
  x831 : (T1, TA),
  l1 : List[Int64],
  l2 : List[Int64],
) -> (T1, TA)? raise {
  let (sub, off) = x831
  try {
    let t834 = l2.map(var_)
    Some((unify_tms_v1(sub, l1.map(var_), t834), off))
  } catch {
    Unify1::Unify => None
    e => raise e
  }
}

///|
/// `unify_rename`
fn[TA] unify_rename_v1(
  x835 : (T1, Int64),
  args1 : List[@meson.FolTerm],
  x837 : (
    (
      (Int64, List[Int64]),
      (
        List[((Int64, List[Int64]), List[Litmat[Int64]])],
        List[((Int64, List[Int64]), List[Litmat[Int64]])],
      ),
      LitmatExt[Int64],
    ),
    List[@meson.FolTerm],
    TA,
    Int64,
  ),
) -> ((T1, Int64), ClauseExt[Int64])? raise {
  let (sub, off) = x835
  let (clext, args2, _, vars) = x837
  Some(
    if vars == 0L {
      ((unify_tms_v1(sub, args1, args2), off), clext)
    } else {
      let t839 = offset_clause_ext(off, clext)
      let t838 = off + vars
      ((unify_tms_off_v1(off, sub, args1, args2), t838), t839)
    },
  ) catch {
    Unify1::Unify => None
    e => raise e
  }
}

///|
/// `pick`
fn[TA, TB] pick(
  f : (TB) -> TA? raise,
  l : List[TB],
) -> (TA, (TB) -> List[TB] raise) raise {
  fn go(acc : List[TB], x843 : List[TB]) -> (TA, (TB) -> List[TB] raise) raise {
    match x843 {
      More(x, tail=xs) =>
        match f(x) {
          Some(y) =>
            (y, fn(z : TB) -> List[TB] { acc.rev_concat(xs.prepend(z)) })
          None => go(acc.prepend(x), xs)
        }
      Empty => raise Failure("pick: no element found")
    }
  }
  go(List([]), l)
}

///|
/// `nth_clause`
fn[TA : Compare, TB, TC, TD] nth_clause(
  i : TA,
  x846 : (((TA, TB), TC), TD),
) -> (((TA, TB), TC), TD)? {
  let (((j, _), _), _) as c = x846
  if i == j {
    Some(c)
  } else {
    None
  }
}

///|
/// `nth_matrix`
fn[TA : Compare, TB] nth_matrix(
  i : TA,
  x848 : Litmat[(TA, TB)],
) -> ((TA, TB), Matrix[(TA, TB)])? {
  match x848 {
    Litmat::Lit(_) => None
    Litmat::Mat(((j, _), _) as m) => if i == j { Some(m) } else { None }
  }
}

///|
/// `unique`
fn[TA, TB] unique(f : (TB) -> TA? raise, l : List[TB]) -> Bool raise {
  Int32::to_int64(@firstorder.filter_map(f, l).length()) == 1L
}

///|
/// `prove_ec`
fn[TA] prove_ec(
  k : Int64,
  sub : (T1, TA),
  x853 : (
    (Int64, List[Int64]),
    (
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
    ),
    LitmatExt[Int64],
  ),
  mi : List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
  pi : List[(Int64, Int64)],
) -> Strom[
  (
    (T1, TA),
    (
      List[((Int64, List[Int64]), Int64)],
      ((Int64, List[Int64]), (Matrix[Int64], Matrix[Int64]), LitmatExt[Int64]),
    ),
    (((Int64, Int64), List[Int64]), Clause[(Int64, Int64)]),
    Matrix[(Int64, Int64)],
  ),
] raise {
  let ((i, v), _, lmext) as clext = x853
  if unique(
      (x857 : (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])) => {
        nth_clause(i, x857)
      },
      mi,
    ) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1132:2")
  }
  if Int32::to_int64(pi.length()) == k {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1133:2")
  }
  let ((((i_1, k1), v1), cla1), miab) = pick(
    (x858 : (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])) => {
      nth_clause(i, x858)
    },
    mi,
  )
  let alt1 : (Unit) -> ((Unit) -> (
    (T1, TA),
    (
      List[((Int64, List[Int64]), Int64)],
      (
        (Int64, List[Int64]),
        (
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
        ),
        LitmatExt[Int64],
      ),
    ),
    (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
  ) raise) raise = fn(
    _ : Unit,
  ) -> ((Unit) -> (
    (T1, TA),
    (
      List[((Int64, List[Int64]), Int64)],
      (
        (Int64, List[Int64]),
        (
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
        ),
        LitmatExt[Int64],
      ),
    ),
    (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
  ) raise) raise {
    match lmext {
      LitmatExt::Matext(j, _, clext_p) if pi.contains((j, k1)) =>
        match unify_vars(sub, v, v1) {
          None => nil
          Some(sub2) => {
            let (((j_1, k1_p), mi2), clade) = pick(
              (x861 : Litmat[(Int64, Int64)]) => nth_matrix(j, x861),
              cla1,
            )
            if unique(
                (x862 : Litmat[(Int64, Int64)]) => nth_matrix(j_1, x862),
                cla1,
              ) {
              ()
            } else {
              raise @lib.AssertFailure("tscript.ml:1140:8")
            }
            if k1 == k1_p {
              ()
            } else {
              raise @lib.AssertFailure("tscript.ml:1141:8")
            }
            (fn(
              x866 : (Unit) -> (
                (T1, TA),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
                (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
                List[
                  (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
                ],
              ) raise,
            ) -> (Unit) -> (
              (T1, TA),
              (
                List[((Int64, List[Int64]), Int64)],
                (
                  (Int64, List[Int64]),
                  (
                    List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  ),
                  LitmatExt[Int64],
                ),
              ),
              (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
              List[
                (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
              ],
            ) raise {
              fn(
                x867 : Unit,
              ) -> (
                (T1, TA),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
                (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
                List[
                  (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
                ],
              ) raise {
                ((
                  x864 : (Unit) -> (
                    (T1, TA),
                    (
                      List[((Int64, List[Int64]), Int64)],
                      (
                        (Int64, List[Int64]),
                        (
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        ),
                        LitmatExt[Int64],
                      ),
                    ),
                    (
                      ((Int64, Int64), List[Int64]),
                      List[Litmat[(Int64, Int64)]],
                    ),
                    List[
                      (
                        ((Int64, Int64), List[Int64]),
                        List[Litmat[(Int64, Int64)]],
                      ),
                    ],
                  ) raise,
                  x865 : Unit,
                ) => {
                  map(
                    fn(
                      x863 : (
                        (T1, TA),
                        (
                          List[((Int64, List[Int64]), Int64)],
                          (
                            (Int64, List[Int64]),
                            (
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            ),
                            LitmatExt[Int64],
                          ),
                        ),
                        (
                          ((Int64, Int64), List[Int64]),
                          List[Litmat[(Int64, Int64)]],
                        ),
                        List[
                          (
                            ((Int64, Int64), List[Int64]),
                            List[Litmat[(Int64, Int64)]],
                          ),
                        ],
                      ),
                    ) -> (
                      (T1, TA),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                      (
                        ((Int64, Int64), List[Int64]),
                        List[Litmat[(Int64, Int64)]],
                      ),
                      List[
                        (
                          ((Int64, Int64), List[Int64]),
                          List[Litmat[(Int64, Int64)]],
                        ),
                      ],
                    ) raise {
                      let (sub3, (prefix, postfix), clab1, mi3) = x863
                      (
                        sub3,
                        (prefix.prepend(((i_1, v1), j_1)), postfix),
                        clab1,
                        miab(
                          (
                            ((i_1, k1), v1),
                            clade(Litmat::Mat(((j_1, k1), mi3))),
                          ),
                        ),
                      )
                    },
                    x864,
                    x865,
                  )
                })(x866, x867)
              }
            })(prove_ec(k, sub2, clext_p, mi2, pi))
          }
        }
      _ => nil
    }
  }
  let t872 = cache(x868 => {
    alt2_l(i_1, k1, pi, v, lmext, k, sub, clext, miab, x868)
  })
  append(cache(alt1), t872)
}

///|
fn[TC] index_l(
  i_1 : Int64,
  k : Int64,
  v : List[Int64],
  cla : List[Litmat[TC]],
) -> (((Int64, Int64), List[Int64]), Clause[(TC, Int64)]) raise {
  (((i_1, k), v), copy_clause(k)(cla))
}

///|
fn[TA, TB] alt2_l(
  i_1 : Int64,
  k1 : Int64,
  pi : List[(Int64, Int64)],
  v : List[Int64],
  lmext : LitmatExt[Int64],
  k : Int64,
  sub : (T1, TA),
  clext : (
    (Int64, List[Int64]),
    (
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
    ),
    LitmatExt[Int64],
  ),
  miab : ((((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])) -> List[
    (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
  ] raise,
  _ : Unit,
) -> ((Unit) -> (
  (T1, TA),
  (
    List[TB],
    ((Int64, List[Int64]), (Matrix[Int64], Matrix[Int64]), LitmatExt[Int64]),
  ),
  (((Int64, Int64), List[Int64]), Clause[(Int64, Int64)]),
  List[Iclause[(Int64, Int64)]],
) raise) raise {
  if pi.contains((i_1, k1)) && v.is_empty() {
    nil
  } else {
    let (clab, clac) = clabc_of_litmat_ext(lmext)
    let t871 = miab((x870 => index_l(i_1, k, v, x870))(clac))
    cons(
      (sub, (List([]), clext), (x870 => index_l(i_1, k, v, x870))(clab), t871),
      nil,
    )
  }
}

///|
/// `cut`
fn[TA] cut_v2(
  p : Bool,
  xs : (Unit) -> TA raise,
  ys : (Unit) -> TA raise,
) -> (Unit) -> TA raise {
  if p {
    cut(xs, ys)
  } else {
    append(xs, ys)
  }
}

///|
/// `prove_lit`
fn prove_lit_v1(
  opt : SearchOpts,
  sub : (T1, Int64),
  x879 : (
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
    List[(Int64, List[@meson.FolTerm])],
    List[(Int64, Int64)],
    List[(Int64, List[@meson.FolTerm])],
    Int64,
  ),
  lit_1 : (Int64, List[@meson.FolTerm]),
) -> Strom[
  (
    (T1, Int64),
    List[Lit],
    (
      Litmat[(Int64, Int64)],
      Proof1[
        Litmat[(Int64, Int64)],
        Clause[(Int64, Int64)],
        ((Int64, Int64), List[Int64]),
        (
          List[((Int64, List[Int64]), Int64)],
          (
            (Int64, List[Int64]),
            (Matrix[Int64], Matrix[Int64]),
            LitmatExt[Int64],
          ),
        ),
      ],
    ),
  ),
] raise {
  let (mi, path, pi, lem, lim) = x879
  if @firstorder.copverb().val {
    let t882 = string_of_lit(inst_lit_v1(sub.0, lit_1))
    @pp.std_formatter.print_string("Lit: " + t882 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  if @firstorder.copverb().val {
    let t883 = string_of_lits(path)
    @pp.std_formatter.print_string("Path: " + t883 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  if @firstorder.copverb().val {
    let t884 = string_of_lits(lem)
    @pp.std_formatter.print_string("Lemmas: " + t884 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let neglit = negate_lit(lit_1.0, lit_1.1)
  let k = @lazy.Lazy(() => Int32::to_int64(pi.length()))
  let lemmas : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof1[_, _, _, _],
  ) raise = if lem.any((x885 : (Int64, List[@meson.FolTerm])) => {
      eq(sub, lit_1, x885)
    }) {
    if @firstorder.copverb().val {
      @pp.std_formatter.print_string("lemma\n")
      @pp.std_formatter.print_flush()
      ()
    } else {
      ()
    }
    cons((sub, lem, Proof1::Lemma), nil)
  } else {
    nil
  }
  let reductions : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof1[_, _, _, _],
  ) raise = ((x890 : (Unit) -> (Int64, List[@meson.FolTerm]) raise) => {
    (x891 : Unit) => {
      ((x888 : (Unit) -> (Int64, List[@meson.FolTerm]) raise, x889 : Unit) => {
        filter_map(
          (p : (Int64, List[@meson.FolTerm])) => {
            if @firstorder.copverb().val {
              let t887 = string_of_lit(p)
              @pp.std_formatter.print_string("Reduction try " + t887 + "\n")
              @pp.std_formatter.print_flush()
              ()
            } else {
              ()
            }
            match unify(sub, neglit, p) {
              Some(sub1) => {
                if @firstorder.copverb().val {
                  @pp.std_formatter.print_string("Reduction works\n")
                  @pp.std_formatter.print_flush()
                  ()
                } else {
                  ()
                }
                Some((sub1, lem, Proof1::Reduction))
              }
              None => None
            }
          },
          x888,
          x889,
        )
      })(x890, x891)
    }
  })(of_list(path))
  let extensions : (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    Proof1[
      Litmat[(Int64, Int64)],
      List[Litmat[(Int64, Int64)]],
      ((Int64, Int64), List[Int64]),
      (
        List[((Int64, List[Int64]), Int64)],
        (
          (Int64, List[Int64]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
          LitmatExt[Int64],
        ),
      ),
    ],
  ) raise = ((
    x906 : (Unit) -> (
      (
        (Int64, List[Int64]),
        (
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
          List[((Int64, List[Int64]), List[Litmat[Int64]])],
        ),
        LitmatExt[Int64],
      ),
      List[@meson.FolTerm],
      Bool,
      Int64,
    ) raise,
  ) => {
    concat_map(
      fn(
        x892 : (
          (
            (Int64, List[Int64]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
            LitmatExt[Int64],
          ),
          List[@meson.FolTerm],
          Bool,
          Int64,
        ),
      ) -> ((Unit) -> (
        (T1, Int64),
        List[(Int64, List[@meson.FolTerm])],
        Proof1[
          Litmat[(Int64, Int64)],
          List[Litmat[(Int64, Int64)]],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ) raise) raise {
        let (_, args, ground, vars) as contra = x892
        if @firstorder.copverb().val {
          let t894 = args.map(string_of_fterm).to_array().join(",")
          let t895 = string_of_lit(inst_lit_v1(sub.0, lit_1))
          @pp.std_formatter.print_string(
            "Extension try (for lit " +
            t895 +
            ", args (" +
            t894 +
            "), lim " +
            Int64::to_string(lim) +
            ", vars " +
            Int64::to_string(vars) +
            ")\n",
          )
          @pp.std_formatter.print_flush()
          ()
        } else {
          ()
        }
        if lim < 0L && !ground {
          nil
        } else {
          match unify_rename_v1(sub, lit_1.1, contra) {
            Some((sub1_1, clext)) => {
              if @firstorder.copverb().val {
                let t896 = string_of_lit(inst_lit_v1(sub1_1.0, lit_1))
                @pp.std_formatter.print_string(
                  "Extension works (for lit " +
                  t896 +
                  ", lim " +
                  Int64::to_string(lim) +
                  ")\n",
                )
                @pp.std_formatter.print_flush()
                ()
              } else {
                ()
              }
              if @firstorder.copverb().val {
                @pp.std_formatter.print_string(
                  "Old/new offsets: " +
                  Int64::to_string(sub.1) +
                  "/" +
                  Int64::to_string(sub1_1.1) +
                  "\n",
                )
                @pp.std_formatter.print_flush()
                ()
              } else {
                ()
              }
              ((
                x905 : (Unit) -> (
                  (T1, Int64),
                  (
                    List[((Int64, List[Int64]), Int64)],
                    (
                      (Int64, List[Int64]),
                      (
                        List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      ),
                      LitmatExt[Int64],
                    ),
                  ),
                  (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
                  List[
                    (
                      ((Int64, Int64), List[Int64]),
                      List[Litmat[(Int64, Int64)]],
                    ),
                  ],
                ) raise,
              ) => {
                concat_map(
                  fn(
                    x897 : (
                      (T1, Int64),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                      (
                        ((Int64, Int64), List[Int64]),
                        List[Litmat[(Int64, Int64)]],
                      ),
                      List[
                        (
                          ((Int64, Int64), List[Int64]),
                          List[Litmat[(Int64, Int64)]],
                        ),
                      ],
                    ),
                  ) -> ((Unit) -> (
                    (T1, Int64),
                    List[(Int64, List[@meson.FolTerm])],
                    Proof1[
                      Litmat[(Int64, Int64)],
                      List[Litmat[(Int64, Int64)]],
                      ((Int64, Int64), List[Int64]),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                    ],
                  ) raise) raise {
                    let (sub2, position, ((i, _), clab1), mi1) = x897
                    if @firstorder.copverb().val {
                      let t899 = string_of_nclause(clab1)
                      @pp.std_formatter.print_string(
                        "Extension clause " + t899 + " found\n",
                      )
                      @pp.std_formatter.print_flush()
                      ()
                    } else {
                      ()
                    }
                    (fn(
                      x903 : (Unit) -> (
                        (T1, Int64),
                        List[
                          (
                            Litmat[(Int64, Int64)],
                            Proof1[
                              Litmat[(Int64, Int64)],
                              List[Litmat[(Int64, Int64)]],
                              ((Int64, Int64), List[Int64]),
                              (
                                List[((Int64, List[Int64]), Int64)],
                                (
                                  (Int64, List[Int64]),
                                  (
                                    List[
                                      (
                                        (Int64, List[Int64]),
                                        List[Litmat[Int64]],
                                      ),
                                    ],
                                    List[
                                      (
                                        (Int64, List[Int64]),
                                        List[Litmat[Int64]],
                                      ),
                                    ],
                                  ),
                                  LitmatExt[Int64],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ) raise,
                    ) -> (Unit) -> (
                      (T1, Int64),
                      List[(Int64, List[@meson.FolTerm])],
                      Proof1[
                        Litmat[(Int64, Int64)],
                        List[Litmat[(Int64, Int64)]],
                        ((Int64, Int64), List[Int64]),
                        (
                          List[((Int64, List[Int64]), Int64)],
                          (
                            (Int64, List[Int64]),
                            (
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            ),
                            LitmatExt[Int64],
                          ),
                        ),
                      ],
                    ) raise {
                      fn(
                        x904 : Unit,
                      ) -> (
                        (T1, Int64),
                        List[(Int64, List[@meson.FolTerm])],
                        Proof1[
                          Litmat[(Int64, Int64)],
                          List[Litmat[(Int64, Int64)]],
                          ((Int64, Int64), List[Int64]),
                          (
                            List[((Int64, List[Int64]), Int64)],
                            (
                              (Int64, List[Int64]),
                              (
                                List[
                                  ((Int64, List[Int64]), List[Litmat[Int64]]),
                                ],
                                List[
                                  ((Int64, List[Int64]), List[Litmat[Int64]]),
                                ],
                              ),
                              LitmatExt[Int64],
                            ),
                          ),
                        ],
                      ) raise {
                        ((
                          x901 : (Unit) -> (
                            (T1, Int64),
                            List[
                              (
                                Litmat[(Int64, Int64)],
                                Proof1[
                                  Litmat[(Int64, Int64)],
                                  List[Litmat[(Int64, Int64)]],
                                  ((Int64, Int64), List[Int64]),
                                  (
                                    List[((Int64, List[Int64]), Int64)],
                                    (
                                      (Int64, List[Int64]),
                                      (
                                        List[
                                          (
                                            (Int64, List[Int64]),
                                            List[Litmat[Int64]],
                                          ),
                                        ],
                                        List[
                                          (
                                            (Int64, List[Int64]),
                                            List[Litmat[Int64]],
                                          ),
                                        ],
                                      ),
                                      LitmatExt[Int64],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ) raise,
                          x902 : Unit,
                        ) => {
                          map(
                            fn(
                              x900 : (
                                (T1, Int64),
                                List[
                                  (
                                    Litmat[(Int64, Int64)],
                                    Proof1[
                                      Litmat[(Int64, Int64)],
                                      List[Litmat[(Int64, Int64)]],
                                      ((Int64, Int64), List[Int64]),
                                      (
                                        List[((Int64, List[Int64]), Int64)],
                                        (
                                          (Int64, List[Int64]),
                                          (
                                            List[
                                              (
                                                (Int64, List[Int64]),
                                                List[Litmat[Int64]],
                                              ),
                                            ],
                                            List[
                                              (
                                                (Int64, List[Int64]),
                                                List[Litmat[Int64]],
                                              ),
                                            ],
                                          ),
                                          LitmatExt[Int64],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ) -> (
                              (T1, Int64),
                              List[(Int64, List[@meson.FolTerm])],
                              Proof1[
                                Litmat[(Int64, Int64)],
                                List[Litmat[(Int64, Int64)]],
                                ((Int64, Int64), List[Int64]),
                                (
                                  List[((Int64, List[Int64]), Int64)],
                                  (
                                    (Int64, List[Int64]),
                                    (
                                      List[
                                        (
                                          (Int64, List[Int64]),
                                          List[Litmat[Int64]],
                                        ),
                                      ],
                                      List[
                                        (
                                          (Int64, List[Int64]),
                                          List[Litmat[Int64]],
                                        ),
                                      ],
                                    ),
                                    LitmatExt[Int64],
                                  ),
                                ),
                              ],
                            ) {
                              let (sub3, prfs) = x900
                              (
                                sub3,
                                lem.prepend(lit_1),
                                Proof1::Extension(
                                  clab1.prepend(Litmat::Lit(neglit)),
                                  position,
                                  prfs,
                                ),
                              )
                            },
                            x901,
                            x902,
                          )
                        })(x903, x904)
                      }
                    })(
                      prove_clause_v1(
                        opt,
                        sub2,
                        (mi1, path.prepend(lit_1), pi.prepend(i), lem, lim - 1L),
                        clab1,
                      ),
                    )
                  },
                  x905,
                )
              })(prove_ec(k.force(), sub1_1, clext, mi, pi))
            }
            None => nil
          }
        }
      },
      x906,
    )
  })(of_list(db_entries_v1(neglit)))
  let t907 = cut_v2(opt.cut3, extensions, nil)
  let t908 = cut_v2(opt.cut2, reductions, t907)
  let t909 = cut_v2(opt.cut1, lemmas, t908)
  (fn(
    x913 : (Unit) -> (
      (T1, Int64),
      List[(Int64, List[@meson.FolTerm])],
      Proof1[
        Litmat[(Int64, Int64)],
        List[Litmat[(Int64, Int64)]],
        ((Int64, Int64), List[Int64]),
        (
          List[((Int64, List[Int64]), Int64)],
          (
            (Int64, List[Int64]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
            LitmatExt[Int64],
          ),
        ),
      ],
    ) raise,
  ) -> (Unit) -> (
    (T1, Int64),
    List[(Int64, List[@meson.FolTerm])],
    (
      Litmat[(Int64, Int64)],
      Proof1[
        Litmat[(Int64, Int64)],
        List[Litmat[(Int64, Int64)]],
        ((Int64, Int64), List[Int64]),
        (
          List[((Int64, List[Int64]), Int64)],
          (
            (Int64, List[Int64]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
            LitmatExt[Int64],
          ),
        ),
      ],
    ),
  ) raise {
    fn(
      x914 : Unit,
    ) -> (
      (T1, Int64),
      List[(Int64, List[@meson.FolTerm])],
      (
        Litmat[(Int64, Int64)],
        Proof1[
          Litmat[(Int64, Int64)],
          List[Litmat[(Int64, Int64)]],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    ) raise {
      ((
        x911 : (Unit) -> (
          (T1, Int64),
          List[(Int64, List[@meson.FolTerm])],
          Proof1[
            Litmat[(Int64, Int64)],
            List[Litmat[(Int64, Int64)]],
            ((Int64, Int64), List[Int64]),
            (
              List[((Int64, List[Int64]), Int64)],
              (
                (Int64, List[Int64]),
                (
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                ),
                LitmatExt[Int64],
              ),
            ),
          ],
        ) raise,
        x912 : Unit,
      ) => {
        map(
          fn(
            x910 : (
              (T1, Int64),
              List[(Int64, List[@meson.FolTerm])],
              Proof1[
                Litmat[(Int64, Int64)],
                List[Litmat[(Int64, Int64)]],
                ((Int64, Int64), List[Int64]),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
              ],
            ),
          ) -> (
            (T1, Int64),
            List[(Int64, List[@meson.FolTerm])],
            (
              Litmat[(Int64, Int64)],
              Proof1[
                Litmat[(Int64, Int64)],
                List[Litmat[(Int64, Int64)]],
                ((Int64, Int64), List[Int64]),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
              ],
            ),
          ) {
            let (sub1_2, lem1, prf1) = x910
            (sub1_2, lem1, (Litmat::Lit(lit_1), prf1))
          },
          x911,
          x912,
        )
      })(x913, x914)
    }
  })(cut_v2(ground_lit_v1(sub.0, lit_1), t909, nil))
}

///|
/// `prove_mat`
fn prove_mat(
  opt_1 : SearchOpts,
  sub_1 : (T1, Int64),
  x917 : (
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
    List[(Int64, List[@meson.FolTerm])],
    List[(Int64, Int64)],
    List[(Int64, List[@meson.FolTerm])],
    Int64,
  ),
  x918 : (
    (Int64, Int64),
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
  ),
) -> Strom[
  (
    (T1, Int64),
    List[Lit],
    (
      Litmat[(Int64, Int64)],
      Proof1[
        Litmat[(Int64, Int64)],
        Clause[(Int64, Int64)],
        ((Int64, Int64), List[Int64]),
        (
          List[((Int64, List[Int64]), Int64)],
          (
            (Int64, List[Int64]),
            (Matrix[Int64], Matrix[Int64]),
            LitmatExt[Int64],
          ),
        ),
      ],
    ),
  ),
] {
  let (mi_1, path_1, pi_1, lem_1, lim_1) = x917
  let (j, mat1) = x918
  if @firstorder.copverb().val {
    @pp.std_formatter.print_string("prove_mat\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  ((
    x929 : (Unit) -> (
      ((Int64, Int64), List[Int64]),
      List[Litmat[(Int64, Int64)]],
    ) raise,
  ) => {
    concat_map(
      fn(
        x920 : (((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]]),
      ) -> ((Unit) -> (
        (T1, Int64),
        List[(Int64, List[@meson.FolTerm])],
        (
          Litmat[(Int64, Int64)],
          Proof1[
            Litmat[(Int64, Int64)],
            List[Litmat[(Int64, Int64)]],
            ((Int64, Int64), List[Int64]),
            (
              List[((Int64, List[Int64]), Int64)],
              (
                (Int64, List[Int64]),
                (
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                ),
                LitmatExt[Int64],
              ),
            ),
          ],
        ),
      ) raise) raise {
        let ((i_1, _) as idx, cla1) = x920
        if @firstorder.copverb().val {
          let t922 = string_of_nclause(cla1)
          @pp.std_formatter.print_string("Decomposition chose: " + t922 + "\n")
          @pp.std_formatter.print_flush()
          ()
        } else {
          ()
        }
        (fn(
          x927 : (Unit) -> (
            (T1, Int64),
            List[
              (
                Litmat[(Int64, Int64)],
                Proof1[
                  Litmat[(Int64, Int64)],
                  List[Litmat[(Int64, Int64)]],
                  ((Int64, Int64), List[Int64]),
                  (
                    List[((Int64, List[Int64]), Int64)],
                    (
                      (Int64, List[Int64]),
                      (
                        List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      ),
                      LitmatExt[Int64],
                    ),
                  ),
                ],
              ),
            ],
          ) raise,
        ) -> (Unit) -> (
          (T1, Int64),
          List[(Int64, List[@meson.FolTerm])],
          (
            Litmat[(Int64, Int64)],
            Proof1[
              Litmat[(Int64, Int64)],
              List[Litmat[(Int64, Int64)]],
              ((Int64, Int64), List[Int64]),
              (
                List[((Int64, List[Int64]), Int64)],
                (
                  (Int64, List[Int64]),
                  (
                    List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  ),
                  LitmatExt[Int64],
                ),
              ),
            ],
          ),
        ) raise {
          fn(
            x928 : Unit,
          ) -> (
            (T1, Int64),
            List[(Int64, List[@meson.FolTerm])],
            (
              Litmat[(Int64, Int64)],
              Proof1[
                Litmat[(Int64, Int64)],
                List[Litmat[(Int64, Int64)]],
                ((Int64, Int64), List[Int64]),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
              ],
            ),
          ) raise {
            ((
              x925 : (Unit) -> (
                (T1, Int64),
                List[
                  (
                    Litmat[(Int64, Int64)],
                    Proof1[
                      Litmat[(Int64, Int64)],
                      List[Litmat[(Int64, Int64)]],
                      ((Int64, Int64), List[Int64]),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                    ],
                  ),
                ],
              ) raise,
              x926 : Unit,
            ) => {
              map(
                fn(
                  x923 : (
                    (T1, Int64),
                    List[
                      (
                        Litmat[(Int64, Int64)],
                        Proof1[
                          Litmat[(Int64, Int64)],
                          List[Litmat[(Int64, Int64)]],
                          ((Int64, Int64), List[Int64]),
                          (
                            List[((Int64, List[Int64]), Int64)],
                            (
                              (Int64, List[Int64]),
                              (
                                List[
                                  ((Int64, List[Int64]), List[Litmat[Int64]]),
                                ],
                                List[
                                  ((Int64, List[Int64]), List[Litmat[Int64]]),
                                ],
                              ),
                              LitmatExt[Int64],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ) -> (
                  (T1, Int64),
                  List[(Int64, List[@meson.FolTerm])],
                  (
                    Litmat[(Int64, Int64)],
                    Proof1[
                      Litmat[(Int64, Int64)],
                      List[Litmat[(Int64, Int64)]],
                      ((Int64, Int64), List[Int64]),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                    ],
                  ),
                ) {
                  let (sub1_3, prf1_1) = x923
                  let t924 = Proof1::Decomposition(cla1, idx, prf1_1)
                  (sub1_3, lem_1, (Litmat::Mat((j, mat1)), t924))
                },
                x925,
                x926,
              )
            })(x927, x928)
          }
        })(
          prove_clause_v1(
            opt_1,
            sub_1,
            (mi_1, path_1, pi_1.prepend(j).prepend(i_1), lem_1, lim_1),
            cla1,
          ),
        )
      },
      x929,
    )
  })(of_list(mat1))
}

///|
/// `prove_litmat`
fn prove_litmat(
  opt_2 : SearchOpts,
  sub_2 : (T1, Int64),
  st : (
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
    List[(Int64, List[@meson.FolTerm])],
    List[(Int64, Int64)],
    List[(Int64, List[@meson.FolTerm])],
    Int64,
  ),
) -> (Litmat[(Int64, Int64)]) -> Strom[
  (
    (T1, Int64),
    List[Lit],
    (
      Litmat[(Int64, Int64)],
      Proof1[
        Litmat[(Int64, Int64)],
        Clause[(Int64, Int64)],
        ((Int64, Int64), List[Int64]),
        (
          List[((Int64, List[Int64]), Int64)],
          (
            (Int64, List[Int64]),
            (Matrix[Int64], Matrix[Int64]),
            LitmatExt[Int64],
          ),
        ),
      ],
    ),
  ),
] raise {
  (x936 : Litmat[(Int64, Int64)]) => {
    map_litmat(
      (x934 : (Int64, List[@meson.FolTerm])) => {
        prove_lit_v1(opt_2, sub_2, st, x934)
      },
      (
        x935 : (
          (Int64, Int64),
          List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
        ),
      ) => prove_mat(opt_2, sub_2, st, x935),
      x936,
    )
  }
}

///|
/// `prove_clause`
fn prove_clause_v1(
  opt_3 : SearchOpts,
  sub_3 : (T1, Int64),
  x939 : (
    List[(((Int64, Int64), List[Int64]), List[Litmat[(Int64, Int64)]])],
    List[(Int64, List[@meson.FolTerm])],
    List[(Int64, Int64)],
    List[(Int64, List[@meson.FolTerm])],
    Int64,
  ),
  x940 : List[Litmat[(Int64, Int64)]],
) -> Strom[
  (
    (T1, Int64),
    List[
      (
        Litmat[(Int64, Int64)],
        Proof1[
          Litmat[(Int64, Int64)],
          Clause[(Int64, Int64)],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (Matrix[Int64], Matrix[Int64]),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    ],
  ),
] raise {
  let (mi_2, path_2, pi_2, lem_2, lim_2) = x939
  match x940 {
    More(lm, tail=cla) => {
      let check : (List[(Int64, List[@meson.FolTerm])]) -> Bool raise = x944 => {
        x944.any(fn(x : (Int64, List[@meson.FolTerm])) -> Bool raise {
          path_2.any((x943 : (Int64, List[@meson.FolTerm])) => {
            eq(sub_3, x, x943)
          })
        })
      }
      let regularity = if opt_3.improved_regularity {
        check(clause_lits(cla.prepend(lm)))
      } else {
        match lm {
          Litmat::Mat(_) => false
          Litmat::Lit(l) => check(clause_lits(cla).prepend(l))
        }
      }
      if regularity {
        if @firstorder.copverb().val {
          @pp.std_formatter.print_string("regularity\n")
          @pp.std_formatter.print_flush()
          ()
        } else {
          ()
        }
        nil
      } else {
        ((
          x952 : (Unit) -> (
            (T1, Int64),
            List[(Int64, List[@meson.FolTerm])],
            (
              Litmat[(Int64, Int64)],
              Proof1[
                Litmat[(Int64, Int64)],
                List[Litmat[(Int64, Int64)]],
                ((Int64, Int64), List[Int64]),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
              ],
            ),
          ) raise,
        ) => {
          concat_map(
            fn(
              x945 : (
                (T1, Int64),
                List[(Int64, List[@meson.FolTerm])],
                (
                  Litmat[(Int64, Int64)],
                  Proof1[
                    Litmat[(Int64, Int64)],
                    List[Litmat[(Int64, Int64)]],
                    ((Int64, Int64), List[Int64]),
                    (
                      List[((Int64, List[Int64]), Int64)],
                      (
                        (Int64, List[Int64]),
                        (
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        ),
                        LitmatExt[Int64],
                      ),
                    ),
                  ],
                ),
              ),
            ) -> ((Unit) -> (
              (T1, Int64),
              List[
                (
                  Litmat[(Int64, Int64)],
                  Proof1[
                    Litmat[(Int64, Int64)],
                    List[Litmat[(Int64, Int64)]],
                    ((Int64, Int64), List[Int64]),
                    (
                      List[((Int64, List[Int64]), Int64)],
                      (
                        (Int64, List[Int64]),
                        (
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        ),
                        LitmatExt[Int64],
                      ),
                    ),
                  ],
                ),
              ],
            ) raise) raise {
              let (sub1_4, lem1_1, prf1_2) = x945
              (fn(
                x950 : (Unit) -> (
                  (T1, Int64),
                  List[
                    (
                      Litmat[(Int64, Int64)],
                      Proof1[
                        Litmat[(Int64, Int64)],
                        List[Litmat[(Int64, Int64)]],
                        ((Int64, Int64), List[Int64]),
                        (
                          List[((Int64, List[Int64]), Int64)],
                          (
                            (Int64, List[Int64]),
                            (
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            ),
                            LitmatExt[Int64],
                          ),
                        ),
                      ],
                    ),
                  ],
                ) raise,
              ) -> (Unit) -> (
                (T1, Int64),
                List[
                  (
                    Litmat[(Int64, Int64)],
                    Proof1[
                      Litmat[(Int64, Int64)],
                      List[Litmat[(Int64, Int64)]],
                      ((Int64, Int64), List[Int64]),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                    ],
                  ),
                ],
              ) raise {
                fn(
                  x951 : Unit,
                ) -> (
                  (T1, Int64),
                  List[
                    (
                      Litmat[(Int64, Int64)],
                      Proof1[
                        Litmat[(Int64, Int64)],
                        List[Litmat[(Int64, Int64)]],
                        ((Int64, Int64), List[Int64]),
                        (
                          List[((Int64, List[Int64]), Int64)],
                          (
                            (Int64, List[Int64]),
                            (
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                              List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            ),
                            LitmatExt[Int64],
                          ),
                        ),
                      ],
                    ),
                  ],
                ) raise {
                  ((
                    x948 : (Unit) -> (
                      (T1, Int64),
                      List[
                        (
                          Litmat[(Int64, Int64)],
                          Proof1[
                            Litmat[(Int64, Int64)],
                            List[Litmat[(Int64, Int64)]],
                            ((Int64, Int64), List[Int64]),
                            (
                              List[((Int64, List[Int64]), Int64)],
                              (
                                (Int64, List[Int64]),
                                (
                                  List[
                                    ((Int64, List[Int64]), List[Litmat[Int64]]),
                                  ],
                                  List[
                                    ((Int64, List[Int64]), List[Litmat[Int64]]),
                                  ],
                                ),
                                LitmatExt[Int64],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ) raise,
                    x949 : Unit,
                  ) => {
                    map(
                      fn(
                        x947 : (
                          (T1, Int64),
                          List[
                            (
                              Litmat[(Int64, Int64)],
                              Proof1[
                                Litmat[(Int64, Int64)],
                                List[Litmat[(Int64, Int64)]],
                                ((Int64, Int64), List[Int64]),
                                (
                                  List[((Int64, List[Int64]), Int64)],
                                  (
                                    (Int64, List[Int64]),
                                    (
                                      List[
                                        (
                                          (Int64, List[Int64]),
                                          List[Litmat[Int64]],
                                        ),
                                      ],
                                      List[
                                        (
                                          (Int64, List[Int64]),
                                          List[Litmat[Int64]],
                                        ),
                                      ],
                                    ),
                                    LitmatExt[Int64],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ) -> (
                        (T1, Int64),
                        List[
                          (
                            Litmat[(Int64, Int64)],
                            Proof1[
                              Litmat[(Int64, Int64)],
                              List[Litmat[(Int64, Int64)]],
                              ((Int64, Int64), List[Int64]),
                              (
                                List[((Int64, List[Int64]), Int64)],
                                (
                                  (Int64, List[Int64]),
                                  (
                                    List[
                                      (
                                        (Int64, List[Int64]),
                                        List[Litmat[Int64]],
                                      ),
                                    ],
                                    List[
                                      (
                                        (Int64, List[Int64]),
                                        List[Litmat[Int64]],
                                      ),
                                    ],
                                  ),
                                  LitmatExt[Int64],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ) {
                        let (sub2_1, prf2) = x947
                        (sub2_1, prf2.prepend(prf1_2))
                      },
                      x948,
                      x949,
                    )
                  })(x950, x951)
                }
              })(
                prove_clause_v1(
                  opt_3,
                  sub1_4,
                  (mi_2, path_2, pi_2, lem1_1, lim_2),
                  cla,
                ),
              )
            },
            x952,
          )
        })(prove_litmat(opt_3, sub_3, (mi_2, path_2, pi_2, lem_2, lim_2))(lm))
      }
    }
    Empty => {
      if @firstorder.copverb().val {
        @pp.std_formatter.print_string("axiom\n")
        @pp.std_formatter.print_flush()
        ()
      } else {
        ()
      }
      cons((sub_3, List([])), nil)
    }
  }
}

///|
/// `DISJ_CASES_LIST`
fn disj_cases_list(
  th : @kernel.Thm,
  prfs : List[@kernel.Thm],
) -> @kernel.Thm raise {
  let t956 = Int32::to_int64(@basics.disjuncts(@kernel.concl(th)).length())
  if Int32::to_int64(prfs.length()) == t956 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1245:2")
  }
  let t960 = prfs.map(fn(x959 : @kernel.Thm) -> List[@kernel.Term] {
    @kernel.hyp(x959)
  })
  if @lib.list_for_all2(
      fn(x957 : @kernel.Term, x958 : List[@kernel.Term]) -> Bool {
        x958.contains(x957)
      },
      @basics.disjuncts(@kernel.concl(th)),
      t960,
    ) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1246:2")
  }
  let c = @kernel.concl(@lib.hd(prfs))
  if prfs.fold(init=true, fn(acc : Bool, x : @kernel.Thm) -> Bool {
      acc && @kernel.concl(x) == c
    }) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1248:2")
  }
  match prfs {
    Empty => raise Failure("DISJ_CASES_LIST")
    More(p, tail=Empty) => @bool.mp(@bool.disch(@kernel.concl(th), p), th)
    More(p1, tail=More(p2, tail=Empty)) => @bool.disj_cases(th, p1, p2)
    More(p_1, tail=ps) =>
      @bool.disj_cases(
        th,
        p_1,
        disj_cases_list(
          @kernel.assume_rule(@basics.dest_disj(@kernel.concl(th)).1),
          ps,
        ),
      )
  }
}

///|
/// thecops.ml:1256
fn step_18() -> Unit raise {
  let t967 = @term_syntax.parse_term("(c : Bool) || (b : Bool) || (a : Bool)")
  let t963 = @bool.undisch(
    @class.taut(
      @term_syntax.parse_term("(c : Bool) → c || (b : Bool) || (a : Bool)"),
    ),
  )
  let t964 = @bool.undisch(
    @class.taut(
      @term_syntax.parse_term("(b : Bool) → (c : Bool) || b || (a : Bool)"),
    ),
  )
  let t965 = List([
    @bool.undisch(
      @class.taut(
        @term_syntax.parse_term("(a : Bool) → (c : Bool) || (b : Bool) || a"),
      ),
    ),
    t964,
    t963,
  ])
  if @kernel.concl(
      disj_cases_list(
        @kernel.assume_rule(
          @term_syntax.parse_term("(a : Bool) || (b : Bool) || (c : Bool)"),
        ),
        t965,
      ),
    ) ==
    t967 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1256:0")
  }
}

///|
/// `CONTRADICTION`
fn contradiction(x : @kernel.Thm, y : @kernel.Thm) -> @kernel.Thm raise {
  let t970 = @kernel.concl(y)
  let (xc, yc) = (@kernel.concl(x), t970)
  if @firstorder.copverb().val {
    let t971 = @printer.string_of_term(yc)
    let t972 = @printer.string_of_term(xc)
    @pp.std_formatter.print_string("contra: " + t972 + " with " + t971 + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  if @basics.is_neg(xc) && !@basics.is_neg(yc) {
    @bool.mp(@bool.not_elim(x), y)
  } else if @basics.is_neg(yc) && !@basics.is_neg(xc) {
    @bool.mp(@bool.not_elim(y), x)
  } else {
    raise Failure("no contradiction found")
  }
}

///|
/// thecops.ml:1269
fn step_19() -> Unit raise {
  let t974 = @term_syntax.parse_term("false")
  let t973 = @kernel.assume_rule(@term_syntax.parse_term("(p : Bool)"))
  if @kernel.concl(
      contradiction(
        @kernel.assume_rule(@term_syntax.parse_term("!(p : Bool)")),
        t973,
      ),
    ) ==
    t974 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1269:0")
  }
}

///|
/// thecops.ml:1270
fn step_20() -> Unit raise {
  let t976 = @term_syntax.parse_term("false")
  let t975 = @kernel.assume_rule(@term_syntax.parse_term("!(p : Bool)"))
  if @kernel.concl(
      contradiction(
        @kernel.assume_rule(@term_syntax.parse_term("(p : Bool)")),
        t975,
      ),
    ) ==
    t976 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1270:0")
  }
}

///|
/// `flip_neg`
fn flip_neg(tm : @kernel.Term) -> @kernel.Term raise {
  if @basics.is_neg(tm) {
    @basics.dest_neg(tm)
  } else {
    @bool.mk_neg(tm)
  }
}

///|
/// `nth_disj`
fn nth_disj(
  j : Int64,
  th : @kernel.Thm,
) -> (@kernel.Thm, (List[@kernel.Thm], List[@kernel.Thm])) raise {
  if @firstorder.copverb().val {
    let t980 = @printer.string_of_term(@kernel.concl(th))
    @pp.std_formatter.print_string(
      "nth_disj " + Int64::to_string(j) + " " + t980 + "\n",
    )
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let t983 = @firstorder.nth_rest(j)
  t983(
    ((x982 : List[@kernel.Term]) => x982.map(@kernel.assume_rule))(
      @basics.disjuncts(@kernel.concl(th)),
    ),
  )
}

///|
/// `nth_conj`
fn nth_conj(i : Int64, th : @kernel.Thm) -> @kernel.Thm raise {
  if @firstorder.copverb().val {
    let t986 = @printer.string_of_term(@kernel.concl(th))
    @pp.std_formatter.print_string(
      "nth_conj " + Int64::to_string(i) + " " + t986 + "\n",
    )
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let t987 = @lib.int64_to_int(i)
  @lib.list_nth(@bool.conjuncts_rule(th), t987)
}

///|
/// `inst_var`
fn inst_var(sub : T1, ty : @kernel.HolType, v : Int64) -> @kernel.Term raise {
  let ftm = inst_tm_v1(sub, @meson.FolTerm::Fvar(v))
  @firstorder.hol_of_term(ty, ftm) catch {
    Failure(e) => raise Failure("inst_var: " + e)
    e => raise e
  }
}

///|
/// `spec_vars`
fn spec_vars(sub : T1, vs : List[Int64], th : @kernel.Thm) -> @kernel.Thm raise {
  if @firstorder.copverb().val {
    let t994 = @printer.string_of_term(@kernel.concl(th))
    let t995 = Int32::to_int64(vs.length())
    @pp.std_formatter.print_string(
      "spec_vars: |vars| = " + Int64::to_string(t995) + ", th = " + t994 + "\n",
    )
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let tys = ((x999 : List[@kernel.Term]) => {
    x999.map(fn(x998 : @kernel.Term) -> @kernel.HolType {
      @kernel.type_of(x998)
    })
  })(@basics.strip_forall(@kernel.concl(th)).0)
  let t1000 = Int32::to_int64(vs.length())
  if Int32::to_int64(tys.length()) == t1000 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1295:2")
  }
  @lib.list_fold_left2(
    fn(
      th_1 : @kernel.Thm,
      ty : @kernel.HolType,
      v : Int64,
    ) -> @kernel.Thm raise {
      @bool.spec(inst_var(sub, ty, v), th_1)
    },
    th,
    tys,
    vs,
  )
}

///|
/// `recon_data`
priv struct ReconData {
  problem : @kernel.Thm
  mapping : List[(Int64, Int64)]
  sub : T1
}

///|
fn lookup_mapping(data : ReconData, key : Int64) -> Int64 raise {
  match data.mapping.lookup(key) {
    Some(v) => v
    None => raise @lib.NotFound
  }
}

///|
/// `clause_index_mapping`
fn[TA] clause_index_mapping(cl : List[Litmat[TA]]) -> List[(TA, Int64)] raise {
  (fn(x1009 : List[List[(TA, Int64)]]) -> List[(TA, Int64)] { x1009.flatten() })(
    ((x1008 : List[Litmat[TA]]) => {
      x1008.mapi(fn(
        idx : Int32,
        x1006 : Litmat[TA],
      ) -> List[(TA, Int64)] raise {
        match x1006 {
          Litmat::Lit(_) => List([])
          Litmat::Mat((j, mat_1)) => {
            let t1007 = matrix_index_mapping(mat_1)
            t1007.prepend((j, Int32::to_int64(idx)))
          }
        }
      })
    })(cl),
  )
}

///|
/// `matrix_index_mapping`
fn[TA] matrix_index_mapping(
  mat_2 : List[((TA, List[Int64]), List[Litmat[TA]])],
) -> List[(TA, Int64)] raise {
  (fn(x1015 : List[List[(TA, Int64)]]) -> List[(TA, Int64)] { x1015.flatten() })(
    ((x1014 : List[((TA, List[Int64]), List[Litmat[TA]])]) => {
      x1014.mapi(fn(
        idx_1 : Int32,
        x1012 : ((TA, List[Int64]), List[Litmat[TA]]),
      ) -> List[(TA, Int64)] raise {
        let ((i, _), cl_1) = x1012
        let t1013 = clause_index_mapping(cl_1)
        t1013.prepend((i, Int32::to_int64(idx_1)))
      })
    })(mat_2),
  )
}

///|
/// `mk_recon_data`
fn mk_recon_data(
  x1016 : @kernel.Thm,
  x1017 : List[((Int64, List[Int64]), List[Litmat[Int64]])],
  x1018 : T1,
) -> ReconData raise {
  let (problem, mat_1, sub) = (x1016, x1017, x1018)
  ReconData::{ problem, mapping: matrix_index_mapping(mat_1), sub, }
}

///|
/// `prefix_problem`
fn prefix_problem(
  data : ReconData,
) -> (List[((Int64, List[Int64]), Int64)]) -> @kernel.Thm raise {
  let rel : (Int64) -> Int64 raise = fn(i : Int64) -> Int64 raise {
    lookup_mapping(data, i)
  }
  let t1031 = data.problem
  x1032 => {
    x1032.fold(init=t1031, fn(
      th : @kernel.Thm,
      x1023 : ((Int64, List[Int64]), Int64),
    ) -> @kernel.Thm raise {
      let ((i_1, v), j) = x1023
      let t1028 = rel(j)
      let t1026 = data.sub
      let t1024 = rel(i_1)
      ((x1029 : @kernel.Thm) => nth_disj(t1028, x1029))(
        ((x1027 : @kernel.Thm) => spec_vars(t1026, v, x1027))(
          ((x1025 : @kernel.Thm) => nth_conj(t1024, x1025))(th),
        ),
      ).0
    })
  }
}

///|
/// `eat_proofs`
fn[TA : Compare + Hash, TB : Compare + Hash] eat_proofs(
  data : ReconData,
) -> (
  (
    List[(@kernel.Term, @kernel.Thm)],
    List[
      (
        Litmat[TA],
        Proof1[
          Litmat[TA],
          Clause[TA],
          ((Int64, TB), List[Int64]),
          (List[((Int64, List[Int64]), Int64)], ClauseExt[Int64]),
        ],
      ),
    ],
  ),
) -> ((List[@kernel.Thm]) -> (
  (
    List[(@kernel.Term, @kernel.Thm)],
    List[
      (
        Litmat[TA],
        Proof1[
          Litmat[TA],
          Clause[TA],
          ((Int64, TB), List[Int64]),
          (List[((Int64, List[Int64]), Int64)], ClauseExt[Int64]),
        ],
      ),
    ],
  ),
  List[@kernel.Thm],
) raise) raise {
  fn(
    x1039 : (
      List[(@kernel.Term, @kernel.Thm)],
      List[
        (
          Litmat[TA],
          Proof1[
            Litmat[TA],
            List[Litmat[TA]],
            ((Int64, TB), List[Int64]),
            (
              List[((Int64, List[Int64]), Int64)],
              (
                (Int64, List[Int64]),
                (
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                ),
                LitmatExt[Int64],
              ),
            ),
          ],
        ),
      ],
    ),
  ) -> (List[@kernel.Thm]) -> (
    (
      List[(@kernel.Term, @kernel.Thm)],
      List[
        (
          Litmat[TA],
          Proof1[
            Litmat[TA],
            List[Litmat[TA]],
            ((Int64, TB), List[Int64]),
            (
              List[((Int64, List[Int64]), Int64)],
              (
                (Int64, List[Int64]),
                (
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                ),
                LitmatExt[Int64],
              ),
            ),
          ],
        ),
      ],
    ),
    List[@kernel.Thm],
  ) raise {
    fn(
      x1040 : List[@kernel.Thm],
    ) -> (
      (
        List[(@kernel.Term, @kernel.Thm)],
        List[
          (
            Litmat[TA],
            Proof1[
              Litmat[TA],
              List[Litmat[TA]],
              ((Int64, TB), List[Int64]),
              (
                List[((Int64, List[Int64]), Int64)],
                (
                  (Int64, List[Int64]),
                  (
                    List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  ),
                  LitmatExt[Int64],
                ),
              ),
            ],
          ),
        ],
      ),
      List[@kernel.Thm],
    ) raise {
      ((
        x1037 : (
          List[(@kernel.Term, @kernel.Thm)],
          List[
            (
              Litmat[TA],
              Proof1[
                Litmat[TA],
                List[Litmat[TA]],
                ((Int64, TB), List[Int64]),
                (
                  List[((Int64, List[Int64]), Int64)],
                  (
                    (Int64, List[Int64]),
                    (
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      List[((Int64, List[Int64]), List[Litmat[Int64]])],
                    ),
                    LitmatExt[Int64],
                  ),
                ),
              ],
            ),
          ],
        ),
        x1038 : List[@kernel.Thm],
      ) => {
        @firstorder.fold_map(
          fn(
            x1035 : (
              List[(@kernel.Term, @kernel.Thm)],
              List[
                (
                  Litmat[TA],
                  Proof1[
                    Litmat[TA],
                    List[Litmat[TA]],
                    ((Int64, TB), List[Int64]),
                    (
                      List[((Int64, List[Int64]), Int64)],
                      (
                        (Int64, List[Int64]),
                        (
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        ),
                        LitmatExt[Int64],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ) -> (@kernel.Thm) -> (
            (
              List[(@kernel.Term, @kernel.Thm)],
              List[
                (
                  Litmat[TA],
                  Proof1[
                    Litmat[TA],
                    List[Litmat[TA]],
                    ((Int64, TB), List[Int64]),
                    (
                      List[((Int64, List[Int64]), Int64)],
                      (
                        (Int64, List[Int64]),
                        (
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        ),
                        LitmatExt[Int64],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            @kernel.Thm,
          ) raise {
            let (lem, prfs) = x1035
            fn(
              th : @kernel.Thm,
            ) -> (
              (
                List[(@kernel.Term, @kernel.Thm)],
                List[
                  (
                    Litmat[TA],
                    Proof1[
                      Litmat[TA],
                      List[Litmat[TA]],
                      ((Int64, TB), List[Int64]),
                      (
                        List[((Int64, List[Int64]), Int64)],
                        (
                          (Int64, List[Int64]),
                          (
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                            List[((Int64, List[Int64]), List[Litmat[Int64]])],
                          ),
                          LitmatExt[Int64],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              @kernel.Thm,
            ) raise {
              match prfs {
                More(prf, tail=prfs_1) => {
                  let bot = bot_of_proof(data, lem, th, prf)
                  ((lem.prepend((@kernel.concl(th), bot)), prfs_1), bot)
                }
                Empty => raise Failure("eat_proofs")
              }
            }
          },
          x1037,
          x1038,
        )
      })(x1039, x1040)
    }
  }
}

///|
/// `bot_of_clause_ext`
fn[TA : Compare + Hash, TB : Compare + Hash] bot_of_clause_ext(
  data_1 : ReconData,
  x1042 : (
    (Int64, List[Int64]),
    (
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
      List[((Int64, List[Int64]), List[Litmat[Int64]])],
    ),
    LitmatExt[Int64],
  ),
  acc : (
    List[(@kernel.Term, @kernel.Thm)],
    List[
      (
        Litmat[TA],
        Proof1[
          Litmat[TA],
          List[Litmat[TA]],
          ((Int64, TB), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    ],
  ),
  th_1 : @kernel.Thm,
) -> (
  (
    List[(@kernel.Term, @kernel.Thm)],
    List[
      (
        Litmat[TA],
        Proof1[
          Litmat[TA],
          Clause[TA],
          ((Int64, TB), List[Int64]),
          (List[((Int64, List[Int64]), Int64)], ClauseExt[Int64]),
        ],
      ),
    ],
  ),
  @kernel.Thm,
) raise {
  let ((i, v), (matl, matr), lmext) = x1042
  let i_p = lookup_mapping(data_1, i)
  if i_p == Int32::to_int64(matl.length()) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1339:2")
  }
  let t1045 = 1L + Int32::to_int64(matl.concat(matr).length())
  if Int32::to_int64(@bool.conjuncts_rule(th_1).length()) == t1045 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1340:2")
  }
  let t1046 = data_1.sub
  bot_of_litmat_ext(
    data_1,
    acc,
    ((x1047 : @kernel.Thm) => spec_vars(t1046, v, x1047))(nth_conj(i_p, th_1)),
    lmext,
  )
}

///|
/// `bot_of_litmat_ext`
fn[TA : Compare + Hash, TB : Compare + Hash] bot_of_litmat_ext(
  data_2 : ReconData,
  acc_1 : (
    List[(@kernel.Term, @kernel.Thm)],
    List[
      (
        Litmat[TA],
        Proof1[
          Litmat[TA],
          List[Litmat[TA]],
          ((Int64, TB), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    ],
  ),
  thi : @kernel.Thm,
  x1051 : LitmatExt[Int64],
) -> (
  (
    List[(@kernel.Term, @kernel.Thm)],
    List[
      (
        Litmat[TA],
        Proof1[
          Litmat[TA],
          Clause[TA],
          ((Int64, TB), List[Int64]),
          (List[((Int64, List[Int64]), Int64)], ClauseExt[Int64]),
        ],
      ),
    ],
  ),
  @kernel.Thm,
) raise {
  match x1051 {
    LitmatExt::Litext((clal, _), _) => {
      let j = Int32::to_int64(clal.length())
      let (thj, (thl, thr)) = nth_disj(j, thi)
      let (acc1, botsl) = eat_proofs(data_2)(acc_1)(thl)
      let (acc2, botsr) = eat_proofs(data_2)(acc1)(thr)
      if @firstorder.copverb().val {
        let t1052 = @printer.string_of_thm(thi)
        @pp.std_formatter.print_string(
          "bot_of_litmat_ext: thi = " + t1052 + "\n",
        )
        @pp.std_formatter.print_flush()
        ()
      } else {
        ()
      }
      let tmj = @kernel.concl(thj)
      if !(@basics.is_conj(tmj) || @basics.is_disj(tmj)) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:1350:6")
      }
      let botj = contradiction(
        thj,
        @kernel.assume_rule(flip_neg(@kernel.concl(thj))),
      )
      (acc2, disj_cases_list(thi, botsl.concat(botsr.prepend(botj))))
    }
    LitmatExt::Matext(j_1, (clal_1, _), clext) => {
      let j_p = lookup_mapping(data_2, j_1)
      if j_p == Int32::to_int64(clal_1.length()) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:1355:6")
      }
      let (thj_1, (thl_1, thr_1)) = nth_disj(j_p, thi)
      let (acc1_1, botj_1) = bot_of_clause_ext(data_2, clext, acc_1, thj_1)
      let (acc2_1, botsl_1) = eat_proofs(data_2)(acc1_1)(thl_1)
      let (acc3, botsr_1) = eat_proofs(data_2)(acc2_1)(thr_1)
      (acc3, disj_cases_list(thi, botsl_1.concat(botsr_1.prepend(botj_1))))
    }
  }
}

///|
/// `bot_of_proof`
fn[TA : Compare + Hash, TB : Compare + Hash] bot_of_proof(
  data_3 : ReconData,
  lem_1 : List[(@kernel.Term, @kernel.Thm)],
  th_2 : @kernel.Thm,
  x1056 : (
    Litmat[TA],
    Proof1[
      Litmat[TA],
      List[Litmat[TA]],
      ((Int64, TB), List[Int64]),
      (
        List[((Int64, List[Int64]), Int64)],
        (
          (Int64, List[Int64]),
          (
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
            List[((Int64, List[Int64]), List[Litmat[Int64]])],
          ),
          LitmatExt[Int64],
        ),
      ),
    ],
  ),
) -> @kernel.Thm raise {
  match x1056 {
    (
      Litmat::Mat((_, mat_1)),
      Proof1::Decomposition(cla, ((i_1, _), v_1), prfs_2),
    ) => {
      let i_p_1 = lookup_mapping(data_3, i_1)
      if i_p_1 < Int32::to_int64(mat_1.length()) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:1365:6")
      }
      if @lib.list_nth(mat_1, @lib.int64_to_int(i_p_1)).1 == cla {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:1366:6")
      }
      if @firstorder.copverb().val {
        let t1057 = @printer.string_of_term(@kernel.concl(th_2))
        @pp.std_formatter.print_string(
          "Decomposition " + Int64::to_string(i_p_1) + ": " + t1057 + "\n",
        )
        @pp.std_formatter.print_flush()
        ()
      } else {
        ()
      }
      let t1058 = data_3.sub
      let thi_1 = ((x1059 : @kernel.Thm) => spec_vars(t1058, v_1, x1059))(
        nth_conj(i_p_1, th_2),
      )
      let djs = @basics.disjuncts(@kernel.concl(thi_1))
      let t1060 = Int32::to_int64(prfs_2.length())
      if Int32::to_int64(djs.length()) == t1060 {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:1371:6")
      }
      let t1061 = eat_proofs(data_3)((lem_1, prfs_2))
      ((x1063 : List[@kernel.Thm]) => disj_cases_list(thi_1, x1063))(
        t1061(djs.map(@kernel.assume_rule)).1,
      )
    }
    (Litmat::Lit(lit_1), prf_1) => {
      let t1064 = inst_lit_v1(data_3.sub, lit_1)
      let liti = @firstorder.hol_of_literal(t1064.0, t1064.1)
      if @firstorder.copverb().val {
        let t1065 = @printer.string_of_term(liti)
        @pp.std_formatter.print_string("bot_of_proof: lit = " + t1065 + "\n")
        @pp.std_formatter.print_flush()
        ()
      } else {
        ()
      }
      if liti == @kernel.concl(th_2) {
        ()
      } else {
        raise @lib.AssertFailure("tscript.ml:1378:6")
      }
      match prf_1 {
        Proof1::Reduction =>
          ((x1066 : @kernel.Thm) => contradiction(th_2, x1066))(
            @kernel.assume_rule(flip_neg(liti)),
          )
        Proof1::Lemma =>
          match lem_1.lookup(liti) {
            Some(th) => th
            None => raise @lib.AssertFailure("tscript.ml:1381:17")
          }
        Proof1::Extension(_, (prefix, postfix), prfs_3) => {
          let prefix_th = prefix_problem(data_3)(prefix)
          if @firstorder.copverb().val {
            let t1067 = @printer.string_of_thm(prefix_th)
            @pp.std_formatter.print_string("prefix_th = " + t1067 + "\n")
            @pp.std_formatter.print_flush()
            ()
          } else {
            ()
          }
          let ((_, prfs_p), bot_1) = bot_of_clause_ext(
            data_3,
            postfix,
            (lem_1, prfs_3),
            prefix_th,
          )
          if prfs_p.is_empty() {
            ()
          } else {
            raise @lib.AssertFailure("tscript.ml:1388:10")
          }
          let t1068 = @kernel.hyp(bot_1)
          if t1068.contains(@kernel.concl(th_2)) {
            ()
          } else {
            raise @lib.AssertFailure("tscript.ml:1389:10")
          }
          @bool.mp(@bool.disch(@kernel.concl(th_2), bot_1), th_2)
        }
        _ => raise Failure("bot_of_proof: not a well-formed proof")
      }
    }
    _ => raise Failure("bot_of_proof: not a well-formed proof")
  }
}

///|
/// `start`
fn start_v1(
  mat_1 : List[((Int64, List[Int64]), List[Litmat[Int64]])],
  opt : SearchOpts,
  lim : Int64,
) -> (
  T1,
  (
    Litmat[(Int64, Int64)],
    Proof1[
      Litmat[(Int64, Int64)],
      Clause[(Int64, Int64)],
      ((Int64, Int64), List[Int64]),
      (
        List[((Int64, List[Int64]), Int64)],
        ((Int64, List[Int64]), (Matrix[Int64], Matrix[Int64]), LitmatExt[Int64]),
      ),
    ],
  ),
)? raise {
  if @firstorder.copverb().val {
    let t1072 = lim + 1L
    @pp.std_formatter.print_string("Start " + Int64::to_string(t1072) + "\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let mati = copy_matrix(0L)(mat_1)
  let sub0 = empty_v1(1000000L)
  let hashek = @firstorder.fol_of_literal(List([]), List([]), hashek_tm())
  @firstorder.op_gt_gt_eq(
    next_opt(
      (fn(
        x1077 : (Unit) -> (
          ((Int64, Int64), List[Int64]),
          List[Litmat[(Int64, Int64)]],
        ) raise,
      ) -> (Unit) -> (
        (T1, Int64),
        Proof1[
          Litmat[(Int64, Int64)],
          List[Litmat[(Int64, Int64)]],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ) raise {
        fn(
          x1078 : Unit,
        ) -> (
          (T1, Int64),
          Proof1[
            Litmat[(Int64, Int64)],
            List[Litmat[(Int64, Int64)]],
            ((Int64, Int64), List[Int64]),
            (
              List[((Int64, List[Int64]), Int64)],
              (
                (Int64, List[Int64]),
                (
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                  List[((Int64, List[Int64]), List[Litmat[Int64]])],
                ),
                LitmatExt[Int64],
              ),
            ),
          ],
        ) raise {
          ((
            x1075 : (Unit) -> (
              ((Int64, Int64), List[Int64]),
              List[Litmat[(Int64, Int64)]],
            ) raise,
            x1076 : Unit,
          ) => {
            filter_map(
              fn(
                x1073 : (
                  ((Int64, Int64), List[Int64]),
                  List[Litmat[(Int64, Int64)]],
                ),
              ) -> (
                (T1, Int64),
                Proof1[
                  Litmat[(Int64, Int64)],
                  List[Litmat[(Int64, Int64)]],
                  ((Int64, Int64), List[Int64]),
                  (
                    List[((Int64, List[Int64]), Int64)],
                    (
                      (Int64, List[Int64]),
                      (
                        List[((Int64, List[Int64]), List[Litmat[Int64]])],
                        List[((Int64, List[Int64]), List[Litmat[Int64]])],
                      ),
                      LitmatExt[Int64],
                    ),
                  ),
                ],
              )? raise {
                match x1073 {
                  (
                    ((i, _), _) as idx,
                    More(Litmat::Lit(lit_1), tail=Empty) as cla,
                  ) if lit_1 == hashek =>
                    @firstorder.op_gt_gt_eq(
                      next_opt(
                        prove_clause_v1(
                          opt,
                          (sub0, 0L),
                          (
                            mati,
                            List([]),
                            @list.singleton((i, 0L)),
                            List([]),
                            lim,
                          ),
                          cla,
                        ),
                      ),
                      fn(
                        x1074 : (
                          (T1, Int64),
                          List[
                            (
                              Litmat[(Int64, Int64)],
                              Proof1[
                                Litmat[(Int64, Int64)],
                                List[Litmat[(Int64, Int64)]],
                                ((Int64, Int64), List[Int64]),
                                (
                                  List[((Int64, List[Int64]), Int64)],
                                  (
                                    (Int64, List[Int64]),
                                    (
                                      List[
                                        (
                                          (Int64, List[Int64]),
                                          List[Litmat[Int64]],
                                        ),
                                      ],
                                      List[
                                        (
                                          (Int64, List[Int64]),
                                          List[Litmat[Int64]],
                                        ),
                                      ],
                                    ),
                                    LitmatExt[Int64],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ) -> (
                        (T1, Int64),
                        Proof1[
                          Litmat[(Int64, Int64)],
                          List[Litmat[(Int64, Int64)]],
                          ((Int64, Int64), List[Int64]),
                          (
                            List[((Int64, List[Int64]), Int64)],
                            (
                              (Int64, List[Int64]),
                              (
                                List[
                                  ((Int64, List[Int64]), List[Litmat[Int64]]),
                                ],
                                List[
                                  ((Int64, List[Int64]), List[Litmat[Int64]]),
                                ],
                              ),
                              LitmatExt[Int64],
                            ),
                          ),
                        ],
                      )? {
                        let (sub, prfs) = x1074
                        Some((sub, Proof1::Decomposition(cla, idx, prfs)))
                      },
                    )
                  _ => None
                }
              },
              x1075,
              x1076,
            )
          })(x1077, x1078)
        }
      })(of_list(mati)),
    ),
    fn(
      x1079 : (
        (T1, Int64),
        Proof1[
          Litmat[(Int64, Int64)],
          List[Litmat[(Int64, Int64)]],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    ) -> (
      T1,
      (
        Litmat[(Int64, Int64)],
        Proof1[
          Litmat[(Int64, Int64)],
          List[Litmat[(Int64, Int64)]],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    )? {
      let (sub_1, prf) = x1079
      Some((sub_1.0, (Litmat::Mat(((-1L, 0L), mati)), prf)))
    },
  )
}

///|
/// `fol_of_thm`
fn fol_of_thm(th : @kernel.Thm) -> @meson.FolForm raise {
  let lconsts = @kernel.freesl(@kernel.hyp(th))
  let tm = @kernel.concl(th)
  if @kernel.frees(tm).all(fn(x : @kernel.Term) -> Bool { lconsts.contains(x) }) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1424:2")
  }
  @firstorder.fol_of_form(List([]), lconsts, tm)
}

///|
/// `NANOCOP_DEEPEN`
fn nanocop_deepen(
  opt : SearchOpts,
  ths : List[@kernel.Thm],
) -> @kernel.Thm raise {
  if @firstorder.copverb().val {
    {
      @pp.std_formatter.print_string("NANOCOP_DEEPEN with ths:\n")
      @pp.std_formatter.print_flush()
      ()
    }
    ths.each(fn(x1085 : @kernel.Thm) -> Unit raise {
      ((x1084 : String) => {
        @pp.std_formatter.print_string("  th: " + x1084 + "\n")
        @pp.std_formatter.print_flush()
        ()
      })(@printer.string_of_thm(x1085))
    })
  } else {
    ()
  }
  @firstorder.reset_vars(())
  @firstorder.reset_consts(())
  let t1087 = create_eq_axs(opt.add_eq_symmetry)
  let gen_eq : (List[@kernel.Thm]) -> List[@kernel.Thm] raise = fn(
    x1091 : List[@kernel.Thm],
  ) -> List[@kernel.Thm] raise {
    (fn(x1088 : List[@kernel.Term]) -> List[@kernel.Thm] raise {
      ((x1086 : List[@kernel.Thm]) => x1086.map(@bool.gen_all))(t1087(x1088))
    })(
      ((x1090 : List[@kernel.Thm]) => {
        x1090.map(fn(x1089 : @kernel.Thm) -> @kernel.Term {
          @kernel.concl(x1089)
        })
      })(x1091),
    )
  }
  let ths_p = if ths.any(fn(th : @kernel.Thm) -> Bool {
      @kernel.concl(th) == hashek_tm()
    }) {
    ths
  } else {
    ths.prepend(thm_store.get("hashek_thm"))
  }
  let ths_p_1 = @lib.setify(ths_p.concat(gen_eq(ths_p)))
  let th_1 = @lib.end_itlist(@bool.conj, ths_p_1)
  let fol = fol_of_thm(th_1)
  let mat_1 = index_matrix_v1(matrix_of_form(fol))
  if @firstorder.copverb().val {
    {
      @pp.std_formatter.print_string("Matrix:\n")
      @pp.std_formatter.print_flush()
      ()
    }
    print_matrix_i(mat_1)
  } else {
    ()
  }
  matrix2db(mat_1)
  if @firstorder.copverb().val {
    @pp.std_formatter.print_string("Matrix loaded.\n")
    @pp.std_formatter.print_flush()
    ()
  } else {
    ()
  }
  let (sub, prfs) = strategy(opt, fn(
    x1095 : SearchOpts,
  ) -> (Int64) -> (
    T1,
    (
      Litmat[(Int64, Int64)],
      Proof1[
        Litmat[(Int64, Int64)],
        List[Litmat[(Int64, Int64)]],
        ((Int64, Int64), List[Int64]),
        (
          List[((Int64, List[Int64]), Int64)],
          (
            (Int64, List[Int64]),
            (
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
              List[((Int64, List[Int64]), List[Litmat[Int64]])],
            ),
            LitmatExt[Int64],
          ),
        ),
      ],
    ),
  )? raise {
    fn(
      x1096 : Int64,
    ) -> (
      T1,
      (
        Litmat[(Int64, Int64)],
        Proof1[
          Litmat[(Int64, Int64)],
          List[Litmat[(Int64, Int64)]],
          ((Int64, Int64), List[Int64]),
          (
            List[((Int64, List[Int64]), Int64)],
            (
              (Int64, List[Int64]),
              (
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
                List[((Int64, List[Int64]), List[Litmat[Int64]])],
              ),
              LitmatExt[Int64],
            ),
          ),
        ],
      ),
    )? raise {
      ((x1093 : SearchOpts, x1094 : Int64) => start_v1(mat_1, x1093, x1094))(
        x1095, x1096,
      )
    }
  })
  if @firstorder.copverb().val {
    {
      @pp.std_formatter.print_string("Theorem\n")
      @pp.std_formatter.print_flush()
      ()
    }
    print_proof_def(sub, prfs)
  } else {
    ()
  }
  let data = mk_recon_data(th_1, mat_1, sub)
  let bot = bot_of_proof(data, List([]), th_1, prfs)
  if @firstorder.copverb().val {
    {
      @pp.std_formatter.print_string("Reconstruction:\n")
      @pp.std_formatter.print_flush()
      ()
    }
    @printer.print_thm(bot)
  } else {
    ()
  }
  let t1097 = @kernel.hyp(th_1)
  if @lib.set_eq(@kernel.hyp(bot), t1097) {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1456:2")
  }
  let t1098 = @term_syntax.parse_term("false")
  if @kernel.concl(bot) == t1098 {
    ()
  } else {
    raise @lib.AssertFailure("tscript.ml:1457:2")
  }
  bot
}

///|
/// `PREPARE_NANOCOP_TAC`
fn prepare_nanocop_tac(ths : List[@kernel.Thm]) -> @tactics.Tactic raise {
  let t1110 = @tactics.repeat_tac(
    @tactics.first_x_assum(@tactics.subst_var_tac),
  )
  let t1107 = @equal.depth_conv(
    @equal.changed_conv(@canon.assoc_conv(@theorems.thm("CONJ_ASSOC"))),
  )
  let t1109 = @tactics.rule_assum_tac((x1108 : @kernel.Thm) => {
    @equal.conv_rule(t1107, x1108)
  })
  let t1104 = @equal.depth_conv(
    @equal.changed_conv(@canon.assoc_conv(@theorems.thm("DISJ_ASSOC"))),
  )
  let t1106 = @tactics.rule_assum_tac((x1105 : @kernel.Thm) => {
    @equal.conv_rule(t1104, x1105)
  })
  @tactics.then_tac(
    @tactics.then_tac(@tactics.then_tac(prepare_cop_tac(ths), t1106), t1109),
    t1110,
  )
}

///|
/// `PURE_NANOCOP`
fn pure_nanocop(
  opt : SearchOpts,
  gl : @tactics.Goal,
) -> @tactics.Goalstate raise {
  @tactics.orelse_tac(@tactics.first_assum(th => @tactics.contr_tac(th)), fn(
    x1126 : @tactics.Goal,
  ) -> @tactics.Goalstate raise {
    (fn(x1125 : @tactics.Goal) -> @tactics.Tactic raise {
      (fn(x1123 : List[(String, @kernel.Thm)]) -> @tactics.Tactic raise {
        (fn(x1120 : List[@kernel.Thm]) -> @tactics.Tactic raise {
          @tactics.accept_tac(
            ((x1119 : List[@kernel.Thm]) => nanocop_deepen(opt, x1119))(x1120),
          )
        })(
          ((x1122 : List[(String, @kernel.Thm)]) => {
            x1122.map(fn(x1121 : (String, @kernel.Thm)) -> @kernel.Thm {
              x1121.1
            })
          })(x1123),
        )
      })(x1125.0)
    })(x1126)(x1126)
  })(gl)
}

///|
/// `GEN_NANOCOP_TAC`
fn gen_nanocop_tac(
  opt : SearchOpts,
  ths : List[@kernel.Thm],
) -> @tactics.Tactic raise {
  @tactics.then_tac(prepare_nanocop_tac(ths), (x1130 : @tactics.Goal) => {
    pure_nanocop(opt, x1130)
  })
}

///|
/// `NANOCOP_TAC`
pub fn nanocop_tac(ths : List[@kernel.Thm]) -> @tactics.Tactic raise {
  gen_nanocop_tac(search_opts(), ths)
}

///|
/// `NANOCOP`
pub fn nanocop(ths : List[@kernel.Thm], tm : @kernel.Term) -> @kernel.Thm raise {
  @tactics.prove(tm, nanocop_tac(ths))
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_12()
  step_18()
  step_19()
  step_20()
}

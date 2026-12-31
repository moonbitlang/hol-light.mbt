///|
let cached_theory : Ref[LiftedTheory?] = Ref::{ val: None, }

///|
fn get_lifted() -> LiftedTheory raise {
  match cached_theory.val {
    Some(th) => th
    None => {
      let th = load_lifted()
      cached_theory.val = Some(th)
      th
    }
  }
}

///|
/// Convert a signed 32-bit MoonBit `Int32` to its unsigned 32-bit numeral
/// value in `[0, 2^32)` as a HOL `Word[32]` term `word(u)`.
fn i32_to_hol_word(x : Int32) -> @kernel.Term raise {
  let u = x.reinterpret_as_uint().to_uint64()
  let n = @nums.mk_numeral(@num.num_of_string(u.to_string()))
  let w32 = @words.mk_word_ty(@num.num_of_int(32))
  @kernel.mk_comb(
    @basics.mk_mconst(
      "word",
      @basics.mk_fun_ty(@kernel.mk_type("num", @list.List([])), w32),
    ),
    n,
  )
}

///|
test "standalone lifting registers each datatype with its induction and recursion theorems" {
  let th = get_lifted()
  for name in ["lifted_encode_mode", "lifted_tree", "lifted_pair"] {
    let result = (th.induct[name], th.recursion[name])
    assert_true(
      @ind_types.the_inductive_types().val.any(entry => entry.1 == result),
    )
    assert_eq(@ind_types.cases(name), @ind_types.prove_cases_thm(result.0))
  }
  @testkit.check_axioms()
}

///|
test "lifted EncodeMode and stream_encode_state_bytes prove exact values with zero axioms" {
  let th = get_lifted()
  let goal = @quote.elab_term(
    @quote.q(
      "lifted_stream_encode_state_bytes(lifted_encode_mode_Store) == word(98656) && lifted_stream_encode_state_bytes(lifted_encode_mode_Fast) == word(295264) && lifted_stream_encode_state_bytes(lifted_encode_mode_Standard) == word(459104)",
    ),
  )
  let proved = @tactics.prove(
    goal,
    @simp.rewrite_tac(
      @list.List([
        th.defs["lifted_stream_encode_state_bytes"],
        th.defs["lifted_stream_encode_store_state_bytes"],
        th.defs["lifted_stream_encode_fast_state_bytes"],
        th.defs["lifted_stream_encode_standard_state_bytes"],
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(proved), goal))
  assert_true(@kernel.hyp(proved).is_empty())
  assert_eq(stream_encode_state_bytes(Store), 98656)
  assert_eq(stream_encode_state_bytes(Fast), 295264)
  assert_eq(stream_encode_state_bytes(Standard), 459104)
  @testkit.check_axioms()
}

///|
test "lifted cl_order, signed negative shift, and unsigned literal comparison" {
  let th = get_lifted()
  // Define CertiMoon's independent `sd_permute` using strict `elab_def_eq` (no permissive policy!)
  let sd_permute_def = @drule.new_definition(
    @quote.elab_def_eq(
      "sd_permute",
      @quote.q(
        "sd_permute((i : Word[32])) == (if word_ilt(i, word(3)) { word_add(i, word(16)) } else if i == word(3) { word(0) } else if word_and(i, word(1)) == word(0) { word_add(word_jshr(i, word(1)), word(6)) } else { word_sub(word(9), word_jshr(i, word(1))) })",
      ),
    ),
  )
  let eq_goal = @quote.elab_term(
    @quote.q("∀ i : Word[32], lifted_cl_order(i) == sd_permute(i)"),
  )
  let eq_thm = @tactics.prove(
    eq_goal,
    @tactics.every(
      @list.List([
        @tactics.gen_tac,
        @simp.rewrite_tac(
          @list.List([
            th.defs["lifted_cl_order"],
            sd_permute_def,
            @words.thm("WORD_ADD_SYM"),
          ]),
        ),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(eq_thm), eq_goal))
  assert_true(@kernel.hyp(eq_thm).is_empty())

  // Differential test: HOL kernel evaluation vs live MoonBit `cl_order`
  let samples : Array[Int32] = [
    -2147483648, -100, -1, 0, 1, 2, 3, 4, 5, 6, 17, 18, 19, 100, 2147483647,
  ]
  let cl_const = @basics.mk_mconst(
    "lifted_cl_order",
    @basics.mk_fun_ty(
      @words.mk_word_ty(@num.num_of_int(32)),
      @words.mk_word_ty(@num.num_of_int(32)),
    ),
  )
  let unfold_rules = @list.List([th.defs["lifted_cl_order"]])
  for x in samples {
    let expected_mbt = cl_order(x)
    let lhs = @kernel.mk_comb(cl_const, i32_to_hol_word(x))
    let rhs = i32_to_hol_word(expected_mbt)
    let step1 = @simp.rewrite_conv(unfold_rules)(lhs)
    let step2 = @equal.conv_rule(
      @equal.rand_conv(@words.word_reduce_conv),
      step1,
    )
    let step3 = @equal.conv_rule(
      @equal.rand_conv(@simp.rewrite_conv(@list.List([]))),
      step2,
    )
    let actual_rhs = @equal.rhs(@kernel.concl(step3))
    if !@basics.aconv(actual_rhs, rhs) {
      fail(
        "differential mismatch on cl_order(\{x}): MoonBit gave \{expected_mbt}",
      )
    }
  }

  // Isolated signed arithmetic right-shift on negative Int32 values!
  let ashr_const = @basics.mk_mconst(
    "lifted_ashr1",
    @basics.mk_fun_ty(
      @words.mk_word_ty(@num.num_of_int(32)),
      @words.mk_word_ty(@num.num_of_int(32)),
    ),
  )
  for x in ([-1, -2, -100, -2147483648, 0, 17, 2147483647] : Array[Int32]) {
    let expected_mbt = ashr1(x)
    let lhs = @kernel.mk_comb(ashr_const, i32_to_hol_word(x))
    let step1 = @simp.rewrite_conv(@list.List([th.defs["lifted_ashr1"]]))(lhs)
    let step2 = @equal.conv_rule(
      @equal.rand_conv(@words.word_reduce_conv),
      step1,
    )
    assert_true(
      @basics.aconv(
        @equal.rhs(@kernel.concl(step2)),
        i32_to_hol_word(expected_mbt),
      ),
    )
  }

  // Unsigned comparison `0xFFFF_FFFFU < 1U` MUST evaluate to `false` (F), matching MoonBit!
  assert_eq(ucmp_max_lt_one(), false)
  let ucmp_goal = @quote.elab_term(@quote.q("lifted_ucmp_max_lt_one == false"))
  let ucmp_thm = @tactics.prove(
    ucmp_goal,
    @tactics.every(
      @list.List([
        @simp.rewrite_tac(@list.List([th.defs["lifted_ucmp_max_lt_one"]])),
        @tactics.conv_tac(@words.word_reduce_conv),
        @simp.rewrite_tac(@list.List([])),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(ucmp_thm), ucmp_goal))

  // Byte shift semantics (Fix #1): `b'\xFF' >> 8 == b'\x00'` (32-bit promoted shift, NOT mod-8!)
  assert_eq(byte_shr8(), b'\x00')
  let bshr_goal = @quote.elab_term(@quote.q("lifted_byte_shr8 == word(0)"))
  let bshr_thm = @tactics.prove(
    bshr_goal,
    @tactics.every(
      @list.List([
        @simp.rewrite_tac(
          @list.List([
            th.defs["lifted_byte_shr8"],
            @words.thm("word_zx"),
            @words.thm("VAL_WORD"),
            @words.thm("DIMINDEX_8"),
          ]),
        ),
        @tactics.conv_tac(@calc_num.num_reduce_conv),
        @tactics.conv_tac(@words.word_reduce_conv),
        @simp.rewrite_tac(
          @list.List([@words.thm("VAL_WORD"), @words.thm("DIMINDEX_32")]),
        ),
        @tactics.conv_tac(@calc_num.num_reduce_conv),
        @simp.rewrite_tac(@list.List([])),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(bshr_thm), bshr_goal))

  // Byte left shift: `b'\x0F' << 4 == b'\xF0'`
  assert_eq(byte_shl4(b'\x0F'), b'\xF0')
  let bshl_goal = @quote.elab_term(
    @quote.q("lifted_byte_shl4(word(15)) == word(240)"),
  )
  let bshl_thm = @tactics.prove(
    bshl_goal,
    @tactics.every(
      @list.List([
        @simp.rewrite_tac(
          @list.List([
            th.defs["lifted_byte_shl4"],
            @words.thm("word_zx"),
            @words.thm("VAL_WORD"),
            @words.thm("DIMINDEX_8"),
          ]),
        ),
        @tactics.conv_tac(@calc_num.num_reduce_conv),
        @tactics.conv_tac(@words.word_reduce_conv),
        @simp.rewrite_tac(
          @list.List([@words.thm("VAL_WORD"), @words.thm("DIMINDEX_32")]),
        ),
        @tactics.conv_tac(@calc_num.num_reduce_conv),
        @simp.rewrite_tac(@list.List([])),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(bshl_thm), bshl_goal))

  // Unified topological ordering across function + dependent constant (`inc_int` -> `answer_inc == 42`)
  assert_eq(answer_inc, 42)
  let ans_goal = @quote.elab_term(@quote.q("lifted_answer_inc == word(42)"))
  let ans_thm = @tactics.prove(
    ans_goal,
    @tactics.every(
      @list.List([
        @simp.rewrite_tac(
          @list.List([th.defs["lifted_answer_inc"], th.defs["lifted_inc_int"]]),
        ),
        @tactics.conv_tac(@words.word_reduce_conv),
        @simp.rewrite_tac(@list.List([])),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(ans_thm), ans_goal))
  @testkit.check_axioms()
}

///|
test "lifted recursive Tree::mirror proves involutive and swaps asymmetric branches" {
  let th = get_lifted()
  let goal = @quote.elab_term(
    @quote.q("∀ t : Lifted_tree, lifted_mirror(lifted_mirror(t)) == t"),
  )
  let proved = @tactics.prove(
    goal,
    @tactics.every(
      @list.List([
        @tactics.match_mp_tac(th.induct["lifted_tree"]),
        @tactics.repeat_tac(@tactics.strip_tac),
        @simp.asm_rewrite_tac(@list.List([th.defs["lifted_mirror"]])),
      ]),
    ),
  )
  assert_true(th.recursion.contains("lifted_tree"))
  assert_true(@basics.aconv(@kernel.concl(proved), goal))
  // Asymmetric single-step swap check (rules out identity function!)
  let asym_goal = @quote.elab_term(
    @quote.q(
      "lifted_mirror(lifted_tree_Node(lifted_tree_Leaf(word(1)), lifted_tree_Leaf(word(2)))) == lifted_tree_Node(lifted_tree_Leaf(word(2)), lifted_tree_Leaf(word(1)))",
    ),
  )
  let asym_thm = @tactics.prove(
    asym_goal,
    @simp.rewrite_tac(@list.List([th.defs["lifted_mirror"]])),
  )
  assert_true(@basics.aconv(@kernel.concl(asym_thm), asym_goal))
  assert_eq(mirror(Node(Leaf(1), Leaf(2))), Tree::Node(Leaf(2), Leaf(1)))
  @testkit.check_axioms()
}

///|
test "lifted immutable struct Pair and non-commutative diff_pair preserve field order" {
  let th = get_lifted()
  let goal = @quote.elab_term(
    @quote.q(
      "∀ a : Word[32], ∀ b : Word[32], lifted_pair_a(lifted_pair_Mk(a, b)) == a && lifted_pair_b(lifted_pair_Mk(a, b)) == b && lifted_diff_pair(lifted_pair_Mk(a, b)) == word_sub(a, b)",
    ),
  )
  let proved = @tactics.prove(
    goal,
    @tactics.every(
      @list.List([
        @tactics.repeat_tac(@tactics.gen_tac),
        @simp.rewrite_tac(
          @list.List([
            th.defs["lifted_diff_pair"],
            th.defs["lifted_pair_a"],
            th.defs["lifted_pair_b"],
          ]),
        ),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(proved), goal))
  assert_eq(diff_pair({ a: 42, b: 10, }), 32)
  @testkit.check_axioms()
}

///|
test "lifted Adler adler_chunk on List[Byte] + Nat matches live MoonBit execution" {
  let th = get_lifted()
  // Live MoonBit execution on b"ABC" = [65, 66, 67] starting from (1, 0):
  // step 65: a=66, b=66; step 66: a=132, b=198; step 67: a=199, b=397
  let mbt_res = adler_chunk(
    @list.List([b'A', b'B', b'C']),
    @hol_model.nat(1),
    @hol_model.nat(0),
  )
  assert_eq(mbt_res, (@hol_model.nat(199), @hol_model.nat(397)))

  let goal = @quote.elab_term(
    @quote.q(
      "lifted_adler_chunk([word(65), word(66), word(67)], 1, 0) == (199, 397)",
    ),
  )
  let proved = @tactics.prove(
    goal,
    @tactics.every(
      @list.List([
        @simp.rewrite_tac(
          @list.List([
            th.defs["lifted_adler_chunk"],
            @words.thm("VAL_WORD"),
            @words.thm("DIMINDEX_8"),
            @pair.thm("PAIR_EQ"),
          ]),
        ),
        @tactics.conv_tac(@calc_num.num_reduce_conv),
        @simp.rewrite_tac(@list.List([])),
      ]),
    ),
  )
  assert_true(@basics.aconv(@kernel.concl(proved), goal))
  assert_true(@kernel.hyp(proved).is_empty())
  @testkit.check_axioms()
}

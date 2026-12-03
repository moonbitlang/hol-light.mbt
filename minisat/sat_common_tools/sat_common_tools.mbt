// Translated from upstream Minisat/sat_common_tools.ml; edit this file directly.

///|
/// `pair_map`
pub fn[TA, TB] pair_map(x1 : (TB) -> TA raise, x2 : (TB, TB)) -> ((TA, TA)) raise {
  let f = x1
  let (x, y) = x2
  let t3 = f(y)
  (f(x), t3)
}

///|
/// `t`
pub type T = @kernel.Term

///|
/// `compare`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] compare(x : TA) -> ((TA) -> Int64 raise) raise {
  let f : (TA) -> ((TA) -> Int64 raise) raise = x4 => x5 => Int::to_int64(@lib.compare(x4, x5))
  f(x)
}

///|
/// `key`
pub type Key = T

///|
/// `t`
pub type T1[TA] = @omap.T[Key, TA]

///|
/// `empty`
pub fn[TA, TB] empty() -> @omap.T[TA, TB] {
  @omap.empty()
}

///|
/// `is_empty`
pub fn[TA, TB] is_empty(x6 : @omap.T[TA, TB]) -> Bool {
  let m = x6
  @omap.is_empty(m)
}

///|
/// `mem`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] mem(x7 : TA, x8 : @omap.T[TA, TB]) -> Bool raise {
  let x = x7
  let m = x8
  @omap.mem(compare, x, m)
}

///|
/// `add`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] add(x9 : TA, x10 : TB, x11 : @omap.T[TA, TB]) -> @omap.T[TA, TB] raise {
  let x = x9
  let data = x10
  let m = x11
  @omap.add(compare, x, data, m)
}

///|
/// `update`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] update(x12 : TA, x13 : (TB?) -> TB? raise, x14 : @omap.T[TA, TB]) -> @omap.T[TA, TB] raise {
  let x = x12
  let f = x13
  let m = x14
  @omap.update(compare, x, f, m)
}

///|
/// `singleton`
pub fn[TA, TB] singleton(x15 : TA, x16 : TB) -> @omap.T[TA, TB] {
  let x = x15
  let d = x16
  @omap.singleton(x, d)
}

///|
/// `remove`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] remove(x17 : TA, x18 : @omap.T[TA, TB]) -> @omap.T[TA, TB] raise {
  let x = x17
  let m = x18
  @omap.remove(compare, x, m)
}

///|
/// `merge`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB, TC, TD] merge(x19 : (TA) -> ((TD?) -> ((TC?) -> TB? raise) raise) raise, x20 : @omap.T[TA, TD], x21 : @omap.T[TA, TC]) -> @omap.T[TA, TB] raise {
  let f = x19
  let s1 = x20
  let s2 = x21
  @omap.merge(compare, f, s1, s2)
}

///|
/// `union`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] union(x22 : (TA) -> ((TB) -> ((TB) -> TB? raise) raise) raise, x23 : @omap.T[TA, TB], x24 : @omap.T[TA, TB]) -> @omap.T[TA, TB] raise {
  let f = x22
  let s1 = x23
  let s2 = x24
  @omap.union(compare, f, s1, s2)
}

///|
/// `compare`
pub fn[TA, TB, TC : Eq + @lib.OCompare + @lib.OHash] compare_v1(x25 : (TB) -> ((TA) -> Int64 raise) raise, x26 : @omap.T[TC, TB], x27 : @omap.T[TC, TA]) -> Int64 raise {
  let cmp = x25
  let m1 = x26
  let m2 = x27
  @omap.compare(compare, cmp, m1, m2)
}

///|
/// `equal`
pub fn[TA, TB, TC : Eq + @lib.OCompare + @lib.OHash] equal(x28 : (TB) -> ((TA) -> Bool raise) raise, x29 : @omap.T[TC, TB], x30 : @omap.T[TC, TA]) -> Bool raise {
  let cmp = x28
  let m1 = x29
  let m2 = x30
  @omap.equal(compare, cmp, m1, m2)
}

///|
/// `iter`
pub fn[TA, TB, TC] iter(x31 : (TC) -> ((TB) -> TA raise) raise, x32 : @omap.T[TC, TB]) -> Unit raise {
  let f = x31
  let m = x32
  @omap.iter(f, m)
}

///|
/// `fold`
pub fn[TA, TB, TC] fold(x33 : (TC) -> ((TB) -> ((TA) -> TA raise) raise) raise, x34 : @omap.T[TC, TB], x35 : TA) -> TA raise {
  let f = x33
  let m = x34
  let accu = x35
  @omap.fold(f, m, accu)
}

///|
/// `for_all`
pub fn[TA, TB] for_all(x36 : (TB) -> ((TA) -> Bool raise) raise, x37 : @omap.T[TB, TA]) -> Bool raise {
  let p = x36
  let m = x37
  @omap.for_all(p, m)
}

///|
/// `exists`
pub fn[TA, TB] exists(x38 : (TB) -> ((TA) -> Bool raise) raise, x39 : @omap.T[TB, TA]) -> Bool raise {
  let p = x38
  let m = x39
  @omap.exists(p, m)
}

///|
/// `filter`
pub fn[TA, TB] filter(x40 : (TA) -> ((TB) -> Bool raise) raise, x41 : @omap.T[TA, TB]) -> @omap.T[TA, TB] raise {
  let p = x40
  let m = x41
  @omap.filter(p, m)
}

///|
/// `filter_map`
pub fn[TA, TB, TC] filter_map(x42 : (TA) -> ((TC) -> TB? raise) raise, x43 : @omap.T[TA, TC]) -> @omap.T[TA, TB] raise {
  let f = x42
  let m = x43
  @omap.filter_map(f, m)
}

///|
/// `partition`
pub fn[TA, TB] partition(x44 : (TA) -> ((TB) -> Bool raise) raise, x45 : @omap.T[TA, TB]) -> ((@omap.T[TA, TB], @omap.T[TA, TB])) raise {
  let p = x44
  let m = x45
  @omap.partition(p, m)
}

///|
/// `cardinal`
pub fn[TA, TB] cardinal(x46 : @omap.T[TA, TB]) -> Int64 raise {
  let m = x46
  @omap.cardinal(m)
}

///|
/// `bindings`
pub fn[TA, TB] bindings(x47 : @omap.T[TA, TB]) -> @list.List[(TA, TB)] raise {
  let s = x47
  @omap.bindings(s)
}

///|
/// `min_binding`
pub fn[TA, TB] min_binding(x48 : @omap.T[TA, TB]) -> ((TA, TB)) raise {
  let m = x48
  @omap.min_binding(m)
}

///|
/// `min_binding_opt`
pub fn[TA, TB] min_binding_opt(x49 : @omap.T[TA, TB]) -> ((TA, TB)?) raise {
  let m = x49
  @omap.min_binding_opt(m)
}

///|
/// `max_binding`
pub fn[TA, TB] max_binding(x50 : @omap.T[TA, TB]) -> ((TA, TB)) raise {
  let m = x50
  @omap.max_binding(m)
}

///|
/// `max_binding_opt`
pub fn[TA, TB] max_binding_opt(x51 : @omap.T[TA, TB]) -> ((TA, TB)?) raise {
  let m = x51
  @omap.max_binding_opt(m)
}

///|
/// `choose`
pub fn[TA, TB] choose(x52 : @omap.T[TA, TB]) -> ((TA, TB)) raise {
  let m = x52
  @omap.choose(m)
}

///|
/// `choose_opt`
pub fn[TA, TB] choose_opt(x53 : @omap.T[TA, TB]) -> ((TA, TB)?) raise {
  let m = x53
  @omap.choose_opt(m)
}

///|
/// `split`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash, TB] split(x54 : TA, x55 : @omap.T[TA, TB]) -> ((@omap.T[TA, TB], TB?, @omap.T[TA, TB])) raise {
  let x = x54
  let m = x55
  @omap.split(compare, x, m)
}

///|
/// `find`
pub fn[TA, TB : Eq + @lib.OCompare + @lib.OHash] find(x56 : TB, x57 : @omap.T[TB, TA]) -> TA raise {
  let x = x56
  let m = x57
  @omap.find(compare, x, m)
}

///|
/// `find_opt`
pub fn[TA, TB : Eq + @lib.OCompare + @lib.OHash] find_opt(x58 : TB, x59 : @omap.T[TB, TA]) -> TA? raise {
  let x = x58
  let m = x59
  @omap.find_opt(compare, x, m)
}

///|
/// `find_first`
pub fn[TA, TB] find_first(x60 : (TA) -> Bool raise, x61 : @omap.T[TA, TB]) -> ((TA, TB)) raise {
  let f = x60
  let m = x61
  @omap.find_first(f, m)
}

///|
/// `find_first_opt`
pub fn[TA, TB] find_first_opt(x62 : (TA) -> Bool raise, x63 : @omap.T[TA, TB]) -> ((TA, TB)?) raise {
  let f = x62
  let m = x63
  @omap.find_first_opt(f, m)
}

///|
/// `find_last`
pub fn[TA, TB] find_last(x64 : (TA) -> Bool raise, x65 : @omap.T[TA, TB]) -> ((TA, TB)) raise {
  let f = x64
  let m = x65
  @omap.find_last(f, m)
}

///|
/// `find_last_opt`
pub fn[TA, TB] find_last_opt(x66 : (TA) -> Bool raise, x67 : @omap.T[TA, TB]) -> ((TA, TB)?) raise {
  let f = x66
  let m = x67
  @omap.find_last_opt(f, m)
}

///|
/// `map`
pub fn[TA, TB, TC] map(x68 : (TC) -> TB raise, x69 : @omap.T[TA, TC]) -> @omap.T[TA, TB] raise {
  let f = x68
  let m = x69
  @omap.map(f, m)
}

///|
/// `mapi`
pub fn[TA, TB, TC] mapi(x70 : (TA) -> ((TC) -> TB raise) raise, x71 : @omap.T[TA, TC]) -> @omap.T[TA, TB] raise {
  let f = x70
  let m = x71
  @omap.mapi(f, m)
}

///|
/// `t`
pub type T2 = (Bool, Int64)

///|
/// `compare`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] compare_v2(x : TA) -> ((TA) -> Int64 raise) raise {
  let f : (TA) -> ((TA) -> Int64 raise) raise = x72 => x73 => Int::to_int64(@lib.compare(x72, x73))
  f(x)
}

///|
/// `elt`
pub type Elt = T2

///|
/// `t`
pub type T3 = @oset.T[Elt]

///|
/// `empty`
pub fn[TA] empty_v1() -> @oset.T[TA] {
  @oset.empty()
}

///|
/// `is_empty`
pub fn[TA] is_empty_v1(x74 : @oset.T[TA]) -> Bool {
  let s = x74
  @oset.is_empty(s)
}

///|
/// `mem`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] mem_v1(x75 : TA, x76 : @oset.T[TA]) -> Bool raise {
  let x = x75
  let s = x76
  @oset.mem(compare_v2, x, s)
}

///|
/// `add`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] add_v1(x77 : TA, x78 : @oset.T[TA]) -> @oset.T[TA] raise {
  let x = x77
  let s = x78
  @oset.add(compare_v2, x, s)
}

///|
/// `singleton`
pub fn[TA] singleton_v1(x79 : TA) -> @oset.T[TA] {
  let x = x79
  @oset.singleton(x)
}

///|
/// `remove`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] remove_v1(x80 : TA, x81 : @oset.T[TA]) -> @oset.T[TA] raise {
  let x = x80
  let s = x81
  @oset.remove(compare_v2, x, s)
}

///|
/// `union`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] union_v1(x82 : @oset.T[TA], x83 : @oset.T[TA]) -> @oset.T[TA] raise {
  let s1 = x82
  let s2 = x83
  @oset.union(compare_v2, s1, s2)
}

///|
/// `inter`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] inter(x84 : @oset.T[TA], x85 : @oset.T[TA]) -> @oset.T[TA] raise {
  let s1 = x84
  let s2 = x85
  @oset.inter(compare_v2, s1, s2)
}

///|
/// `disjoint`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] disjoint(x86 : @oset.T[TA], x87 : @oset.T[TA]) -> Bool raise {
  let s1 = x86
  let s2 = x87
  @oset.disjoint(compare_v2, s1, s2)
}

///|
/// `diff`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] diff(x88 : @oset.T[TA], x89 : @oset.T[TA]) -> @oset.T[TA] raise {
  let s1 = x88
  let s2 = x89
  @oset.diff(compare_v2, s1, s2)
}

///|
/// `compare`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] compare_v3(x90 : @oset.T[TA], x91 : @oset.T[TA]) -> Int64 raise {
  let s1 = x90
  let s2 = x91
  @oset.compare(compare_v2, s1, s2)
}

///|
/// `equal`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] equal_v1(x92 : @oset.T[TA], x93 : @oset.T[TA]) -> Bool raise {
  let s1 = x92
  let s2 = x93
  @oset.equal(compare_v2, s1, s2)
}

///|
/// `subset`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] subset(x94 : @oset.T[TA], x95 : @oset.T[TA]) -> Bool raise {
  let s1 = x94
  let s2 = x95
  @oset.subset(compare_v2, s1, s2)
}

///|
/// `iter`
pub fn[TA, TB] iter_v1(x96 : (TB) -> TA raise, x97 : @oset.T[TB]) -> Unit raise {
  let f = x96
  let s = x97
  @oset.iter(f, s)
}

///|
/// `map`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] map_v1(x98 : (TA) -> TA raise, x99 : @oset.T[TA]) -> @oset.T[TA] raise {
  let f = x98
  let s = x99
  @oset.map(compare_v2, f, s)
}

///|
/// `fold`
pub fn[TA, TB] fold_v1(x100 : (TB) -> ((TA) -> TA raise) raise, x101 : @oset.T[TB], x102 : TA) -> TA raise {
  let f = x100
  let s = x101
  let accu = x102
  @oset.fold(f, s, accu)
}

///|
/// `for_all`
pub fn[TA] for_all_v1(x103 : (TA) -> Bool raise, x104 : @oset.T[TA]) -> Bool raise {
  let p = x103
  let s = x104
  @oset.for_all(p, s)
}

///|
/// `exists`
pub fn[TA] exists_v1(x105 : (TA) -> Bool raise, x106 : @oset.T[TA]) -> Bool raise {
  let p = x105
  let s = x106
  @oset.exists(p, s)
}

///|
/// `filter`
pub fn[TA] filter_v1(x107 : (TA) -> Bool raise, x108 : @oset.T[TA]) -> @oset.T[TA] raise {
  let p = x107
  let s = x108
  @oset.filter(p, s)
}

///|
/// `filter_map`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] filter_map_v1(x109 : (TA) -> TA? raise, x110 : @oset.T[TA]) -> @oset.T[TA] raise {
  let f = x109
  let s = x110
  @oset.filter_map(compare_v2, f, s)
}

///|
/// `partition`
pub fn[TA] partition_v1(x111 : (TA) -> Bool raise, x112 : @oset.T[TA]) -> ((@oset.T[TA], @oset.T[TA])) raise {
  let p = x111
  let s = x112
  @oset.partition(p, s)
}

///|
/// `cardinal`
pub fn[TA] cardinal_v1(x113 : @oset.T[TA]) -> Int64 raise {
  let s = x113
  @oset.cardinal(s)
}

///|
/// `elements`
pub fn[TA] elements(x114 : @oset.T[TA]) -> @list.List[TA] raise {
  let s = x114
  @oset.elements(s)
}

///|
/// `min_elt`
pub fn[TA] min_elt(x115 : @oset.T[TA]) -> TA raise {
  let s = x115
  @oset.min_elt(s)
}

///|
/// `min_elt_opt`
pub fn[TA] min_elt_opt(x116 : @oset.T[TA]) -> TA? raise {
  let s = x116
  @oset.min_elt_opt(s)
}

///|
/// `max_elt`
pub fn[TA] max_elt(x117 : @oset.T[TA]) -> TA raise {
  let s = x117
  @oset.max_elt(s)
}

///|
/// `max_elt_opt`
pub fn[TA] max_elt_opt(x118 : @oset.T[TA]) -> TA? raise {
  let s = x118
  @oset.max_elt_opt(s)
}

///|
/// `choose`
pub fn[TA] choose_v1(x119 : @oset.T[TA]) -> TA raise {
  let s = x119
  @oset.choose(s)
}

///|
/// `choose_opt`
pub fn[TA] choose_opt_v1(x120 : @oset.T[TA]) -> TA? raise {
  let s = x120
  @oset.choose_opt(s)
}

///|
/// `split`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] split_v1(x121 : TA, x122 : @oset.T[TA]) -> ((@oset.T[TA], Bool, @oset.T[TA])) raise {
  let x = x121
  let s = x122
  @oset.split(compare_v2, x, s)
}

///|
/// `find`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] find_v1(x123 : TA, x124 : @oset.T[TA]) -> TA raise {
  let x = x123
  let s = x124
  @oset.find(compare_v2, x, s)
}

///|
/// `find_opt`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] find_opt_v1(x125 : TA, x126 : @oset.T[TA]) -> TA? raise {
  let x = x125
  let s = x126
  @oset.find_opt(compare_v2, x, s)
}

///|
/// `find_first`
pub fn[TA] find_first_v1(x127 : (TA) -> Bool raise, x128 : @oset.T[TA]) -> TA raise {
  let f = x127
  let s = x128
  @oset.find_first(f, s)
}

///|
/// `find_first_opt`
pub fn[TA] find_first_opt_v1(x129 : (TA) -> Bool raise, x130 : @oset.T[TA]) -> TA? raise {
  let f = x129
  let s = x130
  @oset.find_first_opt(f, s)
}

///|
/// `find_last`
pub fn[TA] find_last_v1(x131 : (TA) -> Bool raise, x132 : @oset.T[TA]) -> TA raise {
  let f = x131
  let s = x132
  @oset.find_last(f, s)
}

///|
/// `find_last_opt`
pub fn[TA] find_last_opt_v1(x133 : (TA) -> Bool raise, x134 : @oset.T[TA]) -> TA? raise {
  let f = x133
  let s = x134
  @oset.find_last_opt(f, s)
}

///|
/// `tm_listItems`
pub fn[TA, TB] tm_listitems(x135 : @omap.T[TA, TB]) -> @list.List[(TA, TB)] raise {
  let m = x135
  @lib.rev(fold(fn(x136 : TA) -> ((TB) -> ((@list.List[(TA, TB)]) -> @list.List[(TA, TB)] raise) raise) {
    let k = x136
    fn(x137 : TB) -> ((@list.List[(TA, TB)]) -> @list.List[(TA, TB)] raise) {
      let v = x137
      fn(x138 : @list.List[(TA, TB)]) -> @list.List[(TA, TB)] {
        let l = x138
        l.prepend((k, v))
      }
    }
  }, m, @list.List([])))
}

///|
/// `print_term`
pub fn print_term(x139 : @kernel.Term) -> Unit raise {
  let t = x139
  @pp.std_formatter.print_string(@printer.string_of_term(t))
}

///|
/// `print_type`
pub fn print_type(x140 : @kernel.HolType) -> Unit raise {
  let ty = x140
  @pp.std_formatter.print_string(@printer.string_of_type(ty))
}

///|
/// `input_all`
pub fn input_all(x141 : @lib.InChannel) -> String raise {
  let in_ch = x141
  fn loop_(x142 : StringBuilder) -> Unit raise {
    let b = x142
    match (try {
      Some(@lib.input_char(in_ch))
    } catch {
      @lib.EndOfFile => None
      e => raise e
    }) {
      Some(c) => {
        StringBuilder::write_char(b, c)
        loop_(b)
      }
      None => ()
    }
  }
  let b_1 = {
    StringBuilder()
  }
  let _ = loop_(b_1)
  StringBuilder::to_string(b_1)
}

///|
/// `QUANT_CONV`
pub fn quant_conv(x143 : (@kernel.Term) -> @kernel.Thm raise) -> @equal.Conv {
  let conv = x143
  @equal.rand_conv(@equal.abs_conv(conv))
}

///|
/// `BINDER_CONV`
pub fn binder_conv(x145 : (@kernel.Term) -> @kernel.Thm raise) -> @equal.Conv {
  let conv = x145
  let t147 = quant_conv(conv)
  @equal.orelsec(@equal.abs_conv(conv), t147)
}

///|
/// `LAST_FORALL_CONV`
pub fn last_forall_conv(x148 : (@kernel.Term) -> @kernel.Thm raise, x149 : @kernel.Term) -> @kernel.Thm raise {
  let c = x148
  let tm = x149
  if @basics.is_forall(@basics.dest_forall(tm).1) {
    binder_conv((x150 : @kernel.Term) => last_forall_conv(c, x150))(tm)
  } else {
    c(tm)
  }
}

///|
/// `FORALL_IMP_CONV`
pub fn forall_imp_conv(x151 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x151
  let (bvar, bbody) = @basics.dest_forall(tm)
  let (ant, conseq) = @basics.dest_imp(bbody)
  let fant = @basics.free_in(bvar, ant)
  let fconseq = @basics.free_in(bvar, conseq)
  let ant_thm = @kernel.assume_rule(ant)
  let tm_thm = @kernel.assume_rule(tm)
  if (fant && fconseq) {
    raise Failure(("FORALL_IMP_CONV" + ("`" + (@kernel.dest_var(bvar).0 + "` free on both sides of `==>`"))))
  } else {
    if fant {
      let asm_ = @bool.mk_exists(bvar, ant)
      let t152 = @bool.undisch(@bool.spec(bvar, tm_thm))
      let th1 = @bool.choose_rule(bvar, @kernel.assume_rule(asm_), t152)
      let imp1 = @bool.disch(tm, @bool.disch(asm_, th1))
      let cncl = @kernel.rand(@kernel.concl(imp1))
      let t153 = @bool.exists_rule(asm_, bvar, ant_thm)
      let th2 = @bool.mp(@kernel.assume_rule(cncl), t153)
      let imp2 = @bool.disch(cncl, @bool.gen(bvar, @bool.disch(ant, th2)))
      @bool.imp_antisym_rule(imp1, imp2)
    } else {
      if fconseq {
        let imp1_1 = @bool.disch(ant, @bool.gen(bvar, @bool.undisch(@bool.spec(bvar, tm_thm))))
        let cncl_1 = @kernel.concl(imp1_1)
        let imp2_1 = @bool.gen(bvar, @bool.disch(ant, @bool.spec(bvar, @bool.undisch(@kernel.assume_rule(cncl_1)))))
        let t154 = @bool.disch(cncl_1, imp2_1)
        @bool.imp_antisym_rule(@bool.disch(tm, imp1_1), t154)
      } else {
        let asm__1 = @bool.mk_exists(bvar, ant)
        let tmp = @bool.undisch(@bool.spec(bvar, tm_thm))
        let th1_1 = @bool.gen(bvar, @bool.choose_rule(bvar, @kernel.assume_rule(asm__1), tmp))
        let imp1_2 = @bool.disch(tm, @bool.disch(asm__1, th1_1))
        let cncl_2 = @kernel.rand(@kernel.concl(imp1_2))
        let t155 = @bool.exists_rule(asm__1, bvar, ant_thm)
        let th2_1 = @bool.spec(bvar, @bool.mp(@kernel.assume_rule(cncl_2), t155))
        let imp2_2 = @bool.disch(cncl_2, @bool.gen(bvar, @bool.disch(ant, th2_1)))
        @bool.imp_antisym_rule(imp1_2, imp2_2)
      }
    }
  }
}

///|
/// `LEFT_IMP_EXISTS_CONV`
pub fn left_imp_exists_conv(x156 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x156
  let (ant, _) = @basics.dest_imp(tm)
  let (bvar, bdy) = @basics.dest_exists(ant)
  let x_p = @kernel.variant(@kernel.frees(tm), bvar)
  let t_p = @basics.subst(@list.List([(x_p, bvar)]), bdy)
  let t157 = @bool.exists_rule(ant, x_p, @kernel.assume_rule(t_p))
  let th1 = @bool.gen(x_p, @bool.disch(t_p, @bool.mp(@kernel.assume_rule(tm), t157)))
  let rtm = @kernel.concl(th1)
  let t158 = @bool.undisch(@bool.spec(x_p, @kernel.assume_rule(rtm)))
  let th2 = @bool.choose_rule(x_p, @kernel.assume_rule(ant), t158)
  let t159 = @bool.disch(rtm, @bool.disch(ant, th2))
  @bool.imp_antisym_rule(@bool.disch(tm, th1), t159)
}

///|
/// `lrand`
pub fn lrand(x160 : @kernel.Term) -> @kernel.Term raise {
  let x = x160
  @kernel.rand(@kernel.rator(x))
}

///|
/// t_tm
fn step_1() -> Unit raise {
  t_tm_c.set(@term_syntax.parse_term("true"))
}

///|
let t_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("t_tm")

///|
/// `t_tm`
pub fn t_tm() -> @kernel.Term {
  t_tm_c.get()
}

///|
/// f_tm
fn step_2() -> Unit raise {
  f_tm_c.set(@term_syntax.parse_term("false"))
}

///|
let f_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("f_tm")

///|
/// `f_tm`
pub fn f_tm() -> @kernel.Term {
  f_tm_c.get()
}

///|
/// `is_T`
pub fn is_t(x161 : @kernel.Term) -> Bool {
  let tm = x161
  (tm == t_tm())
}

///|
/// `is_F`
pub fn is_f(x162 : @kernel.Term) -> Bool {
  let tm = x162
  (tm == f_tm())
}

///|
/// `ERC`
pub fn erc(x163 : @kernel.Term, x164 : @kernel.Term) -> @list.List[(@kernel.Term, @kernel.Term)] raise {
  let lt = x163
  let tm = x164
  if @kernel.is_comb(lt) {
    let ((ltl, ltr), (tml, tmr)) = pair_map(@kernel.dest_comb, (lt, tm))
    let t165 = erc(ltr, tmr)
    erc(ltl, tml).concat(t165)
  } else {
    if @kernel.is_var(lt) {
      @list.List([(tm, lt)])
    } else {
      @list.List([])
    }
  }
}

///|
/// `EREWR_CONV`
pub fn erewr_conv(x166 : @kernel.Thm, x167 : @kernel.Term) -> @kernel.Thm raise {
  let th = x166
  let tm = x167
  let lt = @equal.lhs(@kernel.concl(th))
  let il = erc(lt, tm)
  @kernel.inst_rule(il, th)
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
}

// Translated from upstream Formal_ineqs/informal/informal_verifier.hl; edit this file directly.

///|
/// `verification_funs`
pub(all) struct VerificationFuns {
  taylor : (Int64) -> ((Int64) -> ((@informal_taylor.MCellDomain) -> @informal_taylor.MTaylorInterval raise) raise) raise
  f : (Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise
  df : (Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise
  ddf : (Int64) -> ((Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise) raise
}

///|
/// `m_subset_interval`
pub fn m_subset_interval(x1 : @list.List[@informal_float.Ifloat], x2 : @list.List[@informal_float.Ifloat], x3 : @list.List[@informal_float.Ifloat], x4 : @list.List[@informal_float.Ifloat]) -> Bool raise {
  let a = x1
  let b = x2
  let c = x3
  let d = x4
  let prove_le : (@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> Bool raise) raise = fn(x5 : @list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> Bool raise) raise {
    let l1 = x5
    fn(x6 : @list.List[@informal_float.Ifloat]) -> Bool raise {
      let l2 = x6
      @lib.itlist2(fn(x7 : @informal_float.Ifloat, x8 : @informal_float.Ifloat, x9 : Bool) -> Bool raise {
        let x = x7
        let y = x8
        let r = x9
        (@informal_float.le_float(x, y) && r)
      }, l1, l2, true)
    }
  }
  (prove_le(a)(c) && prove_le(d)(b))
}

///|
/// `m_taylor_cell_pass`
pub fn m_taylor_cell_pass(x10 : Int64, x11 : @informal_taylor.MTaylorInterval) -> Bool raise {
  let pp = x10
  let ti = x11
  let upper = @informal_taylor.eval_m_taylor_upper_bound(pp, ti)
  @informal_float.lt0_float(upper.0, upper.1, upper.2)
}

///|
/// `m_taylor_cell_pass0`
pub fn m_taylor_cell_pass0(x12 : @informal_interval.Interval) -> Bool raise {
  let int = x12
  (fn(x15 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> Bool raise {
    (fn(x13 : (Bool, @bigint.BigInt, Int64)) -> Bool raise {
      @informal_float.lt0_float(x13.0, x13.1, x13.2)
    })((fn(x14 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> @informal_float.Ifloat raise {
      x14.1
    })(x15))
  })((fn(x16 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) -> (@informal_float.Ifloat, @informal_float.Ifloat) raise {
    @informal_interval.dest_interval(x16.0, x16.1)
  })(int))
}

///|
/// `m_cell_pass_subdomain`
pub fn m_cell_pass_subdomain(x17 : @informal_taylor.MCellDomain, x18 : @informal_taylor.MCellDomain) -> Bool raise {
  let domain2 = x17
  let pass_domain = x18
  let t19 = pass_domain.hi
  let (a, b) = (pass_domain.lo, t19)
  let t20 = domain2.hi
  let (c, d) = (domain2.lo, t20)
  m_subset_interval(a, b, c, d)
}

///|
/// `m_incr_pass`
pub fn m_incr_pass(x21 : Int64, x22 : Int64, x23 : @informal_taylor.MTaylorInterval) -> Bool raise {
  let pp = x21
  let j = x22
  let ti = x23
  let partial_bound = @informal_taylor.eval_m_taylor_partial_lower(pp, j, ti)
  @informal_float.ge0_float(partial_bound.0, partial_bound.1, partial_bound.2)
}

///|
/// `m_decr_pass`
pub fn m_decr_pass(x24 : Int64, x25 : Int64, x26 : @informal_taylor.MTaylorInterval) -> Bool raise {
  let pp = x24
  let j = x25
  let ti = x26
  let partial_bound = @informal_taylor.eval_m_taylor_partial_upper(pp, j, ti)
  @informal_float.le0_float(partial_bound.0, partial_bound.1, partial_bound.2)
}

///|
/// `m_mono_pass_gen`
pub fn m_mono_pass_gen(x27 : Bool, x28 : @informal_float.Ifloat) -> Bool raise {
  let decr_flag = x27
  let bound = x28
  (if decr_flag {
    fn(x29 : (Bool, @bigint.BigInt, Int64)) -> Bool raise {
      @informal_float.le0_float(x29.0, x29.1, x29.2)
    }
  } else {
    fn(x30 : (Bool, @bigint.BigInt, Int64)) -> Bool raise {
      @informal_float.ge0_float(x30.0, x30.1, x30.2)
    }
  })(bound)
}

///|
/// `m_convex_pass`
pub fn m_convex_pass(x31 : @informal_interval.Interval) -> Bool raise {
  let int = x31
  (fn(x34 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> Bool raise {
    (fn(x32 : (Bool, @bigint.BigInt, Int64)) -> Bool raise {
      @informal_float.ge0_float(x32.0, x32.1, x32.2)
    })((fn(x33 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> @informal_float.Ifloat raise {
      x33.0
    })(x34))
  })((fn(x35 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) -> (@informal_float.Ifloat, @informal_float.Ifloat) raise {
    @informal_interval.dest_interval(x35.0, x35.1)
  })(int))
}

///|
/// `mk_verification_functions_poly`
pub fn mk_verification_functions_poly(x36 : Int64, x37 : @kernel.Term, x38 : @list.List[@kernel.Thm], x39 : @list.List[@list.List[@kernel.Thm]]) -> VerificationFuns raise {
  let pp0 = x36
  let f = x37
  let partials = x38
  let partials2 = x39
  let n = Int::to_int64(@lib.length(partials))
  let taylor : (Int64) -> ((Int64) -> ((@informal_taylor.MCellDomain) -> @informal_taylor.MTaylorInterval raise) raise) raise = @informal_taylor.eval_m_taylor(pp0, f, partials, partials2)
  let eval0 : (Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise = @informal_taylor.mk_eval_function(pp0, f)
  let eval1 = @lib.map(fn(x40 : Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise {
    let i = x40
    let t46 = (i - 1L)
    @informal_taylor.mk_eval_function(pp0, (fn(x43 : @kernel.Thm) -> @kernel.Term raise {
      @kernel.rand((fn(x42 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x42)
      })(x43))
    })((fn(x45 : Int64) -> @kernel.Thm raise {
      ((x44 : Int) => @lib.list_nth(partials, x44))(@lib.int64_to_int(x45))
    })(t46)))
  }, @lib.range(1L, n))
  let eval2 = @lib.map(fn(x47 : Int64) -> @list.List[(Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise] raise {
    let i_1 = x47
    @lib.map(fn(x48 : Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise {
      let j = x48
      let t50 = @lib.int64_to_int((j - 1L))
      let d2 = @lib.list_nth(@lib.list_nth(partials2, @lib.int64_to_int((i_1 - 1L))), t50)
      @informal_taylor.mk_eval_function(pp0, @kernel.rand((fn(x51 : @kernel.Thm) -> @kernel.Term raise {
        @kernel.concl(x51)
      })(d2)))
    }, @lib.range(1L, i_1))
  }, @lib.range(1L, n))
  VerificationFuns::{ taylor: taylor, f: eval0, df: fn(x52 : Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise {
    let i_2 = x52
    @lib.list_nth(eval1, @lib.int64_to_int((i_2 - 1L)))
  }, ddf: fn(x54 : Int64) -> ((Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise) raise {
    let i_3 = x54
    fn(x55 : Int64) -> ((Int64) -> ((@list.List[@informal_float.Ifloat]) -> ((@list.List[@informal_float.Ifloat]) -> @informal_interval.Interval raise) raise) raise) raise {
      let j_1 = x55
      let t57 = @lib.int64_to_int((i_3 - 1L))
      @lib.list_nth(@lib.list_nth(eval2, @lib.int64_to_int((j_1 - 1L))), t57)
    }
  } }
}

///|
/// `split_domain`
pub fn split_domain(x58 : Int64, x59 : Int64, x60 : @informal_taylor.MCellDomain) -> ((@informal_taylor.MCellDomain, @informal_taylor.MCellDomain)) raise {
  let pp = x58
  let j = x59
  let domain = x60
  let n = Int::to_int64(@lib.length(domain.w))
  let t61 = @lib.int64_to_int((j - 1L))
  let t = @lib.list_nth(domain.y, t61)
  let vv = @lib.map(fn(x62 : Int64) -> @informal_float.Ifloat raise {
    let i = x62
    if (i == j) {
      t
    } else {
      let t63 = @lib.int64_to_int((i - 1L))
      @lib.list_nth(domain.hi, t63)
    }
  }, @lib.range(1L, n))
  let uu = @lib.map(fn(x64 : Int64) -> @informal_float.Ifloat raise {
    let i_1 = x64
    if (i_1 == j) {
      t
    } else {
      let t65 = @lib.int64_to_int((i_1 - 1L))
      @lib.list_nth(domain.lo, t65)
    }
  }, @lib.range(1L, n))
  let t66 = @informal_taylor.mk_m_center_domain(pp, uu, domain.hi)
  (@informal_taylor.mk_m_center_domain(pp, domain.lo, vv), t66)
}

///|
/// `restrict_domain`
pub fn restrict_domain(x67 : Int64, x68 : Bool, x69 : @informal_taylor.MCellDomain) -> @informal_taylor.MCellDomain raise {
  let j = x67
  let left_flag = x68
  let domain = x69
  let t74 = @lib.int64_to_int((j - 1L))
  let t = @lib.list_nth(if left_flag {
    domain.lo
  } else {
    domain.hi
  }, t74)
  let lo = if left_flag {
    domain.lo
  } else {
    replace_l(domain.lo, j, t)
  }
  let hi = if left_flag {
    replace_l(domain.hi, j, t)
  } else {
    domain.hi
  }
  let w = replace_l(domain.w, j, @informal_taylor.float_0())
  let y = replace_l(domain.y, j, t)
  @informal_taylor.MCellDomain::{ lo: lo, hi: hi, y: y, w: w }
}

///|
fn[TA] replace_l(x70 : @list.List[TA], x71 : Int64, x72 : TA) -> @list.List[TA] raise {
  let list = x70
  let j_1 = x71
  let v = x72
  @lib.map(fn(x73 : Int64) -> TA raise {
    let i = x73
    if (i == j_1) {
      v
    } else {
      @lib.list_nth(list, @lib.int64_to_int((i - 1L)))
    }
  }, @lib.range(1L, Int::to_int64(@lib.length(list))))
}

///|
/// `merge_indices`
pub fn[TA : Eq + @lib.OCompare + @lib.OHash] merge_indices(x75 : @list.List[TA], x76 : @list.List[TA]) -> @list.List[TA] raise {
  let l1 = x75
  let l2 = x76
  @lib.uniq(@lib.merge(fn(x79 : TA, x80 : TA) -> Bool raise {
    let s81 = (fn(x77 : TA) -> ((TA) -> Bool raise) raise {
      fn(x78 : TA) -> Bool raise {
        (@lib.compare(x77, x78) < 0)
      }
    })(x79)
    s81(x80)
  }, l1, l2))
}

///|
/// `take_all`
pub fn[TA] take_all(x82 : @list.List[TA], x83 : @list.List[Int64]) -> @list.List[TA] raise {
  let l = x82
  let inds = x83
  @lib.map(fn(x85 : Int64) -> TA raise {
    ((x84 : Int) => @lib.list_nth(l, x84))(@lib.int64_to_int(x85))
  }, inds)
}

///|
/// `m_verify_raw`
pub fn m_verify_raw(x86 : (Int64, Int64), x87 : Int64, x88 : Int64, x89 : Int64, x90 : @list.List[VerificationFuns], x91 : @certificate.ResultTree, x92 : @informal_taylor.MCellDomain, x93 : @list.List[(@informal_taylor.MCellDomain, @list.List[Int64])]) -> ((@certificate.PResultTree, @list.List[Int64])) raise {
  let (report_start, total_size) = x86
  let p_split = x87
  let p_min = x88
  let p_max = x89
  let fs_list = x90
  let certificate = x91
  let domain0 = x92
  let ref_list = x93
  let r_size = @certificate.result_size(certificate)
  let r_size2 = Int64::to_double(if (total_size > 0L) {
    total_size
  } else {
    if (r_size > 0L) {
      r_size
    } else {
      1L
    }
  })
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: report_start }
  let last_report = Ref::{ val: (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0))) }
  let ps = @lib.range(p_min, p_max)
  fn find_p(x94 : (Int64) -> Bool raise, x95 : @list.List[Int64]) -> Int64 raise {
    let p_fun = x94
    let p_list = x95
    match p_list {
      Empty => raise Failure("find_p: no good p found")
      More(p, tail=ps_1) => {
        let _ = if (@verifier_options.info_print_level().val >= 2L) {
          @lib.report((((("Testing p = " + Int64::to_string(p)) + " (other: ") + Int64::to_string(Int::to_int64(@lib.length(ps_1)))) + ")"))
        } else {
          ()
        }
        let flag = try {
          p_fun(p)
        } catch {
          Failure(msg) => {
            let _ = if (@verifier_options.info_print_level().val >= 2L) {
              @lib.report(((("Failure at p = " + Int64::to_string(p)) + ": ") + msg))
            } else {
              ()
            }
            false
          }
          @num.DivisionByZero => {
            let _ = if (@verifier_options.info_print_level().val >= 2L) {
              @lib.report((("Failure at p = " + Int64::to_string(p)) + ": Division_by_zero"))
            } else {
              ()
            }
            false
          }
          e => raise e
        }
        if flag {
          let _ = if (@verifier_options.info_print_level().val >= 2L) {
            @lib.report(("p = " + Int64::to_string(p)))
          } else {
            ()
          }
          p
        } else {
          find_p(p_fun, ps_1)
        }
      }
    }
  }
  let pass_test : (@informal_taylor.MCellDomain) -> (((Int64, Bool)) -> ((Int64) -> Bool raise) raise) raise = fn(x96 : @informal_taylor.MCellDomain) -> (((Int64, Bool)) -> ((Int64) -> Bool raise) raise) raise {
    let domain = x96
    fn(x97 : (Int64, Bool)) -> ((Int64) -> Bool raise) raise {
      let (j, f0_flag) = x97
      fn(x98 : Int64) -> Bool raise {
        let pp = x98
        let fs = @lib.list_nth(fs_list, @lib.int64_to_int(j))
        if f0_flag {
          let t99 = domain.hi
          let t100 = domain.lo
          m_taylor_cell_pass0((fs.f)(pp)(t100)(t99))
        } else {
          m_taylor_cell_pass(pp, (fs.taylor)(pp)(pp)(domain))
        }
      }
    }
  }
  let glue_test : (@informal_taylor.MCellDomain) -> ((Int64) -> ((Bool) -> ((@list.List[Int64]) -> ((Int64) -> Bool raise) raise) raise) raise) raise = fn(x101 : @informal_taylor.MCellDomain) -> ((Int64) -> ((Bool) -> ((@list.List[Int64]) -> ((Int64) -> Bool raise) raise) raise) raise) raise {
    let domain_1 = x101
    fn(x102 : Int64) -> ((Bool) -> ((@list.List[Int64]) -> ((Int64) -> Bool raise) raise) raise) raise {
      let i = x102
      fn(x103 : Bool) -> ((@list.List[Int64]) -> ((Int64) -> Bool raise) raise) raise {
        let convex_flag = x103
        fn(x104 : @list.List[Int64]) -> ((Int64) -> Bool raise) raise {
          let inds = x104
          fn(x105 : Int64) -> Bool raise {
            let pp_1 = x105
            let fss = take_all(fs_list, inds)
            if convex_flag {
              @lib.forall(fn(x106 : VerificationFuns) -> Bool raise {
                let fs_1 = x106
                let t107 = domain_1.hi
                let t108 = domain_1.lo
                let t109 = (i + 1L)
                let t110 = (i + 1L)
                m_convex_pass((fs_1.ddf)(t110)(t109)(pp_1)(t108)(t107))
              }, fss)
            } else {
              true
            }
          }
        }
      }
    }
  }
  fn mk_domains(x136 : @list.List[@certificate.MonoStatus], x137 : @informal_taylor.MCellDomain, x138 : @list.List[@informal_taylor.MCellDomain]) -> @list.List[@informal_taylor.MCellDomain] raise {
    let mono_1 = x136
    let dom0 = x137
    let acc = x138
    match mono_1 {
      Empty => @lib.rev(acc)
      More(m_2, tail=ms) => {
        let t139 = m_2.decr_flag
        let (j_1, flag_2) = (m_2.variable, t139)
        let dom = restrict_domain(j_1, flag_2, dom0)
        mk_domains(ms, dom, acc.prepend(dom))
      }
    }
  }
  fn rec_verify(x140 : @informal_taylor.MCellDomain, x141 : @certificate.ResultTree) -> ((@certificate.PResultTree, @list.List[Int64])) raise {
    let domain_3 = x140
    let certificate_1 = x141
    match certificate_1 {
      @certificate.ResultTree::Result_mono(mono_2, r1) => {
        let _ = if (@verifier_options.info_print_level().val >= 2L) {
          let mono_strs = @lib.map(fn(x142 : @certificate.MonoStatus) -> String raise {
            let m_3 = x142
            let t143 = m_3.df0_flag
            let t144 = m_3.variable
            (((((if m_3.decr_flag {
              "-"
            } else {
              ""
            }) + Int64::to_string(t144)) + " (") + Bool::to_string(t143)) + ")")
          }, mono_2)
          @lib.report((("Mono: [" + @lib.string_concat(";", mono_strs)) + "]"))
        } else {
          ()
        }
        let domains_1 = mk_domains(mono_2, domain_3, @list.List([]))
        let (tree1, inds_2) = rec_verify(@lib.last(domains_1), r1)
        try {
          let pp_3 = find_p((x145 : Int64) => ((x111, x112, x113, x114, x115) => mono_test_l(fs_list, x111, x112, x113, x114, x115))(mono_2, domain_3, domains_1, inds_2, x145), ps)
          (@certificate.PResultTree::P_result_mono(@certificate.PStatus::{ pp: pp_3 }, mono_2, tree1), inds_2)
        } catch {
          Failure(_) => raise Failure("mono: failed")
          e => raise e
        }
      }
      @certificate.ResultTree::Result_pass((j_2, f0_flag_1)) => {
        {
          k.val = (k.val + 1L)
          ()
        }
        let _ = {
          kk.val = (kk.val + 1L)
          ()
        }
        let _ = if (@verifier_options.info_print_level().val >= 2L) {
          @lib.report((((((("Verifying: " + Int64::to_string(k.val)) + "/") + Int64::to_string(r_size)) + " (f0_flag = ") + Bool::to_string(f0_flag_1)) + ")"))
        } else {
          ()
        }
        let _ = if (@verifier_options.info_print_level().val != 1L) {
          true
        } else {
          let r = (Double::to_int64(((Int64::to_double(kk.val) / r_size2) * 100.0)))
          let _ = if (r != last_report.val) {
            {
              last_report.val = r
              ()
            }
            @verifier_options.report0((Int64::to_string(r) + " "))
          } else {
            ()
          }
          true
        }
        try {
          let pp_4 = find_p(pass_test(domain_3)((j_2, f0_flag_1)), ps)
          (@certificate.PResultTree::P_result_pass(@certificate.PStatus::{ pp: pp_4 }, j_2, f0_flag_1), @list.List([j_2]))
        } catch {
          Failure(msg_1) => raise Failure(("pass: failed: " + msg_1))
          e => raise e
        }
      }
      @certificate.ResultTree::Result_glue((i_1, convex_flag_1, r1_1, r2)) => {
        let (domain1, domain2) = if convex_flag_1 {
          let d1 = restrict_domain((i_1 + 1L), true, domain_3)
          let d2 = restrict_domain((i_1 + 1L), false, domain_3)
          (d1, d2)
        } else {
          split_domain(p_split, (i_1 + 1L), domain_3)
        }
        let (tree1_1, inds1) = rec_verify(domain1, r1_1)
        let (tree2, inds2) = rec_verify(domain2, r2)
        let inds_3 = merge_indices(inds1, inds2)
        try {
          let pp_5 = find_p(glue_test(domain_3)(i_1)(convex_flag_1)(inds_3), ps)
          (@certificate.PResultTree::P_result_glue(@certificate.PStatus::{ pp: pp_5 }, i_1, convex_flag_1, tree1_1, tree2), inds_3)
        } catch {
          Failure(_) => raise Failure("glue: failed")
          e => raise e
        }
      }
      @certificate.ResultTree::Result_pass_ref(i_2) => {
        let _ = if (@verifier_options.info_print_level().val >= 2L) {
          @lib.report(("Ref: " + Int64::to_string(i_2)))
        } else {
          ()
        }
        let (pass_flag, inds_6) = if (i_2 > 0L) {
          let (_, inds_4) = @lib.list_nth(ref_list, @lib.int64_to_int((i_2 - 1L)))
          (true, inds_4)
        } else {
          let (pass_domain, inds_5) = @lib.list_nth(ref_list, @lib.int64_to_int(((-(i_2)) - 1L)))
          (m_cell_pass_subdomain(domain_3, pass_domain), inds_5)
        }
        if !pass_flag {
          raise Failure("ref: failed")
        } else {
          (@certificate.PResultTree::P_result_ref(i_2), inds_6)
        }
      }
      _ => raise Failure("False result")
    }
  }
  rec_verify(domain0, certificate)
}

///|
fn[TE] mono_test_l(fs_list : @list.List[VerificationFuns], x111 : @list.List[@certificate.MonoStatus], x112 : @informal_taylor.MCellDomain, x113 : TE, x114 : @list.List[Int64], x115 : Int64) -> Bool raise {
  let mono = x111
  let domain_2 = x112
  let domains = x113
  let inds_1 = x114
  let pp_2 = x115
  let fss_1 = take_all(fs_list, inds_1)
  let t116 = domain_2.hi
  let (xx, zz) = (domain_2.lo, t116)
  let taylors = @lib.map(fn(x117 : VerificationFuns) -> @informal_taylor.MTaylorInterval raise {
    let fs_2 = x117
    (fs_2.taylor)(pp_2)(pp_2)(domain_2)
  }, fss_1)
  let gen_mono : (@certificate.MonoStatus) -> @list.List[@informal_float.Ifloat] raise = fn(x118 : @certificate.MonoStatus) -> @list.List[@informal_float.Ifloat] raise {
    let m = x118
    if m.df0_flag {
      if m.decr_flag {
        @lib.map(fn(x119 : VerificationFuns) -> @informal_float.Ifloat raise {
          let fs_3 = x119
          let t122 = m.variable
          let t123 = (fs_3.df)(t122)(pp_2)(xx)(zz)
          (fn(x120 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> @informal_float.Ifloat raise {
            x120.1
          })((fn(x121 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) -> (@informal_float.Ifloat, @informal_float.Ifloat) raise {
            @informal_interval.dest_interval(x121.0, x121.1)
          })(t123))
        }, fss_1)
      } else {
        @lib.map(fn(x124 : VerificationFuns) -> @informal_float.Ifloat raise {
          let fs_4 = x124
          let t127 = m.variable
          let t128 = (fs_4.df)(t127)(pp_2)(xx)(zz)
          (fn(x125 : (@informal_float.Ifloat, @informal_float.Ifloat)) -> @informal_float.Ifloat raise {
            x125.0
          })((fn(x126 : ((Bool, @bigint.BigInt, Int64), (Bool, @bigint.BigInt, Int64))) -> (@informal_float.Ifloat, @informal_float.Ifloat) raise {
            @informal_interval.dest_interval(x126.0, x126.1)
          })(t128))
        }, fss_1)
      }
    } else {
      if m.decr_flag {
        let t129 = m.variable
        @lib.map((x130 : @informal_taylor.MTaylorInterval) => @informal_taylor.eval_m_taylor_partial_upper(pp_2, t129, x130), taylors)
      } else {
        let t131 = m.variable
        @lib.map((x132 : @informal_taylor.MTaylorInterval) => @informal_taylor.eval_m_taylor_partial_lower(pp_2, t131, x132), taylors)
      }
    }
  }
  let monos = @lib.map(gen_mono, mono)
  @lib.rev_itlist(fn(x133 : (@certificate.MonoStatus, @list.List[@informal_float.Ifloat]), x134 : Bool) -> Bool raise {
    let (m_1, bounds) = x133
    let pass = x134
    let flag_1 = m_1.decr_flag
    (@lib.forall((x135 : @informal_float.Ifloat) => m_mono_pass_gen(flag_1, x135), bounds) && pass)
  }, @lib.rev(@lib.zip(mono, monos)), true)
}

///|
/// `m_verify_raw0`
pub fn m_verify_raw0(x146 : Int64, x147 : Int64, x148 : Int64, x149 : @list.List[VerificationFuns], x150 : @certificate.ResultTree, x151 : @list.List[@informal_float.Ifloat], x152 : @list.List[@informal_float.Ifloat]) -> ((@certificate.PResultTree, @list.List[Int64])) raise {
  let p_split = x146
  let p_min = x147
  let p_max = x148
  let fs_list = x149
  let certificate = x150
  let xx = x151
  let zz = x152
  m_verify_raw((0L, 0L), p_split, p_min, p_max, fs_list, certificate, @informal_taylor.mk_m_center_domain(p_split, xx, zz), @list.List([]))
}

///|
/// `m_verify_list`
pub fn m_verify_list(x153 : Int64, x154 : Int64, x155 : Int64, x156 : @list.List[VerificationFuns], x157 : @list.List[(@list.List[(String, Int64)], @certificate.ResultTree)], x158 : @list.List[@informal_float.Ifloat], x159 : @list.List[@informal_float.Ifloat]) -> @list.List[(@list.List[(String, Int64)], @certificate.PResultTree)] raise {
  let p_split = x153
  let p_min = x154
  let p_max = x155
  let fs_list = x156
  let certificate_list = x157
  let xx = x158
  let zz = x159
  let domain_hash = @lib.hashtbl_create(@lib.int64_to_int((Int::to_int64(@lib.length(certificate_list)) * 10L)))
  let (mem, find, add) = (fn(x160 : String) -> Bool raise {
    @lib.hashtbl_mem(domain_hash, x160)
  }, fn(x161 : String) -> @informal_taylor.MCellDomain raise {
    @lib.hashtbl_find(domain_hash, x161)
  }, fn(x162 : String) -> ((@informal_taylor.MCellDomain) -> Unit raise) raise {
    fn(x163 : @informal_taylor.MCellDomain) -> Unit raise {
      @lib.hashtbl_add(domain_hash, x162, x163)
    }
  })
  let get_m_cell_domain : (Int64) -> ((@informal_taylor.MCellDomain) -> ((@list.List[(String, Int64)]) -> @informal_taylor.MCellDomain raise) raise) raise = fn(x164 : Int64) -> ((@informal_taylor.MCellDomain) -> ((@list.List[(String, Int64)]) -> @informal_taylor.MCellDomain raise) raise) raise {
    let pp = x164
    fn(x165 : @informal_taylor.MCellDomain) -> ((@list.List[(String, Int64)]) -> @informal_taylor.MCellDomain raise) raise {
      let domain0 = x165
      fn(x166 : @list.List[(String, Int64)]) -> @informal_taylor.MCellDomain raise {
        let path = x166
        fn get_rec(x167 : @informal_taylor.MCellDomain, x168 : @list.List[(String, Int64)], x169 : String) -> @informal_taylor.MCellDomain raise {
          let domain = x167
          let path_1 = x168
          let hash = x169
          match path_1 {
            Empty => domain
            More((s, j), tail=ps) => {
              let hash_p = (hash + (s + Int64::to_string(j)))
              if mem(hash_p) {
                get_rec(find(hash_p), ps, hash_p)
              } else {
                if ((s == "l") || (s == "r")) {
                  let (domain1, domain2) = split_domain(pp, j, domain)
                  let hash1 = (hash + ("l" + Int64::to_string(j)))
                  let hash2 = (hash + ("r" + Int64::to_string(j)))
                  add(hash1)(domain1)
                  let _ = add(hash2)(domain2)
                  if (s == "l") {
                    get_rec(domain1, ps, hash_p)
                  } else {
                    get_rec(domain2, ps, hash_p)
                  }
                } else {
                  let l_flag = (s == "ml")
                  let domain_p = restrict_domain(j, l_flag, domain)
                  let _ = add(hash_p)(domain_p)
                  get_rec(domain_p, ps, hash_p)
                }
              }
            }
          }
        }
        get_rec(domain0, path, "")
      }
    }
  }
  let domain0_1 = @informal_taylor.mk_m_center_domain(p_split, xx, zz)
  let size = Int::to_int64(@lib.length(certificate_list))
  let k = Ref::{ val: 0L }
  let kk = Ref::{ val: 0L }
  let total_size = @lib.end_itlist(fn(x172 : Int64, x173 : Int64) -> Int64 raise {
    let s174 = (fn(x170 : Int64) -> ((Int64) -> Int64 raise) raise {
      fn(x171 : Int64) -> Int64 raise {
        (x170 + x171)
      }
    })(x172)
    s174(x173)
  }, @lib.map(fn(x176 : (@list.List[(String, Int64)], @certificate.ResultTree)) -> Int64 raise {
    @certificate.result_size((fn(x175 : (@list.List[(String, Int64)], @certificate.ResultTree)) -> @certificate.ResultTree raise {
      x175.1
    })(x176))
  }, certificate_list))
  fn rec_verify(x177 : @list.List[(@list.List[(String, Int64)], @certificate.ResultTree)], x178 : @list.List[(@informal_taylor.MCellDomain, @list.List[Int64])], x179 : @list.List[(@list.List[(String, Int64)], @certificate.PResultTree)]) -> @list.List[(@list.List[(String, Int64)], @certificate.PResultTree)] raise {
    let certificate_list_1 = x177
    let dom_list = x178
    let tree_list = x179
    match certificate_list_1 {
      Empty => @lib.rev(tree_list)
      More((path_2, certificate), tail=cs) => {
        let _ = {
          k.val = (k.val + 1L)
          ()
        }
        let _ = if (@verifier_options.info_print_level().val < 2L) {
          true
        } else {
          @lib.report(((("List: " + Int64::to_string(k.val)) + "/") + Int64::to_string(size)))
          true
        }
        let domain_1 = get_m_cell_domain(p_split)(domain0_1)(path_2)
        let (tree, inds) = m_verify_raw((kk.val, total_size), p_split, p_min, p_max, fs_list, certificate, domain_1, dom_list)
        let t180 = @certificate.result_size(certificate)
        let _ = {
          kk.val = (kk.val + t180)
          ()
        }
        rec_verify(cs, dom_list.concat(@list.List([(domain_1, inds)])), tree_list.prepend((path_2, tree)))
      }
    }
  }
  rec_verify(certificate_list, @list.List([]), @list.List([]))
}

///|
fn load_steps() -> Unit raise {
  ()
}

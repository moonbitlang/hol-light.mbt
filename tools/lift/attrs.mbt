// ===========================================================================
// `#hol.spec` and `#hol.rename` Attribute Parsing & Validation
// ===========================================================================
//
// Only attributes in the `hol.` namespace are interpreted by this tool.
// Following `serde.mbt/derive/scan.mbt`, any raw attribute starting with
// `#hol.` that fails structured attribute parsing is rejected loudly rather
// than silently ignored.

///|
const HOL_ATTR_NAMESPACE : String = "hol"

///|
struct DeclHolAttr {
  is_spec : Bool
  hol_name : String?
  ctor_name : String?
}

///|
fn is_hol_attr_raw(attr : @attribute.Attribute) -> Bool {
  attr.raw.trim().has_prefix("#" + HOL_ATTR_NAMESPACE + ".")
}

///|
fn is_ascii_alpha(c : Char) -> Bool {
  (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
}

///|
fn is_ascii_digit(c : Char) -> Bool {
  c >= '0' && c <= '9'
}

///|
fn validate_hol_name(
  name : String,
  loc : String,
  context : String,
) -> Unit raise LiftError {
  let cs = name.to_array()
  if cs.is_empty() {
    fail_lift(loc, "\{context}: HOL name cannot be empty")
  }
  let first = cs[0]
  if !(is_ascii_alpha(first) || first == '_') {
    fail_lift(
      loc,
      "\{context}: invalid HOL name `\{name}` (must start with an ASCII letter or `_`)",
    )
  }
  for c in cs {
    if !(is_ascii_alpha(c) || is_ascii_digit(c) || c == '_' || c == '\'') {
      fail_lift(
        loc,
        "\{context}: invalid HOL name `\{name}` (only ASCII letters, digits, `_`, and `'` are allowed)",
      )
    }
  }
}

///|
fn validate_mbt_ident(
  name : String,
  loc : String,
  context : String,
) -> Unit raise LiftError {
  let cs = name.to_array()
  if cs.is_empty() {
    fail_lift(loc, "\{context}: emitted MoonBit identifier cannot be empty")
  }
  let first = cs[0]
  if !((first >= 'a' && first <= 'z') || first == '_') {
    fail_lift(
      loc,
      "\{context}: invalid emitted MoonBit identifier `\{name}` (must start with a lowercase ASCII letter or `_`)",
    )
  }
  for c in cs {
    if !(is_ascii_alpha(c) || is_ascii_digit(c) || c == '_') {
      fail_lift(
        loc,
        "\{context}: invalid emitted MoonBit identifier `\{name}` (only ASCII letters, digits, and `_` are allowed)",
      )
    }
  }
}

///|
fn reject_hol_attrs(
  attrs : @list.List[@attribute.Attribute],
  loc : String,
  target_desc : String,
) -> Unit raise LiftError {
  for attr in attrs {
    match attr.parsed {
      Some(Ident(id)) | Some(Apply(id, _)) if id.qual ==
        Some(HOL_ATTR_NAMESPACE) =>
        fail_lift(
          loc,
          "`#hol.\{id.name}` attribute is not supported on \{target_desc}",
        )
      _ =>
        if is_hol_attr_raw(attr) {
          fail_lift(
            loc,
            "`#hol.*` attribute `\{attr.raw}` is not supported on \{target_desc}",
          )
        }
    }
  }
}

///|
fn parse_decl_hol_attrs(
  attrs : @list.List[@attribute.Attribute],
  loc : String,
  decl_name : String,
  is_struct : Bool,
) -> DeclHolAttr raise LiftError {
  let mut is_spec = false
  let mut hol_name : String? = None
  let mut ctor_name : String? = None
  for attr in attrs {
    match attr.parsed {
      Some(Ident(id)) if id.qual == Some(HOL_ATTR_NAMESPACE) =>
        match id.name {
          "spec" => {
            if is_spec {
              fail_lift(
                loc,
                "duplicate `#hol.spec` attribute on `\{decl_name}`",
              )
            }
            is_spec = true
          }
          "rename" =>
            fail_lift(
              loc,
              "`#hol.rename` is only valid on enum constructors and struct fields, not on `\{decl_name}` (use `#hol.spec(name=\"...\")`)",
            )
          other =>
            fail_lift(
              loc,
              "unknown attribute `#hol.\{other}` on `\{decl_name}`",
            )
        }
      Some(Apply(id, props)) if id.qual == Some(HOL_ATTR_NAMESPACE) =>
        match id.name {
          "spec" => {
            if is_spec {
              fail_lift(
                loc,
                "duplicate `#hol.spec` attribute on `\{decl_name}`",
              )
            }
            is_spec = true
            for prop in props {
              match prop {
                Labeled(key, String(val)) =>
                  match key {
                    "name" => {
                      if hol_name is Some(_) {
                        fail_lift(
                          loc,
                          "duplicate `name` argument in `#hol.spec` on `\{decl_name}`",
                        )
                      }
                      validate_hol_name(
                        val,
                        loc,
                        "`#hol.spec(name=...)` on `\{decl_name}`",
                      )
                      hol_name = Some(val)
                    }
                    "ctor" => {
                      if !is_struct {
                        fail_lift(
                          loc,
                          "`#hol.spec(ctor=...)` is only valid on struct declarations, not on `\{decl_name}`",
                        )
                      }
                      if ctor_name is Some(_) {
                        fail_lift(
                          loc,
                          "duplicate `ctor` argument in `#hol.spec` on `\{decl_name}`",
                        )
                      }
                      validate_hol_name(
                        val,
                        loc,
                        "`#hol.spec(ctor=...)` on `\{decl_name}`",
                      )
                      ctor_name = Some(val)
                    }
                    other =>
                      fail_lift(
                        loc,
                        "unknown `#hol.spec` argument `\{other}` on `\{decl_name}` (expected `name` or `ctor`)",
                      )
                  }
                Labeled(key, _) =>
                  fail_lift(
                    loc,
                    "`#hol.spec(\{key}=...)` on `\{decl_name}` expects a string literal",
                  )
                Expr(_) =>
                  fail_lift(
                    loc,
                    "`#hol.spec(...)` on `\{decl_name}` only accepts named arguments `name=\"...\"` or `ctor=\"...\"`",
                  )
              }
            }
          }
          "rename" =>
            fail_lift(
              loc,
              "`#hol.rename` is only valid on enum constructors and struct fields, not on `\{decl_name}` (use `#hol.spec(name=\"...\")`)",
            )
          other =>
            fail_lift(
              loc,
              "unknown attribute `#hol.\{other}` on `\{decl_name}`",
            )
        }
      _ =>
        if is_hol_attr_raw(attr) {
          fail_lift(
            loc,
            "cannot parse attribute `\{attr.raw}` on `\{decl_name}`",
          )
        }
    }
  }
  { is_spec, hol_name, ctor_name, }
}

///|
fn parse_member_hol_attrs(
  attrs : @list.List[@attribute.Attribute],
  loc : String,
  member_desc : String,
) -> String? raise LiftError {
  let mut renamed : String? = None
  for attr in attrs {
    match attr.parsed {
      Some(Apply(id, props)) if id.qual == Some(HOL_ATTR_NAMESPACE) =>
        match id.name {
          "rename" => {
            if renamed is Some(_) {
              fail_lift(
                loc,
                "duplicate `#hol.rename` attribute on `\{member_desc}`",
              )
            }
            let arr = props.to_array()
            guard arr.length() == 1 && arr[0] is Expr(String(val)) else {
              fail_lift(
                loc,
                "`#hol.rename` on `\{member_desc}` takes exactly one string literal",
              )
              continue
            }
            validate_hol_name(val, loc, "`#hol.rename` on `\{member_desc}`")
            renamed = Some(val)
          }
          "spec" =>
            fail_lift(
              loc,
              "`#hol.spec` is not valid on `\{member_desc}` (use `#hol.rename(\"...\")` instead)",
            )
          other =>
            fail_lift(
              loc,
              "unknown attribute `#hol.\{other}` on `\{member_desc}`",
            )
        }
      Some(Ident(id)) if id.qual == Some(HOL_ATTR_NAMESPACE) =>
        match id.name {
          "rename" =>
            fail_lift(
              loc,
              "`#hol.rename` on `\{member_desc}` takes exactly one string literal",
            )
          "spec" =>
            fail_lift(
              loc,
              "`#hol.spec` is not valid on `\{member_desc}` (use `#hol.rename(\"...\")` instead)",
            )
          other =>
            fail_lift(
              loc,
              "unknown attribute `#hol.\{other}` on `\{member_desc}`",
            )
        }
      _ =>
        if is_hol_attr_raw(attr) {
          fail_lift(
            loc,
            "cannot parse attribute `\{attr.raw}` on `\{member_desc}`",
          )
        }
    }
  }
  renamed
}

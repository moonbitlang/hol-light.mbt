///|
fn is_target_specific_mbt(name : String) -> Bool {
  name.has_suffix(".wasm.mbt") ||
  name.has_suffix(".wasm-gc.mbt") ||
  name.has_suffix(".js.mbt") ||
  name.has_suffix(".native.mbt") ||
  name.has_suffix(".c.mbt") ||
  name.has_suffix(".llvm.mbt")
}

///|
fn collect_alias_attr_names(
  attrs : @list.List[@attribute.Attribute],
) -> Array[String] {
  let out : Array[String] = []
  for a in attrs {
    if a.parsed is Some(Apply({ name: "alias", .. }, props)) {
      for p in props {
        match p {
          Expr(Ident({ name, .. })) =>
            if !name.is_empty() && name != "deprecated" && !out.contains(name) {
              out.push(name)
            }
          Expr(String(s)) =>
            if !s.is_empty() && !out.contains(s) {
              out.push(s)
            }
          _ => ()
        }
      }
    }
  }
  out
}

///|
enum PkgTok {
  Ident(String)
  Str(String)
  At
  Hash
  LBrace
  RBrace
  Colon
  Eq
  Other
}

///|
fn tokenize_moon_pkg(src : String) -> Array[PkgTok] {
  let out : Array[PkgTok] = []
  let cs = src.to_array()
  let n = cs.length()
  fn is_ws(c : Char) -> Bool {
    c == ' ' || c == '\t' || c == '\r' || c == '\n'
  }
  fn is_id_start(c : Char) -> Bool {
    (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z') || c == '_'
  }
  fn is_id_cont(c : Char) -> Bool {
    is_id_start(c) || (c >= '0' && c <= '9') || c == '-'
  }
  let mut i = 0
  while i < n {
    let c = cs[i]
    if is_ws(c) {
      i += 1
    } else if c == '/' && i + 1 < n && cs[i + 1] == '/' {
      i += 2
      while i < n && cs[i] != '\n' {
        i += 1
      }
    } else if c == '"' {
      i += 1
      let buf = StringBuilder()
      while i < n && cs[i] != '"' {
        if cs[i] == '\\' && i + 1 < n {
          buf.write_char(cs[i + 1])
          i += 2
        } else {
          buf.write_char(cs[i])
          i += 1
        }
      }
      if i < n && cs[i] == '"' {
        i += 1
      }
      out.push(Str(buf.to_string()))
    } else if is_id_start(c) {
      let start = i
      i += 1
      while i < n && is_id_cont(cs[i]) {
        i += 1
      }
      out.push(Ident(String::from_array(cs[start:i])))
    } else if c == '@' {
      out.push(At)
      i += 1
    } else if c == '#' {
      out.push(Hash)
      i += 1
    } else if c == '{' {
      out.push(LBrace)
      i += 1
    } else if c == '}' {
      out.push(RBrace)
      i += 1
    } else if c == ':' {
      out.push(Colon)
      i += 1
    } else if c == '=' {
      out.push(Eq)
      i += 1
    } else {
      out.push(Other)
      i += 1
    }
  }
  out
}

///|
/// Tokenize and validate a `moon.pkg` manifest:
/// - Rejects any `targets` / `supported_targets` / `supported-targets` option
///   regardless of whitespace or formatting.
/// - Rejects any `#cfg` conditional attributes / conditional imports.
/// - Extracts `alias -> full_package_path` from unconditional main `import { ... }`
///   blocks, and when `include_wbtest` is true also includes `for "wbtest"`
///   imports (always skipping `for "test"`).
fn parse_and_validate_moon_pkg(
  src : String,
  path : String,
  include_wbtest~ : Bool = false,
) -> Map[String, String] raise LiftError {
  let toks = tokenize_moon_pkg(src)
  let n = toks.length()
  let out : Map[String, String] = Map([])
  let mut i = 0
  while i < n {
    match toks[i] {
      Hash =>
        if i + 1 < n && toks[i + 1] is Ident("cfg") {
          fail_lift(
            path,
            "conditional (`#cfg`) directives in `\{path}` are not supported in v1",
          )
        } else {
          i += 1
        }
      Ident(k) | Str(k) if (
          k == "targets" || k == "supported_targets" || k == "supported-targets"
        ) &&
        i + 1 < n &&
        (toks[i + 1] is Colon || toks[i + 1] is Eq) =>
        fail_lift(
          path,
          "target-conditional package options (`\{k}`) in `\{path}` are not supported in v1",
        )
      Ident("import") if i + 1 < n && toks[i + 1] is LBrace => {
        let block_start = i + 2
        let mut j = block_start
        while j < n && !(toks[j] is RBrace) {
          if toks[j] is Hash && j + 1 < n && toks[j + 1] is Ident("cfg") {
            fail_lift(
              path,
              "conditional (`#cfg`) imports in `\{path}` are not supported in v1",
            )
          }
          j += 1
        }
        let block_end = j
        if j < n {
          j += 1
        }
        let is_for_block = j < n && toks[j] is Ident("for")
        let is_wbtest_block = is_for_block &&
          j + 1 < n &&
          toks[j + 1] is Str("wbtest")
        if !is_for_block || (include_wbtest && is_wbtest_block) {
          let mut p = block_start
          while p < block_end {
            if toks[p] is Str(pkg_path) {
              let mut alias_name = default_pkg_alias(pkg_path)
              if p + 2 < block_end && toks[p + 1] is At {
                if toks[p + 2] is Ident(a) {
                  alias_name = a
                  p += 3
                } else {
                  p += 1
                }
              } else {
                p += 1
              }
              if !pkg_path.is_empty() && !alias_name.is_empty() {
                if out.get(alias_name) is Some(prev) && prev != pkg_path {
                  fail_lift(
                    path,
                    "conflicting package alias `@\{alias_name}` in `\{path}` (`\{prev}` vs `\{pkg_path}`)",
                  )
                }
                out[alias_name] = pkg_path
              }
            } else {
              p += 1
            }
          }
        }
        i = j
      }
      _ => i += 1
    }
  }
  out
}

///|
/// Parse and validate a `moon.pkg.json` manifest: rejects `targets`,
/// `supported-targets`, and `supported_targets`, and extracts normal imports
/// (plus `"wbtest-import"` when `include_wbtest` is true).
fn parse_and_validate_moon_pkg_json(
  src : String,
  path : String,
  include_wbtest~ : Bool = false,
) -> Map[String, String] raise LiftError {
  let parsed = @json.parse(src) catch {
    _ => {
      fail_lift(path, "failed to parse `\{path}`")
      Json::null()
    }
  }
  let out : Map[String, String] = Map([])
  fn add_entries(arr : Array[Json]) -> Unit raise LiftError {
    for elem in arr {
      match elem {
        String(pkg_path) => {
          let alias_name = default_pkg_alias(pkg_path)
          if out.get(alias_name) is Some(prev) && prev != pkg_path {
            fail_lift(
              path,
              "conflicting package alias `@\{alias_name}` in `\{path}` (`\{prev}` vs `\{pkg_path}`)",
            )
          }
          out[alias_name] = pkg_path
        }
        Object(im) =>
          if im.get("path") is Some(String(pkg_path)) {
            let alias_name = match im.get("alias") {
              Some(String(a)) => a
              _ => default_pkg_alias(pkg_path)
            }
            if out.get(alias_name) is Some(prev) && prev != pkg_path {
              fail_lift(
                path,
                "conflicting package alias `@\{alias_name}` in `\{path}` (`\{prev}` vs `\{pkg_path}`)",
              )
            }
            out[alias_name] = pkg_path
          }
        _ => ()
      }
    }
  }
  if parsed is Object(obj) {
    if obj.contains("targets") ||
      obj.contains("supported-targets") ||
      obj.contains("supported_targets") {
      fail_lift(
        path,
        "target-conditional package options in `\{path}` are not supported in v1",
      )
    }
    if obj.get("import") is Some(Array(arr)) {
      add_entries(arr)
    }
    if include_wbtest && obj.get("wbtest-import") is Some(Array(arr)) {
      add_entries(arr)
    }
  }
  out
}

///|
fn default_pkg_alias(pkg_path : String) -> String {
  let cs = pkg_path.to_array()
  let mut last = -1
  for i, ch in cs {
    if ch == '/' {
      last = i
    }
  }
  if last < 0 {
    pkg_path
  } else {
    String::from_array(cs[last + 1:])
  }
}

///|
fn require_pkg_binding(
  file_imports : Map[String, Map[String, String]],
  file : String,
  alias_name : String,
  expected_path : String,
  loc : String,
) -> Unit raise LiftError {
  let ok = match file_imports.get(file) {
    Some(m) => m.get(alias_name) == Some(expected_path)
    None => false
  }
  if !ok {
    fail_lift(
      loc,
      "package alias `@\{alias_name}` in `\{file}` must resolve to `\"\{expected_path}\"` in `moon.pkg`",
    )
  }
}

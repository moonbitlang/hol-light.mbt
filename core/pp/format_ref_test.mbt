// Compare random box and break layouts with the output recorded from
// OCaml's Format.

///|
let cases : String =
  #|20;100;t==>|tgg|tSUC n|[v1|[v0|s1,2|[H2|thhhhhhhhhhhhhhhh|[h1|[H3|[o4|ta|s2,3|s1,3|tgg|t/\|teeeeeeee|]|[o0|n|s2,3|s1,1|s1,1|s2,2|t(|]|tf|s0,1|]|tSUC n|t(|s1,2|s2,1|]|[H3|s1,1|]|s2,3|]|]|s0,1|t(|t!x.|n|s1,1|]|s1,1|s1,1|[o3|t/\|[b1|tx + y|teeeeeeee|t/\|tdddd|[b3|t!x.|]|]|]|t)|[o1|t(|[b2|s1,3|[v2|tf|]|thhhhhhhhhhhhhhhh|]|t(|tx + y|t/\|]|t==>|s2,2|s1,1|s2,1
  #|10;3;tbb|n|s1,1|[b3|[v1|s1,3|[b2|tSUC n|tx + y|]|tx + y|tx + y|[v1|[H3|t(|tbb|]|tbb|]|tccc|]|[o4|thhhhhhhhhhhhhhhh|t/\|t/\|s1,1|tSUC n|t!x.|]|s0,3|tccc|s1,1|thhhhhhhhhhhhhhhh|]|tgg|s1,2|s1,2|tx + y|[b2|s0,2|t/\|t!x.|[H0|[b1|n|t(|t)|t==>|]|t/\|teeeeeeee|[h0|n|tf|thhhhhhhhhhhhhhhh|]|]|[o0|s2,3|t)|[v0|s1,1|[H4|s1,2|[H4|n|]|]|s1,3|s1,3|]|]|[H2|tccc|[H1|[h4|n|s1,0|s1,1|[h3|tdddd|[h0|s1,1|]|s2,1|ta|s1,1|s1,3|]|]|s0,2|tgg|t==>|]|s1,3|tccc|]|]|[h2|[H0|s1,3|s0,3|t(|[v3|[v4|teeeeeeee|[H3|s0,2|tf|t(|]|]|s1,0|[o4|tbb|tf|]|s0,2|s2,2|tf|]|[h2|[b0|t)|]|[b0|tdddd|t!x.|t==>|]|[b3|[h4|tSUC n|[b1|tdddd|]|[v3|s2,2|thhhhhhhhhhhhhhhh|s1,1|s1,3|]|tx + y|]|t/\|]|[b3|[o4|[o3|tccc|s0,1|]|teeeeeeee|t(|[h0|s0,0|s2,0|t==>|ta|teeeeeeee|s1,3|]|]|[h2|[o2|tbb|s1,0|t)|tgg|s2,3|s1,0|]|]|thhhhhhhhhhhhhhhh|]|t==>|]|]|[H0|s2,0|s1,2|]|t==>|ta|t(|[b2|[b0|s2,2|s0,0|[b3|tbb|s2,2|tx + y|thhhhhhhhhhhhhhhh|]|s1,0|[H0|thhhhhhhhhhhhhhhh|]|teeeeeeee|]|tf|s0,2|tdddd|]|]|[b0|[b2|[H4|teeeeeeee|tx + y|thhhhhhhhhhhhhhhh|tgg|]|t==>|[o1|[H3|tbb|tx + y|]|]|t(|]|[b0|[v3|tbb|[H4|t(|[o2|teeeeeeee|t==>|t(|t==>|]|tdddd|[H0|[v3|t)|tbb|s1,1|t!x.|]|ta|s2,0|tgg|s1,0|t(|]|]|t/\|[h1|ta|ta|t/\|]|s1,0|s1,1|]|]|[H4|tf|s1,3|]|tx + y|s1,3|ta|]|tx + y|s2,3|tbb|ta|tf|tdddd
  #|40;100;[v3|s1,2|[b2|s0,1|thhhhhhhhhhhhhhhh|[H4|[v4|s1,0|s2,2|]|]|s1,3|s1,2|ta|]|t!x.|tccc|tdddd|tSUC n|]|[b0|tbb|]|tccc|[b1|s1,1|s2,0|]|[b3|s1,0|[o1|s0,2|s1,2|tgg|s1,3|tbb|teeeeeeee|]|]|t==>|tdddd|n|tSUC n|[h2|s2,1|teeeeeeee|ta|s1,0|[o3|s1,3|tbb|tx + y|]|]|tbb|[H0|tx + y|s2,1|ta|tSUC n|t(|tx + y|]|[h2|s2,3|t==>|t)|[v3|thhhhhhhhhhhhhhhh|s1,1|[H4|[o3|[b0|s2,1|]|t(|t)|]|[b4|tSUC n|t)|tf|s2,3|]|ta|]|tdddd|]|ta|s2,3|]|t)|[o2|s1,2|tdddd|tccc|[b2|s1,3|[h3|[b1|teeeeeeee|tbb|tx + y|s1,0|t!x.|tdddd|]|[b1|t!x.|t==>|]|s0,3|t/\|t)|tccc|]|s1,1|s2,2|]|s1,3|[o0|t(|]|]|t/\|[v2|tgg|t/\|tbb|n|[b1|ta|[o0|t==>|s1,0|[h1|[H2|[h4|s0,1|s1,2|t(|s1,2|s0,0|s1,3|]|s0,3|]|]|[v2|t==>|teeeeeeee|tbb|tccc|]|n|]|]|]
  #|40;100;teeeeeeee|[b0|[o1|[v4|[v2|thhhhhhhhhhhhhhhh|[H2|teeeeeeee|[b3|s1,0|tccc|tccc|s1,2|]|[h2|s0,2|s0,0|]|s2,1|]|t!x.|tf|]|[o4|teeeeeeee|tSUC n|]|s1,2|[b4|s1,2|tx + y|]|t/\|]|]|]|tdddd|[h1|s1,1|[h4|s1,1|[h2|s1,1|s2,2|n|[H4|t!x.|]|]|thhhhhhhhhhhhhhhh|[H1|[b1|s1,1|tbb|[v0|s1,1|[h1|tf|tx + y|t(|s1,0|s2,2|]|t(|]|n|teeeeeeee|]|[h0|s1,2|[h2|tdddd|[o4|s0,2|tdddd|]|teeeeeeee|s0,2|s1,0|t(|]|[v0|[H2|ta|s1,2|t==>|s1,3|t/\|s1,1|]|s1,0|ta|[v3|s0,3|n|]|t/\|[v3|s1,3|ta|t!x.|]|]|]|tccc|]|t!x.|s2,2|]|[h1|[v4|[v1|s2,0|[H0|tx + y|ta|s2,2|tbb|]|s2,3|teeeeeeee|s1,3|t/\|]|s1,2|tf|t)|]|tccc|[h0|s1,2|tccc|[v4|tx + y|[H2|[b4|s0,3|s1,3|t(|t)|]|tx + y|t!x.|[o2|t)|]|]|tSUC n|]|]|]|s2,1|[H2|s0,2|s1,3|t/\|s2,1|tgg|s1,1|]|teeeeeeee|]|[H3|n|t/\|s0,0|]|t)|teeeeeeee|t(
  #|20;3;[o0|[o1|[v3|t(|thhhhhhhhhhhhhhhh|]|t(|]|]|teeeeeeee|ta|s1,2|[h0|s1,3|s1,3|teeeeeeee|[h1|s1,1|t/\|[H3|[v3|[b0|s1,0|s2,0|[b2|s0,2|]|tSUC n|[v0|s1,0|]|teeeeeeee|]|t)|t)|[H3|[o4|s1,3|]|t/\|tdddd|t==>|]|]|[b3|ta|[o0|[H0|s0,3|]|[v4|s1,0|]|s1,1|]|t/\|tccc|[o0|[H1|tx + y|s1,1|t!x.|n|s2,0|s1,3|]|[v0|n|thhhhhhhhhhhhhhhh|s0,3|s2,3|]|[v2|s1,0|s1,1|s1,0|s1,2|]|t)|]|]|]|[H1|[b0|thhhhhhhhhhhhhhhh|[v3|[H1|s2,3|]|[H4|s1,0|s1,1|s1,3|s1,1|s1,2|]|s1,0|n|t(|]|ta|[v2|[b2|t(|s2,3|]|s1,1|t!x.|]|t)|[o0|t==>|[b1|n|]|[h0|tccc|s1,1|tgg|s1,2|]|tbb|]|]|[v0|t(|s1,0|]|s1,2|[b2|t==>|[b2|t(|t)|s1,3|t(|s1,3|s1,2|]|tbb|[h3|[o3|t==>|n|s1,0|]|tccc|]|]|s0,1|]|[H2|s1,2|s1,3|]|tf|]|[h0|s1,2|tccc|[h2|ta|tf|[H2|tbb|]|[v1|s1,1|t(|[v0|[h2|thhhhhhhhhhhhhhhh|t/\|s1,1|s2,1|s2,1|]|s1,1|t(|]|s1,1|]|[o3|s1,1|[b3|n|]|tccc|[o0|[o4|ta|s0,2|]|t!x.|[b2|t(|]|[v0|s0,3|s1,1|s1,1|tx + y|]|s1,0|]|s0,0|]|]|]|s1,3|]|t==>|ta|s1,2|tccc|t/\|[v3|[h4|thhhhhhhhhhhhhhhh|t(|t(|s1,2|tx + y|thhhhhhhhhhhhhhhh|]|[h1|s0,0|]|s1,2|tx + y|]|t(|s0,0|tSUC n|s2,2|thhhhhhhhhhhhhhhh
  #|10;100;t(|s1,1|[H4|s1,3|tx + y|]|s2,3|[o4|[h4|[h4|s1,3|tx + y|tbb|[h0|s1,2|s1,0|t/\|s1,2|]|[H3|t)|[v2|tbb|[o2|tgg|]|tccc|t/\|tccc|]|tf|n|[v1|s0,1|tf|s0,3|]|[b1|[v4|tbb|s1,1|t!x.|s0,2|t!x.|]|[v2|tf|tf|t!x.|tdddd|tgg|]|[b3|s1,2|s2,3|n|s1,2|]|s2,0|n|]|]|[b2|tx + y|[o1|s1,2|[b2|teeeeeeee|]|s0,3|s0,1|tccc|]|[h2|ta|ta|t!x.|tSUC n|[o1|t/\|s1,3|s2,1|]|]|t==>|]|]|s1,0|]|s2,2|tf|[b0|s0,1|]|tccc|]|[b2|[o4|thhhhhhhhhhhhhhhh|tgg|[b4|s1,0|t)|[h4|t/\|s0,1|]|t(|]|s1,3|tSUC n|]|]|thhhhhhhhhhhhhhhh|s1,1|s1,3|[H2|t==>|s1,0|t==>|[v3|thhhhhhhhhhhhhhhh|tgg|teeeeeeee|]|]|tf|[o2|s0,1|[b2|s1,0|]|[H0|s1,0|tf|n|tccc|[v2|tdddd|s1,3|[b4|[o2|t!x.|[v3|tgg|s1,2|s1,2|thhhhhhhhhhhhhhhh|]|s1,0|ta|]|s1,1|]|s1,0|s1,0|]|tx + y|]|t!x.|]|[o2|s1,3|tbb|t(|tSUC n|t!x.|]|s0,2|tccc|s1,1|t(|t==>|[h3|tbb|]|s2,3
  #|78;3;[o0|tx + y|tx + y|s1,0|s1,0|]|n|[b4|tgg|s0,1|t)|t)|]|[b3|s1,0|]|s1,1|t!x.|n|[h2|[H3|[b2|[o2|t==>|tSUC n|t)|t)|]|s1,0|]|]|[b1|[h3|t==>|]|]|]|t!x.|[h4|[o1|[H0|[H3|s0,2|s1,3|[b0|tf|]|tdddd|]|tf|tdddd|]|[h0|[v2|tgg|s1,1|]|s1,3|s0,0|s1,0|[o2|ta|t!x.|]|thhhhhhhhhhhhhhhh|]|tbb|[b1|t/\|[b3|tbb|[H0|t==>|s1,1|]|tbb|t/\|]|]|[v1|tSUC n|]|]|tgg|s1,2|]|s1,1|tdddd|tdddd|[h4|tccc|t(|[v0|t(|]|]|[o1|s0,2|tx + y|s2,0|t!x.|[h4|tdddd|s2,1|tf|]|s0,2|]|t)
  #|20;5;tdddd|tdddd|s0,2|[b3|s0,1|[v1|s1,2|tf|tbb|t==>|]|t==>|n|]|[b2|s1,0|]|t/\|tx + y|n|t!x.|s2,0|t==>|ta|tx + y|s1,0|[v4|s0,2|[H4|[o0|s2,3|s0,0|ta|s1,0|[h1|[b2|[v4|s1,2|s1,3|n|]|[H1|s1,1|s1,3|tx + y|s0,0|s2,1|t!x.|]|tdddd|s1,1|t==>|]|]|[o2|[o0|s0,3|tgg|t==>|s2,0|s1,1|s1,2|]|t/\|]|]|tbb|[o4|s0,2|s1,3|]|[v4|tx + y|]|]|[v2|[b0|t!x.|tx + y|s2,0|]|[b0|tccc|s1,2|tf|]|teeeeeeee|]|]|t/\|[v3|s1,0|tdddd|s0,1|[b2|[b3|[v2|n|[H0|t==>|s0,2|]|tbb|ta|t!x.|]|teeeeeeee|[b1|[h0|n|[h4|s2,1|s2,1|teeeeeeee|s2,3|s0,3|s1,2|]|s1,1|]|[v1|t/\|[v1|s1,1|s1,2|]|s1,3|t/\|[v2|s0,3|]|ta|]|[o4|tdddd|s2,0|s1,0|]|tSUC n|]|]|]|]|[h2|[o4|[h0|thhhhhhhhhhhhhhhh|t)|]|tbb|teeeeeeee|]|s1,2|s1,1|s1,0|t==>|]
  #|10;5;[h0|t/\|s1,1|tf|s2,2|tf|]|[h0|[H0|[v4|tf|tccc|tx + y|]|s0,3|]|[b0|s1,2|]|[o1|tf|]|tx + y|s1,1|]|s1,2|tdddd|n|tbb|[h0|t(|tdddd|[H3|[o2|t(|tccc|thhhhhhhhhhhhhhhh|s1,2|tbb|teeeeeeee|]|s1,0|[h1|[v2|[H0|[H4|ta|t/\|s1,2|tf|s1,0|teeeeeeee|]|[b3|s2,2|]|t/\|s1,1|tdddd|s1,2|]|s1,1|s0,3|]|[h0|[h4|[v0|s0,2|s0,3|t/\|s1,0|t)|tx + y|]|thhhhhhhhhhhhhhhh|]|[v2|tbb|tf|t(|]|]|[H4|t(|]|s1,0|n|]|s2,3|]|]|[b1|t/\|thhhhhhhhhhhhhhhh|s1,0|s1,3|s1,3|tdddd|]|n|tf|tf|[H3|[b0|s2,3|n|]|s0,2|s1,1|s2,2|]|s2,2|thhhhhhhhhhhhhhhh
  #|10;5;s1,3|tccc|tSUC n|tgg|tccc|[o2|[H1|tdddd|thhhhhhhhhhhhhhhh|s1,3|s2,3|tgg|t==>|]|tSUC n|[H0|tx + y|[H3|tdddd|s2,1|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|s1,2|[H0|[H3|t/\|s0,1|tf|[H0|tbb|thhhhhhhhhhhhhhhh|t(|]|[o1|s2,1|s1,2|t==>|s1,3|t==>|]|]|]|]|[o4|[H2|tSUC n|[o0|[h1|tbb|tccc|s0,1|ta|teeeeeeee|]|s1,0|[o3|tgg|t(|t!x.|s1,2|s0,3|s1,0|]|teeeeeeee|[b2|s1,0|ta|t==>|teeeeeeee|]|[H0|s2,3|tf|s1,2|s0,0|s1,2|]|]|]|n|t!x.|[H3|s2,3|t)|s0,1|[o3|thhhhhhhhhhhhhhhh|n|tSUC n|[b1|t/\|t==>|]|]|]|tx + y|]|s1,3|n|[v2|tx + y|ta|[b0|[H1|s1,0|n|]|]|s0,2|]|]|]|[v4|[o0|[H2|[o3|s1,2|]|[h4|[h0|s1,3|t==>|[v4|ta|s1,2|s1,0|s1,2|s1,0|]|tdddd|[H2|tx + y|s1,1|]|]|]|[b2|t==>|]|]|[o2|[b3|[h0|tbb|]|tbb|tx + y|[h4|s1,0|[v4|s1,1|n|tccc|s1,0|tf|]|]|s1,1|tSUC n|]|[v0|s1,3|tgg|[o2|t==>|]|]|tSUC n|tgg|]|[o3|[v2|[v1|[H4|tx + y|]|s0,3|s0,3|]|[o1|t(|[b2|s1,0|s2,1|]|[o4|s1,3|tx + y|]|[b3|s2,2|tccc|s1,0|ta|s1,2|tbb|]|[h4|s0,3|s1,2|s1,1|]|]|]|s1,1|ta|[v2|s0,0|]|]|tgg|]|tccc|s1,1|[b2|ta|]|s1,3|n|]|[b4|[b3|t(|]|]|tSUC n|[v2|s1,0|]|t/\|[v3|s0,3|s0,2|[b4|t)|t!x.|teeeeeeee|tbb|]|t==>|]|s1,0|s1,2|[v1|t/\|]|s1,0|s1,0|s1,1|s1,3
  #|20;3;t/\|s1,2|thhhhhhhhhhhhhhhh|s1,1|s0,1|teeeeeeee|tgg|t!x.|tSUC n|tccc|s1,3|tgg|s1,3
  #|10;3;[v3|tccc|[H0|s1,0|[v4|[h1|tccc|s2,3|]|s1,1|tSUC n|tdddd|[h0|tccc|[h1|[v4|tdddd|tf|]|t(|]|s1,0|tdddd|[v2|[b4|tSUC n|]|]|[H0|s1,0|]|]|]|s1,0|t)|tccc|]|s2,2|]|tgg|[o2|[v0|t/\|s0,2|thhhhhhhhhhhhhhhh|tx + y|[H2|t!x.|[o0|tdddd|s1,2|]|s2,1|]|[v3|s1,2|tgg|teeeeeeee|tgg|s0,0|n|]|]|]|ta|tf|s2,2|[o4|teeeeeeee|t!x.|]|s1,2|t/\|n|t!x.|[H2|ta|t==>|t!x.|t==>|s1,1|]|[v1|[H3|s1,1|]|]|[H0|tgg|s1,1|]
  #|10;5;[h4|tf|[v3|ta|s1,0|t/\|s1,1|]|teeeeeeee|s0,2|[H0|s0,3|[v4|[o0|s2,0|s1,1|]|s1,0|[H3|[b1|t/\|[H2|t(|s2,0|]|s1,2|]|s0,1|]|]|]|s1,1|]|teeeeeeee|tccc|[H2|[H0|tbb|[H1|t==>|[b1|[o2|[v0|tSUC n|]|[b4|s0,1|s1,0|]|tdddd|t/\|s0,1|s1,2|]|tbb|s1,3|tx + y|s1,0|[H3|s0,2|s1,1|s2,3|thhhhhhhhhhhhhhhh|tgg|]|]|[o2|[H0|t!x.|s1,3|[b3|tgg|s1,1|]|]|[o1|[v1|s0,2|]|s1,2|]|t!x.|teeeeeeee|tdddd|ta|]|[h4|s1,0|]|]|s1,2|s1,3|s1,3|n|]|s2,2|]|t)|tgg|[b2|thhhhhhhhhhhhhhhh|tccc|]|n|[v1|s1,1|[b4|teeeeeeee|n|]|]|s2,0
  #|10;100;[h2|tgg|t(|ta|[v3|s1,3|]|tdddd|]|s1,1|ta|tf|s1,1|tdddd|tdddd|t(|tSUC n|ta|s1,2|s1,2|[o2|tgg|t)|s1,1|s1,0|s1,3|s2,0|]|tccc|s0,3
  #|40;100;tSUC n|[H1|[b4|[h1|ta|[H4|s1,1|teeeeeeee|[o4|[v2|tbb|]|tSUC n|s2,1|teeeeeeee|tf|[o1|t)|t/\|t)|]|]|tf|s0,3|teeeeeeee|]|tccc|]|tdddd|]|ta|s1,3|s0,0|]|tSUC n|s1,1|tgg|tccc|ta|s1,3|tdddd|tSUC n|tbb|ta|t/\|[o1|s1,2|s1,3|]|tgg|[o1|s1,1|[b4|s1,0|]|[b1|[o3|[h1|t(|]|s2,1|[b3|tgg|s2,1|tccc|t)|[h2|tdddd|]|s1,1|]|]|[v4|s1,3|s0,3|tgg|tgg|s0,2|]|s0,3|tdddd|tf|s0,2|]|tbb|]|[v2|[b4|[o3|[v1|s0,2|]|[v3|t/\|[v4|[o4|s2,1|s0,0|s0,0|tbb|]|t==>|]|tccc|]|tdddd|t==>|s2,3|s1,3|]|t(|thhhhhhhhhhhhhhhh|t/\|s1,3|tdddd|]|tgg|tf|[b0|[v0|[b0|s0,3|t==>|t(|[b2|s1,1|teeeeeeee|[b2|s1,3|tf|s1,3|n|s2,2|tgg|]|s0,0|[o1|tccc|s1,0|tdddd|]|]|[v2|t!x.|s2,1|]|tSUC n|]|tSUC n|[b1|[b2|ta|]|]|[H0|[b4|teeeeeeee|s0,3|tSUC n|[o2|s1,3|]|thhhhhhhhhhhhhhhh|]|thhhhhhhhhhhhhhhh|[H4|s1,1|tx + y|[o3|tSUC n|s1,2|]|]|[H0|[o1|t!x.|s0,0|s0,1|tccc|]|tdddd|tSUC n|]|]|]|[o1|[o1|tgg|s1,0|s1,1|s2,2|[b2|tSUC n|[v1|s1,0|tgg|ta|t(|]|t)|teeeeeeee|[v4|tdddd|tx + y|tgg|]|]|]|ta|[b4|t/\|s1,0|[H3|[o0|t)|s1,3|s1,3|]|[h0|teeeeeeee|s2,0|s1,2|tgg|s2,0|s1,3|]|tbb|tSUC n|]|tccc|s1,2|[H3|t/\|[h4|s2,0|]|[o3|t/\|s1,2|s1,1|s1,3|tbb|t!x.|]|[H4|tgg|s1,0|tx + y|]|]|]|t(|[b3|ta|teeeeeeee|teeeeeeee|n|]|t(|]|s0,0|s1,0|]|t/\|[o3|s1,3|[H0|[h4|tbb|ta|tbb|[v2|[o4|s0,0|s1,0|s1,2|s0,1|]|t)|]|t/\|tSUC n|]|[o4|t==>|t==>|tf|]|]|t(|s2,3|tgg|t(|]|]|n|s1,3
  #|20;5;tf|n|[b1|[b0|tSUC n|t)|t)|s1,0|]|]|tccc|t==>|[H1|tf|s1,1|t!x.|tbb|]|tgg|teeeeeeee|s1,1|tgg|tf|[v2|tx + y|s1,1|tSUC n|t)|s1,2|[o1|[H2|[b3|t(|s1,0|[b3|t)|[h4|teeeeeeee|teeeeeeee|s1,2|s1,3|s0,0|]|]|n|tgg|]|s2,2|[h4|[v4|[v2|s1,2|s2,1|tx + y|tbb|s1,1|]|s0,0|s1,3|]|thhhhhhhhhhhhhhhh|[b4|tccc|t(|s1,2|thhhhhhhhhhhhhhhh|]|ta|[b1|[H4|s1,2|s2,1|t!x.|s1,1|thhhhhhhhhhhhhhhh|s1,2|]|tf|s1,3|t!x.|]|]|]|t)|tgg|]|]|s0,3|tccc
  #|78;100;t==>|[o3|t!x.|t==>|tdddd|tgg|[b0|tdddd|n|s1,3|[h1|tccc|ta|]|]|]|t!x.|tccc|ta|s1,3|t==>|t/\|[h0|[o2|tSUC n|]|]|n|ta|s0,3|tgg|t/\|[h1|[b0|[o3|t)|]|s1,0|[b4|[H3|s1,3|[h3|tccc|n|]|tgg|[h1|tgg|ta|s2,2|]|[v2|tbb|[v3|thhhhhhhhhhhhhhhh|s1,3|s1,0|s1,1|s1,2|t!x.|]|]|s1,2|]|thhhhhhhhhhhhhhhh|]|tdddd|t==>|]|s1,0|[v1|tdddd|t!x.|s2,2|t)|[H0|[o0|s0,0|tdddd|]|t!x.|[v1|n|tbb|[v2|s1,0|s1,1|s1,1|s0,1|[v0|s1,3|n|tf|s1,1|t)|s1,0|]|tSUC n|]|]|t/\|[v1|[b3|[o2|s1,2|]|]|[H3|tdddd|[o3|s1,1|s0,0|s2,3|s2,3|t(|]|tf|]|ta|]|]|s0,0|]|tbb|s0,1|[h0|tf|[o4|s0,1|s0,3|]|tx + y|tx + y|]|]|[h3|[H3|tSUC n|t!x.|t/\|[v2|[H4|t==>|s2,0|[b0|tf|s1,3|[H2|tSUC n|thhhhhhhhhhhhhhhh|s1,2|t==>|n|t!x.|]|[h2|tf|s1,2|tbb|]|[v3|s1,1|s1,0|]|]|]|n|tf|ta|]|t)|]|tf|]|s0,1|s1,3
  #|78;100;t(|tSUC n|[o0|[H1|[b0|thhhhhhhhhhhhhhhh|tSUC n|]|[h3|tx + y|tgg|t)|]|[b3|[o4|s0,3|t==>|s0,3|tf|t)|s0,3|]|[o3|[b3|s0,3|t!x.|s0,0|t(|t(|]|]|tSUC n|s1,2|[h0|s1,1|s2,3|[h3|tdddd|]|]|t(|]|]|s2,2|thhhhhhhhhhhhhhhh|[b1|s0,0|ta|ta|tccc|]|t)|]|tSUC n|[v3|s0,1|[H4|s1,0|ta|[h1|s1,3|s0,1|[h2|s1,2|s1,2|t)|tx + y|s1,2|]|s1,1|]|[o4|s0,3|thhhhhhhhhhhhhhhh|s2,2|]|]|]|t(|s1,3|s1,3|t!x.|s0,0|[b3|t==>|t)|s1,2|]|[h4|tx + y|]
  #|20;100;t==>|s1,1|s1,3|tccc|t==>|[h4|tbb|[H0|t/\|[h3|[h1|[H1|[h1|s1,2|s1,2|teeeeeeee|s1,1|]|t/\|s2,0|tx + y|tdddd|s1,1|]|s2,3|tccc|tSUC n|thhhhhhhhhhhhhhhh|]|s2,1|[H4|t==>|n|t!x.|s1,0|tdddd|]|s1,0|ta|[b1|t)|tx + y|[b3|s1,1|tf|tf|s2,1|]|]|]|tx + y|]|s1,1|]|tSUC n|s0,1|[v0|s1,2|teeeeeeee|[H0|tbb|]|s0,0|]|tx + y|tdddd|t==>|s1,0|s2,2
  #|10;100;[o3|tf|tSUC n|t!x.|thhhhhhhhhhhhhhhh|[v4|tf|tgg|]|]|[H1|s0,1|tbb|[o2|n|]|[b3|s1,3|t)|tx + y|t/\|]|[H2|s1,0|]|thhhhhhhhhhhhhhhh|]|[b2|t(|s2,3|s1,3|tgg|[H0|tdddd|[o3|tf|[H3|t)|s1,3|tdddd|s1,3|[H1|s1,0|[H2|tccc|t!x.|tf|s2,0|s1,3|]|]|tccc|]|]|t!x.|t!x.|ta|tSUC n|]|t(|]|[v1|[H3|t!x.|tdddd|[h2|tccc|[b4|[o3|[o4|s1,3|tSUC n|s1,1|tbb|]|]|s1,0|[H1|tdddd|[o4|s0,3|tbb|teeeeeeee|s1,2|s0,1|s0,1|]|tgg|]|[h0|t/\|]|[o0|thhhhhhhhhhhhhhhh|tdddd|[o3|s1,3|]|s2,0|ta|tccc|]|]|s1,2|]|thhhhhhhhhhhhhhhh|s0,3|]|tx + y|s1,2|n|]|t)|tf|s1,2|tx + y|[h3|tf|[h4|[H0|s2,0|t(|tgg|tx + y|thhhhhhhhhhhhhhhh|[H2|[o0|t!x.|teeeeeeee|[v3|s0,1|t!x.|n|]|t==>|]|[h1|s1,2|s1,3|]|]|]|s1,3|]|t/\|tx + y|[h2|[v1|s1,0|tccc|t!x.|[H3|[o1|tf|]|]|t)|s1,2|]|s1,1|t!x.|tgg|]|t)|]|tccc|[H1|s1,0|[b0|[H1|[v4|tSUC n|s0,2|tx + y|tbb|[v0|s1,0|t==>|]|ta|]|]|[v3|[o0|t==>|s1,0|s0,3|]|s1,3|[o3|s1,0|[v4|s2,3|tgg|[h3|s1,0|]|tx + y|]|t==>|tSUC n|s1,2|s2,3|]|tx + y|t!x.|[H3|teeeeeeee|t)|]|]|[o4|s0,2|]|tccc|]|s1,0|[o2|tx + y|[H0|t(|s0,3|tx + y|s1,3|s1,0|t!x.|]|t!x.|s0,3|]|]|s1,0|s1,1|[h2|s2,1|s2,0|]|s1,2|s1,0|tccc|s1,1
  #|78;100;s1,0|tf|t/\|[o0|tf|]|[h0|tgg|[H1|t(|s2,0|n|s0,1|]|s1,0|[b4|t/\|[o1|s1,1|t)|s1,2|]|tf|tbb|t(|]|]|[b0|thhhhhhhhhhhhhhhh|[h0|tdddd|[o4|[H4|tbb|[h2|[H0|s2,1|s1,3|]|s1,3|]|tx + y|[h0|s2,0|s1,1|t(|]|[v2|t(|[h3|s1,0|]|s1,0|[h1|s1,1|s1,2|tf|s1,3|s1,3|tx + y|]|]|]|tf|[b2|s1,2|]|]|tf|[o4|s1,0|s0,3|tbb|[H0|s2,1|]|]|]|s2,0|]|t==>|[H2|[H4|[H4|s1,0|[o3|ta|tx + y|tf|]|]|t)|[h0|thhhhhhhhhhhhhhhh|[o1|t==>|s1,3|t==>|[h3|s1,3|]|[o4|ta|s1,1|[b3|n|s1,0|s1,2|]|[v2|tdddd|s1,1|s1,1|t==>|ta|]|s2,3|[h4|s0,1|s1,2|s2,1|t)|teeeeeeee|]|]|[v1|[v2|t==>|]|[v4|teeeeeeee|s1,1|s0,3|]|s2,1|]|]|]|s1,1|tx + y|]|[v0|tgg|]|tSUC n|t/\|t/\|tSUC n|]|[o0|n|[h3|s1,3|]|[o4|[b4|s1,2|t(|tx + y|t(|]|t/\|[v0|[H3|s2,1|tx + y|[b3|tbb|]|tSUC n|s0,0|t)|]|tSUC n|tgg|[h3|tbb|]|]|s1,0|s1,0|tSUC n|]|tbb|[v0|thhhhhhhhhhhhhhhh|[v4|tccc|teeeeeeee|[v4|t)|s2,0|s1,0|tSUC n|s1,1|]|]|t==>|tSUC n|tx + y|[b1|[b1|tf|]|[h4|[v2|t(|tdddd|[h2|s1,0|tSUC n|]|]|[H4|s1,3|s1,2|tbb|t(|tx + y|n|]|[b4|teeeeeeee|]|tdddd|t!x.|]|]|]|tdddd|]|n|[h4|[b4|[o3|s1,1|n|]|[H4|thhhhhhhhhhhhhhhh|tx + y|[b2|t)|[H0|[h1|s1,0|s0,1|thhhhhhhhhhhhhhhh|teeeeeeee|]|[v1|s1,1|tgg|tf|s0,2|]|s0,0|]|s1,2|tccc|]|s1,1|tx + y|tSUC n|]|tSUC n|[o4|[b4|[H2|[h1|n|s1,1|s1,2|s2,3|s1,0|]|tccc|n|]|[h0|n|[v1|s2,3|]|[b2|s1,3|s1,2|tccc|s0,0|]|[b2|tSUC n|]|]|]|t(|[v0|s0,0|]|t!x.|s2,3|]|tx + y|]|[o0|tccc|tdddd|]|]
  #|78;100;s0,0|s2,0|tdddd|tbb|t==>|[h4|[o2|[v1|thhhhhhhhhhhhhhhh|tx + y|teeeeeeee|t==>|]|s1,2|s1,3|[v0|[o1|tccc|]|tccc|s1,2|s1,0|t==>|]|]|[v3|tccc|[o3|s1,3|s1,2|teeeeeeee|tdddd|n|tf|]|s0,2|ta|teeeeeeee|s1,3|]|t/\|[H1|[H2|tSUC n|[o1|ta|]|s2,1|[v4|[o2|s1,1|tSUC n|s1,2|[b4|t(|]|[o3|s2,2|tx + y|t==>|s0,3|]|]|teeeeeeee|t/\|]|t==>|t)|]|s1,3|[H2|[v0|[H0|[o1|s1,3|s0,1|s1,0|teeeeeeee|s1,3|]|tf|]|tgg|[b1|tgg|tccc|tx + y|[v0|s2,1|tf|tccc|]|s1,2|[h3|s1,1|]|]|tccc|s1,2|s0,1|]|tSUC n|s1,0|]|]|thhhhhhhhhhhhhhhh|]|s2,3|tbb|tccc|tx + y|[v0|ta|[h2|t/\|s1,2|s1,0|[h2|s1,3|tbb|[b2|s2,3|[v1|s1,3|teeeeeeee|s1,1|]|tdddd|t==>|]|tdddd|[v0|tccc|[H0|s1,3|tdddd|]|]|]|]|]|ta|[b4|t!x.|s1,0|n|[b1|[b2|tbb|t/\|s1,1|s0,1|tf|thhhhhhhhhhhhhhhh|]|tf|s0,1|tccc|s0,2|]|[v4|tx + y|tx + y|]|]|s1,1|tx + y|s2,3|tccc|t(|[H3|tgg|tdddd|tf|]|[v2|tbb|teeeeeeee|]
  #|10;100;s2,0|t(|[h2|tccc|[h1|tf|s1,1|]|tf|]|tSUC n|[H2|s2,2|]|[o0|[o3|tgg|]|s1,3|s1,3|[v2|s1,1|t)|thhhhhhhhhhhhhhhh|n|]|]|[v0|t!x.|tSUC n|t)|[v2|tdddd|[o4|[b2|t!x.|s1,3|s1,0|]|[o0|s2,2|t/\|t/\|teeeeeeee|t)|t!x.|]|]|tx + y|]|]|[h0|s1,1|[h4|s1,3|[h0|[o0|s0,2|[o2|tx + y|[o0|teeeeeeee|s1,0|s1,0|s1,0|]|s2,1|s1,1|s1,1|]|tx + y|thhhhhhhhhhhhhhhh|[v2|s1,2|]|[o2|[v4|tccc|t)|t==>|]|teeeeeeee|[v4|t!x.|]|s0,1|]|]|t(|tccc|]|[o3|t)|s1,0|tdddd|s1,2|t==>|tbb|]|s0,3|]|s2,0|tbb|s1,0|tSUC n|]|[v4|t/\|tbb|tccc|s2,3|t/\|]|s1,3|tccc|tSUC n|[v0|[h3|tbb|[b0|s1,0|[v0|s2,2|tdddd|tdddd|]|tdddd|t/\|n|tccc|]|[v4|[v0|ta|t)|[o2|s2,1|tf|]|]|tf|tSUC n|[v0|tx + y|tx + y|s1,2|[h1|t/\|teeeeeeee|t(|s1,2|tgg|]|tgg|tccc|]|tbb|]|]|tbb|]
  #|30;100;tdddd|tgg|s1,1|tgg|[b3|[H1|[H2|s0,1|s1,3|[H0|tccc|tdddd|tf|s2,2|[h1|s1,3|n|tccc|]|]|s0,3|t==>|[H4|[H4|teeeeeeee|[b1|s1,0|]|t==>|s0,2|s1,3|]|t/\|[v2|ta|s1,0|s1,3|s1,1|]|t/\|s2,1|]|]|[v4|s1,3|t)|tdddd|]|s1,3|s1,2|tgg|t/\|]|s2,2|tx + y|tSUC n|]|s1,0|tgg|t)|t!x.|s2,3|[v1|[b2|tgg|t==>|[v0|t/\|]|[h1|[h1|[o4|[H0|t==>|teeeeeeee|t!x.|t/\|]|t/\|s0,3|[h4|tbb|tSUC n|s1,3|tgg|]|s1,2|]|tbb|]|t==>|[v2|s1,2|t)|t(|]|]|]|tx + y|s1,0|t(|t)|[b1|teeeeeeee|[H1|s2,0|t!x.|tdddd|t(|[b2|tdddd|tgg|[H4|teeeeeeee|[o0|s2,1|s1,3|n|]|]|[b3|s1,3|t)|]|]|tdddd|]|s2,0|tccc|tf|]|]|t==>|n
  #|78;3;tccc|[h3|tgg|s1,2|]|t/\|tccc|s1,3|tbb|[b1|n|t)|ta|t)|t!x.|[h3|s1,1|[h4|tdddd|]|]|]|s0,0|t/\|s1,0|ta
  #|78;100;tf|s2,3|[h3|thhhhhhhhhhhhhhhh|[h0|tx + y|[b0|[v3|s1,3|]|[h1|teeeeeeee|s2,3|tx + y|]|]|t/\|s1,2|]|t)|]|s2,3|tf|[o3|s2,0|]|s0,3|t/\
  #|40;100;s1,3|[H2|tdddd|ta|tx + y|[v3|[H3|s1,1|]|tdddd|[h2|tSUC n|t==>|tdddd|tccc|s1,1|tSUC n|]|tx + y|]|[b4|s0,3|[b3|ta|[h4|teeeeeeee|s1,2|[b1|s2,2|[H4|s1,2|]|t)|s1,2|[b2|t(|tgg|teeeeeeee|tbb|tgg|]|]|tccc|]|s1,2|t/\|]|tx + y|s1,3|[b2|[o3|tgg|thhhhhhhhhhhhhhhh|tf|tSUC n|]|t==>|t(|]|s0,0|]|t/\|]|[H2|s2,2|t)|tdddd|s1,0|[o4|s1,0|tbb|]|tccc|]|t==>|t==>|t!x.|s1,1|thhhhhhhhhhhhhhhh
  #|10;100;tccc|[H3|t(|]|[b4|t!x.|tgg|s0,2|[H4|tgg|tx + y|]|t)|[h0|s0,0|[b3|[H0|s1,3|[h1|n|tdddd|t(|s1,2|t(|]|t!x.|]|t!x.|]|[v0|teeeeeeee|tbb|s0,1|tdddd|]|[v4|n|s1,2|tdddd|t(|]|tSUC n|]|]|tgg|thhhhhhhhhhhhhhhh|[h1|tccc|teeeeeeee|tgg|s1,3|]|[b3|tx + y|]|t)|[h0|[h1|tf|s0,0|n|s1,3|ta|]|s1,1|[H0|tgg|]|[h1|t!x.|t/\|]|s0,3|tdddd|]|s0,2
  #|20;100;s1,3|[H0|[o3|t)|[b4|tx + y|[h0|[h0|tf|s1,0|]|[b2|s1,2|teeeeeeee|[h2|n|s1,0|s1,2|]|tccc|t)|]|]|ta|]|tbb|ta|tx + y|s0,0|]|tgg|tbb|t==>|s0,2|[o0|t)|t!x.|]|]|s0,0|thhhhhhhhhhhhhhhh|[v0|[H0|tccc|s0,1|s1,3|]|t==>|]|tgg|s1,1|[o2|[h4|s1,3|teeeeeeee|[v4|[v1|tccc|thhhhhhhhhhhhhhhh|s0,1|s1,0|[o4|s1,0|[b0|s1,2|t)|tgg|t==>|ta|]|teeeeeeee|[h2|n|s2,0|]|t(|]|tf|]|[b2|teeeeeeee|[b1|s2,1|tf|tx + y|]|t)|]|s1,2|]|[H3|tSUC n|[o0|s0,0|s1,3|s1,2|tccc|tf|]|]|]|s0,2|s2,0|[v1|s0,0|s2,3|]|tf|]|thhhhhhhhhhhhhhhh|s1,3|n|tf|t(|t==>|s1,0
  #|20;3;thhhhhhhhhhhhhhhh|s2,0|s1,2|teeeeeeee|t(|[H2|[v2|tSUC n|tSUC n|t!x.|[b1|[v1|[h4|s1,1|t!x.|tSUC n|[o1|s1,3|]|[o3|s1,2|s1,2|s1,0|]|]|[H2|[o2|t/\|s0,1|]|]|[b1|tbb|s1,1|[o1|t==>|tbb|s2,1|s1,1|tf|]|s0,0|tx + y|]|]|t(|tgg|s1,0|]|s1,0|]|[h1|ta|s1,1|]|s0,3|t)|]|tbb|[h1|tSUC n|s1,0|[H3|[h4|s2,3|t(|tx + y|[b0|[h0|t/\|s1,1|]|[v4|[H0|s1,0|tSUC n|s0,1|s2,3|]|tdddd|[H4|s1,0|t)|tdddd|ta|]|s2,0|t(|]|[b1|s2,2|thhhhhhhhhhhhhhhh|t!x.|]|[H0|[v4|s2,1|]|]|[v2|ta|[v2|s1,3|tdddd|s1,3|tbb|s1,3|]|]|]|]|]|[v0|s1,2|s1,0|tbb|]|tx + y|t)|]|[b0|s1,1|t)|[v2|s2,3|[v0|[H4|ta|t(|tf|n|]|tSUC n|tccc|]|s1,3|]|[b2|teeeeeeee|tf|tbb|thhhhhhhhhhhhhhhh|]|ta|]|t==>|s0,1|s0,1|s0,0|t==>
  #|20;3;[H1|[v0|[o4|s0,3|tbb|]|]|ta|[v1|tf|[v0|t)|]|s2,2|s1,1|]|thhhhhhhhhhhhhhhh|s2,0|]|s0,2|s1,0|ta|[h4|s2,0|tbb|[o1|s2,0|[b4|thhhhhhhhhhhhhhhh|]|t/\|n|s1,1|]|thhhhhhhhhhhhhhhh|s2,1|n|]|[v1|s0,3|[o4|s1,0|]|s2,0|t/\|[h3|[b0|[h3|s0,2|[v1|[b3|s0,0|s0,0|s1,1|t/\|]|thhhhhhhhhhhhhhhh|]|[h4|tf|tx + y|[H2|s1,0|]|t/\|]|s1,2|s1,2|]|[h1|[H1|tgg|[v1|s1,2|s2,1|s1,2|s0,3|s2,0|s1,3|]|]|s1,2|[H2|[h0|s2,0|s1,2|s2,0|tdddd|tf|]|s1,0|tccc|[b2|s0,0|s2,0|s1,2|]|s1,1|]|[v4|tdddd|t!x.|ta|]|s1,0|tdddd|]|[o1|t)|[b4|t)|t/\|s0,1|s1,3|]|]|s1,0|]|s2,1|tx + y|t!x.|s2,1|]|]|t==>|[v3|tbb|t(|]|teeeeeeee|tdddd|[h1|s1,1|tSUC n|ta|s1,0|s1,2|s0,3|]|[o4|[H2|tccc|thhhhhhhhhhhhhhhh|[h4|tccc|ta|[o4|n|]|n|]|]|[H4|[v2|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|tf|[h0|[o0|s1,3|t==>|s1,2|s1,2|t!x.|s1,3|]|t!x.|]|[h1|tdddd|t/\|tf|]|s2,2|]|teeeeeeee|[h0|n|[v1|t!x.|s2,0|]|[b4|t(|]|s0,1|[H0|ta|[h3|s1,2|s1,0|[b3|tdddd|s1,2|]|t)|n|tdddd|]|tgg|[H0|s0,1|tdddd|s0,3|s0,2|[o0|n|s1,0|]|]|[h3|ta|[b0|s1,3|t(|tf|s0,3|s1,1|t==>|]|]|]|tSUC n|]|n|s1,0|s1,2|]|[v1|[h4|[o0|s2,0|t/\|tf|t(|[b1|s1,2|[v0|s1,2|t!x.|tf|s1,3|t)|]|[h3|tdddd|t==>|s1,2|s1,0|tdddd|]|s1,1|[h4|teeeeeeee|tgg|tdddd|]|]|[h2|[h1|s0,2|s1,2|s1,3|]|tbb|thhhhhhhhhhhhhhhh|]|]|[o1|[o0|[v3|s1,2|]|n|[H1|s1,1|s1,0|s0,0|s0,0|]|]|tgg|tf|[o1|tdddd|[b2|tdddd|ta|]|t(|t==>|]|s2,2|]|n|s2,3|[H4|s1,0|[v1|t==>|[b2|t(|s0,1|teeeeeeee|]|[H0|s2,1|]|]|t(|[o1|[h0|tdddd|]|[b2|s1,1|s1,0|s2,1|]|tx + y|]|t!x.|]|]|[h2|tbb|s1,0|s0,1|[o3|tx + y|tbb|teeeeeeee|s0,0|[b1|[v4|s1,0|t/\|t!x.|]|]|t==>|]|]|s0,0|[o1|t)|s1,3|[v0|tf|[o1|tdddd|tdddd|]|s1,1|[h4|tgg|tx + y|]|[H2|t(|t==>|[o4|t/\|tccc|s0,3|s1,0|s1,0|]|]|]|s0,2|]|t(|teeeeeeee|]|tf|[H4|[H1|[b4|t)|]|[o2|t!x.|[v0|ta|s0,0|s0,3|]|s1,2|[h0|tgg|tf|[h4|s1,3|]|t)|s0,3|s0,0|]|t)|s1,3|]|]|tccc|s1,1|[o2|s1,3|t/\|]|]|]|[H3|tf|thhhhhhhhhhhhhhhh|tSUC n|s1,3|]|s0,0
  #|78;100;[v3|tf|thhhhhhhhhhhhhhhh|tdddd|s1,3|]|t==>|s0,3|t)|t(|t/\|[o2|s1,0|[o1|tf|]|[b3|[v1|s1,3|teeeeeeee|tSUC n|[b2|[b3|s2,2|tbb|teeeeeeee|]|[o0|[v0|n|]|]|tSUC n|s0,2|s0,2|]|[v1|t/\|[b1|tf|n|[h1|s1,1|s1,2|s2,3|]|s2,1|teeeeeeee|tbb|]|]|]|t/\|]|t==>|]|s0,3|s0,1|n|s1,0|tccc|s1,2|teeeeeeee|s1,1|[o2|[H3|[H0|tf|s1,3|tf|t/\|]|[H4|[b1|t==>|t)|]|tSUC n|[b2|thhhhhhhhhhhhhhhh|t!x.|t)|s1,0|s0,0|]|]|[b2|s1,2|s2,0|]|n|s0,1|n|]|s2,1|tf|t)|[b1|tccc|t)|[b3|s1,3|tx + y|s2,1|t)|tx + y|[H3|s1,3|[b1|ta|tccc|]|]|]|s1,0|]|[h2|[b3|tgg|teeeeeeee|[v4|[o2|s1,0|]|tgg|[o3|teeeeeeee|s1,1|]|]|thhhhhhhhhhhhhhhh|]|ta|]|]|[h4|[h4|tccc|s1,2|s1,3|s1,2|tf|s1,0|]|tSUC n|[o3|t==>|s0,0|t)|t/\|]|[v3|tf|s1,0|thhhhhhhhhhhhhhhh|]|[v0|s1,3|teeeeeeee|s1,0|t==>|]|[H3|tccc|]|]|n|tgg|s0,3
  #|10;3;s0,3|tccc|s1,0|t==>|tdddd|[o2|thhhhhhhhhhhhhhhh|]|tccc|[H3|[h1|s1,3|t(|]|s2,2|]|[v3|[v3|[v4|s2,3|s1,0|]|tx + y|[o4|t(|[o2|thhhhhhhhhhhhhhhh|[b4|tdddd|[b2|s1,1|s0,2|]|s1,3|s2,0|[o4|t(|tccc|t(|s1,1|s2,2|]|teeeeeeee|]|tdddd|s1,2|[H0|s2,2|s1,3|tf|]|]|]|]|]|tf|[b4|tgg|thhhhhhhhhhhhhhhh|[v1|[H0|tbb|]|]|[v4|teeeeeeee|]|[H3|[o1|t!x.|[h0|teeeeeeee|t)|ta|tx + y|]|ta|s1,3|s0,2|]|t)|tf|tgg|tbb|teeeeeeee|]|[v1|tf|[H1|tdddd|[h3|s1,2|[v0|tbb|s1,1|[H0|s1,0|s1,2|s1,1|tSUC n|teeeeeeee|]|]|s0,2|[H1|tdddd|[v4|tSUC n|t)|s1,2|t!x.|]|tf|s1,0|s2,1|]|ta|t!x.|]|[b1|tx + y|[v2|ta|]|tx + y|[h2|t==>|s1,3|[v2|n|s1,1|s1,0|s0,0|s1,2|]|s1,1|]|s1,1|]|t(|]|tbb|]|]|[b3|tx + y|tx + y|s0,2|t)|s2,3|t)|]|tgg|s0,1|[o2|tccc|t/\|[H0|[h0|thhhhhhhhhhhhhhhh|s2,3|]|[o2|[H4|s1,2|[o4|s2,3|s1,0|]|t==>|]|[v1|[v1|s1,3|t==>|tSUC n|t)|[b4|t!x.|s1,2|s1,2|]|]|tf|tgg|tdddd|]|s0,1|[v3|tccc|s0,3|[h4|tdddd|thhhhhhhhhhhhhhhh|s2,1|]|]|tgg|[v2|s2,1|tbb|]|]|[H3|tdddd|t==>|]|[o1|[b3|ta|]|t!x.|[v3|[v4|s0,3|teeeeeeee|s1,1|tbb|]|t(|[b0|[H2|s1,3|]|[b0|tgg|s1,1|s2,2|tbb|]|s1,3|n|]|s1,2|[h0|tbb|s1,0|s1,1|t==>|t==>|n|]|[o2|s1,3|s1,3|tx + y|tx + y|]|]|t!x.|[h4|[h1|[b4|t(|s1,0|s2,2|]|[b1|t!x.|s1,0|]|t)|tgg|[v4|ta|]|tdddd|]|[v4|s2,1|[b0|s0,0|]|t!x.|tgg|]|t==>|]|t(|]|t/\|]|n|]
  #|78;100;tdddd|tbb|tgg|[h3|tgg|thhhhhhhhhhhhhhhh|tgg|[v2|s2,3|[h4|thhhhhhhhhhhhhhhh|[v0|thhhhhhhhhhhhhhhh|s2,1|thhhhhhhhhhhhhhhh|s1,2|tccc|]|t)|]|[v2|s1,3|tdddd|s1,1|]|[v4|[o0|[b0|s2,0|tf|s1,2|]|[o2|ta|]|s1,2|]|]|]|t!x.|[o1|s1,2|t!x.|]|]|s1,3|[v4|[o3|tccc|tbb|t/\|]|]|s1,0|tx + y|tf|[h0|tSUC n|s1,1|s2,3|[H1|s0,3|n|tbb|tf|]|s1,3|teeeeeeee|]|s2,1|t)|t(|t/\|s1,1|s2,3|tf|t(|[o2|s1,1|ta|s1,0|[b4|tf|s2,2|[v0|t)|tbb|[v1|s0,0|s0,1|s2,1|t==>|s1,1|tgg|]|]|]|[h3|[H0|s0,0|tccc|s1,1|t!x.|tbb|]|[h3|[v1|t(|s1,3|s2,0|t==>|tf|]|tccc|]|[h0|n|tx + y|]|n|]|]
  #|10;100;ta|tf|[v1|[o2|s0,0|tf|[H3|tccc|[H4|[H4|[H0|t(|s1,3|s0,2|s0,3|s1,1|t!x.|]|s1,2|tgg|t)|]|t)|[h4|tx + y|t)|ta|s1,2|s2,2|[b0|s0,1|s1,0|tSUC n|s2,1|s1,0|s1,2|]|]|tf|n|]|t(|]|[h3|s1,1|s1,1|[H2|[v2|s1,1|s0,2|n|[h3|s1,2|]|[o3|t==>|s1,1|s1,3|thhhhhhhhhhhhhhhh|]|]|t!x.|[v0|[v1|s1,0|s1,2|]|[H0|s0,1|s1,1|t!x.|t!x.|s0,3|tgg|]|tdddd|[v4|t/\|]|]|n|]|]|t(|[h2|t(|t!x.|t)|s1,3|]|]|s0,0|tSUC n|t)|]|s1,3|tccc|tf|[H3|[o2|t!x.|tf|]|t==>|teeeeeeee|]|s2,1|tx + y
  #|78;100;s1,0|teeeeeeee|s1,0|n|[o4|tbb|tx + y|[v2|tdddd|tgg|s0,1|[h2|s2,0|[b3|tbb|thhhhhhhhhhhhhhhh|s0,3|]|teeeeeeee|s2,1|]|tf|]|t)|[h1|tSUC n|n|s1,2|s1,2|t==>|]|tSUC n|]|tx + y|[b4|s1,1|thhhhhhhhhhhhhhhh|s1,3|]|s0,2|thhhhhhhhhhhhhhhh|[b3|[b2|s1,2|]|tx + y|]|s1,3|tx + y
  #|78;100;thhhhhhhhhhhhhhhh|[b3|[v1|teeeeeeee|]|tx + y|ta|t/\|n|tdddd|]|[o0|[H2|s1,2|thhhhhhhhhhhhhhhh|[b0|[h0|t/\|]|s2,1|[H3|[b2|tSUC n|s2,3|tdddd|s1,0|tx + y|]|[b0|tbb|s1,2|t(|[H0|s1,2|s0,0|s2,0|tdddd|]|s1,2|[v1|s2,1|s1,1|t)|]|]|s1,0|t(|ta|]|tx + y|[H2|tf|[v3|[b3|s1,2|s1,3|thhhhhhhhhhhhhhhh|s1,0|tgg|]|tbb|s1,2|t)|s1,3|[b2|s2,2|t!x.|]|]|n|]|]|[H3|[v0|s0,0|teeeeeeee|tbb|]|s1,0|]|]|s0,3|tgg|]|ta|t(|s1,2|t!x.|n|s1,0|[v1|s0,0|thhhhhhhhhhhhhhhh|]|t==>|tf|s1,0|tgg
  #|20;3;s1,3|[o2|[b1|s1,2|[o2|s2,3|[o4|[v1|[b2|s1,3|s1,0|s1,2|s2,1|]|s2,3|[h1|s1,2|tdddd|tf|s1,0|]|t)|s1,3|[h3|n|s1,0|]|]|teeeeeeee|s1,1|tf|t(|]|teeeeeeee|[v1|t==>|s2,3|s1,1|s0,2|]|]|]|]|tSUC n|[v1|s1,0|s0,1|[v4|tbb|tf|s2,3|s1,2|]|tgg|]|tgg|s0,1|[o0|s2,3|s2,2|s1,0|s1,0|]|t(|[H2|[v1|s1,0|s1,0|tccc|s1,1|[h3|t/\|tccc|]|]|s1,1|[v1|[v1|tgg|]|[h4|[o3|[H4|[o3|s2,1|t)|t(|tccc|s0,1|]|[v0|s1,3|n|]|s2,0|tccc|[v3|t(|t)|s2,3|s1,0|t(|]|]|[H1|[b1|s1,0|ta|thhhhhhhhhhhhhhhh|s1,0|tdddd|]|[H1|tccc|]|tf|s1,1|]|]|t==>|]|tccc|]|tf|]|[v2|[v2|s1,0|t(|]|t/\|t/\|[h2|n|tf|]|]|s1,3|t)|s2,1|tdddd|tbb|t/\|s1,2|[o3|[h4|ta|s1,2|t!x.|[H4|[v1|teeeeeeee|[b4|tccc|s1,3|n|]|]|tdddd|[v3|t!x.|]|]|]|s1,1|]|[o1|tdddd|t)|[v2|tx + y|tx + y|[h1|s2,3|[h3|tSUC n|[v1|n|]|tbb|t(|]|s1,0|[h0|[o2|tx + y|ta|]|[H2|s1,2|[v4|s1,3|s0,3|tbb|]|s1,1|[o1|t(|s1,2|s0,3|]|tx + y|]|s2,2|t==>|t(|]|]|teeeeeeee|[b3|[h1|tdddd|thhhhhhhhhhhhhhhh|s2,1|teeeeeeee|]|tccc|[v3|tbb|s1,1|s1,1|]|n|t/\|teeeeeeee|]|s2,2|]|s1,2|tccc|[b3|thhhhhhhhhhhhhhhh|[o2|[H0|s1,1|[H3|[h4|s0,0|s0,2|s1,3|tf|tgg|t!x.|]|tgg|s1,2|tx + y|]|tdddd|[b2|s1,3|[H3|s1,2|tSUC n|]|]|]|[o3|s1,2|]|s1,1|t/\|n|]|s1,3|[o3|s2,2|n|tbb|tSUC n|tx + y|thhhhhhhhhhhhhhhh|]|tdddd|s0,3|]|]|[b1|thhhhhhhhhhhhhhhh|ta|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]
  #|20;5;[o0|n|s1,3|[h3|s1,0|tdddd|]|s1,2|[h3|[h0|t==>|[b0|s1,0|s1,0|s1,1|t)|tbb|s1,0|]|tccc|s0,3|]|[H0|[H2|[h2|t)|[h2|tdddd|t/\|s1,0|]|]|[H1|[b1|tbb|teeeeeeee|s1,1|s1,0|teeeeeeee|]|s1,3|[H3|tdddd|tbb|s1,1|s1,2|s1,3|s1,0|]|[h4|tbb|s1,0|]|t/\|tx + y|]|[h3|tgg|]|]|s2,0|tgg|]|t!x.|tdddd|[v1|tdddd|s1,0|tccc|t==>|tSUC n|]|]|[v4|[H4|t/\|ta|tgg|t)|[b2|t/\|[o0|t)|teeeeeeee|tSUC n|]|]|]|[b4|[b3|s0,0|[v2|[o0|ta|]|s1,0|ta|t(|]|n|[h1|[H3|t(|]|s0,0|]|s1,2|tx + y|]|[b0|s1,0|tgg|t/\|]|[H1|s1,1|]|s1,3|t/\|]|n|tx + y|]|]|t!x.|tgg|[b1|ta|[o4|t/\|tf|[b3|tbb|thhhhhhhhhhhhhhhh|t==>|]|[h0|[H0|tbb|[H3|s1,3|tSUC n|s1,1|t!x.|[h4|s1,2|n|teeeeeeee|s1,1|s0,1|tf|]|]|tccc|t)|]|s0,2|]|[H4|[h4|tccc|teeeeeeee|t==>|[o4|[h2|s2,1|t==>|ta|s1,0|tgg|n|]|s1,2|thhhhhhhhhhhhhhhh|[v1|s1,1|n|s0,1|s1,2|]|]|]|s0,1|thhhhhhhhhhhhhhhh|tf|[H3|teeeeeeee|s1,3|[o0|[H2|t)|tdddd|s0,1|]|]|s1,3|s2,0|s1,3|]|]|[b4|[v4|t==>|s2,1|]|[b0|ta|tccc|]|[h1|[o2|tccc|tbb|[v2|tgg|tbb|s1,0|t!x.|s1,3|s2,3|]|]|tx + y|]|]|]|t/\|]|t!x.|ta|[v4|teeeeeeee|thhhhhhhhhhhhhhhh|]|n|tx + y|t!x.|[b1|s1,2|[o4|[o2|s2,0|thhhhhhhhhhhhhhhh|]|ta|teeeeeeee|s1,0|]|s1,3|]|[o1|n|]
  #|40;5;s0,0|tf|tdddd|[h0|s1,0|]|[o3|[h4|[o4|s1,1|[v4|s1,2|[b3|[v3|s1,1|s2,1|]|tbb|t==>|]|[o2|s0,1|s1,1|]|s1,1|]|t)|s1,2|]|s1,1|tSUC n|n|s1,0|ta|]|[b3|tbb|[o1|tf|s0,0|]|]|t/\|]|tdddd|s2,3|t(|t)|[h3|t)|]|s1,0|tSUC n|[h0|s1,0|t!x.|s2,3|tbb|tccc|]|s1,3|tf|[b4|t/\|[h4|[H0|[h3|s1,2|tgg|[h1|[H2|s1,0|]|]|]|[h2|s1,3|[o3|s1,3|[b4|s0,0|s1,1|tx + y|tdddd|t!x.|]|[H3|teeeeeeee|tx + y|s2,1|s1,0|tdddd|s0,0|]|]|s1,1|teeeeeeee|ta|t/\|]|tccc|s1,2|[o3|tbb|s1,3|[H4|tgg|s1,2|[h0|tx + y|n|tgg|thhhhhhhhhhhhhhhh|]|s2,2|s1,2|]|s1,0|]|]|]|[v3|[b3|s0,1|[b1|t==>|s1,0|]|s1,0|s1,3|tbb|n|]|tf|]|]
  #|78;5;tccc|[h3|tx + y|[b2|[b2|tSUC n|]|[b2|s1,1|]|t)|[h2|teeeeeeee|[H1|t/\|s1,2|]|]|[h4|t/\|[b4|thhhhhhhhhhhhhhhh|t/\|[b1|s2,3|[o1|tbb|s1,2|s0,1|]|ta|s1,1|]|]|]|]|tx + y|]|tSUC n|s1,3|t)|ta|[h4|s1,1|tf|]|s2,1|t/\|n|s1,2
  #|20;100;tdddd|s0,0|tccc|[b0|s1,0|s1,2|[b2|tbb|t(|t/\|]|thhhhhhhhhhhhhhhh|tSUC n|[h3|tdddd|s1,2|tbb|]|]|t/\|[o2|[v3|t==>|[o3|[b4|s1,3|tSUC n|t(|[v4|s1,2|]|s1,0|[b4|[b2|s1,1|s2,3|s0,0|tbb|tgg|]|tSUC n|[v4|tccc|s1,3|t!x.|s2,1|s2,1|s1,3|]|s1,0|tf|s0,2|]|]|t==>|t(|]|[b1|thhhhhhhhhhhhhhhh|]|[o0|[h0|tx + y|]|s1,2|]|t/\|]|ta|[H3|[b2|s1,2|s2,1|s2,3|t==>|t==>|s0,3|]|[b2|[h2|s1,0|[b1|t==>|[h4|s0,3|s1,0|tccc|s2,2|t(|s2,3|]|n|]|ta|s2,2|t)|[h4|[o4|t/\|s2,0|tbb|ta|]|tSUC n|s0,1|]|]|]|[v0|s0,1|s1,0|[v0|[b2|s1,0|n|t!x.|t)|s0,2|]|]|t)|]|s2,1|t)|s2,0|]|n|]|s1,3|t!x.|s1,0|s1,2|[v4|s2,2|]|tSUC n|[o3|s2,3|]|tSUC n|s1,1|thhhhhhhhhhhhhhhh|[H4|s1,1|s1,1|tdddd|[H2|s1,3|s1,3|s1,3|teeeeeeee|s1,1|]|t!x.|t/\|]
  #|10;100;ta|[v0|[h1|s0,3|n|t(|tbb|]|t)|]|[v3|s1,3|[b0|tbb|tSUC n|[b3|[o2|t!x.|t!x.|tf|s1,1|[v4|s1,0|[H1|teeeeeeee|tx + y|s1,0|s1,1|s2,0|]|s1,1|[v3|s0,2|ta|tf|s0,3|s1,3|]|]|]|t(|teeeeeeee|]|[H0|s1,1|s1,0|]|[v4|[v0|ta|s0,3|tf|[b4|[h3|tSUC n|tSUC n|s1,0|]|[b2|s1,2|s1,0|thhhhhhhhhhhhhhhh|t==>|s1,3|]|]|s1,3|[h4|s1,1|t(|t!x.|t)|tx + y|thhhhhhhhhhhhhhhh|]|]|t/\|t/\|ta|]|[o3|[H0|t!x.|t==>|thhhhhhhhhhhhhhhh|[b0|[H0|s1,3|tbb|t!x.|s1,3|t==>|s0,2|]|]|]|[o2|[b0|s1,0|tbb|s1,2|tSUC n|]|[b1|[v2|s2,1|]|[h2|t!x.|tbb|t(|s1,3|s1,2|tx + y|]|[v0|tbb|tdddd|]|t/\|[H2|s1,3|t==>|s1,0|]|]|ta|[o3|tf|ta|[o4|teeeeeeee|t==>|s0,0|s0,0|s1,0|thhhhhhhhhhhhhhhh|]|]|s1,1|[o1|t==>|ta|t/\|[b4|t!x.|s1,2|t(|s1,3|]|t==>|tgg|]|]|]|]|]|[h4|tx + y|[h3|s1,0|s1,0|s0,0|[v4|[b0|[h2|s1,0|t!x.|[v2|s1,0|s1,2|tbb|thhhhhhhhhhhhhhhh|s1,1|]|[o0|t==>|tccc|s1,2|teeeeeeee|s0,1|t)|]|]|s1,0|[o3|tgg|t==>|tSUC n|s1,1|]|[H2|t(|ta|]|]|s1,2|t)|s1,2|s1,2|]|]|thhhhhhhhhhhhhhhh|[H0|s0,3|teeeeeeee|s1,2|s1,3|]|[v2|tSUC n|tSUC n|s1,3|t==>|[o3|s0,3|t)|t(|]|s2,1|]|t==>|]|ta|tSUC n|[H1|s0,1|s2,1|ta|]|s0,1
  #|10;5;[o3|[b0|s1,0|[h3|tbb|[b3|tSUC n|ta|[H3|teeeeeeee|tSUC n|]|[o1|t)|]|t)|]|s1,2|[H1|s1,0|t==>|]|s1,3|s1,0|]|[b2|t(|s1,1|[v4|s1,1|[v1|s2,1|tbb|[b2|s1,0|s1,1|tx + y|s1,2|s2,3|]|]|s1,3|teeeeeeee|]|s0,0|s1,3|]|tgg|tf|]|s0,3|t(|]|s1,3|s0,0|s1,3|tgg|[H3|[h3|t==>|s2,0|n|tbb|[o0|s1,2|[h0|tdddd|tx + y|s1,1|]|[H2|[o4|[b1|s1,2|tccc|s0,1|]|s2,3|t)|t/\|tf|s1,0|]|t/\|]|]|[h0|s1,1|[v2|s2,0|[b4|[o2|t)|t/\|s2,2|t)|]|t)|]|s2,3|]|teeeeeeee|s1,2|s1,0|]|]|[v1|[o2|s0,1|]|ta|t==>|]|s1,0|t==>|s0,2|]|s0,3|tx + y|[o2|s1,1|tbb|]|tdddd|s1,0|teeeeeeee|[v1|tccc|[o2|t/\|tccc|s1,2|[b3|[o3|t(|s2,2|t(|t(|]|s2,3|teeeeeeee|]|t(|]|n|n|]|t!x.|s2,0|[b4|t!x.|s1,3|tSUC n|s1,0|tbb|]|n
  #|10;5;t!x.|t)|s1,2|[H2|teeeeeeee|tbb|[o2|s2,2|s2,1|[v1|s1,1|thhhhhhhhhhhhhhhh|[b2|tdddd|ta|tdddd|]|t(|s1,3|tgg|]|s1,2|]|tccc|t==>|]|[H2|[v3|[o4|tbb|s1,2|[o3|[v4|[h3|s1,3|t(|tccc|]|[h4|tx + y|t/\|s1,2|]|]|s1,1|[H2|[o3|ta|ta|n|s0,1|t==>|]|]|t/\|t(|]|]|[v1|t(|[H1|s1,3|[h2|thhhhhhhhhhhhhhhh|s2,2|s2,2|t/\|s1,2|s2,0|]|[v2|t==>|[H0|s1,2|t(|s1,1|]|]|tdddd|[h3|s1,3|s1,3|]|s0,1|]|]|[h2|teeeeeeee|s1,1|]|s0,3|]|[v3|tccc|tx + y|thhhhhhhhhhhhhhhh|[v4|t(|t(|]|[h3|ta|]|[H1|[h0|[b1|s1,3|[h3|s2,0|n|tf|]|t)|tSUC n|[h1|s0,3|]|[H1|s1,1|s1,3|]|]|teeeeeeee|t(|[b2|tdddd|s1,2|]|t==>|s1,2|]|]|]|thhhhhhhhhhhhhhhh|]|tx + y|tbb|s1,2|tbb|s1,3|s1,3|[v2|s1,3|ta|[h3|[b4|s2,0|]|t!x.|]|[h1|s1,3|tccc|teeeeeeee|teeeeeeee|tbb|n|]|[h2|t(|tf|[o3|[h0|t)|[b3|tf|t!x.|s0,2|tf|]|n|s1,1|]|s1,2|]|s1,3|s1,0|]|]|s1,2|ta|[v0|s2,1|thhhhhhhhhhhhhhhh|]|tSUC n|tdddd
  #|40;100;s2,1|[o1|[H2|[H2|s2,2|s0,1|t!x.|t(|s1,0|tx + y|]|[h2|thhhhhhhhhhhhhhhh|]|]|t)|t!x.|[o3|s1,0|n|tccc|s1,1|ta|]|]|[h4|t==>|]|tf|tf|s1,1|tccc|[b4|t)|tdddd|tdddd|]|s1,2|s1,3|tbb|tx + y|n|[o2|s0,1|tgg|]|s1,0
  #|78;100;t/\|tSUC n|t(|tgg|s1,0|t/\|s1,2|teeeeeeee|tSUC n|t/\|s1,0|thhhhhhhhhhhhhhhh
  #|10;100;n|t/\|[v4|t==>|t(|[h0|[o0|n|t/\|s2,2|[v1|t/\|s1,3|s1,1|thhhhhhhhhhhhhhhh|[h4|[h4|tgg|ta|tf|s1,1|tdddd|teeeeeeee|]|t(|]|ta|]|[v3|ta|[b2|[v4|s1,3|thhhhhhhhhhhhhhhh|tx + y|]|]|[v2|[h3|tgg|]|]|[v0|tgg|[b0|s2,1|tbb|tdddd|thhhhhhhhhhhhhhhh|]|s2,1|]|]|]|s1,2|t!x.|tSUC n|]|]|tx + y|s1,0|tccc|s2,1|n
  #|30;3;s1,3|s2,1|tbb|ta|[v0|tgg|[o4|ta|tgg|[H2|t(|[b2|[h2|[o4|tx + y|s1,3|]|tx + y|s2,1|]|[v3|[v3|s1,3|]|s2,3|t(|[v0|s1,0|tccc|t==>|s1,0|ta|s2,0|]|]|tSUC n|t/\|]|]|s2,2|[h3|s2,1|s1,2|[H3|[o0|s1,3|]|[H1|[b4|s1,1|s2,1|ta|]|]|tSUC n|s1,1|[o0|s1,0|[H2|s1,1|t)|s1,1|]|t/\|[o4|teeeeeeee|tx + y|s0,2|s2,0|]|tccc|s1,0|]|]|[h0|s1,2|s1,0|]|]|[H4|t!x.|s1,3|]|]|s0,2|[v3|teeeeeeee|teeeeeeee|]|]|s1,1|s2,1|n|t(|s2,0|tgg|t/\|[h4|n|s0,1|tccc|]|t==>|s1,3|tdddd
  #|78;5;s0,0|t/\|ta|[b0|s0,2|tSUC n|t)|t==>|[b0|s2,2|s1,2|tSUC n|s1,2|s1,1|tx + y|]|]|t==>|tSUC n|s1,3|t(|t(|ta|[o4|tf|]
  #|78;100;tgg|[o3|[H0|s2,3|[b1|t/\|ta|[o2|tSUC n|thhhhhhhhhhhhhhhh|]|teeeeeeee|tf|s1,0|]|[H3|teeeeeeee|[v0|t/\|s1,3|s1,0|t!x.|]|t)|]|]|s1,3|[v1|teeeeeeee|[v0|[b0|s0,3|s0,2|tx + y|[b0|t!x.|s1,0|tccc|]|t/\|thhhhhhhhhhhhhhhh|]|tSUC n|s1,2|[o3|tSUC n|[H1|s1,3|t(|tdddd|t!x.|]|[h4|t==>|t)|tdddd|[b3|s1,1|t/\|tdddd|t==>|]|tgg|]|]|tx + y|s1,2|]|]|t==>|ta|s1,3|]|s1,2|[b0|s1,0|s1,0|[b2|[b0|tbb|]|tbb|]|[b2|[H2|t(|tSUC n|]|tgg|[H0|s1,0|[H1|[H3|s2,3|s1,2|thhhhhhhhhhhhhhhh|s1,3|t)|]|]|t(|s1,0|]|]|s1,2|]|[o1|tx + y|[H3|[o0|t==>|]|thhhhhhhhhhhhhhhh|s2,2|]|[b2|tx + y|teeeeeeee|tx + y|t(|s1,2|t/\|]|[h0|[o0|s1,3|s1,3|s1,2|tgg|tgg|s1,3|]|tdddd|t==>|[o4|[o0|[o1|s2,2|]|]|tdddd|tgg|]|s1,2|tccc|]|[H2|teeeeeeee|tgg|s1,3|n|]|]|t)|s1,1|t(|s1,0|tdddd|t==>|s0,2|tf|t!x.|t)|s0,3|s0,1|s1,0|ta|[v0|t(|s1,0|]
  #|78;3;[b3|tdddd|n|n|]|[h0|tccc|tccc|[H1|thhhhhhhhhhhhhhhh|]|t)|tbb|thhhhhhhhhhhhhhhh|]|tgg|[b3|s0,3|tdddd|]|[o0|[h4|t!x.|]|s0,1|]|[H0|[H4|t==>|[v2|tf|[b3|tccc|s1,1|[H0|t)|tx + y|]|tSUC n|]|t/\|s1,3|tx + y|]|]|[H0|s0,0|s1,1|s1,1|]|tSUC n|tbb|]|t(|ta
  #|30;100;tf|tgg|thhhhhhhhhhhhhhhh|tccc|s2,0|s1,0|s1,1|s0,1
  #|78;100;[o2|s1,1|[H1|s1,2|tx + y|]|[h4|t(|teeeeeeee|thhhhhhhhhhhhhhhh|tgg|[v0|[h2|n|t==>|]|t==>|[b4|[o3|thhhhhhhhhhhhhhhh|s0,2|]|s0,2|s1,2|[H3|[o4|tccc|]|thhhhhhhhhhhhhhhh|[o3|s1,0|s2,1|]|[H3|tx + y|s1,3|s1,3|s0,2|]|s0,0|]|tccc|[H3|s1,2|[v4|t(|t==>|tf|s0,1|t==>|tSUC n|]|thhhhhhhhhhhhhhhh|t(|[v2|tSUC n|t!x.|t!x.|tbb|]|]|]|s1,0|]|]|t)|tf|]|t!x.|s0,1|tccc|[H4|tSUC n|]|[v2|tdddd|thhhhhhhhhhhhhhhh|]|tgg|s0,1|[h4|s1,3|t!x.|tbb|s2,0|t==>|]|s1,3|[v1|s1,2|t!x.|s1,3|tf|t==>|tgg|]|s1,3
  #|40;5;t(|s0,1|tx + y|[o2|tx + y|[v1|tdddd|t)|tSUC n|]|[v1|tccc|tx + y|]|n|]|tgg|[h3|[v0|tgg|teeeeeeee|]|[o4|t!x.|s1,1|t(|]|]|[b2|t)|tdddd|]|tSUC n|t)|[o0|[H0|s1,1|s2,1|[b4|t!x.|]|[H2|[h0|s1,1|ta|[H4|teeeeeeee|s1,1|]|]|s2,0|t!x.|]|]|t/\|]|s2,0
  #|78;3;s1,2|s2,2|s2,2|t)|s0,0|tdddd|[H2|[o3|s1,0|[o1|t==>|[h1|t!x.|s2,2|t(|n|s1,3|tSUC n|]|thhhhhhhhhhhhhhhh|t)|[o4|tccc|tf|n|]|]|[o2|tccc|teeeeeeee|t)|tbb|]|tx + y|tx + y|s1,3|]|tgg|s2,2|]|[o2|[H0|tccc|s2,3|]|tbb|tSUC n|ta|thhhhhhhhhhhhhhhh|t(|]|[v2|tx + y|ta|[o1|tdddd|s2,0|tccc|tbb|]|tx + y|[o0|tSUC n|]|]|n|tdddd|[b3|[v3|s1,2|s1,0|s2,1|[v0|tx + y|t)|s1,0|t(|[h4|tx + y|]|]|[o4|[o3|[o1|s1,3|tf|[o1|tSUC n|s1,0|]|[h1|s1,0|tf|s2,1|s1,2|t/\|t(|]|tbb|]|n|s2,0|tSUC n|[v2|[h4|s1,1|s1,0|s1,3|]|tgg|s1,1|[b0|s1,2|tgg|s1,1|t(|]|[h1|tdddd|]|]|]|ta|[h2|ta|]|tbb|]|n|]|]|tx + y|tf|ta|n|[o0|s1,3|[b0|s1,1|]|[v2|tSUC n|[v1|[H4|[b4|[v2|s1,0|]|s2,0|tSUC n|tgg|t/\|]|t!x.|t(|tSUC n|]|[h0|[H3|[v2|s1,2|s1,2|n|s1,1|teeeeeeee|]|t==>|s1,1|[o0|s1,2|t!x.|]|tSUC n|]|]|]|s1,1|s2,1|s1,0|]|t/\|s1,1|]|[o4|n|n|n|[H1|s0,1|t)|s0,2|[o2|s2,1|t==>|t/\|]|s2,0|]|tccc|s0,1|]|[H0|[h1|thhhhhhhhhhhhhhhh|[b1|t)|]|t!x.|s2,2|ta|]|]
  #|20;100;s1,1|[b1|[v2|[b0|s1,1|tf|[b2|tgg|tccc|tgg|s2,2|[b4|s1,2|t(|ta|tf|tdddd|[H4|t==>|]|]|s2,3|]|t(|]|[v2|s0,2|tgg|tf|]|tSUC n|s0,3|s0,2|s0,2|]|[h3|tccc|[h2|t)|t==>|]|]|[o3|[v0|t)|t!x.|n|s2,1|]|n|[b1|t!x.|s1,0|s2,0|[o3|[b0|[h0|tx + y|s2,2|s2,0|s0,0|]|thhhhhhhhhhhhhhhh|[H3|tSUC n|s2,2|s1,0|s1,1|]|[h0|s2,0|s1,2|s2,3|s1,0|s1,0|]|t)|n|]|tgg|s2,0|n|]|]|[H1|s1,3|s2,0|tSUC n|]|s1,0|[v1|teeeeeeee|tgg|[o4|t!x.|tccc|]|t(|t==>|]|]|t!x.|]|s1,2|tgg|t)|s1,0|t==>|[o3|s0,0|[h3|t==>|tSUC n|[v0|s1,0|tdddd|tbb|tf|s1,1|[o3|tccc|s1,0|]|]|s1,1|]|[v2|s1,0|]|n|s0,2|n|]|s1,3|tSUC n|[b1|s1,0|[H0|t/\|s0,3|tbb|]|[H0|tbb|tgg|[H3|t/\|t!x.|[v0|n|s0,2|tccc|]|[b1|t/\|s1,0|[H2|s1,0|s1,3|tgg|]|[H3|tSUC n|[H4|n|thhhhhhhhhhhhhhhh|]|s1,2|[H1|s1,0|]|t==>|s2,3|]|[o1|t(|tgg|tbb|[h1|s1,3|s2,0|t)|s1,2|s1,3|]|[v0|s1,1|t==>|s1,1|t(|tgg|]|]|]|tdddd|]|t)|tx + y|]|]|tf
  #|78;100;teeeeeeee|t!x.|[h4|[v3|t==>|ta|s2,2|[H4|tccc|[b3|s1,0|[v1|[H4|s2,0|]|ta|]|]|tccc|]|s1,3|]|s1,1|s1,1|]|s1,0|tSUC n|[v1|s1,0|]|s1,1|[v3|s1,3|]|teeeeeeee|[o0|[o0|[o1|s2,0|tgg|[o3|s0,1|n|[o0|s1,1|tx + y|t(|[o1|s1,0|]|t)|]|teeeeeeee|s1,1|tf|]|teeeeeeee|t/\|tf|]|]|[b3|s0,3|tSUC n|tccc|]|thhhhhhhhhhhhhhhh|s1,1|]|[o0|[h3|n|[o3|n|tgg|tbb|]|n|[b3|s0,1|]|s1,1|[b3|[o3|s1,0|]|s1,2|s2,0|t)|s1,3|tSUC n|]|]|]|s1,0|tccc|[H2|[v3|s0,2|t)|t/\|t)|[h4|[b1|n|]|[o4|[h4|s2,3|]|s0,0|tx + y|ta|s2,0|]|tf|]|[h0|tccc|s2,0|]|]|tf|s1,0|]|s0,0|tSUC n|tx + y|t/\|ta
  #|40;5;t/\|tccc|[b3|tgg|s1,3|s2,2|tSUC n|]|[H1|t/\|[v0|[H4|tx + y|tgg|[b1|t==>|[h2|teeeeeeee|[o0|s1,2|teeeeeeee|s1,0|t!x.|]|tdddd|]|[h0|s0,3|t(|]|tSUC n|]|ta|[b2|[b0|[H2|s1,0|s2,2|s1,1|]|thhhhhhhhhhhhhhhh|s1,3|[o3|tx + y|]|s2,1|]|[H4|s1,2|n|[H0|s1,0|t!x.|]|]|]|[v3|t(|tSUC n|s0,2|[h0|s1,3|s2,0|t/\|t/\|]|]|]|]|n|]|[H0|tbb|tSUC n|[h2|[v3|t!x.|s1,2|t/\|s1,0|[h1|[v0|s1,3|s1,2|tccc|s1,3|[v3|t/\|t(|s1,0|s1,0|]|t!x.|]|tx + y|tdddd|]|[h3|s1,0|]|]|tSUC n|s2,3|t(|s1,2|t!x.|]|tbb|[h2|[o1|[v0|[o0|[b2|tdddd|]|s0,2|[h1|s1,0|tSUC n|]|thhhhhhhhhhhhhhhh|[o2|s0,0|t==>|]|thhhhhhhhhhhhhhhh|]|s0,1|tbb|]|t)|]|s2,2|[o0|t/\|t/\|[o2|s2,2|s2,0|[v1|s1,3|[o0|s1,0|t(|s1,1|s1,3|]|[v4|t(|tdddd|tSUC n|]|ta|[H3|s1,2|t==>|s1,0|s1,2|s0,2|t==>|]|]|tf|[b3|thhhhhhhhhhhhhhhh|[o0|s2,3|]|]|]|thhhhhhhhhhhhhhhh|s1,1|]|t)|]|]|n|t==>|t(|tdddd|[v2|t)|]|t(
  #|40;5;[h1|tSUC n|[o1|t==>|]|s2,0|thhhhhhhhhhhhhhhh|]|n|s1,2|tbb|n|s1,2|s1,2|t(
  #|78;100;s2,2|tbb|tSUC n|t(|ta|tSUC n|tdddd|[v0|tbb|teeeeeeee|ta|[b1|t/\|[v1|tx + y|[h2|tccc|t/\|[v4|tdddd|s1,2|]|[h3|tccc|[H1|ta|tf|tdddd|tSUC n|s0,2|s1,1|]|]|]|[H0|s2,0|s1,0|s1,2|]|]|]|t!x.|]|[H0|thhhhhhhhhhhhhhhh|tSUC n|]|t)|thhhhhhhhhhhhhhhh|tf
  #|30;100;s1,3|tdddd|s0,2|tccc|n|[H4|tbb|n|]|s0,0|ta|tSUC n|tx + y|n|tccc|s1,1|teeeeeeee|tdddd
  #|20;100;t!x.|[o1|s0,2|t!x.|tgg|]|s0,3|tf|tf|tdddd|[b4|s1,1|tccc|tx + y|[o1|[H1|tdddd|ta|[v3|[h1|[v2|t==>|]|t)|]|t/\|]|t(|tf|]|[h0|s1,3|ta|]|[H0|s0,2|]|]|]|s0,0|[H0|ta|teeeeeeee|t/\|thhhhhhhhhhhhhhhh|]|tdddd|tSUC n|[v4|t)|]|tx + y|[v4|s2,3|tf|[o4|[h0|s1,2|t==>|s2,2|]|[o3|s0,3|teeeeeeee|]|n|[b0|tf|]|tbb|]|tx + y|]|n|teeeeeeee|[v2|s1,1|[H4|t)|]|[H1|s1,3|s0,0|t!x.|t)|[o2|t/\|t==>|tbb|]|s2,3|]|s1,0|n|]|tdddd
  #|30;100;tgg|[b0|tdddd|]|[v2|s1,2|[h4|t(|[v0|tx + y|t/\|thhhhhhhhhhhhhhhh|[o1|[h0|t!x.|t(|]|tx + y|tbb|s1,0|[b0|tbb|[H1|s0,1|]|s1,2|tccc|s1,1|]|t/\|]|tx + y|]|tccc|thhhhhhhhhhhhhhhh|tccc|]|tSUC n|[b1|t/\|s2,3|[H3|s1,1|s1,3|s0,2|[b0|n|n|s0,0|s1,0|]|s1,2|]|t==>|[H4|t)|[v2|tccc|[o2|s1,2|]|tSUC n|s2,0|tf|]|]|]|tdddd|]|thhhhhhhhhhhhhhhh|tgg|teeeeeeee|[o3|[o0|s1,3|tdddd|t==>|tSUC n|[b1|t!x.|thhhhhhhhhhhhhhhh|[o0|tccc|[h2|s1,0|t(|teeeeeeee|]|]|[H3|t)|n|]|tbb|s1,3|]|]|ta|[H0|thhhhhhhhhhhhhhhh|[H0|tf|[v3|[H0|tgg|]|s2,3|tSUC n|]|s1,1|]|[b4|[v3|s1,3|tdddd|tbb|s1,3|t!x.|s1,2|]|[h1|t/\|t/\|thhhhhhhhhhhhhhhh|t(|s1,2|]|tf|s1,2|s1,3|]|tgg|[b4|t(|[H1|s1,2|tbb|]|s1,0|]|t==>|]|[v3|[v1|[b2|[o2|[h1|t==>|s1,0|n|s1,0|]|[H0|tdddd|s1,2|s1,0|s1,3|s1,3|]|]|s2,3|s1,2|n|tgg|]|tbb|[H0|t!x.|thhhhhhhhhhhhhhhh|]|t)|t!x.|]|[H3|s1,2|[v4|s1,2|s2,3|tbb|s1,2|tf|]|s1,2|[v4|ta|t)|[H3|s1,3|[h4|tx + y|tgg|tbb|]|s0,2|tbb|]|]|t)|]|s1,1|tgg|[h0|s1,3|s0,2|s1,2|]|]|[b3|[o1|thhhhhhhhhhhhhhhh|[h0|tx + y|]|teeeeeeee|s1,0|n|]|[H3|[o3|[o4|[h0|tgg|s1,2|s0,2|s1,0|t!x.|s1,0|]|s2,0|[v4|s1,3|]|]|s0,1|t/\|s1,0|]|tf|]|s1,0|tbb|tSUC n|]|t!x.|]|s1,1
  #|30;100;t/\|t/\|s1,2|teeeeeeee|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|[o3|[v3|s2,3|tbb|[v0|[v4|t(|[o2|tbb|[h4|t/\|s2,3|s1,0|s1,1|tgg|]|]|[b1|s0,2|s1,3|[v3|ta|s0,1|tx + y|s1,1|s1,0|s1,0|]|]|s2,2|[o1|s1,2|]|]|[H1|n|t(|[v1|[H2|s1,0|]|s1,0|]|s2,0|tx + y|[H1|[o0|s1,0|s1,0|t!x.|s2,3|t)|]|ta|]|]|tbb|tccc|s1,1|n|]|s0,2|[o0|thhhhhhhhhhhhhhhh|t(|[h2|[H0|s0,3|tf|]|]|s1,3|[v3|[o4|[v4|s2,0|]|]|[v3|s1,0|[v3|tx + y|tx + y|tdddd|s1,2|n|t(|]|]|t==>|[h3|[v4|t)|s1,0|s2,2|s1,2|tSUC n|]|[v3|tf|ta|]|]|]|[h3|s0,1|n|[o0|tdddd|n|s2,1|]|[H3|s0,1|s1,1|tgg|t==>|]|]|]|[H4|s1,1|tx + y|]|]|t==>|s1,3|]|s1,3|s1,2|[b3|[h0|s2,0|]|s1,0|[H3|s1,3|s1,1|]|teeeeeeee|]|t!x.|t==>|[b0|s2,1|ta|]|tgg|[o0|tx + y|s1,0|n|s1,1|]|[H0|s2,1|t(|tx + y|]|tdddd|[v0|t==>|]|s1,2
  #|40;100;s1,3|tSUC n|tgg|s1,2|s1,0|s1,3|ta|t(|s1,2|[v0|ta|[v1|tgg|]|[h3|ta|[b0|tdddd|[v0|tgg|tdddd|]|[b0|n|ta|[h2|s1,1|tgg|t/\|[v2|tx + y|tbb|s0,3|]|]|ta|n|]|]|]|tx + y|tf|s2,1|]|[v4|s1,2|[H4|[o0|s1,2|tccc|t!x.|]|]|t)|n|s0,0|[h1|tf|[v3|s2,3|]|t)|]|]|t(|[o4|tdddd|tgg|t==>|[v0|s1,2|[H4|t)|[v2|tbb|s1,2|t==>|t/\|tgg|]|t(|s0,1|]|s1,0|n|t/\|[v4|[H2|ta|s0,0|tx + y|s1,1|[H0|s2,3|t==>|t==>|s2,2|tbb|]|]|]|]|n|]|[h2|s0,2|[h2|t(|t)|t/\|ta|tdddd|[o2|s0,1|[h0|t/\|[o1|tgg|[v0|t==>|tccc|s0,3|]|tccc|tSUC n|s1,3|s1,0|]|tbb|s2,2|s0,0|]|t!x.|n|]|]|[v2|n|[h0|ta|s2,3|teeeeeeee|[H3|t)|thhhhhhhhhhhhhhhh|t==>|s1,1|[b2|s1,3|[b1|t/\|t(|]|]|tdddd|]|]|s1,3|[b1|tbb|thhhhhhhhhhhhhhhh|s1,0|tx + y|[o4|n|tf|[H1|t!x.|s0,1|]|[b1|thhhhhhhhhhhhhhhh|s1,3|tdddd|]|]|]|tdddd|]|]|s1,3|tSUC n|ta|[b1|tf|[H2|[o1|[H4|tgg|[v0|s1,0|s1,0|s1,2|[v3|n|n|]|t==>|s1,0|]|teeeeeeee|]|tbb|]|s1,0|]|tccc|t==>|s1,1|tccc|]|s2,2
  #|10;100;t!x.|s2,0|s1,1|t(|s1,2|s1,0|s1,3|tx + y|teeeeeeee|[h2|t!x.|s2,2|]
  #|30;100;s1,3|tdddd|[h4|t(|s0,1|t/\|tdddd|]|s1,1|ta|t/\|[o2|t!x.|[o4|s0,1|tccc|tx + y|]|tccc|[H3|tbb|[b3|n|[v4|[h2|[h3|s1,1|s2,3|]|s0,3|]|[v2|thhhhhhhhhhhhhhhh|]|[h2|[o3|t/\|s1,0|]|[b0|s1,1|n|s1,3|]|tSUC n|]|s1,2|[H2|s1,0|s0,0|s1,2|s1,1|]|]|tgg|s2,2|[b2|s1,2|tbb|[v0|[o4|t!x.|s0,3|]|tgg|[v1|s1,3|s1,0|t(|tx + y|]|s0,3|[H3|s2,2|s1,1|thhhhhhhhhhhhhhhh|t(|s1,2|tSUC n|]|[h3|ta|]|]|[o0|tbb|[H3|tf|]|]|]|thhhhhhhhhhhhhhhh|]|t==>|tdddd|]|t!x.|[v4|s1,2|[H3|s2,1|[b4|[H1|t(|[h2|s2,0|t/\|s0,3|]|]|t(|[H2|tbb|s2,0|t/\|]|[H2|tgg|t)|ta|teeeeeeee|[h4|tx + y|t!x.|s1,0|]|tdddd|]|s1,0|s1,0|]|[h1|s1,3|t/\|]|[v1|[H2|s0,1|s1,2|[H2|tbb|s1,0|s0,1|]|s1,1|ta|]|n|s1,3|s1,3|tccc|[v0|[o4|s0,1|thhhhhhhhhhhhhhhh|]|]|]|[b2|[H4|[H4|ta|s2,3|s1,2|]|[b1|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|s1,0|]|]|[o1|[h4|teeeeeeee|s0,1|s1,3|s1,2|]|t==>|s2,3|tf|[h2|s2,3|s1,3|]|s1,3|]|]|]|s1,1|teeeeeeee|]|]|s1,1|s1,2|s1,1|[o4|thhhhhhhhhhhhhhhh|t)|]|[o4|s0,3|]|[h2|[h3|thhhhhhhhhhhhhhhh|tgg|]|t==>|]|tbb|t)|s1,2|t)
  #|30;5;[o3|s1,0|]|ta|[o1|tf|t==>|]|s2,0|ta|[v3|tx + y|s0,2|]|s0,2|[o4|[h2|[v1|t!x.|[h1|tbb|s1,0|s1,2|tf|[H2|[o2|s1,1|tSUC n|]|]|s0,0|]|s0,3|[b3|t/\|]|n|]|[H1|tx + y|]|]|]|t)|tSUC n|thhhhhhhhhhhhhhhh|s2,1|[o1|s1,2|]|[v3|tbb|t(|[o1|[b0|[h0|teeeeeeee|[H3|t(|[h0|s1,3|ta|tbb|s0,1|tf|s1,0|]|[o1|tccc|s1,0|s1,3|s1,3|t(|s1,2|]|[b2|tSUC n|thhhhhhhhhhhhhhhh|s2,1|s1,3|]|[h0|thhhhhhhhhhhhhhhh|s0,1|teeeeeeee|s1,1|tbb|s2,3|]|]|s1,0|]|s1,1|s1,3|tgg|thhhhhhhhhhhhhhhh|]|s1,2|thhhhhhhhhhhhhhhh|]|]|tSUC n|[b3|tccc|[h1|t)|tdddd|[b2|[H3|tdddd|tgg|tSUC n|]|s1,2|]|[b0|[H2|[v0|tbb|s1,2|t!x.|tx + y|]|tgg|n|[o0|[v2|tccc|]|[v4|t/\|t)|tccc|t!x.|s0,0|]|]|tgg|s1,2|]|teeeeeeee|s1,3|t/\|t(|n|]|]|]|n|s0,2|[v0|[b2|t==>|tccc|tf|]|[o1|[b4|[v4|[o4|[h4|s1,1|t)|s0,1|]|tdddd|]|]|[v2|t(|[H3|[h1|tf|]|]|thhhhhhhhhhhhhhhh|]|thhhhhhhhhhhhhhhh|]|]|s2,3|]|s1,0
  #|30;100;s0,3|[b2|s1,2|t==>|[h0|[o4|teeeeeeee|[b3|[H3|tgg|]|tbb|tx + y|]|]|s1,2|]|[H2|t(|[o0|s2,0|t(|[h1|t/\|t/\|[v3|t(|t(|t)|tgg|[H3|s1,3|s1,0|s1,1|]|n|]|[v2|s1,1|]|]|tbb|tbb|]|s1,3|]|t!x.|thhhhhhhhhhhhhhhh|]|tx + y|tf|[h3|s1,0|ta|t==>|t!x.|tx + y|ta|]|t/\|[o0|tbb|s1,1|s1,0|]|s0,1|tbb|t==>|[v2|s1,0|s2,3|s2,3|s1,2|]|[o0|s2,2|]|s0,0|[o1|[b0|tf|[v2|t==>|n|]|s0,3|[H4|[h4|tf|s1,3|]|]|[o3|thhhhhhhhhhhhhhhh|[h0|t(|s0,2|]|n|s1,0|s2,1|]|t==>|]|t/\|[H1|t)|tf|[v3|[h4|s2,1|t!x.|teeeeeeee|]|[h3|[H0|[H2|s1,1|]|tf|]|t!x.|n|s1,3|s1,1|]|]|]|s2,1|s2,2|]|[H0|s1,3|s1,0|tdddd|]|teeeeeeee
  #|20;100;s1,0|thhhhhhhhhhhhhhhh|tf|s1,0|tx + y|tbb|t==>|[b3|[o0|teeeeeeee|tdddd|]|s2,0|]|teeeeeeee|[v3|[o3|s1,3|t)|[v3|thhhhhhhhhhhhhhhh|[v4|tSUC n|t(|[b0|[H3|tx + y|s1,1|]|s1,3|t==>|]|]|tf|[v4|tdddd|[H0|tbb|]|[v3|s1,0|[v3|t)|s1,0|s0,1|]|s1,2|s1,2|t==>|t(|]|[H0|[H2|t(|s1,2|s0,3|]|[b4|ta|t/\|]|t!x.|[b3|tccc|s1,1|s2,3|tbb|n|s1,0|]|teeeeeeee|]|]|]|s2,1|[h3|s0,0|t(|[v1|[o4|s0,3|tccc|tccc|t/\|[o2|s0,1|s1,0|tdddd|t!x.|]|]|[H3|tgg|s1,3|]|[H1|[H4|s2,3|s1,0|s1,3|s1,3|tf|t!x.|]|s0,0|tgg|[v4|s1,3|s0,2|]|[b1|s2,3|s1,1|s1,1|tx + y|t(|tbb|]|]|s1,0|s2,0|t/\|]|s2,2|]|s1,0|]|s1,1|]|t)|[b3|s2,2|s2,1|]|s1,2
  #|10;3;[h2|[v4|t!x.|[h3|s1,2|s1,1|s1,3|s1,1|tSUC n|s1,1|]|]|tSUC n|s1,2|]|s2,1|[h3|[o4|s1,0|s1,1|n|s1,2|s0,2|[b2|[h2|[o3|s0,2|[v2|t==>|n|t!x.|teeeeeeee|]|t==>|teeeeeeee|s1,1|t/\|]|[o4|n|[b2|tf|s0,2|s0,3|s1,1|tf|]|s1,2|[b4|t)|s0,0|t!x.|t==>|thhhhhhhhhhhhhhhh|s1,1|]|s1,1|]|tx + y|]|t!x.|[o2|s0,3|tx + y|[H1|[h0|s1,3|t!x.|]|s1,1|tgg|t)|teeeeeeee|s1,3|]|s1,2|]|]|]|tf|[h1|[o4|[v1|s0,1|s1,0|]|t(|[v2|s1,1|tx + y|]|s1,3|ta|]|ta|t==>|s1,0|]|teeeeeeee|tSUC n|]|n|s2,0|s2,1|s0,3|tSUC n|s1,1|tgg|tdddd|s2,1|t/\|[v3|t)|]|[v4|[H0|teeeeeeee|s1,2|s1,3|]|]|ta|s1,3|[b1|[h4|[v2|s0,1|thhhhhhhhhhhhhhhh|s1,2|]|]|[v3|tbb|]|n|t)|]
  #|20;100;s1,1|teeeeeeee|s0,0|s0,3|s0,0|t)|tbb|s1,1|[H3|s2,2|[v0|[H4|s1,2|[o2|[o4|s1,0|s1,1|s1,0|[h2|tx + y|s1,1|]|s1,1|]|tx + y|t)|tbb|[b2|[v1|s0,2|t==>|t!x.|s1,1|s2,3|t(|]|teeeeeeee|[h0|s2,0|s0,1|tccc|tccc|]|]|[v4|s0,0|]|]|teeeeeeee|t)|]|teeeeeeee|]|[H3|tf|tf|]|[b0|s1,1|t)|teeeeeeee|]|t/\|tccc|]|[H0|s0,2|]|s0,0|n|n|s0,2|ta|[b4|t(|]|s1,3|s0,1
  #|10;100;[b2|s0,0|s2,1|[v3|[h2|tbb|s2,1|tbb|[h3|teeeeeeee|tdddd|s2,2|[v2|tccc|[b4|s2,0|s0,3|tgg|tx + y|t!x.|]|t(|tbb|tSUC n|]|]|tdddd|]|t!x.|]|[o1|tccc|tSUC n|]|tSUC n|t/\|]|[b2|teeeeeeee|tbb|[b2|tccc|[h1|s2,1|]|tf|[H4|t)|t(|]|]|[b2|[H1|t)|tgg|[b0|tccc|[v4|[b4|s1,1|t)|s1,3|s2,2|s1,3|s2,1|]|t(|]|[o1|[v3|s1,1|tf|s1,3|tccc|t!x.|t(|]|tf|]|]|[h2|tx + y|[H0|s2,0|teeeeeeee|[v0|s1,2|s2,0|s0,1|]|]|s2,0|[H2|thhhhhhhhhhhhhhhh|[h4|s1,3|s1,3|s1,3|s1,1|]|t/\|[h4|s0,2|]|tf|]|s1,1|]|teeeeeeee|]|t!x.|s1,0|t(|[H4|t(|ta|]|tx + y|]|[o1|t!x.|]|]|t!x.|s1,2|s2,3|[h3|n|[v4|tccc|tf|thhhhhhhhhhhhhhhh|[h1|[b2|t)|tgg|[b0|tdddd|s1,3|s1,2|]|s0,1|s0,3|]|]|n|[o2|tf|s1,1|thhhhhhhhhhhhhhhh|s0,3|s2,3|tx + y|]|]|[o3|[b2|s1,2|s0,0|s0,0|]|s1,0|t)|s1,0|]|]|[H0|thhhhhhhhhhhhhhhh|[h1|[h0|t!x.|ta|s0,3|]|[v1|t)|teeeeeeee|]|[b4|tx + y|tgg|tx + y|]|]|]|tbb|ta
  #|10;3;tf|n|[o2|s0,0|tccc|[o2|[h3|tdddd|]|[h0|[v1|n|tgg|thhhhhhhhhhhhhhhh|tgg|[o2|s1,0|tgg|tgg|]|thhhhhhhhhhhhhhhh|]|teeeeeeee|]|tdddd|]|s0,2|[v0|[b1|t==>|]|]|]|[b0|s1,2|tccc|[v3|tf|[h2|s0,3|t!x.|tccc|t)|ta|]|tf|tccc|s1,3|[o2|tf|s2,2|[H0|s1,1|[H3|[b1|s1,3|]|]|[H2|s0,1|s0,2|]|]|[H0|[H3|t!x.|tx + y|tccc|s0,2|]|teeeeeeee|[o4|[o4|t(|s1,2|n|s1,0|s1,3|s0,0|]|tx + y|[H0|teeeeeeee|t/\|s0,3|s2,2|]|n|[b3|s1,2|s0,1|s1,3|s1,3|]|]|[H1|[h2|teeeeeeee|t!x.|s2,0|t(|s2,3|]|t/\|s0,1|]|ta|]|]|]|s2,1|]|thhhhhhhhhhhhhhhh|s1,3|s1,1|s1,3|tSUC n|t!x.|s0,3|[v4|s2,2|]|s1,2|s2,3|teeeeeeee
  #|30;3;[o2|tSUC n|[h3|n|tSUC n|]|[H1|[o1|teeeeeeee|s1,0|[H4|teeeeeeee|t/\|[b1|s1,3|s1,3|t==>|[v0|tSUC n|s1,2|]|]|]|[h0|tccc|]|]|teeeeeeee|[H0|tf|]|t)|]|[H4|ta|[b0|[h3|s1,3|s1,3|teeeeeeee|[o2|s1,0|thhhhhhhhhhhhhhhh|]|tSUC n|[h0|t/\|tdddd|s2,0|[v1|s1,0|]|]|]|tdddd|]|[b1|s1,1|[h0|s1,2|[H0|tx + y|[o3|s1,3|tf|]|]|]|]|s2,1|]|s1,2|]|t!x.|s2,3|s1,3|[h4|teeeeeeee|n|]|tSUC n|s1,2|thhhhhhhhhhhhhhhh|s1,1|t)|tbb|tSUC n|[H1|s1,1|tccc|t!x.|[b1|[h2|s1,2|[o1|[o3|[H4|s1,0|tbb|s0,1|n|tx + y|]|]|t==>|tx + y|t!x.|]|[H0|n|teeeeeeee|]|s1,2|[v1|s1,2|]|]|]|t==>|]|t!x.|tbb|[b3|n|t!x.|tgg|tccc|]
  #|20;100;tccc|ta|tf|t!x.|s2,0|[o2|s1,0|tbb|s0,2|[h4|t==>|s2,1|t/\|]|]|s1,3|t)|ta|tccc|[h1|tx + y|tgg|tf|tf|]|s0,1|n|tbb|t(|[o3|t!x.|teeeeeeee|thhhhhhhhhhhhhhhh|s0,0|[v0|[b1|thhhhhhhhhhhhhhhh|[o2|tccc|s1,2|[v1|s0,1|tdddd|s1,2|t!x.|tbb|n|]|t/\|s1,0|]|tdddd|]|t==>|[v4|s0,0|s0,1|[o4|[o4|s1,0|tccc|t/\|[o3|s1,1|s1,2|t)|s2,0|s1,2|]|]|[o0|s1,0|[v1|tSUC n|s1,1|]|s0,0|s0,3|tbb|tbb|]|s1,3|s1,3|]|]|[b4|s1,2|]|tbb|teeeeeeee|]|]
  #|20;3;s1,1|teeeeeeee|teeeeeeee|t/\|s2,3|[o2|tccc|ta|t!x.|teeeeeeee|[o3|s1,1|]|]|t/\|s0,3|t/\|[o2|tgg|[h4|tbb|tdddd|thhhhhhhhhhhhhhhh|t)|tdddd|]|[H4|s0,0|s1,0|[o0|s2,2|tx + y|tgg|t!x.|[v0|s0,1|s1,1|ta|]|]|tx + y|s1,2|t!x.|]|ta|tSUC n|]|[h0|s0,0|[h4|[b3|[v0|t/\|]|t(|tf|t!x.|[h2|[b3|ta|s2,3|t(|teeeeeeee|]|]|tf|]|[o2|tx + y|[h0|t!x.|s1,3|tgg|]|tdddd|n|s2,1|]|t==>|s1,2|s1,3|]|s2,2|tbb|s1,0|[o2|tf|s1,1|]|]|t==>|tbb|n
  #|10;100;s2,3|s1,0|[b0|[b4|[H1|t==>|tccc|]|tx + y|s1,3|s0,3|t==>|s1,1|]|[v3|tf|[h4|t)|[b4|tgg|tf|s1,2|s0,1|s1,0|t)|]|]|]|[v3|s1,1|s1,2|tf|[b4|ta|[o0|s1,0|tf|t(|t!x.|[b4|t==>|]|teeeeeeee|]|]|]|]|n|thhhhhhhhhhhhhhhh|[o1|ta|t(|tccc|]|[o3|s1,0|s0,3|[b1|[H4|s1,1|[o0|s1,3|tx + y|tSUC n|]|[o2|[v4|n|tbb|[h2|s1,2|s1,3|s1,2|s1,2|s1,3|]|]|s0,2|s1,1|[o3|tbb|s1,1|s1,0|t/\|tSUC n|]|s1,2|]|]|s1,3|t(|]|]|[o3|t(|[o4|s1,1|tbb|tbb|n|[b4|s1,2|tdddd|[H3|tccc|s1,0|[H1|s1,0|t(|s2,3|]|[o2|[b1|s1,0|s1,3|s2,0|s1,0|]|[v2|tf|tx + y|tdddd|]|t)|]|ta|s1,0|]|[h4|tx + y|[H1|[o2|t(|]|tf|]|s1,2|tgg|s2,3|]|]|n|]|t==>|]|tSUC n|tccc|tccc|[H4|[H4|[b2|tgg|[o4|t)|[b0|s1,1|[h2|s0,2|ta|s1,0|s0,1|tf|]|]|n|[b4|[o1|s1,3|s1,1|s1,2|]|]|]|tSUC n|s2,0|tx + y|]|[o3|tbb|t!x.|]|t==>|tx + y|tbb|]|ta|[b2|[b0|[h0|[H4|[b0|s1,3|t!x.|t)|t==>|t!x.|t(|]|tccc|s2,2|]|s2,2|s1,0|thhhhhhhhhhhhhhhh|]|[h3|t)|[b0|thhhhhhhhhhhhhhhh|s2,0|tdddd|]|n|s1,2|s2,1|]|]|s0,2|tccc|t!x.|[b4|t)|tSUC n|[v0|s0,1|[h4|[v4|tf|tSUC n|]|ta|t)|[v0|s1,1|s1,3|s2,0|]|[H1|s2,3|tdddd|]|t)|]|[h4|t(|[o3|s1,0|s1,1|s1,2|s2,1|s1,2|s1,2|]|]|[h3|[v0|s1,2|t(|tf|s2,2|]|s1,2|[v2|n|n|s1,3|thhhhhhhhhhhhhhhh|]|[h4|s1,3|]|[b4|tdddd|s1,2|s1,0|t)|tf|s1,1|]|]|t)|]|]|tf|]|s1,0|]|s1,3|t(|[b1|[h1|s0,1|tdddd|ta|[v2|[h3|[h4|[h1|s0,3|s0,1|]|s1,2|s2,3|]|t==>|tf|]|]|teeeeeeee|]|tx + y|s1,1|]|s1,1|tgg|tccc
  #|30;3;ta|tgg|t(|[o1|tbb|t(|]|[H2|t!x.|t==>|tdddd|]|t!x.|tSUC n|t)|ta|[o2|[v3|t==>|tSUC n|]|[h0|s0,0|[b2|[v1|[h0|n|[b1|n|tf|s0,3|]|t!x.|[h1|s0,0|]|]|[b4|s1,3|[b0|t==>|t(|s1,1|s0,1|s1,1|s2,0|]|thhhhhhhhhhhhhhhh|ta|s1,2|teeeeeeee|]|s1,1|]|tSUC n|]|]|]|s2,2|[h2|[h3|s1,1|s2,2|tdddd|[v3|[h2|[H3|[H4|s1,0|tdddd|s0,1|tccc|t(|t!x.|]|]|[b2|t!x.|tgg|s1,0|s1,1|]|tccc|[b3|s1,1|s1,0|tccc|]|[h3|tdddd|tf|ta|[H0|tccc|s1,0|tx + y|thhhhhhhhhhhhhhhh|]|[H1|s1,1|tgg|t)|]|[o1|s1,2|t==>|t!x.|teeeeeeee|s1,0|teeeeeeee|]|]|t/\|]|]|]|]|s1,1|tbb|[H2|tgg|tbb|ta|[o0|s1,2|thhhhhhhhhhhhhhhh|tf|n|]|thhhhhhhhhhhhhhhh|]
  #|78;5;s2,0|t==>|s0,0|t/\|[H0|t==>|]|[b0|[H0|[h2|[v4|ta|[o0|s1,3|t==>|t==>|]|tbb|[o1|t!x.|s2,0|tSUC n|t!x.|[o1|s0,2|s1,3|s2,0|]|]|]|tx + y|[h4|[H1|tccc|[o1|s2,2|t/\|ta|s1,0|]|]|[b0|s0,2|thhhhhhhhhhhhhhhh|[h4|s2,0|ta|tgg|]|s1,0|[b3|tf|]|t!x.|]|[h4|t/\|]|tbb|t)|]|thhhhhhhhhhhhhhhh|]|t/\|s0,1|s1,2|[b4|tbb|]|[v3|t)|tccc|]|]|t)|[o0|n|t/\|s0,0|s2,1|]|]|tf|tSUC n|s1,2|tgg
  #|78;5;s0,0|t(|t==>|t/\|t==>|s2,3|s1,3|[H1|tf|[b1|[v2|ta|]|s0,2|]|]|s1,0|tccc|s1,0|[h1|tSUC n|[o0|ta|s0,1|[o4|s1,2|tSUC n|tx + y|]|[b1|[b2|thhhhhhhhhhhhhhhh|[o1|s1,1|]|tbb|]|[v2|s0,1|n|s1,2|]|s0,0|[H3|t)|[b3|s1,2|n|t==>|]|tccc|[b1|tSUC n|]|[v1|[v1|s2,3|t/\|t)|teeeeeeee|]|tdddd|[o1|s1,3|t)|]|]|]|]|]|n|[b4|[v3|s1,1|tbb|[v2|s1,2|s0,2|s1,0|tx + y|s2,2|]|[H0|s2,0|tdddd|s1,0|]|thhhhhhhhhhhhhhhh|s1,2|]|]|ta|]|[H1|s1,3|s1,3|]|[h2|[H3|thhhhhhhhhhhhhhhh|[b4|[o1|s0,3|[H4|tf|]|s0,1|[o1|s1,1|[o1|tgg|thhhhhhhhhhhhhhhh|s1,3|tbb|s1,3|s1,3|]|[h3|tbb|t!x.|s1,0|]|]|]|]|teeeeeeee|]|t)|tdddd|tgg|s0,0|s1,0|]|s1,3|tx + y|[b3|t/\|tgg|t/\|tbb|[o1|tbb|[v4|s1,2|t)|tf|]|t(|n|]|]
  #|78;100;t/\|s1,2|[o1|s1,0|s1,0|[b0|[H0|s0,1|t(|teeeeeeee|tf|]|s0,1|]|teeeeeeee|[H2|tdddd|t==>|]|[v0|t(|]|]|t!x.|s1,1|tf|s1,3|tgg|tf|tbb|teeeeeeee|[h1|s1,1|teeeeeeee|tgg|[h4|s1,2|[b4|[b4|tf|thhhhhhhhhhhhhhhh|s1,1|ta|s1,0|t)|]|s1,0|s1,1|teeeeeeee|]|s1,0|t==>|]|[v4|[b2|[b3|s1,0|tccc|[b1|[H0|t/\|s0,1|]|tccc|t)|s1,0|t==>|]|[h0|tSUC n|s1,3|]|[v1|t!x.|t==>|s1,2|[b2|s1,0|s1,2|]|]|[H3|[h4|s1,0|n|s2,3|s1,1|tx + y|s1,1|]|ta|s0,0|s0,1|tSUC n|]|]|s1,2|tf|[v4|ta|n|]|s1,2|]|[b0|thhhhhhhhhhhhhhhh|s1,3|s1,0|s1,2|[v4|s2,3|s1,0|s1,0|tx + y|]|ta|]|[o3|s2,1|]|[H3|teeeeeeee|]|]|]|tgg
  #|78;100;tdddd|[h1|[h4|s1,2|[b3|[b4|t)|]|t==>|s1,3|[H3|tgg|tgg|t(|s1,2|[b1|ta|[o0|s1,1|tSUC n|]|tx + y|]|[v2|[v0|s1,0|]|s1,3|[v1|s1,2|s0,0|s2,0|s0,2|s2,2|t/\|]|s2,3|tx + y|[H2|tf|t)|tf|s1,0|s0,2|]|]|]|]|]|tx + y|t(|[H2|[b2|s0,0|]|n|]|[v4|tbb|teeeeeeee|tgg|s0,2|t)|[h3|s2,0|s1,0|s1,2|t(|s1,0|]|]|s0,1|]|[b2|thhhhhhhhhhhhhhhh|s1,0|[H2|[h0|[v4|[v3|tbb|]|]|]|tgg|s0,0|s2,0|[b2|s1,2|]|tx + y|]|thhhhhhhhhhhhhhhh|]|s1,2|t==>|t/\|n|t(|s1,0|t!x.|s1,1|t)|tSUC n|s2,1|t)
  #|20;100;t(|s1,3|teeeeeeee|tSUC n|[H4|s2,0|]|t(|tx + y|[H2|s0,2|s1,3|s1,0|s1,0|t/\|t(|]|ta
  #|30;100;[o4|[b0|[H1|[h1|[h0|s2,2|teeeeeeee|tbb|[v0|t)|tx + y|s1,2|s1,2|]|tSUC n|tbb|]|s0,1|[o4|s1,1|[o2|tbb|s0,2|teeeeeeee|s1,0|]|s0,3|]|]|[H4|s1,1|thhhhhhhhhhhhhhhh|s1,0|tx + y|[h3|[h2|t)|s1,2|s1,2|s2,3|s1,2|]|[v4|tgg|s0,3|t==>|]|]|[v1|[H3|s1,2|s2,0|]|s1,3|s1,1|[o0|s1,3|tSUC n|]|[v0|n|s1,0|s2,3|s1,0|]|]|]|s1,1|[v2|tccc|s0,3|teeeeeeee|[v0|t==>|t==>|tf|s1,2|[H1|s1,0|thhhhhhhhhhhhhhhh|tccc|t/\|s0,1|]|]|]|t/\|tf|]|[b3|[H1|t==>|[H4|t(|]|teeeeeeee|tbb|[H2|[o3|s1,2|t)|]|]|s2,0|]|s0,3|]|tf|]|t!x.|s1,3|t)|s0,2|[o3|t/\|tx + y|s1,2|s0,3|t)|s1,3|]|]|n|[b1|s1,1|teeeeeeee|[H3|teeeeeeee|[o3|s1,3|s2,3|]|s1,1|teeeeeeee|]|s2,0|]|s1,2|[o4|n|t)|s1,2|[h3|s1,1|s1,3|]|]|tSUC n|s1,3|s2,1|s2,0|[v4|[o0|tdddd|s1,0|]|s1,3|[H2|[o2|[o1|s1,1|]|[o1|tccc|s2,0|tbb|]|tx + y|s2,2|tccc|[H4|t!x.|s0,1|[v3|teeeeeeee|]|[H1|tx + y|s0,3|s1,2|[b4|s1,2|s1,1|n|s1,3|n|]|s1,1|]|[v0|t!x.|[H0|t!x.|tccc|]|tf|t!x.|]|s1,0|]|]|teeeeeeee|]|s1,0|tgg|[h3|t!x.|tccc|[b4|s2,2|[b2|s1,2|tSUC n|[b4|[H1|t(|s1,3|s1,2|tf|tccc|s1,2|]|[o3|s2,0|tccc|s1,2|s1,0|]|ta|t/\|]|[H3|t)|[H0|s0,3|t)|s1,2|s0,0|tbb|]|]|[h0|s1,1|t==>|[H0|t)|tdddd|]|]|s1,2|]|[b0|ta|s1,2|[h3|t!x.|thhhhhhhhhhhhhhhh|s1,2|]|]|tf|[h1|[o0|s1,0|s1,2|s1,2|[v3|s1,1|ta|s0,1|tccc|]|teeeeeeee|[b2|n|s1,0|s1,3|s1,1|s1,3|t)|]|]|s1,1|[o0|tbb|tf|tf|s1,0|]|]|]|n|s1,3|s0,2|]|]|teeeeeeee|teeeeeeee|tf|[h0|s0,3|[H1|s0,3|tbb|[b4|[v4|[h4|t/\|[h2|s0,1|s1,1|s1,1|s1,0|]|tx + y|]|ta|]|[b4|tdddd|tdddd|[o2|s1,1|tSUC n|tbb|[v0|t==>|ta|s1,0|t==>|s1,0|s2,3|]|tf|]|s1,0|]|s2,1|]|tx + y|tbb|s1,2|]|[b0|s1,3|t!x.|]|t==>|]|s2,2|ta
  #|40;100;s1,3|t)|thhhhhhhhhhhhhhhh|t==>|[o3|[H3|s1,0|s1,3|s1,1|ta|n|]|]|s2,1|t(|s0,3|s1,2|[o1|s1,3|s2,1|t)|t(|t)|]|t)|[H3|t/\|t(|[h1|teeeeeeee|tccc|tdddd|t==>|teeeeeeee|]|]|[h4|tccc|[b4|[H0|[h0|[o1|[b2|thhhhhhhhhhhhhhhh|s1,0|s1,3|teeeeeeee|tgg|]|t)|t)|[H4|s2,0|n|s1,0|]|]|s1,3|teeeeeeee|]|s1,1|]|t==>|tf|[h1|[v2|s1,1|tbb|s1,1|]|t/\|t/\|teeeeeeee|[o2|[H2|[o0|s1,0|s1,1|s2,2|]|[o4|s1,3|s1,3|s0,2|t!x.|t(|]|[v3|s2,3|]|tdddd|tx + y|]|thhhhhhhhhhhhhhhh|tbb|s1,2|t)|tccc|]|]|[o0|s2,0|t==>|t)|]|t)|]|tSUC n|n|[v3|teeeeeeee|n|[H0|[H4|ta|]|tccc|ta|[h2|tx + y|s1,0|[o1|[h0|s1,2|s1,0|s1,3|s2,2|s1,1|]|t!x.|s1,0|[H4|t!x.|]|]|s2,0|]|[H1|s1,2|t(|tSUC n|s0,2|[v1|[h1|s1,0|s1,1|]|s2,3|s1,0|]|]|]|s1,3|tx + y|]|]|s2,1|s1,3
  #|78;100;[H3|tSUC n|tdddd|]|[b3|[o2|tx + y|[b1|t(|[o2|[b1|s1,0|s1,1|]|[H2|t/\|[h1|tx + y|]|[v3|s2,0|s1,0|s1,1|s1,2|t)|s1,3|]|]|teeeeeeee|n|]|tSUC n|]|]|[b3|s0,1|]|]|[H3|s1,3|[v3|[H0|[H0|t(|]|s1,2|tx + y|[H4|s2,2|t/\|]|]|s1,2|teeeeeeee|[o2|[H4|[o1|[v1|s0,1|t(|t/\|s1,1|]|t(|]|]|s1,3|]|[h4|s1,0|]|]|[v0|[v1|s2,2|[h4|tdddd|[H4|t==>|t!x.|[o3|t!x.|]|s1,3|]|]|]|t/\|[o2|n|]|t/\|s1,2|]|tbb|tccc|s0,3|]|teeeeeeee|ta|tdddd|[o1|s1,1|s1,0|]|[v0|t!x.|]|t)|tdddd|s1,3|[h3|s1,1|[H0|ta|[b3|[v4|t==>|tccc|[o3|tbb|]|]|s1,2|t)|]|]|tx + y|t(|]|[h4|[o0|[v1|ta|tccc|tccc|]|]|t/\|t(|]|[v2|tf|[h1|s2,1|s1,1|s1,3|[H3|s2,0|[o4|thhhhhhhhhhhhhhhh|tdddd|n|t==>|s1,3|]|]|]|s0,2|[h4|tbb|thhhhhhhhhhhhhhhh|s1,2|t/\|]|t!x.|thhhhhhhhhhhhhhhh|]|[v4|s1,1|tf|tx + y|t)|tdddd|s0,1|]|[o0|[H4|[h4|[o3|[v3|[H2|s1,2|tccc|]|]|]|t!x.|]|t/\|t)|t!x.|]|s0,2|t(|t(|tbb|]|t==>
  #|20;100;tbb|t(|thhhhhhhhhhhhhhhh|[H0|s1,3|s1,3|[b4|t(|t)|s1,0|ta|tbb|tgg|]|]|[v2|[v0|tdddd|[H2|tbb|n|]|[h3|t==>|s0,2|teeeeeeee|s2,2|]|[v2|[h3|[o0|tbb|[h1|s1,2|t==>|n|ta|tdddd|s1,1|]|]|s2,1|]|tx + y|]|s1,1|[o2|[o0|[b2|tccc|tbb|]|ta|s1,1|s0,2|tSUC n|t==>|]|teeeeeeee|tx + y|]|]|s2,0|s2,2|[h3|[o0|s1,1|[o1|t(|[o4|tccc|]|[b3|s0,1|tdddd|teeeeeeee|t==>|[H0|t(|s1,2|t==>|tdddd|s1,1|]|]|n|[H2|t==>|s2,2|s2,1|[H0|s1,2|s1,1|s1,3|n|]|[H0|s0,0|t)|]|]|s0,1|]|]|]|]|[v4|[H4|t)|t)|n|]|]|[o0|tdddd|tSUC n|s1,0|t==>|n|]|n|tbb|tgg|thhhhhhhhhhhhhhhh|s1,1|teeeeeeee|s1,3|s1,3|s0,0|[h0|s1,1|s0,0|tx + y|s1,1|t)|]|teeeeeeee|[o1|[b4|tdddd|ta|[h0|[h2|t!x.|]|]|]|[o3|tbb|[v4|t!x.|s1,1|n|s0,3|]|s1,3|tbb|s2,2|s1,2|]|[o4|n|[H2|s0,3|teeeeeeee|t)|s0,2|s0,0|]|]|s1,2|]|[v2|tSUC n|s0,1|t==>|t!x.|tx + y|tgg|]
  #|30;3;ta|n|s2,3|[b1|s0,2|t==>|t!x.|]|ta|s1,3|[v0|thhhhhhhhhhhhhhhh|[b4|s1,2|]|]|t/\|t!x.|[o0|s2,2|s1,3|s2,1|[h4|[h1|n|]|tSUC n|]|t/\|]|s1,0|s2,3|t==>|[h1|[v3|n|[h4|tgg|]|t!x.|]|[H4|tSUC n|[o3|[b4|tbb|[v0|[b2|n|s0,2|t/\|s1,1|teeeeeeee|s1,3|]|[h2|s0,0|tccc|s1,1|tf|]|s1,1|[H4|t/\|teeeeeeee|tccc|s1,0|]|]|]|tx + y|t==>|t)|tccc|s1,3|]|[h3|ta|]|t!x.|]|n|s2,0|]|t==>|[b4|t/\|tSUC n|tdddd|[v0|[o4|s1,2|[h4|s0,0|[b4|ta|tx + y|t!x.|s1,1|]|s1,2|s0,1|]|[v4|tccc|tSUC n|]|[H2|[b0|s2,1|[H4|s1,1|s1,1|s1,0|s2,2|]|t)|t==>|]|[H2|tSUC n|[v0|s1,2|s0,0|s0,3|s1,0|s1,2|]|t(|[h4|s1,2|]|ta|[h1|s1,3|t(|tbb|t!x.|]|]|teeeeeeee|s2,0|thhhhhhhhhhhhhhhh|]|s1,2|t!x.|]|[v3|s2,3|s1,2|[v1|t==>|t!x.|n|]|]|t(|t)|]|[H1|s1,0|[o4|n|t)|tdddd|thhhhhhhhhhhhhhhh|]|[o2|[v1|tccc|tbb|]|]|tdddd|tccc|s2,1|]|]
  #|20;100;[h3|[v2|s1,2|tf|t==>|]|s1,2|[h3|t(|[H0|t(|[v3|t==>|s1,2|s1,0|t==>|[v3|s0,0|t/\|thhhhhhhhhhhhhhhh|tx + y|]|s2,2|]|t/\|]|teeeeeeee|tSUC n|t(|s0,3|]|s2,3|]|s1,0|[h3|[b4|s1,3|s1,1|s1,2|[H4|teeeeeeee|[o3|s0,0|s1,0|thhhhhhhhhhhhhhhh|s1,1|]|t/\|tccc|]|n|s0,2|]|ta|[H2|s0,0|thhhhhhhhhhhhhhhh|[H3|s0,1|tx + y|tgg|t(|t==>|]|s1,3|[h0|[o1|[o4|[H4|tccc|s1,2|s1,3|]|s2,3|tx + y|t/\|thhhhhhhhhhhhhhhh|]|[b3|[h3|tf|]|]|[v4|tSUC n|s1,2|s1,2|]|]|s1,0|s1,2|t==>|[b2|teeeeeeee|]|]|[v4|t!x.|tgg|tccc|t!x.|s1,3|]|]|t/\|]|[h2|teeeeeeee|]|s2,0|s2,2|[o3|ta|]|tx + y|[h0|tgg|s1,3|tccc|t!x.|s1,3|[o3|s1,2|t==>|s1,2|s1,2|[b1|[v1|[v4|[h0|t(|s1,2|tx + y|s1,3|]|[H4|n|t==>|teeeeeeee|s0,1|t/\|]|s1,1|t/\|[H1|s1,0|]|]|t)|tgg|tSUC n|[b4|[H2|n|s1,0|t==>|s2,1|tSUC n|s1,1|]|s1,2|s1,0|[v1|t/\|]|[v3|s1,0|]|]|[o1|s1,0|ta|[H0|s2,1|s0,2|t!x.|s1,0|s1,1|]|t!x.|[h0|ta|t==>|s1,2|]|tccc|]|]|]|]|]|n|t==>|s2,1|s2,3|[b4|[h0|thhhhhhhhhhhhhhhh|]|[o0|t)|ta|tccc|]|s0,2|s1,3|[H1|t)|[b2|t/\|]|[H4|thhhhhhhhhhhhhhhh|tgg|t/\|[b1|tf|s1,2|tf|tx + y|]|[h3|[h0|[H3|s2,1|n|t/\|tgg|s0,2|]|tSUC n|t)|[h3|s0,2|]|[h3|tdddd|tx + y|t==>|t/\|s1,3|]|]|]|]|]|]|[H4|t(|ta|s1,3|thhhhhhhhhhhhhhhh|t!x.|]
  #|10;100;n|tf|s1,1|s2,1|[o3|tx + y|s1,3|[h2|[h4|thhhhhhhhhhhhhhhh|tf|s1,2|ta|tgg|ta|]|[v1|[o2|[H1|[b1|s2,1|s0,0|s1,0|s1,2|s1,3|]|t)|]|s2,0|[b2|[v1|s1,0|t(|t(|]|t==>|s1,3|n|]|[h0|s2,0|t)|tgg|tf|]|[h2|thhhhhhhhhhhhhhhh|ta|s2,0|s2,0|tSUC n|thhhhhhhhhhhhhhhh|]|]|tf|ta|tgg|]|tf|[v4|[H1|s1,3|s2,2|]|]|]|[o3|s1,3|tdddd|[v2|[b3|[v1|[H4|s1,3|s1,0|ta|s0,0|s1,0|teeeeeeee|]|tSUC n|s1,1|s2,3|t/\|thhhhhhhhhhhhhhhh|]|s0,3|s1,2|tbb|t/\|ta|]|[b3|tSUC n|[b0|[H0|ta|]|[h0|t/\|s1,3|]|ta|t/\|t/\|]|]|t)|ta|]|tbb|]|tccc|]|t!x.|t!x.|tSUC n
  #|40;3;[b2|tdddd|n|tgg|tdddd|]|[H3|teeeeeeee|tgg|[b0|s0,0|[b4|tdddd|tf|[h0|[b1|n|t/\|t(|]|[v1|tgg|]|[b0|t!x.|[H0|tf|s2,2|]|]|tbb|[h1|teeeeeeee|]|tccc|]|]|]|]|tSUC n|tccc|thhhhhhhhhhhhhhhh|tccc|s1,3|[h3|[o2|[b1|s1,2|[h1|[H2|t/\|[o3|tdddd|s2,3|tx + y|]|teeeeeeee|]|tccc|thhhhhhhhhhhhhhhh|s2,3|]|s1,1|tf|teeeeeeee|tgg|]|s2,2|thhhhhhhhhhhhhhhh|t/\|s0,3|[b3|n|s1,2|s1,0|[v3|[v3|s0,0|[o2|n|tbb|s1,2|ta|]|teeeeeeee|tccc|]|tdddd|]|teeeeeeee|[v1|t(|t)|s1,1|thhhhhhhhhhhhhhhh|[H0|tx + y|]|]|]|]|s2,0|]|[o3|n|ta|]|[H1|tgg|[v1|tccc|[o2|tSUC n|]|s2,0|s2,2|[v3|teeeeeeee|tx + y|[h2|[b3|s2,2|ta|[h4|tgg|s1,0|s0,1|s2,0|]|tccc|tf|]|s1,2|t==>|s0,1|t)|tf|]|]|[H0|s1,3|]|]|s1,0|thhhhhhhhhhhhhhhh|]|[H3|s1,0|[H2|teeeeeeee|tdddd|t/\|s1,2|]|t/\|[o4|tbb|s1,1|[h3|[v2|[o4|s2,2|t(|tx + y|s2,2|]|]|tf|[H3|teeeeeeee|[b4|teeeeeeee|[v2|s0,3|teeeeeeee|]|s0,2|t)|]|]|]|]|]|tf|[b2|s0,0|t/\|[h1|t)|s1,0|tgg|tf|]|]
  #|40;5;t!x.|n|t!x.|n|s2,3|s1,0|s0,1|t/\|t/\|n|s2,2|[o1|[H2|tdddd|s1,0|]|t/\|s1,3|]|s1,3|[H4|tSUC n|]|[b1|s1,2|t)|]
  #|78;3;t)|tSUC n|s0,0|s1,2|teeeeeeee|ta|s2,1|thhhhhhhhhhhhhhhh|s2,2|tdddd|n|tgg|[H2|s0,2|]|[v4|[v1|[h0|tccc|t/\|s0,0|s2,3|s1,3|]|[v1|s0,1|s0,0|ta|tSUC n|t==>|]|ta|]|]|s0,2|t(|[h4|t)|]|[h4|n|ta|]|n|s1,0
  #|20;5;n|s0,0|tccc|[h3|[v2|[H1|t(|[h0|[o4|[h2|s1,3|s2,3|thhhhhhhhhhhhhhhh|]|[o4|s1,2|tbb|s1,1|s2,1|tccc|t/\|]|[H3|t(|s0,2|s2,0|s1,0|tx + y|s1,2|]|[h0|t==>|s2,1|s0,2|tgg|]|[b4|s1,1|t(|s1,3|s1,3|thhhhhhhhhhhhhhhh|ta|]|t!x.|]|tgg|[b0|s1,1|teeeeeeee|]|s2,1|]|[v1|[H0|t==>|s2,3|[v1|s0,1|s1,2|s0,3|]|[b2|s1,2|t!x.|s1,0|thhhhhhhhhhhhhhhh|]|ta|thhhhhhhhhhhhhhhh|]|t==>|tdddd|[H0|tx + y|]|s1,1|tSUC n|]|[b3|s1,2|ta|[v4|s1,1|t(|]|s2,1|[H1|s0,1|[H2|tccc|]|s1,3|teeeeeeee|]|tccc|]|]|s1,0|tbb|tSUC n|[b4|tbb|teeeeeeee|]|]|tgg|]|ta|[H3|[H2|[v2|t/\|t/\|teeeeeeee|]|]|[o1|t!x.|thhhhhhhhhhhhhhhh|t)|tSUC n|teeeeeeee|]|s1,3|]|s0,2|tSUC n|[v3|[b0|[b1|[H2|[o3|[h2|s2,2|tdddd|s0,1|]|s2,3|[h3|s0,1|t/\|s1,0|s1,2|]|tdddd|[H0|tSUC n|]|]|[v4|t!x.|]|s2,1|[h4|s1,3|tdddd|tbb|[h2|t(|t)|t)|s1,1|]|t==>|]|[H4|[v2|tx + y|t!x.|tSUC n|]|[o0|s1,0|s0,3|s0,1|s1,2|]|]|]|s0,1|]|]|[b2|s1,2|thhhhhhhhhhhhhhhh|]|thhhhhhhhhhhhhhhh|[v2|[o0|[h2|teeeeeeee|[o0|t/\|t(|s1,1|]|]|s2,1|]|t!x.|t!x.|s1,1|[b3|teeeeeeee|thhhhhhhhhhhhhhhh|s2,3|t!x.|]|]|s1,1|]
  #|20;3;[o2|s1,0|s1,0|[o2|teeeeeeee|[v1|s1,3|s2,0|]|[H2|[h4|[o2|s1,2|[b0|s1,1|t!x.|s1,1|tx + y|t==>|]|]|]|tgg|t!x.|]|s1,3|]|tf|teeeeeeee|tccc|]|n|s2,3|s1,2|s2,2|tdddd|n|teeeeeeee|[H1|[b1|teeeeeeee|tx + y|s1,2|]|ta|s2,0|s1,3|t==>|]|s1,0
  #|30;100;thhhhhhhhhhhhhhhh|s2,2|[v1|tccc|t==>|[b2|s0,0|tgg|tdddd|tbb|ta|t!x.|]|s1,3|]|[o4|s2,1|[o3|t(|s2,2|]|[H0|s2,0|[o0|s0,3|s1,0|ta|[H0|tSUC n|thhhhhhhhhhhhhhhh|t)|s2,3|tf|]|teeeeeeee|s1,1|]|tccc|tdddd|t!x.|s0,1|]|]|s1,1|t/\|t/\|tbb|tccc|s1,2|[o2|s2,2|]
  #|78;100;thhhhhhhhhhhhhhhh|s1,1|s1,1|[H4|t!x.|n|[b4|t==>|s1,3|s1,2|tdddd|]|]|s2,0|t)|[o0|tccc|tx + y|s1,0|tf|n|[o3|ta|[b4|[b0|s1,3|tSUC n|]|thhhhhhhhhhhhhhhh|t)|teeeeeeee|s1,2|]|s2,2|n|s1,0|[b0|[b1|tgg|[v3|tbb|t!x.|t(|]|[v3|[b4|t(|s1,0|]|t)|]|[b2|[o4|s1,3|t/\|s1,1|]|tgg|s1,0|[h1|s2,2|s1,0|s2,3|]|]|]|]|]|]|[o3|n|[b4|tccc|[b1|thhhhhhhhhhhhhhhh|ta|]|t)|[H3|tdddd|]|[h4|tbb|[H1|[H4|[H4|tdddd|s1,0|t==>|t(|tf|]|t/\|s2,1|[v0|s1,1|]|tccc|]|]|s1,2|[v3|tSUC n|ta|tgg|[b1|tccc|]|[H4|tgg|[H0|s2,2|s0,2|tdddd|]|[b4|tbb|t)|]|]|tf|]|s2,0|tSUC n|]|[v2|s0,0|s1,2|tSUC n|[h4|s1,2|s0,0|]|s1,1|s1,0|]|]|[o0|tccc|tdddd|tdddd|]|tSUC n|[b1|n|tSUC n|[o0|[H3|tbb|[H1|ta|tx + y|]|tf|s1,3|]|s2,0|[h2|t==>|t==>|]|]|s1,3|s1,1|]|]|[o1|t==>|[b1|tgg|[o2|[v4|tccc|s1,2|thhhhhhhhhhhhhhhh|s2,0|tccc|]|s1,0|[v0|[h2|teeeeeeee|s0,0|tgg|]|]|[v1|s1,1|tSUC n|]|]|t(|]|t(|s1,0|]|[b0|[v2|tf|]|[b4|s0,0|tf|[H0|[v2|t!x.|[b0|[H2|tx + y|t)|s2,2|s1,1|n|tx + y|]|t!x.|]|t!x.|[H1|[o1|t==>|]|t(|[v0|tf|s1,2|t==>|s1,1|tf|ta|]|]|]|s1,1|s1,1|s1,1|t/\|]|[h3|tx + y|s1,3|[b1|s1,3|[H3|tgg|t)|]|t!x.|s1,2|ta|]|[h3|[h1|s1,3|[H2|s1,2|s1,3|tdddd|tf|s1,0|s1,2|]|[H2|t!x.|t==>|]|tbb|]|teeeeeeee|]|]|[h2|[o3|[b4|[h4|s1,1|teeeeeeee|s1,3|tf|s2,0|s2,0|]|[b4|s1,3|s1,3|ta|s0,2|]|s0,2|[b1|tx + y|t/\|s1,0|]|t!x.|s1,2|]|s1,0|ta|[H1|t)|n|s0,0|s1,2|n|[b4|tSUC n|t(|s1,2|s1,3|]|]|]|t(|tx + y|]|]|s1,0|s0,1|]|s2,3|s1,0|s1,0|s2,0|[v2|s2,3|[H1|t(|n|t!x.|]|[b4|s1,0|tf|]|tx + y|s0,2|teeeeeeee|]|t!x.|[o3|s2,1|]
  #|78;100;[o2|[v3|s1,1|t(|s1,3|s1,1|]|s0,1|s0,2|tdddd|[H4|s1,2|[o1|tdddd|s1,2|s0,3|]|[v3|tbb|[o3|[v2|s1,1|]|]|]|tf|]|s1,3|]|[o1|t==>|tccc|s0,1|]|[H0|tgg|tccc|t==>|]|tSUC n|ta|tgg|tbb|s1,1|[H4|n|s0,2|]|t/\|s1,1
  #|78;5;[v3|thhhhhhhhhhhhhhhh|[b3|s0,3|s2,3|tSUC n|]|]|s2,0|s1,3|tgg|s0,1|s0,0|s1,3|s2,2|s1,3
  #|10;100;[h1|tbb|t)|s1,1|tSUC n|t/\|ta|]|[H3|thhhhhhhhhhhhhhhh|s2,0|s0,3|]|t==>|tx + y|tccc|teeeeeeee|[b2|s1,0|thhhhhhhhhhhhhhhh|s1,2|]|s2,2|[H3|t/\|t)|t!x.|s1,2|s1,1|]|tf|[h4|teeeeeeee|]|tccc|t(|s2,2|ta|t!x.|t==>|s2,3|t)
  #|10;100;[v3|s1,0|]|tdddd|[o2|[o2|tbb|[o1|s1,1|s1,0|[b0|s0,1|tdddd|]|s1,0|s0,3|[v2|s2,2|]|]|t==>|]|s0,3|s0,0|]|[o0|t==>|[H3|[o2|s2,3|]|[v4|tdddd|]|[h4|s2,1|]|thhhhhhhhhhhhhhhh|]|]|[o4|s0,1|tccc|t!x.|s1,1|]|[H2|[o0|tSUC n|[o3|ta|tf|[v2|s1,0|s1,2|n|]|[h1|tSUC n|tx + y|[h3|s1,3|tSUC n|s1,1|[o4|s1,2|s1,1|s0,1|]|thhhhhhhhhhhhhhhh|tccc|]|[o1|t(|ta|tSUC n|s0,2|s2,2|s0,2|]|[v4|[v2|s1,1|s1,2|n|s1,2|s1,3|]|]|]|s1,3|]|]|]|ta|tx + y|s2,0|[H0|t(|thhhhhhhhhhhhhhhh|n|]|t==>|thhhhhhhhhhhhhhhh
  #|40;100;tgg|tx + y|tgg|t!x.|s1,1|t/\|t==>|[H1|s1,0|t!x.|s1,1|]|n|n|[b2|[o4|ta|s1,1|t)|[h2|t!x.|t==>|[h4|t/\|s1,0|t(|]|]|teeeeeeee|]|[b2|tSUC n|[H4|tx + y|]|t(|n|tx + y|]|t(|[b4|n|t/\|teeeeeeee|thhhhhhhhhhhhhhhh|s1,1|s2,0|]|]
  #|78;3;tccc|[b2|[b3|s0,3|[H3|[b0|[h4|[h2|s0,1|t(|s2,3|t/\|]|tgg|t!x.|tf|[o3|tdddd|tgg|tgg|tx + y|n|]|tx + y|]|[H3|[v2|s2,0|s1,2|s2,3|]|s2,0|[h1|t/\|t(|tf|s0,0|]|]|n|]|tgg|t)|]|tf|]|s1,1|[h1|[H3|[v1|s2,0|thhhhhhhhhhhhhhhh|]|teeeeeeee|tdddd|]|tccc|tSUC n|s1,0|ta|]|]|[h2|t/\|tgg|t!x.|[v2|n|]|]|s2,0|tx + y|t(|[b4|tbb|t)|]|tSUC n|thhhhhhhhhhhhhhhh|tf|[H3|tx + y|n|tSUC n|t!x.|t)|]
  #|20;100;s1,2|tccc|[H4|teeeeeeee|s1,2|]|t!x.|s2,0|s1,3|[b0|[H2|s1,2|s1,3|tf|t/\|tx + y|]|]|s1,3|[b0|s0,3|[v2|s1,0|s1,0|[b0|[h4|ta|[H1|[v3|s1,0|t!x.|s1,2|]|t/\|]|[v4|tbb|]|[o1|s1,3|[o4|s1,0|s1,1|]|s0,0|[o2|teeeeeeee|s2,0|t/\|]|[v3|t==>|s1,2|tSUC n|]|[h1|s0,0|n|s1,0|t!x.|s1,0|]|]|tf|t!x.|]|]|[h2|[h2|[H1|s1,3|]|]|]|]|tx + y|s1,0|s1,0|n|]|[o4|[h1|[v2|[v4|[h4|s1,3|t)|s1,3|tccc|[o0|s2,2|s1,3|s0,2|s1,2|s1,0|]|]|[o4|[h2|s2,3|s1,2|s1,3|t==>|]|]|tSUC n|[v1|tgg|[o4|s0,2|]|tgg|[h2|tdddd|s2,2|t!x.|tx + y|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|n|]|t(|]|s1,3|[o3|n|[v1|s0,0|]|[o3|s1,2|s1,1|tccc|tSUC n|tccc|]|s2,1|thhhhhhhhhhhhhhhh|[o2|s0,0|[H0|n|t)|tf|tccc|]|tx + y|tSUC n|]|]|n|ta|]|[b3|t)|]|tbb|tx + y|]|s2,3|]|s1,3|tdddd|thhhhhhhhhhhhhhhh|[o1|[h2|tx + y|thhhhhhhhhhhhhhhh|]|[v3|[H3|s2,0|tbb|n|tgg|]|tf|s0,1|s0,1|tbb|s1,2|]|t==>|s1,1|tSUC n|[H1|[h1|s2,0|s0,3|s2,2|]|t)|n|]|]|[b1|[b4|tSUC n|t/\|[b3|s2,1|[o2|t)|]|[H0|tSUC n|tgg|[H1|[v4|tgg|s1,2|]|tSUC n|]|tdddd|tSUC n|]|]|ta|s2,3|]|]|tgg|[b0|s0,3|t!x.|s2,2|n|tx + y|[v4|teeeeeeee|ta|]|]
  #|10;5;t==>|tf|s0,3|tx + y|tbb|tbb|s2,3|t(|s1,3
  #|10;100;[h0|[h0|[h1|[v3|s2,3|t/\|tf|s1,0|tccc|]|[o4|t(|s2,0|]|[b3|teeeeeeee|[b3|s1,1|]|n|]|s1,3|[v1|ta|s0,1|t(|t==>|[v2|s2,1|]|]|ta|]|s2,3|[o4|[h1|s2,0|tdddd|[v1|s0,2|teeeeeeee|t/\|t!x.|[v0|s1,1|s2,1|s0,1|]|]|]|tbb|t(|[h4|teeeeeeee|tSUC n|s2,1|tf|[b1|[h0|tdddd|tbb|]|t==>|s1,2|[h2|tx + y|s0,2|s2,1|tf|s1,2|s1,1|]|[h2|tSUC n|s0,1|tf|]|tbb|]|]|s0,0|tbb|]|]|n|tSUC n|t!x.|]|t==>|ta|tbb|t==>|s2,3|[h2|s1,1|s2,0|]|t)|t/\|[H3|[o4|tf|[h0|tx + y|thhhhhhhhhhhhhhhh|]|[o0|[o1|s2,2|]|]|thhhhhhhhhhhhhhhh|tf|]|tccc|s1,0|s1,3|]|[h3|tbb|s2,0|tSUC n|]|[b3|s1,0|n|]|tgg|s0,0|tSUC n|s1,0|[H2|[H0|s0,3|s2,1|tbb|[h3|tf|tgg|]|]|s2,2|tSUC n|s1,3|[v4|s1,0|s0,1|n|s1,1|]|]
  #|40;100;tf|[H3|s1,1|s0,0|s1,2|s1,1|tccc|[h0|tdddd|[o0|[v1|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|s1,0|]|t==>|s1,0|]|]|s1,3|teeeeeeee|[v0|t/\|t!x.|[H4|[b0|[v0|[H0|t)|]|[o3|[b0|s1,1|t/\|]|t)|n|]|t!x.|[v0|s2,0|[o0|teeeeeeee|s1,0|]|tgg|s1,0|thhhhhhhhhhhhhhhh|]|s1,1|[v3|[h0|s1,1|tf|tccc|]|t(|s1,0|n|[b0|s1,3|s1,1|s1,2|tgg|t)|]|t==>|]|]|]|[h4|s1,1|thhhhhhhhhhhhhhhh|s1,1|t!x.|]|[b1|[h3|t)|s2,1|ta|[v1|[o2|s1,2|s1,2|s1,2|]|s1,3|tccc|]|]|tf|tgg|s1,2|[h4|s2,2|]|[H1|t(|tdddd|s0,0|[H4|s1,2|thhhhhhhhhhhhhhhh|teeeeeeee|[h1|s1,2|s1,2|s1,0|tgg|]|tx + y|]|t/\|s1,2|]|]|s1,0|s1,3|s2,0|]|[v2|[b1|s1,3|]|[b0|[o4|[b4|s0,1|t!x.|ta|tbb|t!x.|tgg|]|s0,0|[h3|s1,2|[v1|tdddd|t)|t==>|s0,2|thhhhhhhhhhhhhhhh|s2,1|]|]|t(|]|tgg|[h3|[v2|ta|[h2|s1,0|]|teeeeeeee|]|t/\|]|]|]|]|[o2|tx + y|[h3|t==>|ta|]|]|s1,2|[h3|t(|]|s1,2
  #|78;5;[h3|tf|[v2|[h0|s1,2|[H0|s1,1|tccc|]|]|tx + y|[o4|thhhhhhhhhhhhhhhh|]|s1,1|]|t!x.|[b3|s1,2|s1,0|[h4|[v3|[h4|n|tbb|t)|[b1|s1,1|tbb|tf|s2,0|s1,2|]|[H0|tgg|]|[o4|s0,3|t(|s0,2|s0,2|s0,2|]|]|t)|s1,1|s1,3|s1,3|s1,3|]|thhhhhhhhhhhhhhhh|tbb|[b4|t==>|ta|[h2|t!x.|tgg|[h4|thhhhhhhhhhhhhhhh|t)|s1,1|s1,1|]|[H0|s1,0|s1,2|]|]|tx + y|]|]|s2,2|]|]|s1,0|[H2|[v1|[b2|s1,0|t(|]|]|tbb|tf|s2,0|t/\|t)|]|tSUC n|[v2|[o3|s2,1|s0,1|tSUC n|tx + y|[H0|t/\|tbb|s0,3|[o1|s1,2|s1,1|s1,2|[v1|tx + y|[o4|s1,3|s0,1|tgg|tSUC n|tccc|]|t(|t==>|[v1|s1,3|teeeeeeee|t)|s1,2|s2,1|]|]|t)|s2,1|]|]|]|]|tbb|[b0|t(|[v0|t!x.|[v3|s1,1|]|s1,2|t==>|t!x.|s1,0|]|t==>|[b3|s2,0|s0,1|[v0|s0,1|[H1|t/\|[H0|[b1|s1,3|s2,3|tdddd|]|s0,2|[h4|t)|s1,1|ta|s2,3|s1,2|s1,3|]|]|]|]|]|tccc|[v3|s2,2|]|]|[v3|[v2|tx + y|s1,0|t/\|[H0|[o1|s1,3|n|tSUC n|]|s1,3|[H3|s1,3|tdddd|s1,1|tccc|]|teeeeeeee|]|s1,3|tccc|]|tgg|[b3|s1,3|[v1|[o2|s0,3|t(|[H4|teeeeeeee|thhhhhhhhhhhhhhhh|teeeeeeee|s1,1|]|s0,2|tdddd|teeeeeeee|]|[h3|[o2|tgg|tSUC n|s1,3|t!x.|tgg|]|]|t!x.|thhhhhhhhhhhhhhhh|]|tf|ta|tbb|]|[v2|[o3|thhhhhhhhhhhhhhhh|]|]|]|tf|t==>|tx + y|[h1|s1,3|thhhhhhhhhhhhhhhh|]|[b2|tSUC n|]|t(
  #|10;100;[H0|teeeeeeee|t)|]|tdddd|[o0|tdddd|s2,2|tgg|[H1|t!x.|tSUC n|s2,1|[h3|thhhhhhhhhhhhhhhh|[b1|s0,2|s0,0|t==>|s2,3|]|[o3|s1,3|tf|]|s0,3|n|[H3|s0,0|[v4|t/\|[H2|s1,1|tf|teeeeeeee|]|teeeeeeee|]|[v3|[v1|thhhhhhhhhhhhhhhh|tccc|]|[h1|s2,2|s2,3|tgg|s2,1|s0,3|thhhhhhhhhhhhhhhh|]|t/\|tbb|tgg|]|[h4|t/\|thhhhhhhhhhhhhhhh|[v0|s1,1|thhhhhhhhhhhhhhhh|s0,2|tccc|]|tbb|]|tx + y|[H0|s1,3|s1,2|[h2|n|]|teeeeeeee|t==>|]|]|]|]|tf|]|tdddd|s1,2|s1,1|s1,2|thhhhhhhhhhhhhhhh|tgg|tccc|[v2|t!x.|[b4|ta|s0,1|]|]
  #|78;100;[h2|[H3|[o4|n|[o0|[h2|n|[b4|s0,1|s1,2|s0,2|s0,3|]|]|tSUC n|t(|t(|]|]|s1,1|tf|s1,1|]|t==>|ta|[v2|s0,1|[o4|s1,1|]|[b3|[v0|teeeeeeee|[b3|[H4|s1,1|]|s2,3|[h0|s1,1|s1,0|teeeeeeee|s1,2|ta|s0,1|]|tccc|[H1|s0,1|t/\|s2,0|s1,1|tbb|t/\|]|]|]|[v4|s2,1|teeeeeeee|[h3|t)|s1,2|thhhhhhhhhhhhhhhh|s2,3|s1,0|]|[o0|tf|[H0|s1,2|thhhhhhhhhhhhhhhh|t!x.|s1,0|s1,0|tx + y|]|t(|]|]|s1,0|]|tccc|s1,2|tSUC n|]|]|[o4|[h0|[h2|ta|thhhhhhhhhhhhhhhh|[h0|ta|s2,3|[v4|teeeeeeee|s1,1|]|[h3|[v1|s1,3|teeeeeeee|]|tccc|ta|teeeeeeee|[o4|s1,2|s1,0|s1,2|s2,2|]|]|t(|]|t(|]|t/\|s1,3|]|]|tf|ta|s1,0|[H3|[v4|s1,1|[v0|t(|s2,1|[b3|tbb|[v1|t!x.|s2,3|s0,0|t!x.|[h2|tdddd|t/\|]|]|t(|t==>|s1,3|s1,3|]|]|s1,0|tccc|]|[v4|tdddd|]|[h0|tdddd|[H2|s1,1|[v3|ta|]|]|s1,3|n|ta|]|tccc|s0,2|]|s1,3|[b4|t/\|s0,0|s0,3|tbb|s1,0|tccc|]|ta|t)|tx + y|tSUC n|thhhhhhhhhhhhhhhh|tf
  #|30;100;teeeeeeee|teeeeeeee|s2,0|t(|t)|s1,3|s1,1|[v1|tgg|tSUC n|[b4|s1,2|s1,0|s1,2|]|tSUC n|[h4|tbb|s1,2|s0,0|s1,3|[o0|[h2|thhhhhhhhhhhhhhhh|tf|]|n|tgg|s0,1|tSUC n|]|ta|]|]|s1,2|tbb|[h2|[o4|[o3|[v1|s1,3|t)|s1,2|s0,1|s1,2|]|]|tbb|t/\|t!x.|n|]|]|s1,1|s1,2|tSUC n|[o3|s1,0|t==>|s2,1|t)|tgg|[v3|tccc|s0,3|]|]|s2,3|[H1|s1,0|s0,3|t(|tdddd|s1,3|s1,0|]|s2,3|thhhhhhhhhhhhhhhh
  #|40;100;s1,3|s0,0|[b4|[H1|ta|s0,3|tSUC n|s1,1|]|]|teeeeeeee|ta|tf|t==>|s1,3|tgg
  #|40;100;t(|[o2|tdddd|]|[h4|tf|]|ta|[b0|tx + y|tdddd|tx + y|[h1|tgg|s0,2|s0,0|[v2|[o4|s0,3|s0,2|[h0|teeeeeeee|t!x.|s1,2|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|[b2|s1,3|tdddd|s0,2|s1,2|teeeeeeee|s1,2|]|]|tbb|[b2|[h3|thhhhhhhhhhhhhhhh|tdddd|teeeeeeee|teeeeeeee|s2,1|s1,2|]|]|[o1|n|thhhhhhhhhhhhhhhh|s1,2|[v4|s2,3|t==>|s1,1|t/\|]|]|]|[h0|s1,1|tdddd|]|tccc|[b1|tf|t)|[H4|tccc|thhhhhhhhhhhhhhhh|tbb|]|s1,3|]|[H1|s1,0|tSUC n|s1,1|tdddd|[b0|tf|]|[v1|s1,0|tf|[H4|tf|s1,3|t/\|]|s1,3|[v2|tgg|tf|tccc|s1,2|]|]|]|]|ta|]|tbb|]|[b2|tbb|[H0|[b3|t(|]|s1,1|t==>|tbb|]|tf|tgg|]|[h0|t(|[b0|s1,0|s2,2|[o1|t!x.|[H0|s0,0|]|s2,0|]|s0,2|s2,0|tdddd|]|tdddd|s2,1|]|[h1|t==>|t==>|[h3|s1,0|s1,3|s0,0|s0,0|s0,1|tgg|]|n|t/\|]
  #|78;3;[h2|s1,3|s1,1|]|[b2|[o4|[b3|s2,2|[b1|[v0|tbb|]|s1,0|teeeeeeee|s1,0|]|teeeeeeee|]|s0,2|]|[b4|n|s1,2|s2,0|tgg|[o2|tx + y|s2,2|s1,1|s2,3|tf|]|]|teeeeeeee|s1,2|]|[b1|t/\|]|s1,2|[H0|tf|t!x.|t==>|[v3|tdddd|]|t==>|]|s1,1|[v2|[b0|[o3|s1,2|]|s0,2|[b4|[b1|[H0|[b2|s1,2|tbb|s1,0|tf|s2,1|s1,2|]|tbb|[h3|s0,3|s1,2|s1,3|]|[b2|s2,0|]|]|[h3|tSUC n|t!x.|t(|[h1|tdddd|]|]|t(|]|]|s0,3|[o4|thhhhhhhhhhhhhhhh|[v1|ta|[H1|s0,1|tdddd|s1,0|[h1|s2,1|s1,3|s0,1|s1,1|s2,1|s1,0|]|s1,1|tSUC n|]|thhhhhhhhhhhhhhhh|tf|tf|]|s0,1|n|s1,3|[b1|t!x.|tf|teeeeeeee|[b2|[o3|s2,0|]|tbb|s1,3|s2,2|s0,0|[b2|s0,0|s1,2|s1,2|tf|]|]|[h1|t(|]|]|]|]|[b0|s1,0|s1,1|tdddd|]|s1,2|ta|s1,0|]|s2,3|s1,0|[b4|[b2|s2,1|[o2|[o3|[b4|t==>|[v2|tccc|]|]|tccc|[v4|tSUC n|tdddd|t!x.|[v0|s1,3|s1,2|s1,3|s1,1|s2,2|s1,2|]|]|s2,3|[H3|[o3|s0,3|]|s1,0|]|]|t)|[b0|t!x.|s1,1|[v2|n|[h4|s1,1|tbb|]|t==>|tgg|t/\|s1,0|]|tbb|s1,1|]|]|t)|]|thhhhhhhhhhhhhhhh|s0,1|]|tf|t/\|tx + y|[b4|t(|]|t)|[H0|[o4|t!x.|[o4|tgg|s2,0|s2,0|[b2|t==>|tbb|t)|t)|teeeeeeee|]|tdddd|]|[b3|s1,2|t(|[v4|[o4|[b0|s0,1|s0,3|tdddd|s2,3|s2,0|s1,1|]|thhhhhhhhhhhhhhhh|[o3|s0,3|]|[h1|s1,3|t)|tccc|s2,3|tbb|]|tbb|thhhhhhhhhhhhhhhh|]|[v0|n|]|t)|[o3|t/\|[o1|s1,1|t!x.|tgg|s0,0|s1,0|]|[o4|s1,1|s2,3|s1,0|]|s1,3|ta|]|[H3|s0,0|t==>|s1,3|t!x.|tf|]|teeeeeeee|]|[v1|s2,2|s1,0|[v0|t)|[h2|t!x.|n|tf|tx + y|teeeeeeee|]|]|tSUC n|[b1|thhhhhhhhhhhhhhhh|[o0|tbb|s1,0|tdddd|]|]|]|]|[h0|t)|t!x.|]|s1,0|]|t(|tbb|tdddd|[v4|ta|]|t/\|]|n|s2,2
  #|10;100;t/\|[b2|[v3|s2,1|t)|ta|s2,3|]|tx + y|[v3|[v3|t(|[h0|tbb|s1,1|s0,2|t)|t!x.|]|s1,3|]|tx + y|[v2|t!x.|]|s0,0|]|[v0|tccc|s1,0|tbb|n|n|]|]|[h1|t(|[H2|[H3|teeeeeeee|[H2|t!x.|[h0|n|]|]|s1,3|[H4|[v4|s1,2|[o3|s1,1|s2,2|]|tx + y|]|]|[H0|[b0|s1,1|tSUC n|]|[v4|tdddd|t)|s1,2|]|tf|[h2|t(|]|s1,1|s1,1|]|tbb|]|t)|t)|tccc|tbb|]|tSUC n|]|t(|s1,2|t/\|tSUC n|tdddd|s0,1|t)
  #|40;5;tbb|s1,2|[o2|s1,2|t(|tSUC n|t==>|s2,3|s1,0|]|[o1|tbb|tgg|t/\|[h0|[o0|[o3|teeeeeeee|]|s0,2|n|tbb|t)|]|s1,1|tccc|[H4|[b3|[H0|[H0|tdddd|s0,2|]|tccc|]|s1,0|s1,2|s0,2|]|]|t==>|]|]|[b4|s1,0|]|[o2|s1,0|[v3|s1,2|[H1|[v0|t/\|s0,3|s1,1|]|[o4|s1,3|s0,3|[h2|s2,1|]|s1,3|]|[b3|s1,0|[h0|[b0|t!x.|s1,3|tccc|s0,1|s2,3|s2,3|]|t/\|[b4|n|s2,0|thhhhhhhhhhhhhhhh|tx + y|]|tSUC n|]|tbb|s2,2|]|tbb|s0,2|]|s2,0|teeeeeeee|]|teeeeeeee|tSUC n|t(|]|[H1|[o4|[H4|s1,0|s1,3|s0,0|tf|t==>|]|[h3|t(|thhhhhhhhhhhhhhhh|[H2|s2,3|t/\|]|s1,2|s2,0|s1,2|]|[h0|tdddd|s1,3|[o3|tf|[H4|teeeeeeee|[H1|s1,3|s2,0|]|t==>|s1,2|[h2|s2,0|]|]|[b2|t==>|t)|[H2|s1,3|teeeeeeee|]|[v1|s1,2|s1,3|s1,1|tx + y|n|t(|]|]|s1,0|t)|t(|]|s1,0|t!x.|]|t/\|]|[h3|s1,0|]|[H4|[v0|t(|tf|t==>|[o0|t/\|s2,0|[v0|ta|s1,2|tx + y|s2,1|]|]|]|t(|]|]|tSUC n|t(|t(|thhhhhhhhhhhhhhhh|tgg|[H0|s0,2|]|thhhhhhhhhhhhhhhh|[H0|[b0|s2,2|[o4|tf|tbb|[H0|s1,2|]|[h4|t)|]|t(|]|[H0|s1,1|tf|[v2|t/\|t!x.|s1,1|s1,2|[h2|teeeeeeee|tgg|s1,3|]|[H0|[o3|s2,0|]|t(|t!x.|s2,2|[v4|tbb|s1,2|t(|s1,3|]|]|]|s0,0|t)|]|[H1|t)|]|tdddd|]|]|tdddd
  #|30;5;[H3|t!x.|[H0|[o1|s1,3|s0,1|t/\|]|]|tdddd|[H2|[o2|t)|s1,3|[h4|t/\|ta|s2,1|s1,1|]|[o0|n|[h1|n|t(|]|tSUC n|]|]|s2,1|s1,1|s1,2|t(|]|]|s1,3|[v0|teeeeeeee|t(|]|[b3|t/\|[v3|[H2|n|]|]|t/\|[h0|[v3|[v3|tf|ta|s2,3|]|[h2|s2,1|]|ta|thhhhhhhhhhhhhhhh|ta|n|]|tx + y|s0,1|[v0|s1,1|[o3|ta|t/\|s1,3|[H3|[b3|s0,0|ta|s0,2|s1,2|s0,1|]|t!x.|[b3|t==>|tdddd|t==>|tgg|s0,0|s2,0|]|]|]|tgg|tSUC n|tbb|[h4|[h1|s0,0|n|tccc|teeeeeeee|s1,0|]|[b1|t==>|[H0|t==>|s1,1|tccc|s2,2|s1,3|]|t!x.|tdddd|ta|tdddd|]|[h4|s0,3|]|tx + y|]|]|s0,0|[v0|tdddd|tbb|t/\|tbb|]|]|tSUC n|]|tf|[H3|teeeeeeee|s1,3|tx + y|[H0|[b4|t==>|tx + y|[o1|s1,3|tSUC n|[b3|s1,2|[h3|s1,1|tSUC n|]|[h0|s1,2|]|s1,1|s1,2|]|tccc|[H2|[b1|tx + y|]|s1,0|s0,3|[h2|tccc|]|]|]|tccc|[o2|s1,0|t/\|]|[v4|[v0|[b1|t(|s1,0|s1,2|s1,3|tf|]|t/\|tdddd|t/\|teeeeeeee|]|thhhhhhhhhhhhhhhh|]|]|[b2|tdddd|]|[v1|[v2|tx + y|[H4|t)|s1,1|s1,1|]|s1,2|]|t)|[v0|tx + y|[o3|s2,2|]|tSUC n|]|s1,1|tgg|]|]|tgg|]|tdddd|s1,2|[H0|t(|]|s1,2|tf|s2,3|[b2|tbb|]|s1,2|s1,2|t==>|[h4|t==>|[o3|[H1|tdddd|s2,2|s1,1|]|s1,0|]|tbb|t/\|[v4|teeeeeeee|s0,0|[v1|s1,3|s1,0|s1,3|t(|s1,0|]|s1,0|s1,3|]|]|s1,1|t(
  #|10;100;s1,0|ta|s2,2|[b4|s2,0|s2,3|s0,3|s1,0|]|[o4|s1,0|[h1|tdddd|s1,2|s1,3|]|t==>|]|[h4|s1,1|tdddd|[o1|[H1|t/\|s1,3|[H4|tccc|[H3|tbb|s1,1|s2,0|[v4|s1,3|s0,3|]|[b1|s1,0|t(|s0,1|s1,3|]|[H4|s1,1|s1,3|]|]|[b4|tbb|]|s2,0|]|tgg|tccc|[v1|t==>|[o0|t==>|tbb|]|t)|thhhhhhhhhhhhhhhh|s0,1|]|]|tbb|t==>|]|s1,3|s1,3|[H3|s1,0|[v0|s1,0|[h2|[v0|[o4|s1,0|teeeeeeee|tccc|tdddd|s1,1|s2,0|]|]|n|[h3|tf|tSUC n|[o1|s1,3|]|[h2|n|s1,1|s2,1|tgg|ta|t==>|]|]|[b0|tSUC n|tccc|t)|]|s1,0|]|t/\|[b2|[v4|[h2|thhhhhhhhhhhhhhhh|]|s1,3|t)|tf|tSUC n|s1,1|]|[h3|s1,0|s2,2|s1,3|t(|t/\|]|]|]|]|]|tbb|s1,2|tgg|s2,3|[h2|teeeeeeee|]|t(|tdddd|tccc|[H0|t(|tbb|t)|s1,2|]|s1,1|[H1|tbb|[H3|s1,3|]|[H2|n|]|[b4|t!x.|s0,1|tSUC n|tSUC n|]|]|tccc|s1,3
  #|20;5;[H3|teeeeeeee|[h2|[h0|n|s1,3|ta|]|[b3|t(|[b2|[h2|s1,3|[v1|s1,2|s2,3|thhhhhhhhhhhhhhhh|ta|s2,2|]|tdddd|[o4|s1,2|tf|n|thhhhhhhhhhhhhhhh|s0,1|s2,2|]|]|[H0|s2,2|[h2|ta|s1,1|s0,3|]|t==>|s2,3|tSUC n|]|tx + y|tf|s1,0|]|s1,2|]|s0,0|n|]|s0,3|]|t(|[v0|s1,1|]|[v1|ta|s1,3|[b1|[v3|ta|tSUC n|teeeeeeee|[H2|[o4|s0,2|]|[b2|[v4|s0,2|s2,0|]|[o1|tf|s2,1|]|[b2|tccc|n|s1,3|s1,3|]|s2,2|]|ta|[h0|s2,0|n|thhhhhhhhhhhhhhhh|[h4|s1,2|]|]|]|]|n|]|]|ta|s1,0|teeeeeeee|thhhhhhhhhhhhhhhh|[h0|s1,0|[v3|[H4|[b1|t)|[v0|s1,3|s1,0|]|s1,1|s1,1|s0,2|]|[o0|s2,0|tccc|]|tf|s1,3|t(|[H4|s2,2|[h1|tf|n|s1,1|s0,0|[o1|t!x.|s2,0|tSUC n|]|tSUC n|]|tx + y|]|]|]|thhhhhhhhhhhhhhhh|]|[H4|[h4|[b3|[b3|s1,1|]|t==>|]|s2,2|]|ta|s2,0|t(|[o1|tccc|[b4|n|tgg|[b1|t/\|n|t/\|t(|teeeeeeee|thhhhhhhhhhhhhhhh|]|s0,2|s0,1|]|]|]|s1,0|tgg|thhhhhhhhhhhhhhhh|[H1|tdddd|tdddd|s2,2|]|s2,2|t!x.
  #|40;100;tdddd|teeeeeeee|t==>|s0,0|s1,1|s1,2|tdddd|tdddd|t==>|ta|s1,0
  #|40;100;[h2|n|[o3|[h3|[o1|s0,0|s0,3|[o3|s0,0|tbb|[v0|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|tccc|s1,2|s2,0|]|s0,2|s2,3|]|s0,2|]|[h3|tdddd|]|[o4|[b3|[v3|s1,3|s1,2|s1,0|s1,3|s2,1|]|t)|]|tdddd|tdddd|[h2|[b0|s0,1|s2,3|]|]|]|teeeeeeee|]|]|tx + y|[o2|s1,3|[b1|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|t!x.|[H2|tx + y|tgg|]|t)|]|[b0|s1,3|[h2|[o4|t)|s0,2|[H3|t!x.|[H0|s0,0|s1,2|s1,3|s1,2|s1,3|teeeeeeee|]|[b3|s2,1|s1,2|t)|s1,2|s1,3|t!x.|]|]|ta|s2,1|]|[v2|[b3|[b0|t==>|s0,1|s1,1|s1,3|]|[h4|tx + y|s1,2|]|t==>|t(|[v1|thhhhhhhhhhhhhhhh|t==>|s1,0|]|t!x.|]|ta|[H3|s2,3|[H3|n|s1,0|tbb|t/\|tx + y|tccc|]|]|s2,2|teeeeeeee|n|]|]|]|[h4|[o0|[v2|thhhhhhhhhhhhhhhh|[h0|s2,2|[v3|s1,2|s1,2|]|t(|[H3|s1,2|s1,0|s1,3|]|[v2|s2,2|s1,2|s1,0|s1,2|s1,2|t(|]|]|s1,1|tccc|t(|]|s2,0|t==>|[H1|[b1|[b2|s1,0|s2,0|n|n|s1,0|]|]|n|s2,0|t)|s1,1|]|tbb|s0,3|]|s0,3|thhhhhhhhhhhhhhhh|[H0|tdddd|[o2|thhhhhhhhhhhhhhhh|[o2|[b4|s2,3|tbb|]|[b3|tf|]|]|[b4|s1,3|s1,0|t(|]|]|s1,1|[o2|s1,2|thhhhhhhhhhhhhhhh|[b2|s1,0|[h0|s1,2|tbb|tbb|tccc|]|]|]|s1,0|]|tbb|]|]|tx + y|tf|t)|[v1|ta|s1,1|[h3|tSUC n|s1,2|]|tbb|s1,1|]|teeeeeeee|tx + y|t==>|t/\|t)|[v1|s1,1|thhhhhhhhhhhhhhhh|tSUC n|]
  #|10;100;s0,3|n|t/\|[v0|thhhhhhhhhhhhhhhh|]|s1,2|s1,3|s1,0|tgg|t!x.|s1,2|tgg
  #|78;100;tccc|[H3|[o1|s1,1|t/\|tbb|s1,0|s1,1|s1,0|]|[h0|tccc|tdddd|ta|]|[b4|tdddd|s1,0|tf|[o4|t/\|t!x.|]|tbb|]|s1,2|[b3|t!x.|t!x.|s0,1|[b2|tccc|[H4|s1,2|]|[v3|thhhhhhhhhhhhhhhh|]|]|]|]|s1,2|t)|tx + y|s1,1|tx + y|thhhhhhhhhhhhhhhh|[v0|[b0|[b1|s1,3|s1,1|]|t(|tx + y|]|s2,0|tbb|thhhhhhhhhhhhhhhh|tdddd|[v3|[b3|s1,3|]|t(|s1,3|t==>|]|]|[h1|s2,1|s1,3|t(|[b4|teeeeeeee|tSUC n|tf|t/\|[h1|s1,1|[h4|thhhhhhhhhhhhhhhh|s0,1|[h0|tbb|s1,3|teeeeeeee|t(|t(|]|s0,3|t!x.|[b2|s2,3|tccc|t!x.|]|]|]|s1,0|]|s1,0|s1,2|]|t!x.|[h2|[v1|s1,2|[h4|teeeeeeee|s1,0|tf|s0,0|tx + y|n|]|teeeeeeee|s2,1|[b2|t==>|tSUC n|s2,1|t/\|]|]|teeeeeeee|]|ta
  #|40;100;thhhhhhhhhhhhhhhh|[o0|s1,1|]|t==>|s2,2|[b3|[b0|tf|]|[H1|[H2|[H3|[v2|t/\|t!x.|t(|]|]|[b3|teeeeeeee|n|[v0|[h2|s2,0|s1,2|]|tccc|[b2|s1,0|]|]|[v2|[b4|tbb|tgg|s1,3|s1,1|s0,1|s0,0|]|s1,2|[h2|s2,2|s1,0|s1,1|]|[v2|tdddd|t)|s1,2|]|s2,3|teeeeeeee|]|]|tdddd|n|]|[v3|s1,0|[v4|tf|[H4|[H4|s1,3|s1,1|]|]|tccc|[v1|n|[o0|teeeeeeee|s1,0|]|[H2|s0,3|s1,0|t)|tbb|s0,1|]|t(|]|]|[v0|[o3|tgg|t!x.|t/\|t(|[o1|t)|s1,0|]|]|t(|[h3|[v4|t)|t==>|]|[h4|s2,3|tSUC n|thhhhhhhhhhhhhhhh|s0,1|s0,1|s2,3|]|n|thhhhhhhhhhhhhhhh|tdddd|]|]|[H3|t)|s0,0|]|s0,2|]|]|[v0|t==>|t!x.|tf|]|]|[v4|tx + y|t)|[b2|t==>|thhhhhhhhhhhhhhhh|s0,1|[o3|s1,2|tf|s1,1|]|]|tccc|s2,3|t)|]|[v1|s1,1|]|tgg|[o3|s2,0|thhhhhhhhhhhhhhhh|s2,1|n|s2,0|]|[b0|t/\|s0,2|ta|]|[v0|t!x.|[H1|teeeeeeee|tdddd|s2,0|n|]|tx + y|]
  #|30;5;tf|[o1|teeeeeeee|teeeeeeee|]|[H1|s1,2|tSUC n|[h1|s0,3|[H0|tccc|ta|]|s0,3|tbb|]|t==>|]|t(|tx + y|t/\|[H0|s2,2|s1,0|[v2|tdddd|teeeeeeee|tx + y|]|]|tx + y|s1,0|[h2|s2,1|]
  #|78;100;s2,0|thhhhhhhhhhhhhhhh|[v0|s1,1|t!x.|]|tgg|t==>|t(|t!x.|s1,1|tbb|s2,1|s1,0|tccc|t==>
  #|40;100;[H3|s1,2|s0,0|n|t/\|]|s1,3|tf|s1,0|[o0|[v2|[v2|s2,3|[o1|t/\|s1,2|s0,2|thhhhhhhhhhhhhhhh|s1,3|]|tSUC n|]|]|tf|]|tgg|t!x.|tgg|t!x.|s1,0|[b1|[H1|s2,0|s1,2|]|s2,3|[o1|tbb|s2,3|tdddd|]|[b2|s2,0|]|[b3|[b2|tccc|[b2|t==>|t/\|]|]|tSUC n|[H4|tdddd|tbb|t==>|tccc|[H4|s1,2|[h2|[h2|tx + y|s1,2|t==>|s1,0|tf|s1,1|]|s1,2|tf|[v3|teeeeeeee|]|[o1|s2,3|tdddd|s1,1|]|[h2|s1,0|s1,2|s0,2|]|]|[h1|s1,0|[o2|tf|s1,1|s1,0|tf|tbb|]|[o3|s1,3|tx + y|teeeeeeee|]|[b1|s1,3|tccc|s1,1|s1,1|]|]|s2,0|thhhhhhhhhhhhhhhh|[h3|teeeeeeee|tf|s0,0|[H3|t/\|s1,0|s2,3|s2,0|tSUC n|]|]|]|t!x.|]|tdddd|tccc|]|]|[v3|[o2|[v0|[h1|tSUC n|teeeeeeee|]|s1,2|tbb|tdddd|s1,1|n|]|s0,0|t/\|s2,1|[H4|t)|tdddd|s1,3|s0,1|[v4|[o3|s1,3|[H1|tx + y|tdddd|s2,2|s1,1|ta|s1,2|]|[H4|tgg|s1,0|s0,3|s0,3|s1,2|]|[v3|ta|s2,0|s0,2|s1,3|s1,3|s0,3|]|]|[h1|n|[H3|tgg|tccc|s1,3|s0,3|t)|s2,0|]|n|t!x.|s1,1|]|s1,2|s1,2|]|s1,1|]|s0,2|]|s1,1|]|s2,0
  #|40;100;tccc|[H2|s0,3|s1,2|tSUC n|s0,3|t==>|]|[h0|[v0|s1,0|[H0|tf|teeeeeeee|]|[h1|[v2|tSUC n|]|]|s1,0|tf|]|s1,1|s1,1|tx + y|[v4|tf|]|[o3|s2,3|tSUC n|s0,1|s1,2|]|]|teeeeeeee|[b1|[h1|t!x.|teeeeeeee|tSUC n|s0,1|]|tSUC n|tSUC n|]|tx + y|s2,0|[v1|s2,1|]|s1,2|[v2|teeeeeeee|thhhhhhhhhhhhhhhh|tbb|t/\|thhhhhhhhhhhhhhhh|[v1|s2,1|t/\|[H4|[b2|[h4|tdddd|thhhhhhhhhhhhhhhh|[H3|s1,0|s1,2|tccc|tx + y|]|[o4|tSUC n|s0,2|]|]|thhhhhhhhhhhhhhhh|t/\|]|[b2|[b4|[H1|thhhhhhhhhhhhhhhh|tf|n|s0,3|tx + y|s1,3|]|tccc|s2,2|]|[H4|[b2|s1,2|s0,3|s1,3|tf|]|tdddd|[H0|s2,3|s1,3|s0,3|s1,0|]|tx + y|t(|]|t)|teeeeeeee|s0,2|]|s1,3|]|]|]|[h3|tdddd|s0,3|s1,0|[o3|tSUC n|]|t/\|t!x.|]|tx + y|[b2|s2,2|t/\|s2,1|[v0|tgg|s1,1|[o4|thhhhhhhhhhhhhhhh|t==>|s2,0|]|[h2|tbb|s1,0|tbb|]|s0,2|]|t==>|]|s2,3
  #|30;100;tccc|s1,3|[h0|n|thhhhhhhhhhhhhhhh|[b0|tbb|[h1|n|[h3|[b2|tccc|[h1|n|thhhhhhhhhhhhhhhh|tccc|thhhhhhhhhhhhhhhh|s1,3|s1,0|]|]|[h1|s0,2|[o3|s2,2|]|[H4|s1,1|]|[h4|s1,0|]|]|tx + y|[h1|tbb|s0,0|[b1|s0,0|s0,0|]|]|t(|[h0|[h1|tdddd|]|tf|[H0|tf|s1,0|s2,2|]|t/\|tx + y|s0,3|]|]|t)|tdddd|]|teeeeeeee|s2,2|t/\|]|[v2|[H4|[H0|[o4|s1,2|]|s0,2|tccc|tSUC n|teeeeeeee|]|s1,0|tgg|s1,2|[o1|[H1|[v1|s0,3|s0,1|tgg|teeeeeeee|s1,1|s0,2|]|tccc|]|[v4|t!x.|]|t/\|t(|tdddd|]|]|tf|t==>|[o3|s2,0|n|]|[b1|s1,3|s0,1|[v2|[o1|tx + y|tbb|s2,1|s2,3|tx + y|s1,1|]|t)|[h1|s1,1|tbb|[v2|tx + y|tx + y|tbb|]|[b3|t!x.|s1,2|thhhhhhhhhhhhhhhh|teeeeeeee|s1,3|]|]|tf|[h2|teeeeeeee|]|t(|]|t==>|s1,1|]|]|[v2|s0,2|]|t(|]|[h4|s1,2|thhhhhhhhhhhhhhhh|[b2|[o4|s0,0|s1,1|]|[o1|[H3|t)|[v1|t(|[H2|tSUC n|s1,2|s2,2|s1,2|tSUC n|]|]|[b4|thhhhhhhhhhhhhhhh|t(|]|[b1|teeeeeeee|thhhhhhhhhhhhhhhh|tbb|]|[H3|[o1|s0,2|]|[o4|s0,2|teeeeeeee|tgg|]|s1,1|]|s1,2|]|s0,0|s2,2|[H3|s1,0|thhhhhhhhhhhhhhhh|tdddd|s1,1|]|s2,2|]|t(|tf|t)|]|[v4|s2,2|s2,2|s1,2|tccc|t==>|[b2|[o4|tSUC n|]|]|]|s1,2|s1,2|]|[o3|[h4|s2,2|[H3|s1,2|tSUC n|]|]|[h2|[o4|teeeeeeee|[H1|s1,2|[o4|s1,1|t!x.|t==>|]|teeeeeeee|[b1|thhhhhhhhhhhhhhhh|s1,2|t)|[b3|t(|t!x.|t)|s1,0|tgg|t)|]|[o0|teeeeeeee|thhhhhhhhhhhhhhhh|s1,3|s2,3|t(|s2,2|]|[o1|tccc|s1,3|tgg|]|]|]|t==>|t(|]|[o3|[b0|s1,2|[v3|[h0|s1,1|s0,1|s1,1|s2,0|]|[o2|s1,2|s2,2|s1,1|s2,3|s1,3|]|]|[o1|tgg|[b4|s2,0|s0,2|t!x.|]|]|tbb|]|]|tx + y|]|s0,3|[h4|s1,3|s1,2|s2,0|s1,1|s1,2|s0,0|]|]|s1,3|t)|thhhhhhhhhhhhhhhh|t==>|[v1|s0,0|s0,2|t(|[o0|s0,2|[v4|teeeeeeee|s1,1|]|s0,2|tbb|s2,1|s0,2|]|s0,2|tccc|]|tSUC n|[H4|[H0|t!x.|]|tgg|]|t==>|s1,1|t!x.|teeeeeeee|[b0|t(|[h3|teeeeeeee|s1,2|t!x.|t/\|]|s1,0|[o0|ta|s1,3|[H0|tf|t!x.|]|n|thhhhhhhhhhhhhhhh|[h3|[o4|tx + y|s1,3|tccc|s1,3|]|[b1|s1,2|s1,0|ta|[o4|t(|s1,3|[H0|n|s1,2|tgg|]|teeeeeeee|t==>|t!x.|]|]|tbb|[v3|thhhhhhhhhhhhhhhh|s1,2|tdddd|[b4|tbb|[b1|s1,0|t(|s2,3|]|[H4|t/\|thhhhhhhhhhhhhhhh|tf|thhhhhhhhhhhhhhhh|]|s0,1|]|]|[h0|[b1|[o0|tccc|]|s2,2|[b3|t!x.|tx + y|s0,3|s1,1|thhhhhhhhhhhhhhhh|]|[o2|tf|s0,1|s1,0|tdddd|]|]|[v1|n|]|[v4|t==>|[H2|s2,2|s0,0|t)|]|]|[b1|t/\|s1,3|t(|s1,2|]|tbb|[v1|ta|tbb|]|]|[o0|t!x.|t)|s1,1|thhhhhhhhhhhhhhhh|[o4|tbb|s1,3|tgg|]|]|]|]|]|[h2|[H0|s1,0|]|]|s1,1|s1,3
  #|30;100;s1,2|[o4|thhhhhhhhhhhhhhhh|n|[h3|s1,3|[H1|[H2|[o4|s1,2|ta|tf|ta|tSUC n|]|[h1|[v1|t)|s1,2|tgg|s0,1|s1,1|s2,3|]|tx + y|]|[h1|[v2|s2,3|]|[H4|s1,3|t!x.|t(|teeeeeeee|]|s0,3|]|thhhhhhhhhhhhhhhh|s1,3|[h0|n|s1,2|tf|s1,0|[v2|s1,1|tccc|s1,2|t)|s2,3|n|]|]|]|[h1|tdddd|[o3|[b2|t!x.|s0,2|t(|s1,0|thhhhhhhhhhhhhhhh|s1,1|]|[v2|t!x.|]|[H4|tccc|s1,0|tgg|s1,1|s0,2|tbb|]|tgg|s1,0|[v3|n|teeeeeeee|]|]|]|n|]|tx + y|s1,2|s1,1|]|]|[h4|teeeeeeee|s2,2|s1,2|tbb|thhhhhhhhhhhhhhhh|tbb|]|[v3|s1,1|s1,3|tx + y|[H1|thhhhhhhhhhhhhhhh|s1,0|s1,2|]|tSUC n|]|[h0|[H1|s2,1|tccc|]|tdddd|thhhhhhhhhhhhhhhh|]|s2,1|[b4|[b4|thhhhhhhhhhhhhhhh|n|ta|tx + y|]|[h4|teeeeeeee|[h1|[H3|tgg|tf|tgg|t!x.|ta|]|t/\|thhhhhhhhhhhhhhhh|s0,0|]|tx + y|[H2|s1,0|t)|s0,3|s1,1|s2,0|[o2|n|s1,2|]|]|tbb|tf|]|[o0|[b4|s1,3|[h4|s1,3|thhhhhhhhhhhhhhhh|tf|s1,2|]|t(|tgg|]|tgg|s2,3|s0,0|]|]|ta|t(|t!x.
  #|78;3;s1,0|tgg|s2,3|tdddd|s0,2|[o3|[o4|[h1|[H3|s1,3|t(|[H1|[v3|t==>|t)|teeeeeeee|s1,3|]|[o1|tf|]|s1,3|]|tx + y|teeeeeeee|thhhhhhhhhhhhhhhh|]|]|tbb|[v4|s1,3|[b4|[v0|tbb|s1,3|]|]|s2,1|[o4|[o4|[h1|s1,2|]|[h2|tccc|s1,3|t(|tdddd|]|[o1|tx + y|s1,3|ta|t(|s1,3|thhhhhhhhhhhhhhhh|]|t)|t(|[o1|t)|s1,1|s0,0|s1,2|t(|]|]|]|tdddd|]|t/\|s0,0|]|s1,0|[o2|[o4|[H2|thhhhhhhhhhhhhhhh|s1,1|tgg|[H3|t/\|tf|tf|t/\|]|[h2|[h2|t/\|s1,3|s1,2|]|tSUC n|[h0|tSUC n|s0,2|]|[H1|s2,3|s1,0|thhhhhhhhhhhhhhhh|t/\|tf|tgg|]|]|]|]|]|]|[H0|s1,1|]|[H2|[v4|[v0|tdddd|s2,3|[b3|teeeeeeee|[b1|s1,1|[o0|tdddd|t/\|t)|s0,3|t!x.|]|tbb|s2,3|]|s1,0|]|]|s1,2|]|s1,0|t==>|]|t!x.|s0,1|s1,3|s1,1|s0,1|[H3|[v3|[h0|[b4|s0,3|[v3|tx + y|[h1|tSUC n|tbb|tccc|teeeeeeee|s2,1|t!x.|]|s1,0|t(|t!x.|[H4|tx + y|s1,0|t==>|]|]|]|[b4|t)|[o2|s1,2|[h3|s1,1|tbb|s1,2|s1,3|]|s1,3|[o3|s1,1|s2,0|tbb|]|[h2|s2,3|thhhhhhhhhhhhhhhh|tdddd|s1,0|]|]|s1,0|t(|s1,1|s1,2|]|tSUC n|s1,2|ta|t)|]|tx + y|]|[b1|n|s2,0|tx + y|]|thhhhhhhhhhhhhhhh|tccc|t==>|t)|]|[o3|tx + y|n|]|tx + y|s1,3|[b4|tgg|thhhhhhhhhhhhhhhh|[b4|s2,3|tbb|[h4|t==>|tbb|n|s1,2|s1,3|[h4|tSUC n|s1,2|]|]|s0,0|[b3|s0,0|]|s2,1|]|t(|]|s1,3
  #|20;100;s2,0|[b2|n|tbb|tccc|t==>|tf|]|t(|tccc|t(|[v2|t!x.|[h0|[o1|[b4|s2,3|s1,2|ta|[b2|[H1|s0,0|t!x.|s1,3|tccc|]|]|[o1|[H1|s2,2|]|s2,0|s1,2|s2,2|]|]|]|]|s1,1|]|teeeeeeee|tbb|s1,2|s1,0|ta
  #|40;100;tf|[H4|thhhhhhhhhhhhhhhh|t!x.|[H0|n|tgg|tf|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|[v0|tdddd|[b2|t/\|[H2|[H1|s1,0|s1,2|teeeeeeee|s1,0|teeeeeeee|]|tf|tx + y|ta|]|[h4|t)|]|tccc|]|[H2|tccc|]|s1,3|tdddd|]|]|s0,0|t==>|[H0|tSUC n|[v4|[h4|tgg|s1,0|tSUC n|s2,0|]|]|tbb|tdddd|s1,1|]|]|t)|teeeeeeee|[h3|s2,0|[H4|[H0|s0,1|[v2|s0,2|s1,2|]|[b1|[v3|tSUC n|]|]|[h2|s1,1|s1,1|[b3|t)|s1,3|]|[v4|tSUC n|[b3|s2,0|]|[o1|s1,1|s1,2|]|tbb|]|t==>|]|s2,2|thhhhhhhhhhhhhhhh|]|t/\|]|t)|]|tf|[h1|[o0|s1,0|s1,1|t/\|[H3|s1,1|t==>|teeeeeeee|tgg|[h1|ta|tSUC n|teeeeeeee|[H3|s2,2|teeeeeeee|ta|t/\|tbb|]|]|]|]|s1,3|ta|[b4|tgg|tSUC n|[v3|t!x.|s1,2|tx + y|[h3|s1,2|s1,1|thhhhhhhhhhhhhhhh|s0,1|]|tf|]|s1,1|s1,2|s1,3|]|]|tgg|[h4|[o4|tdddd|n|tf|teeeeeeee|t(|[b1|s0,3|t(|[h0|t)|]|[h1|tdddd|tdddd|]|[v4|t)|]|t==>|]|]|t==>|ta|tdddd|]|[v2|n|s0,0|s2,0|t(|tf|]|[o0|s2,3|[b0|tf|tbb|]|tdddd|]|s0,3|tbb|s1,3|s0,0|tSUC n|tSUC n
  #|40;3;t!x.|tSUC n|[o4|t==>|[H3|[v3|t(|[h2|tgg|[b0|s1,3|[o2|s2,3|s0,1|t/\|s0,3|s1,2|tgg|]|]|]|[b2|tx + y|[H0|[o2|t(|tdddd|ta|]|tgg|[h4|thhhhhhhhhhhhhhhh|t==>|tccc|n|]|]|tbb|[o0|[b4|ta|]|[h3|thhhhhhhhhhhhhhhh|s2,3|s2,0|t(|tf|]|[v4|s1,2|]|s1,3|tSUC n|tf|]|s1,0|s1,3|]|s0,2|s1,3|]|[h3|[H0|t==>|s1,1|s0,0|[o3|[h0|s2,0|]|[o1|s1,2|teeeeeeee|]|s1,0|[h2|s2,1|t/\|s1,0|]|tdddd|t!x.|]|]|[H2|s1,3|n|tccc|tx + y|t)|]|tccc|]|]|tSUC n|ta|s0,2|[o1|t==>|s1,1|n|s0,2|teeeeeeee|tgg|]|]|thhhhhhhhhhhhhhhh|tf|n|[h1|thhhhhhhhhhhhhhhh|[v2|tgg|t(|[o0|thhhhhhhhhhhhhhhh|]|tx + y|[v4|[h3|n|teeeeeeee|s1,0|s0,3|s0,2|]|]|]|]|s1,0
  #|20;100;t!x.|s2,1|tx + y|s2,0|tccc|[v0|s0,0|[b2|s1,1|[h3|tx + y|t==>|tbb|[v1|tdddd|tbb|s1,0|t!x.|]|[h4|tdddd|tSUC n|]|]|tbb|t)|]|t)|[o4|[o0|[o2|s2,2|[b1|s0,2|tgg|]|n|teeeeeeee|[o3|[o4|s1,3|tdddd|t(|ta|tdddd|thhhhhhhhhhhhhhhh|]|[v2|s1,0|]|[v2|s1,3|s1,2|s0,3|]|s1,2|tf|t)|]|tgg|]|thhhhhhhhhhhhhhhh|tf|t(|[H3|[H3|[H3|s1,2|s0,0|n|s1,2|]|[h4|s1,2|tgg|tccc|]|s0,1|s2,2|s2,3|]|tSUC n|tSUC n|[H2|[H4|s2,3|t/\|t==>|]|s1,3|]|[o4|tx + y|[H1|s1,1|s0,3|tSUC n|s1,1|]|s1,1|tccc|]|tSUC n|]|t)|]|tSUC n|]|thhhhhhhhhhhhhhhh|tf|]|tSUC n|t!x.|tf|s1,2|s1,0|[v1|[h1|tSUC n|[o0|t(|]|]|[H0|s2,1|s0,2|]|s1,0|t(|[v4|[v2|[v1|tx + y|t)|]|[o1|[b1|s2,2|t!x.|[o4|s2,2|tgg|t==>|]|]|[b3|tgg|n|[b4|n|s1,0|tSUC n|]|tdddd|s1,1|]|[b4|tSUC n|]|[v1|tdddd|[b1|s1,3|s1,2|]|]|]|s1,3|s1,3|tSUC n|]|ta|]|[h1|s0,2|[h0|tf|s1,2|s2,2|t/\|[o0|t/\|s0,3|]|]|s1,3|s1,1|]|]|n
  #|20;100;tf|s1,0|s2,0|[b3|[b4|[o2|tbb|tccc|[h4|[H2|[v4|tSUC n|s1,0|t/\|]|t==>|tccc|t!x.|]|s1,3|thhhhhhhhhhhhhhhh|[v2|s0,0|teeeeeeee|]|]|[b2|[h2|s1,1|s2,2|s1,2|t/\|]|ta|[b0|[v3|ta|s1,0|]|s1,2|]|teeeeeeee|n|[o2|[o3|s1,2|s0,1|t==>|]|tSUC n|s0,2|]|]|t!x.|[o4|t)|tdddd|[o4|t!x.|t!x.|thhhhhhhhhhhhhhhh|]|[h3|teeeeeeee|tccc|t==>|]|]|]|]|[h3|n|tgg|]|t(|[o4|tf|n|tf|tbb|tx + y|[v3|[o0|t(|s2,1|]|[v1|s0,3|s1,3|[b2|[v0|tgg|]|]|s0,1|s2,3|]|[h0|tccc|[H1|ta|tdddd|[o1|s1,3|s1,2|t(|]|n|[o2|t==>|t/\|tSUC n|]|]|[h0|s1,3|]|tSUC n|n|]|]|]|]|t/\|t==>|t/\|s1,1|[b4|[h2|[H2|tdddd|s1,0|[v0|t!x.|s2,0|]|[o4|tgg|s1,1|[H3|s1,2|]|t/\|s1,0|]|[b3|[h2|[b1|tf|tx + y|t==>|teeeeeeee|]|[b3|s1,3|s1,0|teeeeeeee|s1,1|s2,1|s2,2|]|s2,3|ta|]|tx + y|[h3|s1,2|tdddd|]|s1,3|]|]|[h4|s1,3|teeeeeeee|t)|s0,0|ta|]|t)|]|t!x.|[b1|tbb|t!x.|s1,1|]|tSUC n|]
  #|30;100;[h0|[b3|s0,1|tgg|]|s1,2|]|s1,1|t/\|teeeeeeee|[o4|s1,3|[o1|tgg|s1,0|s1,3|s1,3|teeeeeeee|thhhhhhhhhhhhhhhh|]|]|tSUC n|t(|[o0|t!x.|s2,1|s0,0|[h4|teeeeeeee|[o4|s1,2|]|ta|s1,2|tSUC n|[H3|[o0|t)|[b1|thhhhhhhhhhhhhhhh|tgg|tx + y|[o4|s1,0|s1,0|tgg|tSUC n|]|]|]|t==>|]|]|s1,3|[h0|tSUC n|tf|tx + y|[H2|n|s0,0|s1,1|tccc|]|t/\|tf|]|]|s1,3|[h0|s0,2|t!x.|tSUC n|]|tbb|[o2|s1,3|t!x.|tSUC n|[b4|[h3|teeeeeeee|teeeeeeee|]|[h1|[o1|s0,2|s1,2|[b3|t!x.|[v4|s2,3|t(|s1,1|tf|s1,0|t==>|]|]|s1,3|[H4|[H3|s0,3|]|n|[v1|s2,0|tx + y|tf|]|]|]|[b3|s1,1|tbb|[H3|s1,2|t/\|t==>|s1,2|ta|]|s1,0|s1,3|]|t/\|s1,3|s0,0|tf|]|[o2|t==>|[b2|s1,2|s1,3|t)|tSUC n|[b1|tx + y|]|]|tf|t==>|]|[v4|s1,1|]|thhhhhhhhhhhhhhhh|]|s2,2|]|s1,1|t(|tccc|thhhhhhhhhhhhhhhh|[o4|tSUC n|[o4|ta|s2,2|]|tgg|s1,3|[o0|ta|thhhhhhhhhhhhhhhh|teeeeeeee|]|]|n|thhhhhhhhhhhhhhhh|[H0|s2,0|thhhhhhhhhhhhhhhh|t(|s0,0|]
  #|30;3;s1,1|[h4|t)|[o3|tSUC n|tf|[o4|s2,0|[H4|tx + y|t/\|]|tf|ta|[b2|tf|t/\|s1,1|n|]|[v2|tccc|[h2|n|ta|[h2|n|]|t(|teeeeeeee|]|]|]|]|s1,1|[H4|teeeeeeee|ta|ta|]|[v0|[o1|t!x.|tccc|]|]|]|s0,2|tdddd|[v1|s0,2|]|n|t)|s0,0|ta
  #|78;100;[h1|tSUC n|[h3|t!x.|tgg|[v1|[H1|t==>|]|s2,2|[h0|[v2|[b4|s2,0|s1,1|tbb|]|thhhhhhhhhhhhhhhh|[v2|s0,2|]|s0,2|]|[H1|tf|]|[v2|t/\|thhhhhhhhhhhhhhhh|[b1|s1,1|tdddd|]|[v0|s0,3|s2,2|s2,2|tdddd|s1,1|s0,0|]|[H3|s0,0|s1,1|]|]|s0,2|s1,2|]|s2,2|s1,1|tbb|]|t/\|]|[o2|t/\|tx + y|[v3|tx + y|t)|[b1|[b3|n|[o0|s2,0|s1,0|s1,2|]|t/\|[v0|s2,3|s1,3|s0,1|tgg|s1,1|]|t/\|]|]|tx + y|[H1|[o1|[h2|s1,1|s1,2|t==>|]|s1,3|s1,3|]|]|]|[H3|s1,3|s1,3|s0,3|thhhhhhhhhhhhhhhh|[o2|[h1|s1,1|[h0|s1,0|s1,1|s0,3|s1,2|s1,3|s1,0|]|s2,0|s1,0|s1,0|tccc|]|]|]|]|tx + y|]|s1,2|ta|tbb|[v3|t(|t!x.|s1,0|]|[h2|s2,2|t==>|s1,1|[v3|s0,2|[h2|t(|s0,2|]|tSUC n|s1,1|s2,2|tdddd|]|t)|s1,2|]|teeeeeeee|tccc|teeeeeeee|s2,3|t==>
  #|40;100;[v2|[H2|s1,1|[o3|s1,1|tSUC n|]|t)|s2,0|[v4|s1,0|s1,2|tgg|]|[v2|[b1|s1,3|[o4|t(|s1,3|[v0|s1,0|]|]|tbb|[h1|[v2|s1,2|s0,2|s1,0|tdddd|s2,3|]|t!x.|]|s1,3|]|tSUC n|[b0|[v2|[H4|s0,2|s2,2|t==>|t==>|s1,1|]|t(|tx + y|]|]|]|]|n|tx + y|s1,3|]|s1,2|tdddd|t==>|t)|tgg|tgg|[o1|t!x.|s0,1|s1,2|]
  #|30;100;t)|s1,3|teeeeeeee|tccc|[h0|tccc|s0,3|t(|[b4|n|[o3|[b1|t(|s0,2|t)|s1,2|[H3|n|]|]|t/\|[h3|s1,2|]|]|tf|s1,0|t==>|[v4|tf|tSUC n|[h3|s0,3|]|s0,1|t!x.|]|]|]|[o1|[b4|tdddd|[H4|[b4|t(|[o4|[h3|t/\|s1,3|n|s1,3|s0,0|]|s2,3|[v2|t)|s1,3|tccc|]|[h1|tSUC n|]|tx + y|s2,0|]|[h4|tdddd|[v3|tdddd|t==>|s2,1|tbb|s0,2|]|s1,2|[o2|tgg|tSUC n|tx + y|t==>|s1,1|t)|]|]|tSUC n|]|t(|s2,1|tx + y|]|ta|]|]|t!x.|s0,3
  #|10;100;tSUC n|s0,0|[b2|tdddd|[o0|s1,0|[H1|[h2|[v0|n|ta|t/\|tdddd|tccc|]|tbb|]|tccc|[v3|s1,1|[H2|[v4|ta|tgg|]|]|s1,0|tgg|]|tx + y|]|s0,2|t(|[H4|s1,2|s1,1|[v2|tx + y|s0,1|t)|s1,2|]|t!x.|tSUC n|s1,3|]|]|tf|]|ta|n|[h2|s1,2|s2,3|t/\|t)|]|s1,2|s1,2|tdddd|s1,1|n|[v3|tdddd|ta|s1,3|]|s1,3|[b3|[b0|s0,1|tbb|]|thhhhhhhhhhhhhhhh|]|[b2|s0,2|]
  #|78;100;tx + y|n|tSUC n|s1,0|[h1|ta|tdddd|t)|ta|[v1|s2,3|]|s1,2|]|t==>|s0,2|[h0|t)|ta|s2,2|s1,0|]|[v1|[o0|t(|s2,0|[H2|[v1|t/\|]|]|]|s1,3|[b0|teeeeeeee|s0,1|[o4|[H2|t==>|n|]|s1,3|ta|[h1|[b2|teeeeeeee|tccc|tx + y|tdddd|t(|]|]|]|]|]|tSUC n|[o0|s1,1|thhhhhhhhhhhhhhhh|]|tx + y|[o1|[v2|s0,0|]|tf|[v4|tccc|s1,0|s0,1|tdddd|]|s0,1|t/\|]|s1,3|s1,3|[o0|[o2|[h2|[H4|s1,1|s1,3|t)|t(|tccc|]|tdddd|tf|[h2|t)|[v1|s1,2|n|[o4|teeeeeeee|tdddd|]|teeeeeeee|s2,0|]|tf|s2,3|t)|s1,2|]|tgg|t==>|]|]|]|[H1|tf|[v0|t!x.|s2,3|[h4|s1,1|tSUC n|tdddd|]|tx + y|tccc|]|tdddd|[h4|s2,1|[v2|thhhhhhhhhhhhhhhh|t/\|]|[H0|s1,1|thhhhhhhhhhhhhhhh|]|t==>|]|]|t(|s2,0|thhhhhhhhhhhhhhhh
  #|40;100;s2,1|t(|s2,3|s0,0|tbb|thhhhhhhhhhhhhhhh|t==>|[h2|tgg|]|thhhhhhhhhhhhhhhh|tccc|s1,2|t)|t/\|tx + y|s1,2
  #|10;5;[h0|[b3|s1,1|tgg|[b3|teeeeeeee|]|s2,2|]|]|[b0|tdddd|]|t)|s0,1|[o2|[H0|t)|teeeeeeee|[b2|tdddd|tx + y|s2,0|]|]|t!x.|]|[b1|[o4|[H4|teeeeeeee|s1,3|s1,1|]|t)|]|[h1|ta|]|]|[H0|tccc|t!x.|t/\|[h2|tbb|tccc|s1,1|t)|s2,0|s2,3|]|]|ta|[h1|[o0|s1,0|]|s0,1|]|t(|tbb|s1,3|[o3|t==>|[v4|[o0|ta|]|]|s0,3|]|s1,2
  #|78;100;s1,1|s1,2|tbb|t!x.|[v3|t)|]|tbb|t/\|[H3|tbb|[H1|n|t!x.|[o3|[b4|t!x.|t/\|tdddd|]|s0,3|t)|tbb|[o2|[H1|tx + y|n|tdddd|s1,2|t!x.|]|[H4|[b2|t/\|s2,0|s2,1|n|]|tSUC n|s1,3|[v3|s1,2|]|[h3|t(|ta|ta|s0,2|t!x.|]|t==>|]|s2,1|[h3|s0,0|[v4|s1,0|tccc|ta|s1,0|s1,0|]|tdddd|s1,3|]|]|]|s1,2|s2,0|]|teeeeeeee|]|[b1|[H0|[b4|ta|t==>|t!x.|n|]|s2,0|[H3|n|t!x.|t/\|]|]|s1,3|]|n|s2,0|s1,1|t/\|[o3|ta|]|s2,2|[h4|t==>|s2,2|ta|tf|s1,2|]|tx + y
  #|20;100;s1,2|tf|[v0|[o3|[o1|s1,1|]|s0,1|[v2|ta|s1,3|ta|]|tdddd|]|tf|[o2|s2,0|n|]|tSUC n|s1,3|[h2|[v4|tdddd|tf|]|t!x.|s1,1|[b1|s1,2|s1,0|]|]|]|tx + y|[o4|t/\|]|s1,0|tSUC n|n|s1,1
  #|78;100;s1,2|t!x.|tf|[b3|t!x.|n|]|teeeeeeee|tdddd|tbb|[H0|ta|thhhhhhhhhhhhhhhh|]|tSUC n|thhhhhhhhhhhhhhhh|[v4|s1,2|[h3|[H2|tSUC n|[b0|[v4|s1,3|]|t==>|]|s1,0|]|]|s0,2|s1,0|]|[h4|[v0|[b0|t(|s1,3|s1,2|[b2|s2,3|t)|[v4|tf|[v0|s1,1|]|s1,3|[H3|s1,0|teeeeeeee|s0,1|s2,1|tx + y|]|]|[b1|[h0|s2,2|]|tx + y|tgg|[b4|s1,2|s1,3|t/\|]|s1,1|]|]|s1,3|tx + y|]|t)|t(|[o4|[b2|s1,1|tdddd|ta|]|s1,0|tbb|]|[b3|tx + y|[b1|ta|[b3|t==>|tccc|ta|tgg|]|[H4|tx + y|[h0|s1,3|s1,1|s1,1|s1,2|s0,1|]|[o4|s1,0|]|s0,3|]|[o3|[h0|tdddd|s0,1|t(|]|tbb|]|s1,2|s0,2|]|tx + y|]|tbb|]|t/\|tSUC n|s1,3|]|t/\|tSUC n|tccc|s1,0|t/\|n
  #|10;100;n|s2,3|s1,2|s2,1|tdddd|tgg|[H1|s1,0|tf|tx + y|[v2|t)|[h1|n|[v0|t==>|[o2|s1,3|tx + y|[o4|t==>|t!x.|]|]|[h2|tccc|]|]|s1,2|tx + y|]|t/\|]|]|t==>|tgg|tccc
  #|78;5;tf|[h4|tSUC n|teeeeeeee|tSUC n|]|tgg|[o4|tccc|]|tf|thhhhhhhhhhhhhhhh|teeeeeeee|[v1|s1,3|s1,3|t)|s1,2|]|s2,2|[v4|t==>|[o1|[o1|[o4|ta|s1,0|[v4|tSUC n|]|tf|[v3|n|t(|thhhhhhhhhhhhhhhh|t(|]|]|]|t==>|[b1|tdddd|t==>|tbb|[H3|s1,3|]|tSUC n|]|[h4|ta|s1,0|[v2|[H2|s2,1|s2,0|tbb|tSUC n|thhhhhhhhhhhhhhhh|]|[b3|tbb|[o1|s1,3|]|s0,3|s2,0|]|]|]|s0,3|]|s1,1|]|[v1|tbb|]|[v2|s1,1|[h1|t/\|[H0|[o2|[v1|s2,0|tgg|[H2|t/\|s2,2|tbb|s1,3|s1,0|]|[h0|s0,0|t(|t!x.|]|tf|]|tSUC n|t)|s1,2|]|]|tccc|[h3|s0,0|n|tx + y|[b2|s2,1|thhhhhhhhhhhhhhhh|]|]|s1,0|[b1|s1,3|[H3|s1,0|[h1|thhhhhhhhhhhhhhhh|s1,2|]|tf|[v4|s1,2|]|]|]|]|[v4|s1,0|n|]|t(|[v4|tx + y|]|]
  #|10;5;s1,1|s0,0|[o0|s1,0|n|t(|]|s2,2|[h0|[h0|n|tf|]|s1,0|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|[H0|s1,1|]|[H0|[v1|ta|[v2|ta|s0,2|t==>|s0,1|t!x.|s1,1|]|tgg|s1,0|]|s0,3|s1,2|s1,2|[o3|t)|]|]|tgg|[h0|tSUC n|s1,0|[v2|tccc|]|t!x.|[v1|[v2|[v1|t!x.|[b0|s2,2|]|s1,3|[v0|t)|tgg|[b1|t!x.|s1,1|s1,0|s2,1|tgg|tdddd|]|[H3|s1,1|s1,0|t==>|s1,0|]|s1,2|]|n|s1,3|]|]|ta|[b1|[b4|[H0|[b3|s2,0|s1,0|s1,0|]|s0,1|[v0|s1,3|s1,0|tgg|tgg|tx + y|ta|]|[o1|s2,0|s1,1|s1,3|t)|tSUC n|]|]|]|tx + y|s1,2|]|tSUC n|]|]|[b2|tbb|[o3|s0,0|tccc|s2,1|thhhhhhhhhhhhhhhh|n|ta|]|[v1|s1,3|[o2|tf|t(|t==>|]|[o0|thhhhhhhhhhhhhhhh|s0,3|n|[h4|[o2|[h2|ta|]|tf|]|s1,3|[v2|ta|tdddd|tgg|]|t/\|teeeeeeee|]|tf|]|s2,1|]|n|]|teeeeeeee|s0,0|[b0|t!x.|[o0|t==>|t/\|[h0|ta|s1,1|thhhhhhhhhhhhhhhh|teeeeeeee|teeeeeeee|]|t/\|[v0|t(|tf|s1,3|thhhhhhhhhhhhhhhh|[h3|[v2|tSUC n|s1,3|teeeeeeee|n|]|[H0|n|s1,0|[b2|s0,3|tgg|s2,2|n|]|n|]|]|s2,3|]|]|[v4|[h3|s1,0|s1,0|[v1|tdddd|tdddd|]|[h1|tgg|[v1|s1,0|[H3|n|]|tdddd|tSUC n|s0,3|]|[b4|s1,0|s1,0|t)|ta|thhhhhhhhhhhhhhhh|t==>|]|t==>|n|]|s1,3|]|[h4|tccc|[H1|tx + y|t/\|]|[b1|s1,0|[o1|t==>|tbb|[v1|tdddd|s1,1|tdddd|thhhhhhhhhhhhhhhh|]|]|]|ta|s2,0|[b3|tdddd|tf|tx + y|t(|]|]|tccc|n|]|[v0|tf|]|s2,0|]|[h2|thhhhhhhhhhhhhhhh|]|teeeeeeee
  #|30;5;s0,1|t!x.|tf|s2,3|teeeeeeee|tx + y|s2,1|s1,0
  #|78;5;s0,2|tbb|s0,3|ta|[o2|[H3|[h1|t!x.|s1,2|t)|tccc|s1,1|t==>|]|tbb|ta|[H2|tSUC n|t)|tx + y|[H1|[b2|[b2|tf|tf|s1,3|s1,2|t(|thhhhhhhhhhhhhhhh|]|ta|s2,3|[H3|s1,3|tbb|thhhhhhhhhhhhhhhh|s1,2|s1,0|]|[o1|s1,3|ta|s2,2|s0,0|]|tx + y|]|s2,0|]|[o3|s1,1|s2,3|n|[v4|s2,0|t(|s1,0|[o3|s1,0|tx + y|t/\|]|]|s1,0|]|ta|]|t==>|]|tbb|s1,3|[h3|t==>|s2,3|]|t!x.|tx + y|]|teeeeeeee|[v3|t!x.|[v1|teeeeeeee|]|[o3|[b4|s2,2|s2,0|[H1|s1,2|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|tccc|]|s1,1|tSUC n|[v3|s1,1|[b2|s1,0|s1,2|[h1|tccc|s2,3|s1,3|tf|]|ta|s1,1|]|s1,3|]|]|n|]|]|tbb|t)|t!x.|s1,1|[H0|tgg|]|t(|tx + y
  #|40;100;tf|s1,1|[v4|[H1|[H3|[o4|[H2|s1,3|tgg|tf|]|tSUC n|[v2|s1,3|t==>|tccc|]|tbb|t==>|]|s2,0|]|[h0|s1,1|t(|[b2|[b2|[b0|s2,0|tx + y|tgg|s2,3|s1,0|s0,1|]|[o4|s1,2|t)|tbb|s1,2|s1,1|]|t==>|thhhhhhhhhhhhhhhh|[b1|s1,1|s1,0|]|s1,1|]|tgg|tccc|]|s2,1|[o3|[h3|[b2|s1,2|t(|s2,3|t)|]|tccc|[H1|ta|tSUC n|s0,1|n|t==>|]|tccc|]|ta|[o1|[H3|s2,1|s1,0|t)|tf|s0,0|]|[H4|s1,0|tgg|s1,3|s1,2|t==>|tbb|]|tbb|[v3|tf|]|s2,2|[b2|tbb|tf|s1,1|s1,0|s2,1|s1,1|]|]|]|]|[b4|tSUC n|]|teeeeeeee|s1,3|]|t)|tdddd|]|[H0|tccc|s0,1|[v2|s1,3|]|t)|[b1|teeeeeeee|[o1|[H3|tdddd|tdddd|]|t==>|teeeeeeee|[o4|thhhhhhhhhhhhhhhh|s0,1|s0,3|n|]|t/\|tccc|]|t!x.|s1,1|s1,3|]|s1,0|]|s1,3|[o3|s1,0|t!x.|tf|tdddd|s1,1|]|t(|t)|s1,1|s2,3|[v3|s0,0|tSUC n|]|teeeeeeee|tccc|[H3|t/\|tccc|]|s1,1|tx + y
  #|40;3;[o2|t==>|t/\|ta|tSUC n|[v2|s2,1|]|s0,2|]|[h0|[b0|tf|[b3|s2,0|ta|[b2|tSUC n|s2,2|]|ta|]|tgg|n|]|s1,3|s2,2|s2,0|n|[h1|t(|teeeeeeee|tSUC n|s1,2|]|]|t==>|[o3|s2,1|s2,0|]|tSUC n|s0,3|s0,0|t==>|tSUC n|thhhhhhhhhhhhhhhh|s1,1|[H2|[H1|[h3|[o4|tSUC n|n|t==>|]|[v4|[o3|[H0|s0,2|s1,1|s2,3|n|]|]|tx + y|tx + y|[h2|[o1|t!x.|s1,2|tgg|t)|]|tx + y|s2,3|]|n|]|s1,2|]|s2,3|s1,3|s1,2|ta|]|[b4|[v0|thhhhhhhhhhhhhhhh|tccc|thhhhhhhhhhhhhhhh|[b4|tbb|tf|s1,0|]|t!x.|]|[o2|tbb|[v1|teeeeeeee|t==>|t)|tbb|s1,0|[o2|s0,1|s1,1|t/\|thhhhhhhhhhhhhhhh|t!x.|]|]|[v3|t==>|[v3|t(|tgg|]|[v4|tdddd|[b3|s0,3|s1,3|s1,2|tgg|]|s1,1|tdddd|[h0|t/\|]|]|]|s2,2|]|s2,0|]|s2,3|s1,2|]|s1,0|[v4|teeeeeeee|[o0|tf|n|tbb|]|[v3|teeeeeeee|n|[H0|tSUC n|tccc|tx + y|]|s1,0|]|s1,3|tx + y|]|[H1|t)|t(|t)|s1,2|]|t!x.|[H3|[v1|[v0|[v4|s2,0|s0,3|thhhhhhhhhhhhhhhh|s1,0|]|s1,1|ta|]|ta|[v0|thhhhhhhhhhhhhhhh|tbb|[v1|tdddd|tdddd|n|[b4|[h0|s0,0|tdddd|s1,1|teeeeeeee|s1,2|s1,3|]|s1,2|tf|tccc|]|]|s1,0|tgg|s2,3|]|t)|t(|[o3|s1,0|t)|]|]|thhhhhhhhhhhhhhhh|tSUC n|[v3|s1,3|[h3|s1,3|s1,1|]|n|s2,2|[h0|tbb|t)|tx + y|[v0|[b0|tbb|[H4|s1,1|s1,1|thhhhhhhhhhhhhhhh|tgg|tdddd|]|tccc|t(|]|[H4|s1,2|[b2|s1,2|tccc|s0,3|]|]|tbb|ta|[h1|t==>|tSUC n|s1,2|t/\|tf|[o0|s1,3|s1,0|s0,2|teeeeeeee|tdddd|teeeeeeee|]|]|]|]|]|tbb|]|tbb
  #|10;100;[H0|n|s1,2|]|tx + y|t/\|s1,0|tx + y|s1,1|t/\|s1,2|s0,1|s2,0|tSUC n|[h1|[v2|ta|]|tSUC n|n|]|n|s1,0|tSUC n|[h1|s0,2|s2,0|[o1|s2,2|[b0|s1,2|tccc|[h3|t/\|s0,0|t!x.|]|]|[b2|s0,3|[o0|s2,1|s1,2|s1,2|s2,2|]|s1,3|[o1|[h3|[o3|s1,1|t(|s1,3|]|]|s1,3|s1,1|]|s0,0|]|[v2|[h4|n|s1,2|[v1|tccc|tx + y|tf|t(|[b2|s1,3|s1,2|]|tccc|]|t(|]|]|n|[h4|tf|[H0|ta|s1,1|s1,1|ta|tbb|tf|]|]|]|]
  #|30;100;ta|tf|tbb|t/\|tf|[h0|tccc|s2,3|t(|[v1|t/\|[v0|t(|]|teeeeeeee|t/\|[h1|tdddd|[o3|s1,1|t==>|t/\|s2,1|tccc|tx + y|]|s0,3|[o3|[b1|s2,3|]|s0,1|s1,0|[b3|[h0|n|s0,3|s1,2|]|s2,3|thhhhhhhhhhhhhhhh|[H1|s1,2|]|]|s0,1|t(|]|]|[h4|[o4|[H1|s2,1|t!x.|[h0|s1,2|tx + y|]|ta|tdddd|]|]|s1,3|ta|]|]|tccc|s1,0|]|tdddd|s0,2|s1,3|tx + y
  #|20;100;tSUC n|t!x.|s0,0|[b2|tdddd|s2,1|]|[H4|tccc|s1,3|tdddd|s1,1|s1,3|]|[v4|teeeeeeee|n|]|[b2|s2,0|[h3|t)|s0,0|]|[h4|[h4|ta|tgg|t==>|s1,0|[v1|s1,2|s1,0|]|[h0|s1,1|[o3|[v1|s1,2|tdddd|]|]|[H0|tccc|[b3|t!x.|s2,0|]|n|]|teeeeeeee|s1,1|]|]|t/\|[o2|t)|tccc|s1,1|t/\|]|]|[b2|tdddd|[H4|t!x.|thhhhhhhhhhhhhhhh|s1,1|]|]|tdddd|ta|]|ta|tf|n|tdddd|t(|[b1|tx + y|s1,0|t(|t(|[H3|[h3|[b4|s1,3|[v1|s0,1|s1,1|]|[b1|[H4|s0,0|s1,2|s1,1|s1,2|s1,1|]|]|]|s2,2|]|]|]|t(|[b1|[o0|[o0|s1,1|tbb|ta|]|tf|tSUC n|]|tf|[b1|[v3|s2,0|[b2|thhhhhhhhhhhhhhhh|[H2|s1,2|s1,1|s1,0|s1,0|tf|[b1|t)|tbb|t(|s1,1|tbb|s2,0|]|]|]|[H3|teeeeeeee|[b0|t)|]|tgg|t(|]|s1,1|thhhhhhhhhhhhhhhh|tx + y|]|]|]|[v4|s1,3|tf|]|[o4|tbb|[v4|s1,0|]|[h1|[b4|s0,3|[h0|t==>|t(|tgg|]|]|s2,0|]|s2,2|]
  #|20;100;s2,3|s1,2|s1,3|[b3|s1,2|t/\|thhhhhhhhhhhhhhhh|s1,2|[h2|[h3|[H0|t(|]|tgg|t(|]|tbb|t)|]|[o4|tx + y|[b0|[o3|[H0|[o0|t!x.|tccc|s1,2|teeeeeeee|ta|]|t!x.|[H2|s1,1|ta|t==>|tccc|]|tf|[b2|s1,0|s1,1|s1,0|s0,2|s0,3|s1,1|]|]|]|t(|[v1|[o4|thhhhhhhhhhhhhhhh|]|teeeeeeee|[o3|tdddd|[H0|s0,0|tccc|tccc|s1,1|s1,1|]|[h3|s1,1|s1,3|s1,0|tx + y|s1,0|s2,2|]|]|s1,3|t==>|teeeeeeee|]|s2,2|]|t(|s2,2|s1,3|]|]|tgg|tccc|[o2|t(|[H2|tf|s1,3|ta|t)|t==>|[h4|[b0|n|[v3|s1,2|[b2|s1,0|teeeeeeee|tf|s1,2|t(|s1,1|]|tbb|]|]|]|]|tdddd|s1,3|[v2|n|ta|tSUC n|[b4|s0,2|[b4|teeeeeeee|tx + y|s1,0|s1,1|n|]|]|]|]|t!x.|[v0|n|s0,1|tx + y|t(|]|s2,0|tx + y|tf|[v1|tccc|t==>|tccc|[b1|t)|]|t==>|tccc|]|n
  #|40;5;s1,1|[v0|s1,2|[H4|tx + y|s2,0|s0,2|[H3|s2,2|]|]|[h2|tdddd|]|s0,2|s2,3|[H1|[v4|tgg|[b2|tbb|s0,3|[h4|[h2|tbb|s1,3|s1,1|tgg|tdddd|s0,1|]|s1,2|t)|]|]|tdddd|[o2|[H4|s1,2|t)|]|[v0|s2,1|s0,1|tx + y|]|thhhhhhhhhhhhhhhh|]|s1,3|]|tf|teeeeeeee|teeeeeeee|s1,3|[b3|s1,2|t(|s1,2|tSUC n|s1,3|]|]|]|s1,3|[o4|t/\|s1,2|]|s1,0|tgg|tx + y|tgg|t==>
  #|20;100;t(|s1,1|s1,1|t)|tx + y|t)|[H0|tf|[b3|s0,2|[v2|tSUC n|]|[H2|s0,2|[b4|t)|tx + y|]|[h3|s1,2|tSUC n|]|]|]|thhhhhhhhhhhhhhhh|tf|s1,0|]|s2,1|[b4|ta|]|[v4|t/\|[v2|tx + y|s1,1|t!x.|thhhhhhhhhhhhhhhh|[v0|[b0|[o1|[H2|s0,0|]|s1,0|t!x.|[H2|s1,3|t)|s1,0|]|s1,0|]|t/\|]|]|t)|]|n|]|s0,0|[o1|n|[b3|[h4|t==>|[h4|[b0|tdddd|s1,2|[h4|t==>|t(|]|s1,1|tf|]|]|s0,3|[H3|s1,3|teeeeeeee|]|s0,1|]|s1,0|tgg|]|s1,3|[H3|[v3|s1,1|t(|tbb|ta|s1,0|]|tSUC n|[h2|n|]|]|tf|]|[h0|[v3|s0,0|tSUC n|]|tf|]|s2,2|[h3|s0,2|tbb|[v3|tbb|teeeeeeee|t!x.|]|]
  #|30;3;tdddd|teeeeeeee|tf|t(|t==>|[h2|tccc|t!x.|]|tSUC n|s0,3|s1,0|t==>|t!x.|[h1|tccc|tccc|[H2|[h4|s1,1|[b3|[H4|[v2|ta|t!x.|tccc|s1,3|s1,1|]|t)|s1,0|]|[H3|tbb|[H0|s2,3|s1,1|s1,1|s1,3|]|s2,1|tx + y|]|s1,0|s1,2|n|s2,3|]|s0,0|]|thhhhhhhhhhhhhhhh|[v4|teeeeeeee|[v1|n|thhhhhhhhhhhhhhhh|tccc|]|s1,0|]|]|tf|]|n
  #|10;100;s1,3|tgg|[h4|s1,3|tdddd|s0,1|thhhhhhhhhhhhhhhh|s0,0|]|s1,2|[h0|tSUC n|tccc|ta|]|tf|[v1|s1,3|s2,1|ta|]|tSUC n|s1,1|[v0|ta|[H1|thhhhhhhhhhhhhhhh|]|[h0|[o0|s1,2|]|s1,2|t/\|s1,2|n|]|s1,2|]|s1,1|s1,2|[b4|tf|[v3|[b1|s1,0|[b4|thhhhhhhhhhhhhhhh|s2,3|[o3|[o0|s1,2|]|s1,2|thhhhhhhhhhhhhhhh|s1,0|]|]|tgg|]|teeeeeeee|]|]|t!x.|tbb|[o4|[b4|[b2|ta|[o0|[v0|t==>|s1,0|ta|]|s0,1|[b2|ta|tdddd|[b0|s1,3|s0,2|]|tf|]|[o4|[o1|tx + y|ta|s0,0|t(|n|]|s2,0|tgg|[v3|s1,2|s2,3|]|]|[v0|tx + y|s1,1|tdddd|[b0|s1,0|s1,2|t==>|]|s1,2|[h4|s2,2|s1,2|s0,0|s1,2|tx + y|s1,2|]|]|teeeeeeee|]|]|[H3|[H0|[v2|s0,0|teeeeeeee|]|[o4|t)|s2,1|tgg|[o0|s0,3|tf|t!x.|]|tgg|[o4|s2,0|s2,1|tbb|s1,2|]|]|s2,1|]|s1,3|]|t!x.|]|[b4|s1,2|[H2|s2,0|t!x.|tf|[h4|s0,1|tx + y|teeeeeeee|tf|]|]|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|ta|tx + y|]|[v4|[h3|s2,2|]|s0,3|tSUC n|s0,2|]
  #|40;100;[h4|tx + y|s1,1|[H2|t(|s1,3|s0,0|[h3|tf|[b4|[v2|n|[H2|thhhhhhhhhhhhhhhh|s1,0|s0,2|s1,2|]|tgg|s0,1|]|t)|tdddd|tccc|]|tSUC n|]|s1,1|]|[H0|tx + y|t!x.|]|[o3|t(|tdddd|s1,3|tx + y|]|]|s2,0|[o1|t(|tbb|s1,0|n|]|s1,0|[v4|[b3|n|[v4|tx + y|]|[v1|[b2|s0,3|t)|]|[o1|[o0|s2,1|s2,3|t!x.|ta|s2,2|]|]|]|n|[v1|tSUC n|[H3|t==>|]|[b3|[H0|[v2|s0,2|s1,2|t(|s2,1|s2,0|]|]|[h1|thhhhhhhhhhhhhhhh|tgg|[H2|thhhhhhhhhhhhhhhh|s0,1|s0,0|]|s2,3|[v0|s1,1|t!x.|tx + y|s1,0|t/\|tccc|]|[b2|tgg|s1,1|tx + y|]|]|s1,2|]|[H3|tf|[h3|s1,1|s1,0|s2,3|s0,1|s2,1|]|s1,1|t(|[v1|[o4|tf|s1,2|t!x.|s2,3|tbb|t!x.|]|[h3|s2,1|s1,0|s1,2|t==>|]|[h2|s1,0|thhhhhhhhhhhhhhhh|s2,1|]|]|s1,3|]|s1,0|s0,2|]|t)|]|t==>|tdddd|s1,3|t)|s2,3|]|n|teeeeeeee|s1,3|s1,0|tf|tgg|s1,3
  #|20;3;[h4|[H4|[b2|teeeeeeee|t/\|[h1|t/\|t)|t==>|[b1|[o4|s2,0|tSUC n|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|t==>|]|]|thhhhhhhhhhhhhhhh|t!x.|thhhhhhhhhhhhhhhh|]|]|]|s1,1|s0,2|[v2|[o4|[H1|[b4|[v3|[o2|tbb|s1,2|tf|tbb|tbb|]|]|s2,3|[H4|tccc|s1,2|s2,2|[v4|s1,2|s1,1|t)|]|n|]|tdddd|]|tf|[o1|[b2|[v1|n|s1,1|]|]|n|[H2|t/\|[o2|t(|t==>|tbb|tf|s2,3|]|s1,3|t==>|s1,0|n|]|s1,2|]|s0,2|s1,1|]|]|]|t!x.|n|s1,3|s1,2|[o0|ta|s2,0|t==>|t!x.|tx + y|]|[v3|s2,0|]|[h0|s1,3|[b3|s1,3|[v4|thhhhhhhhhhhhhhhh|]|thhhhhhhhhhhhhhhh|teeeeeeee|teeeeeeee|tdddd|]|tdddd|[h1|[o1|s0,3|ta|s1,1|s1,2|[h2|thhhhhhhhhhhhhhhh|t/\|]|s2,2|]|s2,0|ta|tbb|[b2|[b3|[o0|tf|tccc|s1,2|s1,3|s1,1|]|tx + y|s2,2|tx + y|]|ta|[H0|[o0|s1,1|]|t!x.|s0,0|]|]|]|s1,1|s1,0|]|tx + y|n
  #|78;100;s1,3|s1,1|s1,2|[v3|n|s0,2|t(|s1,1|]|n|[v2|s0,2|tbb|tbb|]|s1,3|s0,0|n|tbb|tx + y|t/\|tccc|s1,0|[v0|t==>|s1,3|[b3|t==>|teeeeeeee|thhhhhhhhhhhhhhhh|s2,3|[H4|[b1|s1,2|s2,3|]|[H0|[H1|[o2|s2,0|s1,3|n|tccc|]|[h4|n|tbb|s2,3|s1,0|]|teeeeeeee|tx + y|thhhhhhhhhhhhhhhh|s1,1|]|[o3|tgg|tx + y|]|s1,1|[h0|s0,1|[b0|s2,0|]|s2,0|]|[v0|tgg|t)|s1,3|[H1|teeeeeeee|tSUC n|t)|s1,3|s0,2|]|]|s2,2|]|[h2|teeeeeeee|s2,0|[v2|[o1|t==>|s0,1|]|tx + y|[o3|t(|]|tf|]|]|[h0|s0,2|s2,2|]|s1,2|[o2|tf|[h1|t)|[h2|s1,3|tSUC n|thhhhhhhhhhhhhhhh|s2,1|]|[b2|s1,3|]|ta|s2,2|]|n|s1,3|s1,3|tx + y|]|]|]|tdddd|[o3|[o3|tgg|[b0|ta|[v4|[h2|t/\|s0,3|s1,3|s1,2|s1,1|]|]|teeeeeeee|]|tccc|tgg|t)|]|s1,2|]|]|[H3|[o2|s0,0|t)|tf|s1,0|thhhhhhhhhhhhhhhh|]|t/\|t!x.|t(|ta|t)|]|[H2|[b3|[b0|[b1|s2,0|]|t(|]|s1,2|teeeeeeee|t!x.|]|tx + y|t/\|s2,2|tSUC n|[h3|thhhhhhhhhhhhhhhh|s1,2|s1,2|tgg|[h1|tgg|[h4|n|]|s1,1|tgg|ta|tx + y|]|]|]
  #|20;100;thhhhhhhhhhhhhhhh|s1,0|s1,2|tdddd|tccc|[b0|s1,1|[v4|[o2|[b4|ta|[h4|t==>|]|[h4|[o1|t!x.|s0,2|t==>|tdddd|tdddd|s1,0|]|[H3|s1,3|s0,2|]|[b2|thhhhhhhhhhhhhhhh|s0,2|s2,3|s1,1|t==>|]|s2,3|]|s2,0|tf|t==>|]|s1,2|s1,0|s0,1|]|[v3|s0,1|thhhhhhhhhhhhhhhh|s1,1|[v4|s0,3|[b2|[o3|s2,3|t(|t!x.|s2,3|s1,1|]|thhhhhhhhhhhhhhhh|s0,2|]|[o2|ta|tgg|tbb|thhhhhhhhhhhhhhhh|]|tx + y|]|]|s1,2|]|t!x.|]|s2,2|t/\
  #|20;100;[b0|[o0|[b0|[b0|[h0|tbb|n|tf|s1,2|s1,3|]|tgg|]|n|s1,0|t!x.|s2,0|]|tccc|[H0|tSUC n|s0,3|[v1|thhhhhhhhhhhhhhhh|]|t/\|]|]|]|[H3|teeeeeeee|]|t==>|tSUC n|[H3|t!x.|t(|t!x.|[b1|[v0|[o3|[H3|[h1|t)|s0,3|s1,3|s2,2|n|]|tbb|t)|tx + y|[H3|s1,2|tx + y|s1,0|t!x.|t==>|]|[v4|tgg|tx + y|s1,1|]|]|s0,0|]|tSUC n|tdddd|s1,3|tgg|[o4|s1,0|s2,1|tccc|tx + y|tf|]|]|thhhhhhhhhhhhhhhh|t/\|tx + y|]|]|t/\|s2,0|s1,0|tgg|t!x.|tccc|t/\|tf|tccc
  #|20;5;[o2|tccc|t==>|[b0|t==>|tbb|tdddd|t/\|s1,2|t==>|]|s1,1|t!x.|[H3|[v0|t/\|]|s1,0|t(|s1,1|]|]|[H3|[H1|[b1|t(|t/\|[o2|tSUC n|]|thhhhhhhhhhhhhhhh|t(|]|tSUC n|s2,3|]|s1,3|teeeeeeee|s0,3|[v1|tx + y|s1,2|[h4|ta|[h3|tSUC n|[b4|s1,1|thhhhhhhhhhhhhhhh|tbb|tx + y|tbb|]|[b3|s1,1|tdddd|n|t(|tbb|tx + y|]|thhhhhhhhhhhhhhhh|tccc|s1,3|]|teeeeeeee|s1,3|[o4|teeeeeeee|n|s1,2|]|]|s0,0|tbb|]|]|thhhhhhhhhhhhhhhh|s0,1|teeeeeeee|s1,2|[h2|[b1|teeeeeeee|thhhhhhhhhhhhhhhh|[h2|s0,1|tccc|s1,2|]|[h2|[H1|[H0|[o0|s0,2|]|[h0|s2,1|n|s2,2|s1,0|s1,1|s0,0|]|[H4|thhhhhhhhhhhhhhhh|]|[o0|t/\|]|]|thhhhhhhhhhhhhhhh|tdddd|[h3|tbb|s2,0|]|s1,1|]|[b2|[h4|[o3|s0,3|s1,1|]|s1,2|t(|tSUC n|]|]|tccc|]|s1,3|tf|]|t(|[v3|[h3|tSUC n|s1,3|[h0|t/\|s1,3|[H0|tdddd|[v1|t==>|s1,0|tgg|teeeeeeee|n|tSUC n|]|t)|s1,0|s1,2|]|t/\|]|[h0|tbb|tgg|tgg|]|[h1|[v4|t(|[h0|s1,1|]|tgg|t!x.|]|[h0|s0,3|s2,0|t(|s1,0|[o1|s1,0|ta|]|tSUC n|]|s1,3|s1,3|]|s1,3|]|[H3|[o3|[o3|n|s1,0|]|tf|tx + y|tccc|s2,0|]|]|]|s1,1|s1,2|]|[h4|teeeeeeee|s1,3|[H1|tccc|]|]
  #|20;3;t/\|ta|s1,1|teeeeeeee|t)|[v4|[b2|s1,3|tdddd|s1,2|]|tgg|[o4|[h3|s1,3|tdddd|]|[v2|thhhhhhhhhhhhhhhh|s1,2|ta|]|[H2|tccc|[b2|[o4|s1,1|[o2|t)|s1,1|n|s1,2|t==>|]|tx + y|s1,3|[o1|s1,3|thhhhhhhhhhhhhhhh|s1,1|s1,2|]|thhhhhhhhhhhhhhhh|]|t==>|[b2|s0,0|]|]|[b0|[v4|s1,3|t/\|]|[H0|[H0|teeeeeeee|]|]|]|s1,0|t==>|]|tf|]|s1,2|s2,1|]|[H4|s1,2|s1,1|s1,1|]|s1,2|[h4|s0,0|[h3|[o0|s2,1|[H3|s1,1|t==>|[H4|[h3|s0,0|t!x.|teeeeeeee|s2,2|t(|ta|]|]|[o0|[h0|s2,2|]|s0,1|[b2|s1,3|s1,1|s0,0|s1,3|s1,2|]|]|teeeeeeee|[h3|s2,0|t/\|tdddd|tx + y|tx + y|t==>|]|]|tSUC n|t!x.|s1,1|n|]|]|s1,3|[v0|s1,1|s2,2|t(|]|s1,2|]|[b3|t!x.|s0,1|tdddd|s1,1|]|tdddd|tccc|t!x.|tf|[b1|[v0|s2,3|[H4|[h1|s1,2|s1,1|tccc|]|s1,0|s1,0|]|t/\|[h4|thhhhhhhhhhhhhhhh|[b3|s1,3|t)|thhhhhhhhhhhhhhhh|tSUC n|t!x.|[H1|[o2|tgg|tgg|s0,1|s2,1|tccc|s1,0|]|thhhhhhhhhhhhhhhh|]|]|t==>|]|]|t!x.|tbb|s1,2|t/\|]|[o4|t/\|s2,3|tbb|[b3|tdddd|[H2|[o3|[H2|tSUC n|ta|tbb|s1,3|tSUC n|]|s2,1|tccc|n|n|tbb|]|[H2|s1,3|]|s1,0|]|t(|s1,3|]|[o0|s1,0|[v4|tx + y|]|s0,0|[H1|[b3|tx + y|[h1|s0,1|s1,1|[b0|n|s1,2|]|t/\|]|teeeeeeee|t/\|[H3|tccc|[H3|s1,3|t==>|]|t==>|[b4|s1,2|tbb|s1,3|t==>|thhhhhhhhhhhhhhhh|]|[H0|s1,0|s1,1|]|]|[H3|tSUC n|[o1|s1,1|s1,2|t(|]|]|]|n|s2,0|[H3|[b1|tSUC n|]|tgg|s2,3|[o0|s1,2|[o3|n|tf|s0,1|]|t(|teeeeeeee|[H1|s1,0|s2,0|s1,0|n|s1,1|]|]|]|s1,2|]|s1,0|]|]|s1,1|[v0|[b3|t(|]|]|s2,0|[h0|s1,3|[b3|tdddd|t)|[h3|tccc|[H0|tf|tf|t)|tbb|t/\|]|teeeeeeee|s2,0|]|]|teeeeeeee|tf|tSUC n|s0,2|]
  #|78;5;[h3|s1,0|tx + y|]|ta|t/\|[h0|thhhhhhhhhhhhhhhh|[v4|ta|s2,3|t(|t)|[o4|[v2|[v2|s0,0|]|[v1|t(|s1,3|teeeeeeee|teeeeeeee|]|tdddd|[H0|[H3|s1,1|thhhhhhhhhhhhhhhh|tbb|t(|s1,0|s1,2|]|[H1|s0,2|s1,1|]|s1,3|]|[v4|[b1|s1,0|s0,0|]|t==>|[H1|s1,2|t/\|s1,3|s0,0|s2,2|]|]|[o2|thhhhhhhhhhhhhhhh|]|]|]|tbb|]|]|tSUC n|[o2|ta|teeeeeeee|]|s1,2|[v0|[h2|s1,1|thhhhhhhhhhhhhhhh|s2,2|]|tx + y|[b4|s1,0|s2,2|s1,0|[v1|n|[H2|thhhhhhhhhhhhhhhh|[v4|tbb|s1,1|[h1|s1,2|s2,2|tSUC n|s1,0|]|[v2|tdddd|t)|s1,0|s1,1|n|]|]|[h2|[o3|s2,0|t(|t(|t!x.|]|t(|tf|s2,1|]|]|]|[o0|t==>|tccc|[h2|tbb|s1,0|[v4|tbb|]|[v4|[H3|s1,1|s1,0|]|s1,1|s0,3|]|]|[h4|t==>|tccc|t==>|[h1|s0,1|[v1|tx + y|s1,1|t==>|tgg|tSUC n|s1,0|]|]|]|s1,1|thhhhhhhhhhhhhhhh|]|teeeeeeee|]|[h0|n|[h3|s0,2|]|]|]|n|s2,3|tbb|teeeeeeee|s1,3|tccc|t!x.|t==>|[o1|tbb|[h0|[h3|t!x.|[o2|[h4|s0,1|s2,1|]|[v0|t!x.|s0,1|[h3|tdddd|]|s0,2|s0,1|[H1|s1,3|t(|s1,3|s1,0|]|]|[v1|tSUC n|[v3|t(|s1,0|thhhhhhhhhhhhhhhh|tf|t/\|teeeeeeee|]|s0,0|]|[o1|s2,3|[h2|s1,2|s2,1|s0,0|]|s0,2|]|[H4|[H2|n|s0,3|]|s2,2|thhhhhhhhhhhhhhhh|]|tf|]|[v1|[v2|[H4|s1,3|tgg|ta|s1,3|]|[H4|s1,2|s1,2|n|s1,0|tf|]|[o4|tccc|tf|tSUC n|tdddd|tccc|s2,1|]|[v3|s1,0|s2,2|]|[H0|teeeeeeee|s2,2|tgg|n|]|thhhhhhhhhhhhhhhh|]|s2,2|tgg|[v2|s1,2|s1,1|t==>|s1,3|[h4|tgg|t!x.|tSUC n|]|s1,3|]|s2,1|]|]|tx + y|ta|]|thhhhhhhhhhhhhhhh|[H2|tf|teeeeeeee|[v2|thhhhhhhhhhhhhhhh|[v4|[h4|teeeeeeee|s2,1|]|]|]|s0,1|]|[b1|s0,0|[H1|t==>|]|t/\|s1,1|]|tSUC n|]|t)
  #|40;100;tf|thhhhhhhhhhhhhhhh|[v4|tgg|[o4|[b2|[b3|s1,3|s0,2|s1,0|[b0|s1,3|n|t/\|tf|teeeeeeee|tSUC n|]|]|]|s1,2|tgg|[b0|s1,0|n|]|t/\|[v0|s0,1|t==>|ta|t==>|tbb|s1,1|]|]|[h0|[h2|[b3|t==>|ta|s1,2|t==>|]|s2,3|s0,2|[b0|[H3|t(|]|]|]|n|s1,1|t==>|]|t/\|tbb|]|s2,3|s2,1|[b4|t!x.|tf|tbb|]|tbb|thhhhhhhhhhhhhhhh|t)|[b3|[v1|[H2|[o4|[v1|[H2|s1,1|s2,1|s1,0|]|t!x.|]|[v0|[b0|s1,3|t==>|t)|s1,2|]|tbb|[h0|s1,3|teeeeeeee|]|tbb|]|s1,3|s0,3|]|s1,0|[b3|tSUC n|[h4|t)|]|[H2|t!x.|t==>|[H0|s0,2|s1,2|t/\|s2,0|s1,0|thhhhhhhhhhhhhhhh|]|t)|]|thhhhhhhhhhhhhhhh|t==>|s1,1|]|t/\|s1,0|tbb|]|thhhhhhhhhhhhhhhh|[b2|s1,1|teeeeeeee|tgg|ta|]|ta|[H0|tx + y|ta|[H1|s2,0|ta|[o2|tf|thhhhhhhhhhhhhhhh|]|]|thhhhhhhhhhhhhhhh|[h1|tf|]|]|]|[H0|s1,3|s1,2|tx + y|s1,1|[b2|t!x.|]|[v2|s0,2|]|]|s1,1|]|t!x.|[H0|tdddd|tx + y|]|s1,3|s1,2|t)|s1,1
  #|20;100;[b1|tf|tbb|]|[b2|[o2|s2,0|t/\|]|tSUC n|tf|]|ta|s1,1|t)|t(|[v1|[h1|tx + y|[o3|s0,3|tdddd|s1,0|]|[o4|[o0|tx + y|n|]|s1,3|t!x.|]|tgg|s0,3|s1,3|]|s1,1|teeeeeeee|s1,3|]|s2,1
  #|40;100;[h3|s1,3|]|tgg|[o1|[v2|[H1|teeeeeeee|s1,2|[v0|[h3|s1,3|s2,2|]|[h1|[o3|tf|t(|]|[v4|s0,1|s2,0|t(|tx + y|n|]|]|]|[b3|ta|]|[v2|s1,2|s2,0|tx + y|]|[b2|t)|t==>|n|s1,3|[h4|tdddd|s1,1|[H2|teeeeeeee|s2,2|t/\|s2,0|]|s1,3|]|]|]|tSUC n|thhhhhhhhhhhhhhhh|[v4|tgg|s1,3|s1,0|s1,2|]|[H3|[H4|[v2|s1,2|thhhhhhhhhhhhhhhh|s1,0|]|[h3|s1,2|tx + y|tx + y|tccc|s1,3|]|tgg|s1,0|[b0|[v2|s0,2|s0,2|s2,3|s1,2|]|tSUC n|t==>|s2,2|]|tdddd|]|s0,2|s1,2|s2,0|]|s0,3|]|s2,1|]|[H4|t!x.|t/\|[o0|t)|]|[v2|s0,3|s1,0|s1,3|]|[h0|teeeeeeee|tf|s2,0|n|s1,0|tdddd|]|thhhhhhhhhhhhhhhh|]|tbb|t(|ta|tccc
  #|20;100;[o0|t==>|tdddd|[h3|t==>|tbb|]|s1,0|]|s2,2|[b3|[v0|[h4|t!x.|]|]|]|[h4|t/\|]|tccc|s1,0|ta|[v3|[H4|[b2|s1,2|thhhhhhhhhhhhhhhh|[b2|tbb|]|teeeeeeee|[v4|n|teeeeeeee|t!x.|[o2|[H0|tbb|tf|s1,2|s0,0|ta|thhhhhhhhhhhhhhhh|]|s1,1|t)|s2,2|t(|[H2|s0,0|teeeeeeee|tbb|s0,2|s1,2|t==>|]|]|n|s0,2|]|]|t)|[b4|[b2|[v1|t(|tx + y|[v4|ta|t==>|t!x.|tbb|s1,1|s0,1|]|[h2|s1,0|s1,1|]|[v4|s1,0|s1,2|]|[H3|tSUC n|thhhhhhhhhhhhhhhh|]|]|s0,0|t(|]|t==>|[H0|tx + y|s1,3|s2,1|thhhhhhhhhhhhhhhh|]|]|s1,3|[b1|[v4|[h4|thhhhhhhhhhhhhhhh|t==>|teeeeeeee|]|tccc|s0,1|s1,1|s2,0|[b2|tbb|t/\|[h2|s1,1|s1,1|s2,0|t/\|s1,2|s2,1|]|[b3|t==>|]|]|]|]|[h1|s1,1|tf|]|]|n|tbb|]|n|s2,1|ta|tx + y|[v4|t)|s1,1|]|[b3|t(|[H3|t(|[o1|tx + y|[h0|tx + y|s1,1|s1,2|]|[h2|s1,2|[H4|ta|s0,1|]|tdddd|thhhhhhhhhhhhhhhh|s1,1|]|t!x.|[v3|s1,2|t!x.|]|thhhhhhhhhhhhhhhh|]|]|[H4|t(|[o2|tf|s1,0|tgg|[v1|s0,1|s2,2|[v3|tSUC n|[v4|s2,0|s1,0|s1,1|tx + y|]|tccc|[v3|tdddd|s1,1|]|ta|[b2|t)|]|]|tgg|s2,0|s2,2|]|]|s1,2|s2,0|s2,2|]|t/\|tSUC n|s0,1|]|s1,0|s2,0|[b0|t)|[o1|s2,1|[b1|[b3|[v3|s0,1|]|]|s2,2|]|]|[b4|[h1|tSUC n|tgg|s2,3|[v4|s1,2|[v4|[o4|s2,0|s1,1|s0,0|s1,1|s1,1|s1,2|]|tSUC n|s1,2|[b0|tx + y|tSUC n|s1,1|t!x.|s0,0|s1,2|]|tf|]|s0,3|s1,1|[v4|[h4|s1,1|]|t==>|]|t/\|]|teeeeeeee|[v0|[o4|[b4|s1,2|tgg|s0,2|]|[b0|teeeeeeee|s2,3|s1,1|]|ta|s2,1|[H4|n|]|]|[b0|[H0|ta|t(|t(|]|[v3|tSUC n|tgg|]|[b1|t(|tccc|s1,2|s1,3|s0,2|]|[v4|s1,2|t(|s1,3|tdddd|s0,1|n|]|]|thhhhhhhhhhhhhhhh|[v3|tSUC n|[v3|t!x.|s2,3|]|]|ta|]|]|[v0|ta|s1,1|[o1|t)|tdddd|]|tf|]|tdddd|tf|]|t==>|]|[b1|thhhhhhhhhhhhhhhh|[b0|[v2|tccc|s2,1|t==>|]|]|tgg|tbb|]|[H4|tccc|s1,3|n|s2,2|[v0|tccc|[h4|[o3|s0,3|[H3|thhhhhhhhhhhhhhhh|s1,0|]|thhhhhhhhhhhhhhhh|]|[o0|ta|thhhhhhhhhhhhhhhh|tbb|s0,3|s1,0|[b1|s0,0|tf|tdddd|s1,1|[v4|tSUC n|tx + y|t==>|]|ta|]|]|[h0|s1,2|s2,2|[h4|[o3|ta|s1,0|teeeeeeee|s1,2|tbb|s1,3|]|tccc|t!x.|]|s1,1|[o3|t(|[b4|s0,0|t(|teeeeeeee|s0,0|t(|]|[b4|s2,3|s1,1|s0,3|tf|tSUC n|]|n|]|]|t==>|]|n|s1,0|teeeeeeee|tdddd|]|t(|]|tSUC n
  #|40;3;[v0|[b2|t==>|tSUC n|s1,2|[H2|s1,3|t)|[h4|tSUC n|s1,2|s0,3|tgg|[H3|tbb|]|]|]|]|[h2|n|s1,1|t/\|]|]|s1,1|s1,3|[b2|tccc|t(|]|[H4|t==>|]|tccc|[o0|s2,1|[v0|s0,0|]|s0,0|t/\|]|[H2|s1,0|[v3|[b3|[h2|s1,0|[b0|s2,2|tccc|]|s0,2|s2,2|]|s0,0|tSUC n|[o0|[o3|n|s1,1|]|]|[o3|t)|s1,0|t(|[v4|tdddd|s2,1|tSUC n|tccc|n|]|]|]|[b2|t(|tdddd|teeeeeeee|teeeeeeee|s1,0|s1,0|]|]|thhhhhhhhhhhhhhhh|[v2|s2,2|[v1|[h4|t==>|[b2|[v0|tgg|]|tdddd|]|]|[o4|s2,3|]|thhhhhhhhhhhhhhhh|[o3|s0,2|tx + y|s1,2|[H0|teeeeeeee|thhhhhhhhhhhhhhhh|s1,3|]|]|[v1|[h1|tccc|t(|]|tgg|]|]|[b0|t/\|[b3|tgg|]|s2,2|s0,0|[H2|s1,2|s0,2|[v4|s1,0|s0,2|t)|teeeeeeee|]|s1,1|]|s1,1|]|t)|]|]|tbb|s1,0|s2,3|[h4|s1,1|s1,2|thhhhhhhhhhhhhhhh|]|[o4|s1,2|s1,2|[v0|s1,1|t!x.|[v2|n|s1,0|]|tf|s2,2|]|]|s2,3|[b3|[H2|t(|]|[h0|s1,0|t/\|[b3|s0,2|thhhhhhhhhhhhhhhh|s1,0|]|]|s1,1|[b4|t(|tf|s2,3|[H0|s1,0|s1,1|[b2|s2,1|teeeeeeee|[o3|tccc|[h3|s0,2|s0,0|tgg|]|]|s1,0|]|s1,0|]|n|tgg|]|ta|]
  #|40;100;[v3|[h0|[b2|s1,0|[o0|tccc|[h2|tdddd|[h2|s2,1|s1,3|s1,1|t)|s2,2|s0,2|]|s0,0|s1,1|]|tf|t/\|tbb|]|s1,1|s1,0|tgg|[h1|s1,2|]|]|s2,2|t)|]|[H1|[h2|tgg|tccc|t/\|]|[o1|thhhhhhhhhhhhhhhh|s1,0|[H4|[v2|s0,2|]|thhhhhhhhhhhhhhhh|[h4|n|teeeeeeee|]|tgg|[H3|t==>|]|]|[v3|s1,3|s0,3|s1,2|[h2|[o0|s1,3|s1,2|t!x.|tbb|s1,3|s1,3|]|]|]|t==>|]|s1,0|tbb|ta|[H2|t)|tSUC n|t(|s1,3|]|]|s1,0|]|tSUC n|s2,2|[v4|n|s1,3|t!x.|[b2|t(|s2,2|s1,2|tccc|s1,3|s2,1|]|[v1|ta|]|s1,3|]|t)|tccc|[h4|[H3|[b3|tccc|tccc|tf|[b2|[v4|s1,2|[v3|s1,3|s1,0|s1,0|tf|teeeeeeee|s1,0|]|t(|]|s1,3|]|tSUC n|tbb|]|tbb|thhhhhhhhhhhhhhhh|[o4|t(|tdddd|teeeeeeee|]|tccc|]|[v2|tf|[v2|tSUC n|[v4|[o4|t/\|t==>|tccc|[h3|s1,1|s2,2|s1,3|]|n|s1,0|]|tgg|tdddd|t)|]|]|]|tbb|[h3|[b2|thhhhhhhhhhhhhhhh|[v3|[H4|tbb|s2,0|s1,0|]|s1,2|s1,0|tgg|t==>|[v0|[o2|s2,2|t!x.|s1,2|s1,3|tgg|t)|]|[h3|t(|]|s0,2|n|tbb|[b0|tx + y|s1,0|n|s0,1|t(|n|]|]|]|t==>|s1,1|[o3|tdddd|[h1|teeeeeeee|]|t!x.|[o1|tSUC n|]|]|]|t!x.|t!x.|]|]|[o2|tccc|s1,1|s2,1|[b0|s1,1|ta|]|]|tccc|[H4|s0,1|tgg|s2,3|tf|t!x.|[o4|t==>|tdddd|[v4|[h1|s1,0|s1,0|tSUC n|t==>|[v2|tccc|]|]|]|t(|]|]|tf|s0,1
  #|10;3;[H0|[h0|t==>|[H4|t(|[h3|t!x.|[o4|tccc|[h0|s1,3|s0,3|s1,1|s1,0|]|[h3|t(|s0,3|s0,0|tccc|]|s1,2|s0,1|]|tdddd|t)|s1,2|s1,1|]|ta|tdddd|s2,2|]|s1,0|[b4|s1,2|[o1|[v4|n|]|[h3|s1,2|]|t(|]|]|s2,2|]|[h3|s1,1|tdddd|t==>|t)|thhhhhhhhhhhhhhhh|[o0|[o1|t==>|t!x.|t!x.|[h2|t==>|[h0|tgg|t==>|teeeeeeee|t)|]|thhhhhhhhhhhhhhhh|]|]|s1,2|ta|[h2|s2,2|t==>|[v0|t!x.|[v1|s1,0|s1,1|tgg|s1,0|]|t)|s1,1|]|s1,2|s1,2|n|]|tx + y|]|]|ta|]|s1,3|t(|[b2|s1,2|s1,3|]|tf|s1,0|s2,3|t!x.|[b1|s2,0|[v2|[h4|t(|t!x.|s1,3|ta|]|[H2|[b3|s1,3|t)|[o1|s0,0|[H0|s1,1|s0,1|]|]|tdddd|]|s1,0|[v2|[o0|[b3|s2,2|s1,0|s1,1|]|t/\|s1,3|]|tf|[v1|tx + y|[o0|s1,3|t/\|s1,0|]|tgg|]|]|tccc|]|s1,0|t!x.|]|tSUC n|tccc|[o3|[v3|[H2|t(|[o1|t(|tdddd|thhhhhhhhhhhhhhhh|ta|[h4|s0,3|s1,1|s1,3|s1,1|t!x.|s1,0|]|s1,2|]|tx + y|t/\|]|]|[H4|tx + y|s0,1|s1,1|s2,0|[v0|tdddd|s2,2|s1,0|]|]|tf|tx + y|[h3|t==>|]|t)|]|]|s1,1|[H3|[b1|t!x.|[b1|[H2|teeeeeeee|tSUC n|]|[h1|[v2|[H2|s0,2|s1,1|s1,2|]|s1,1|]|tx + y|]|tdddd|n|s1,2|[h4|t(|t)|t!x.|t/\|]|]|s1,1|[H3|t!x.|[b1|[b3|[h0|s1,0|s1,0|s1,1|s1,1|s1,1|]|[H3|t(|s1,0|s1,3|s1,1|]|ta|]|s0,0|[H1|s1,3|[h2|s0,0|tSUC n|ta|]|]|t)|]|t(|]|[h3|thhhhhhhhhhhhhhhh|tbb|]|s1,1|]|[b4|tx + y|s1,3|]|t!x.|]|t!x.|[v0|s1,0|tdddd|s2,2|s0,2|tSUC n|]|[o0|tf|s2,2|s1,1|[H1|[b3|t/\|s1,2|s1,2|]|s1,3|[H4|t!x.|]|]|t!x.|]|s1,2|s1,3|[H1|[o4|[b4|[b3|t==>|[h0|[b4|s1,1|s0,0|t!x.|]|s0,0|[v0|thhhhhhhhhhhhhhhh|tSUC n|]|]|[o4|ta|[v1|teeeeeeee|]|]|t==>|ta|t!x.|]|[h2|tSUC n|s2,1|[h4|[o3|s0,1|s1,2|t==>|tgg|]|[h2|t(|s2,3|n|tx + y|]|s1,3|n|t==>|s2,2|]|tccc|s1,3|]|teeeeeeee|[v4|s1,1|]|s2,1|s1,1|]|s0,1|s0,1|[v4|t(|teeeeeeee|s2,2|]|[o3|t(|]|]|[b1|s1,1|n|teeeeeeee|n|s1,1|s2,0|]|]
  #|20;5;[b0|[H1|[b2|[h1|s0,1|t)|]|[h3|s1,3|tSUC n|[h2|s2,1|]|]|thhhhhhhhhhhhhhhh|s0,2|tx + y|tbb|]|[b0|[o0|[b0|[v1|s2,2|s1,3|tbb|]|[b4|s1,0|s0,1|s1,1|tSUC n|]|[h4|s1,1|thhhhhhhhhhhhhhhh|s2,0|tx + y|s1,0|]|[H1|tgg|s1,3|thhhhhhhhhhhhhhhh|teeeeeeee|tf|]|]|]|[b4|[h3|tf|]|[v3|s1,1|thhhhhhhhhhhhhhhh|[h1|s2,0|s0,2|s1,2|s0,3|s1,2|s2,3|]|]|teeeeeeee|]|s1,1|t==>|tf|]|s1,2|tbb|[h1|tgg|tdddd|s0,1|]|]|]|s1,2|t==>|tdddd|tx + y|ta|s1,0|teeeeeeee|s1,0|t==>|s0,2|s2,0|s1,0
  #|78;100;tbb|s1,0|s1,3|s1,2|s2,2|t(|t==>|t/\|[b3|s1,2|s1,3|tbb|tccc|[b1|[o0|tdddd|tSUC n|t!x.|]|s0,2|thhhhhhhhhhhhhhhh|[h0|teeeeeeee|thhhhhhhhhhhhhhhh|t==>|]|[o0|[H2|tgg|[h3|s1,0|[o1|s1,3|]|s1,2|[H2|s2,2|]|tdddd|[o2|s1,2|s1,1|t==>|]|]|tbb|[o4|s1,0|t/\|[o4|s0,2|teeeeeeee|]|s2,3|[b0|s1,3|s1,3|s1,0|tdddd|s1,1|]|[H4|s1,0|s1,0|s2,1|s1,2|s1,0|s0,1|]|]|t/\|]|]|]|]|tx + y|[b0|t!x.|]|t(|[b0|s2,3|[o3|s1,2|s1,1|tccc|[o4|[H4|s1,3|ta|tf|n|[b3|s0,0|t/\|t/\|tSUC n|tbb|]|[o2|n|t!x.|]|]|t)|[b2|s1,3|s2,0|s1,1|[v3|t!x.|]|tgg|]|teeeeeeee|]|tx + y|[o4|t)|]|]|[h2|tx + y|s1,2|t(|]|[v2|s1,2|[H3|tbb|[o0|tbb|]|[o4|tSUC n|s0,0|s1,2|[b4|[b2|s0,1|s2,3|]|tx + y|thhhhhhhhhhhhhhhh|s0,3|]|teeeeeeee|t/\|]|]|[v1|s2,0|]|]|thhhhhhhhhhhhhhhh|[b4|[o0|teeeeeeee|tSUC n|tf|t)|s1,0|tbb|]|tSUC n|]|]|s1,0|tx + y|thhhhhhhhhhhhhhhh|[H4|[H1|tf|]|s1,3|tccc|]|tgg
  #|20;3;s1,1|t)|[v0|tccc|s1,2|]|tbb|tccc|t==>|tSUC n|[h2|teeeeeeee|]|[H3|tbb|thhhhhhhhhhhhhhhh|[o0|s0,1|[v0|[h0|[v2|[b2|tSUC n|s1,1|s2,2|]|t==>|]|s1,0|t(|s1,0|]|s1,2|tSUC n|n|[v1|[H1|thhhhhhhhhhhhhhhh|[b3|s1,3|t!x.|s1,3|s1,0|s1,2|]|]|s0,3|s0,3|t)|s0,0|s1,3|]|tccc|]|tgg|]|tgg|]|s1,0
  #|20;100;s2,1|tSUC n|[o2|[b4|s1,1|]|ta|[v3|tx + y|n|s1,2|]|tSUC n|]|tbb|[H4|s1,1|t)|ta|t!x.|t/\|]|s1,3|t==>|[o3|s0,1|[h4|[b0|s0,0|]|s2,2|[H4|t/\|tSUC n|s0,0|thhhhhhhhhhhhhhhh|[h4|s2,0|[h0|[h2|s1,0|t!x.|s1,1|tgg|tbb|s2,3|]|]|s0,2|[b0|s1,1|]|t==>|n|]|]|tdddd|tx + y|[h4|[h2|[o0|[v1|s1,1|tf|s1,1|]|]|thhhhhhhhhhhhhhhh|t)|s1,3|]|n|thhhhhhhhhhhhhhhh|]|]|]|s0,1|s2,2|s2,1|[H2|n|t!x.|t)|t)|]|[b3|tbb|[o3|t/\|t(|[v3|[v4|[o3|t)|ta|s1,0|]|]|s1,1|]|s2,1|]|teeeeeeee|n|s0,3|]
  #|10;5;s1,2|s1,2|[b4|tccc|tccc|ta|tgg|s2,1|]|teeeeeeee|tdddd|[b1|s1,0|tx + y|thhhhhhhhhhhhhhhh|n|tdddd|]|t!x.|t/\|tdddd|tf|tccc|teeeeeeee|[H1|[v0|[b3|s1,1|tf|[h1|t!x.|s1,3|[b1|t)|t(|[v3|s1,2|s0,2|s1,0|]|tgg|]|[v2|tx + y|s1,3|]|tccc|]|[v3|t)|]|]|teeeeeeee|[h4|[h0|s1,3|tbb|s1,3|tSUC n|]|]|]|[o0|[h3|ta|]|tf|]|t!x.|ta|]|[o2|ta|[o3|[v0|t)|t/\|[h1|[h2|teeeeeeee|t==>|[o1|ta|]|s1,2|]|]|tbb|]|s0,1|t!x.|ta|teeeeeeee|]|[v1|s2,2|[H4|n|s1,1|s2,1|]|]|]|t)
  #|10;100;s2,2|t(|s2,0|s1,1|[H2|s2,3|s0,0|]|tx + y|tdddd|[o1|thhhhhhhhhhhhhhhh|tgg|[H2|s1,2|tdddd|s1,0|[h1|t!x.|t)|s2,2|s2,0|]|]|tf|[o3|thhhhhhhhhhhhhhhh|tSUC n|tccc|thhhhhhhhhhhhhhhh|s1,3|]|]|s1,1|s0,1|s2,2|t==>|tx + y|thhhhhhhhhhhhhhhh|s2,0|s1,3|tccc|s0,2|s1,3
  #|10;100;t!x.|ta|[H1|[H4|s0,0|[h3|s1,1|]|tccc|]|[h2|[b3|[v1|[o2|s0,2|tx + y|[H0|s2,2|tdddd|s1,1|]|]|thhhhhhhhhhhhhhhh|[o1|s1,2|]|]|s1,2|s0,3|ta|tccc|s0,3|]|]|[v4|[b4|s0,2|[v1|s1,0|s2,2|[h2|s1,2|s1,0|tf|[h2|s1,1|tf|s0,2|]|s1,0|]|[b4|t==>|s0,0|n|]|]|]|t)|s1,0|[h2|[b3|n|]|]|]|[v1|s1,3|tf|s2,0|]|tf|s1,3|]|[H1|t)|t!x.|[b1|ta|[o2|[v2|[H3|s2,3|]|n|tccc|t)|t==>|tccc|]|tgg|t!x.|]|[H3|t/\|t(|s1,1|t(|]|s1,0|[H4|[h3|thhhhhhhhhhhhhhhh|[H0|[b3|s1,0|n|tx + y|s1,1|s1,1|]|[h4|t!x.|]|tSUC n|t)|s1,2|tf|]|t!x.|tbb|]|]|]|s1,3|tgg|tf|]|t)|s2,0|s1,3|t==>|tdddd|s1,0|s1,2
  #|20;100;[o1|s1,1|tbb|t==>|[b4|[o3|tx + y|t/\|]|t!x.|n|[H4|tccc|[o4|s1,0|thhhhhhhhhhhhhhhh|teeeeeeee|s1,2|]|[v3|s1,1|s2,2|t(|tx + y|]|[h1|s0,2|[o4|t!x.|[o3|s0,0|s1,3|tf|s0,2|]|s0,0|[b4|s2,1|]|thhhhhhhhhhhhhhhh|]|teeeeeeee|t!x.|tx + y|]|]|[v4|t/\|t!x.|ta|tSUC n|tx + y|tccc|]|tccc|]|s1,1|]|s1,2|s1,0|[h3|[v0|t)|]|s0,2|tbb|]|s2,1|s0,3|t!x.|[o2|[o0|t/\|s1,0|[v2|[b2|[b3|thhhhhhhhhhhhhhhh|]|teeeeeeee|n|t)|]|[b3|[H4|t/\|[H3|s2,2|]|[H1|s1,3|s0,1|tbb|]|]|s1,3|t/\|[v0|tdddd|[b4|t)|teeeeeeee|s1,1|s1,3|s1,0|]|t==>|tSUC n|tf|[h3|s1,2|tdddd|tgg|s1,0|tccc|s2,1|]|]|[o2|tf|[o2|t)|tdddd|tbb|ta|s1,3|]|s1,1|s1,2|tbb|tSUC n|]|]|s0,0|[o0|t==>|[h2|tSUC n|s1,0|thhhhhhhhhhhhhhhh|tSUC n|t==>|]|t(|]|t!x.|s1,1|]|tdddd|]|[o1|t(|[v0|s2,3|]|n|s1,0|s1,1|tccc|]|t(|tbb|n|]|[b0|s2,0|[h0|t/\|t(|t==>|tdddd|tSUC n|]|t)|[H4|[H1|s1,0|[o0|s0,3|t/\|s1,1|s1,0|t!x.|t(|]|thhhhhhhhhhhhhhhh|[o0|s1,0|]|t)|]|s1,1|s1,0|t(|n|teeeeeeee|]|]|s1,1|thhhhhhhhhhhhhhhh|tbb|[b2|s1,3|[v0|[H4|t!x.|[b0|[b0|tbb|[h0|s1,2|s1,2|n|]|[o2|t==>|ta|s1,2|s2,0|t==>|]|tf|]|[o1|tccc|s0,1|s1,1|[b4|s2,3|s1,1|s1,0|s1,3|]|t)|]|tf|s1,1|ta|tSUC n|]|n|[v1|[o1|s1,1|s1,2|tccc|thhhhhhhhhhhhhhhh|[h4|s0,1|t)|s1,2|]|]|]|s2,0|]|[o2|s1,0|tSUC n|t/\|[v4|tgg|]|]|]|]|s0,1|t(|teeeeeeee|[v0|[o3|[b4|t==>|t!x.|t==>|s1,0|]|s2,0|s0,1|n|[o1|tf|s1,3|]|[o4|s2,0|s1,2|]|]|thhhhhhhhhhhhhhhh|]|[H0|s1,1|t)|s2,1|[v3|tx + y|tccc|[H0|tf|t(|s1,3|[o2|[b1|[H3|t!x.|t/\|]|t(|[b0|s1,2|s2,3|tgg|s1,1|tgg|s1,2|]|tbb|]|s2,2|t/\|]|]|[H1|s1,3|[o4|t/\|]|[b3|t(|tx + y|[o3|s1,0|tgg|tbb|]|t(|]|]|]|]|t/\|[v4|s0,3|t(|]
  #|10;100;t(|t)|tSUC n|[v4|[b1|thhhhhhhhhhhhhhhh|]|s2,3|t==>|s1,1|s1,2|]|tSUC n|s0,0|tgg|[o0|s1,2|s0,0|[o3|s2,1|]|tx + y|tbb|]|[o3|[o3|n|]|[b3|tx + y|ta|s0,1|[v3|[v1|tbb|]|t==>|tx + y|]|]|n|[b3|tccc|[o2|tdddd|s1,0|[H3|[v3|s1,0|s1,2|[o2|t/\|s2,0|s1,0|s1,2|]|]|[o2|tgg|[H3|s0,1|]|s1,0|tSUC n|t!x.|s1,3|]|tx + y|t)|[o2|[v4|t)|s0,2|s1,2|s0,0|]|tbb|tbb|]|]|s1,0|]|]|s2,0|]|s0,2|t/\|[b2|t/\|[o1|s1,2|teeeeeeee|thhhhhhhhhhhhhhhh|s2,1|s0,3|]|t/\|[v3|[o3|ta|tgg|teeeeeeee|[v0|t!x.|tx + y|s1,2|t!x.|[v0|tx + y|n|tgg|s2,1|[h0|n|]|s1,3|]|[H2|[o2|s1,1|s0,0|s1,0|s0,2|tgg|tgg|]|[b0|teeeeeeee|tgg|s1,2|t!x.|tbb|]|[v0|s0,2|t)|teeeeeeee|tccc|]|t!x.|]|]|s1,0|s1,0|]|[b2|tccc|tf|tdddd|[v0|t==>|[v1|thhhhhhhhhhhhhhhh|[o0|s1,0|tbb|tccc|s1,1|]|s1,0|tccc|]|[v4|[v2|s1,0|s1,1|teeeeeeee|s1,3|]|[h0|s1,3|s2,2|t!x.|s0,2|thhhhhhhhhhhhhhhh|s1,1|]|s1,3|]|]|s1,2|]|[H0|tSUC n|]|]|[b0|[h4|s1,2|tSUC n|]|[b2|s1,0|thhhhhhhhhhhhhhhh|]|tgg|t!x.|]|[v2|s1,1|teeeeeeee|s1,0|]|]|[h2|s1,1|tSUC n|[H4|t==>|]|tx + y|[h4|t==>|[h1|n|s1,0|tbb|t(|tSUC n|[h2|teeeeeeee|n|[H1|s1,0|t==>|t/\|t(|]|ta|[o1|n|tdddd|tf|s1,2|]|[v1|tgg|n|n|]|]|]|tSUC n|tSUC n|s2,3|tccc|]|]|tx + y|n|s1,1|[v0|[h4|tf|[o2|s1,0|t(|[v0|[H2|[v2|t)|s0,1|]|t)|tgg|[b0|tdddd|s0,0|s1,0|s0,1|s1,2|]|[b4|s2,0|s0,1|]|[b1|t!x.|s1,3|]|]|[H0|[h3|s1,2|ta|t)|]|n|s1,2|s1,2|]|thhhhhhhhhhhhhhhh|[H4|tf|t)|s1,2|tdddd|]|[h4|[b3|s1,3|s1,2|t!x.|tSUC n|]|tdddd|s1,1|[b4|s0,0|thhhhhhhhhhhhhhhh|s1,3|]|s1,0|]|]|tx + y|]|[v2|t==>|[v1|s2,1|[o1|[H3|s2,0|tdddd|tf|s1,2|ta|]|t)|s0,0|]|teeeeeeee|s1,0|s2,2|]|[v2|[b3|[b2|t/\|s1,1|s0,0|]|tgg|]|t/\|tgg|s0,3|[b4|[v3|s1,1|s1,1|tf|t==>|s1,0|t==>|]|]|[o4|s0,1|tf|]|]|[H3|s1,0|n|tbb|t==>|]|t)|t!x.|]|]|n|]|tbb
  #|40;100;s1,1|s0,3|ta|n|ta|[v2|t!x.|s1,3|[H3|thhhhhhhhhhhhhhhh|teeeeeeee|]|]|[H1|s1,3|s1,0|s2,2|[b4|s1,2|[v4|t/\|s1,0|tdddd|s0,1|[b1|thhhhhhhhhhhhhhhh|t)|]|s1,2|]|tf|[H2|t)|[v0|s1,3|tdddd|s0,3|]|teeeeeeee|t==>|]|t/\|[h1|t)|]|]|]|tf|tx + y|thhhhhhhhhhhhhhhh|teeeeeeee|tf|[H1|teeeeeeee|tx + y|]|t(|t)|thhhhhhhhhhhhhhhh|tgg
  #|20;100;t==>|s2,0|[b0|[b4|t==>|[v0|ta|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|s0,3|]|thhhhhhhhhhhhhhhh|t==>|teeeeeeee|]|]|tSUC n|s2,2|t)|[H0|tccc|[H4|t)|t!x.|t/\|[o3|[H4|tccc|]|[v3|t/\|t(|[v3|tccc|[o3|s2,1|s1,3|ta|tSUC n|]|tgg|]|]|s1,2|]|[b4|s2,0|teeeeeeee|s1,3|]|]|tdddd|thhhhhhhhhhhhhhhh|]|t==>|t(|s0,0|n|[H2|s0,0|tgg|s1,0|[o3|[b1|[b1|tbb|[v1|[b4|tf|s1,2|s1,1|t!x.|tSUC n|tbb|]|t==>|tbb|[o3|t==>|s0,0|t(|]|[b3|tbb|s2,3|]|]|s0,1|]|[v1|t!x.|s1,2|tbb|]|]|]|[h0|[h3|[H3|s2,1|]|[v3|[v1|s1,0|s1,3|thhhhhhhhhhhhhhhh|tSUC n|s1,3|]|t(|]|]|n|s1,3|]|tx + y|]|teeeeeeee|t(|[o1|[H3|teeeeeeee|tgg|[v2|t(|s1,1|t/\|tdddd|tdddd|n|]|]|tdddd|tSUC n|[v0|t)|]|t/\|]|tccc|s1,1
  #|20;100;tdddd|tSUC n|t!x.|tf|tSUC n|s2,1|[o1|s1,0|tbb|s0,1|[v2|[b2|tgg|[h1|tf|]|]|[v4|s0,3|s1,2|thhhhhhhhhhhhhhhh|[o1|s1,2|tf|s1,0|tf|s2,1|s2,2|]|]|]|[v3|tgg|s1,2|tgg|t)|[H0|n|[h2|tdddd|]|ta|[v0|s0,2|]|s1,3|[b0|[o0|t(|tf|]|tf|tdddd|]|]|]|]|t==>|teeeeeeee|t(|tgg|thhhhhhhhhhhhhhhh|ta|[v0|t==>|n|thhhhhhhhhhhhhhhh|]|tf|n|t)
  #|40;100;[o0|t)|]|thhhhhhhhhhhhhhhh|s1,1|tccc|tdddd|[H4|[o2|thhhhhhhhhhhhhhhh|]|s1,0|s1,2|s1,2|[o3|[o2|s1,2|s1,2|n|]|s1,0|]|s0,0|]|[v3|tbb|tSUC n|tdddd|tf|]|tx + y|tgg
  #|10;100;s1,0|t(|s2,2|teeeeeeee|t==>|s0,3|s1,3|s1,3|thhhhhhhhhhhhhhhh|tf
  #|40;100;s1,2|tccc|thhhhhhhhhhhhhhhh|tbb|[v0|s1,2|s1,3|tdddd|t)|]|s0,2|t==>|tf|s1,3|s0,2|s1,3|tdddd|tx + y|s1,1|[h1|t/\|s0,3|ta|[b3|tf|]|t)|]|[o0|s1,1|tgg|teeeeeeee|[H3|t)|[h1|[H1|tbb|[b1|s1,3|tf|tf|t/\|s1,2|[h3|s1,3|tbb|]|]|s2,3|]|[v3|t/\|s1,2|s1,3|]|t/\|]|]|ta|]|[v2|[v4|thhhhhhhhhhhhhhhh|[b1|n|s1,2|[v4|thhhhhhhhhhhhhhhh|[H2|[v1|tx + y|s1,1|s1,2|t/\|s1,3|s0,1|]|s1,1|[o1|s1,2|t==>|s0,3|t)|]|]|tccc|]|s0,0|[h4|t==>|s0,0|[v2|[H2|t/\|t!x.|s1,0|]|]|]|s1,0|]|s2,0|]|s0,0|s2,2|[b3|s1,3|[v0|s1,0|[b0|tccc|]|s0,0|t/\|ta|]|ta|tSUC n|[b3|[o3|t(|tdddd|]|[H4|ta|t/\|t)|]|tf|t==>|tbb|]|]|]
  #|78;3;t==>|t!x.|[h2|s0,0|s0,0|s2,2|[v0|s1,2|tx + y|tgg|tbb|]|[o3|s1,2|tgg|]|s0,3|]|ta|t!x.|tx + y|s1,1|n|tdddd|tf|ta|tf
  #|20;5;[o2|[o3|ta|]|thhhhhhhhhhhhhhhh|t(|]|[v3|[b0|s0,1|[H2|tccc|]|s2,0|s2,0|[o4|n|[H0|teeeeeeee|[H2|[b3|t)|s0,3|]|s1,2|s2,1|[H0|t/\|s0,3|s0,2|tccc|tdddd|t/\|]|tccc|tgg|]|]|t/\|s1,1|s2,2|]|]|]|t(|[b2|ta|tgg|s1,1|s1,3|t)|s1,3|]|t(|[o0|tSUC n|[b3|t!x.|[H2|tf|]|]|t==>|ta|[v3|s1,3|t(|teeeeeeee|]|tbb|]|tf|[H1|t)|]|s0,2|tdddd|n|[o4|s0,1|s2,3|tbb|]|tSUC n|tSUC n|tf|n|teeeeeeee|t(|[b0|tx + y|s0,0|[o3|s0,1|s1,2|tccc|s0,2|]|t==>|[v1|[H2|tf|s1,3|[v4|s0,1|[H3|tSUC n|s1,2|s1,3|tx + y|tccc|]|t(|s0,1|s1,3|tgg|]|]|]|teeeeeeee|]|[h2|tx + y|]
  #|20;100;[b4|[v2|t==>|s1,0|s1,2|teeeeeeee|s2,1|]|s0,1|[h2|teeeeeeee|]|[H2|s1,0|]|s2,2|thhhhhhhhhhhhhhhh|]|ta|s0,1|thhhhhhhhhhhhhhhh|t/\|s0,3|[b2|t==>|teeeeeeee|[o1|[b3|t/\|[h2|tbb|tSUC n|]|s1,1|]|]|[b1|teeeeeeee|s1,1|]|]|s1,3|[b4|s1,1|t==>|s1,0|n|s1,1|]|[H0|thhhhhhhhhhhhhhhh|[H4|t==>|n|s2,3|[H3|t==>|s2,0|thhhhhhhhhhhhhhhh|]|[o0|t!x.|tSUC n|tdddd|tgg|]|]|[o2|[o4|tf|s1,3|[b3|s1,1|]|s0,3|[v1|s1,1|t!x.|[H2|[H3|t(|]|]|tx + y|tbb|s1,1|]|]|tbb|]|tccc|s1,2|thhhhhhhhhhhhhhhh|]|t(|s0,2|s1,1|tx + y|s1,0|[H1|tccc|tbb|s1,2|n|t)|s2,3|]|[o1|[b1|tgg|n|tccc|]|[v0|[v1|[v4|n|]|[h2|[H3|s1,0|[o0|teeeeeeee|thhhhhhhhhhhhhhhh|s1,2|]|s0,3|s2,1|]|ta|teeeeeeee|[b2|[o3|s1,2|tf|s0,3|t/\|tSUC n|s2,2|]|s0,1|tbb|s0,0|]|[v2|t!x.|[b4|s1,2|s0,3|]|tSUC n|s2,2|]|]|s1,2|]|]|s1,0|tf|s2,3|teeeeeeee|]
  #|20;100;[o0|s0,0|t/\|[h1|tf|t(|tbb|t/\|s1,3|s2,0|]|tbb|[o1|s1,1|[h1|s0,0|s1,0|tf|t(|tx + y|t/\|]|t/\|]|]|[o4|[h3|tf|[v2|s0,1|[h0|t(|[h2|s1,2|]|s1,0|tgg|t/\|[b4|tf|]|]|]|]|s1,2|tdddd|]|s2,2|s2,3|ta|tbb|tx + y|thhhhhhhhhhhhhhhh|s1,1|t(|s2,3|[o3|s1,3|[H2|[b3|t(|teeeeeeee|s0,2|s0,0|s1,3|]|n|t(|[v2|s1,3|[b0|thhhhhhhhhhhhhhhh|tccc|]|n|tbb|]|[b1|[v1|s1,1|s2,0|]|]|s1,3|]|t==>|[H4|t==>|s1,1|t!x.|]|t)|]|s1,2|s1,1|s0,3|s0,1
  #|30;100;s1,0|s1,2|tdddd|[o3|[v1|t(|]|thhhhhhhhhhhhhhhh|tgg|tbb|s1,1|[H0|tf|[h0|s0,1|[b3|s1,1|s2,3|[h1|t!x.|[b2|thhhhhhhhhhhhhhhh|s1,2|teeeeeeee|s1,0|]|ta|t)|]|[H2|[v2|s1,1|t/\|tccc|s1,2|ta|]|thhhhhhhhhhhhhhhh|[o2|s1,3|s1,0|tbb|s2,3|]|thhhhhhhhhhhhhhhh|]|t(|]|]|tf|tx + y|]|]|s1,1|s0,0|tbb|s0,0|ta|[b3|t)|[b2|thhhhhhhhhhhhhhhh|tSUC n|[b3|tdddd|[H3|[v4|t==>|t!x.|s0,1|[b4|s2,0|t(|s0,1|s1,1|tbb|s0,0|]|]|t/\|s0,1|s1,2|tccc|]|[h3|tbb|[b0|[h1|tccc|s1,2|s0,0|s0,3|s1,2|tbb|]|teeeeeeee|tccc|s0,1|[b4|s0,2|tccc|s1,3|s1,1|]|]|[h3|s0,3|]|]|ta|[H0|[h3|[v2|s1,3|]|s0,0|]|[v1|[H3|s1,1|]|]|s1,0|[H1|s1,0|[v1|s1,2|]|tdddd|ta|s1,0|t!x.|]|s1,3|tSUC n|]|]|tgg|t==>|]|n|]|s0,1|t)|[v1|tf|[h3|s2,0|s2,3|tccc|]|ta|s0,2|[o0|[v0|s1,2|t(|]|[h2|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|t(|]|]|]|tdddd|ta|ta|s2,0
  #|30;3;s1,2|s1,2|s1,1|t)|s0,3|teeeeeeee|s1,0|n|[b1|s2,1|]|s0,0|tf|tgg|tSUC n|tdddd|t)|[o0|[h1|n|thhhhhhhhhhhhhhhh|tgg|[b4|s1,0|[o3|s1,1|tSUC n|]|]|tSUC n|[b1|t(|]|]|teeeeeeee|thhhhhhhhhhhhhhhh|t/\|t!x.|[v0|s1,1|tgg|tx + y|t)|]|]|s1,0|t(
  #|78;5;tx + y|[b0|t(|t(|s1,2|ta|[H1|t/\|[h0|[o1|tx + y|s1,3|[H3|tSUC n|s1,3|[o3|ta|s1,1|]|]|s0,2|n|tdddd|]|[h1|s0,2|t)|t==>|t==>|s1,2|]|tSUC n|s2,3|[h4|s1,0|[v1|tf|s0,3|tgg|]|[v3|[H4|s1,0|tf|s1,1|]|[h1|tgg|s2,3|s0,0|n|]|tSUC n|[H1|thhhhhhhhhhhhhhhh|s2,0|s1,3|s1,0|s1,0|s1,1|]|]|s1,2|s1,2|]|thhhhhhhhhhhhhhhh|]|]|t/\|]|[v0|[b1|tf|t)|s0,0|[o1|s1,3|[o4|t==>|s1,0|tf|s2,0|]|[h2|s0,2|s1,3|tSUC n|s2,0|s2,0|]|[v2|[b1|[v4|s2,3|s0,2|]|]|teeeeeeee|[b2|teeeeeeee|]|s2,3|[H3|tx + y|tf|tgg|[b0|s1,1|s1,3|]|]|t)|]|]|[b1|s0,2|tf|[b3|[o3|s1,1|[H0|tx + y|tgg|s1,3|]|[v4|thhhhhhhhhhhhhhhh|s1,3|tgg|]|thhhhhhhhhhhhhhhh|[o0|s0,3|]|]|[o0|[o1|s1,3|s2,1|t(|teeeeeeee|s1,1|]|thhhhhhhhhhhhhhhh|tdddd|s1,1|[b4|t(|s1,3|s0,2|s0,1|tx + y|s1,2|]|]|[h0|[o2|tbb|s1,3|s0,2|tx + y|]|]|tdddd|[o1|s1,2|teeeeeeee|[o1|n|t(|thhhhhhhhhhhhhhhh|t/\|tx + y|]|]|]|]|tdddd|]|s1,2|tdddd|[v0|t)|]|t/\|t!x.|]|[o0|s2,2|s1,1|s2,1|[b2|teeeeeeee|]|s1,2|]|s1,0|tbb|[H4|s2,2|tccc|tdddd|]|tgg|s2,3|[v3|tgg|]|[v1|ta|[h2|[H0|t/\|t!x.|[h2|[o2|s1,1|[v0|thhhhhhhhhhhhhhhh|s2,0|]|s2,1|ta|t)|thhhhhhhhhhhhhhhh|]|tccc|[v3|t/\|]|n|]|tbb|t)|[H1|t/\|tx + y|[b4|s0,1|t(|s1,2|]|tdddd|[H4|s1,0|tSUC n|tf|t(|[v3|t(|t!x.|]|]|]|]|[v2|tSUC n|n|s2,3|[H3|s2,0|[b1|tx + y|]|n|[v4|[v3|tccc|]|tgg|tx + y|[H0|tx + y|s1,3|s1,0|t!x.|thhhhhhhhhhhhhhhh|n|]|]|t(|s1,0|]|[h3|s2,0|t==>|]|s2,1|]|t(|s1,0|t)|s1,3|]|[b3|s1,1|[h0|s1,0|n|[h3|[b2|n|t!x.|tf|[v1|s0,1|]|]|[o2|[o3|thhhhhhhhhhhhhhhh|s1,0|n|teeeeeeee|s1,3|]|s2,0|[h3|s1,2|]|tf|]|]|]|[o0|[o1|s1,0|[v1|t(|s1,2|tf|tf|]|[b2|s1,0|]|tgg|]|[H3|tf|t!x.|]|s1,3|]|s2,3|]|s2,0|t!x.|tdddd|]|[o4|tgg|t)|t==>|]|t!x.|[H0|[h0|[h4|t)|tdddd|t(|[b3|tx + y|tx + y|[o0|t)|tccc|[b3|tf|s1,3|s1,0|n|tgg|]|]|s1,3|s0,3|s1,1|]|n|teeeeeeee|]|t(|[v4|[H0|[H2|[h3|s0,3|s1,1|s2,3|t!x.|s1,3|]|tgg|s1,3|]|[b1|[b1|s0,0|]|[b0|n|s1,2|s1,0|]|tdddd|]|n|]|[H1|t==>|s0,3|[h4|ta|[h0|tgg|s1,1|s0,0|t/\|]|[b3|s2,2|s1,1|s1,1|ta|]|tf|s2,0|[H2|t)|s1,3|thhhhhhhhhhhhhhhh|s1,2|]|]|tgg|[b0|[b3|s2,1|s1,2|s1,3|s1,3|t(|]|t/\|]|tdddd|]|[v0|t!x.|tf|tx + y|[b0|[b0|s1,1|s1,1|tccc|s1,2|t/\|]|s1,2|tx + y|]|s0,3|]|[H4|[v2|[o4|s0,1|tf|s2,3|]|[o1|s0,3|]|tx + y|s1,2|s2,1|]|teeeeeeee|[h0|[b3|s1,1|t(|s1,0|]|ta|]|t(|t==>|]|n|tdddd|]|]|]|s2,3|[v0|t/\|ta|]|[h2|[b0|t==>|t==>|[o4|s1,2|]|tdddd|[h4|ta|t==>|s1,0|t)|]|]|s0,1|s1,3|s1,3|]|s1,0|[b1|s1,0|s1,3|tccc|s0,0|ta|]|tSUC n
  #|30;100;s1,0|tf|s0,2|[o0|[b3|[b2|s1,1|[b1|t(|teeeeeeee|teeeeeeee|]|tx + y|]|[h2|[o3|tccc|s1,1|]|[h2|[v4|[o1|tSUC n|t(|s1,1|s1,1|tdddd|teeeeeeee|]|t/\|s1,3|]|s1,0|]|s1,2|tSUC n|[H2|[H3|tx + y|s2,1|[H0|s1,0|n|tSUC n|s1,1|]|t==>|tx + y|]|ta|tx + y|thhhhhhhhhhhhhhhh|tf|s0,2|]|]|[o4|tf|]|]|tSUC n|tbb|s1,0|s1,0|]|[H0|[H4|s1,2|]|t!x.|[H3|[o1|t)|n|[v2|tbb|tx + y|[H0|[o0|teeeeeeee|s1,2|]|]|[h3|t(|s2,2|s1,0|]|[H1|t==>|]|]|[b2|[o1|tccc|]|teeeeeeee|[H0|s2,0|[v4|tbb|]|[h4|tgg|s0,2|s1,0|t/\|s2,0|s1,3|]|s2,1|tccc|s1,1|]|]|]|tbb|s1,3|]|tgg|]|t!x.|t==>|[o1|[o3|t==>|s1,1|s1,0|t==>|[b1|[v2|tdddd|[b1|[h4|tdddd|teeeeeeee|]|thhhhhhhhhhhhhhhh|]|]|[h3|t/\|[v4|tSUC n|thhhhhhhhhhhhhhhh|s0,2|s1,3|tbb|[h4|s1,2|t(|n|]|]|]|[H3|teeeeeeee|tf|[v0|[h0|tx + y|s0,2|tdddd|thhhhhhhhhhhhhhhh|s1,3|s0,3|]|[h4|s2,1|s2,0|t)|]|tbb|s1,1|[h1|t!x.|]|]|t==>|s1,1|]|tdddd|]|]|t/\|teeeeeeee|[h4|t==>|s1,2|]|tSUC n|]|t/\|[o4|[b2|s1,2|s2,3|tf|s1,0|[o0|s1,2|t)|tx + y|]|t==>|]|[v1|t)|]|tccc|tSUC n|[b1|s2,1|s2,2|s2,2|t!x.|]|]|tx + y|t==>|s0,1|n|s2,2|n|[b0|[H2|tf|tSUC n|s1,2|[b4|t/\|]|]|s2,3|]|[H1|tbb|s1,1|[h4|s0,0|[v3|teeeeeeee|[h1|[o1|[v1|s1,2|tccc|tdddd|t/\|]|thhhhhhhhhhhhhhhh|]|s1,3|t!x.|s1,1|t)|s1,2|]|s1,3|tgg|s2,3|]|]|s1,0|]|t/\
  #|40;100;[o0|tgg|s1,0|[H0|[v1|[b1|tdddd|t==>|tx + y|ta|]|teeeeeeee|s2,0|]|teeeeeeee|[H0|t)|]|teeeeeeee|]|[o3|ta|tdddd|]|tccc|]|n|s1,1|[H1|[H0|[H2|s1,3|s1,3|tdddd|s1,2|[v2|s2,0|tSUC n|tSUC n|t==>|[h1|[o2|tccc|t/\|tx + y|tdddd|]|s2,0|n|]|]|]|tccc|s1,0|[o3|tccc|]|ta|]|[b0|t/\|]|t/\|[b0|s1,2|t==>|s2,1|n|]|]|[o0|[o2|s2,2|s2,0|tf|[H1|n|teeeeeeee|[H0|tx + y|s1,3|thhhhhhhhhhhhhhhh|[b2|t==>|s1,0|[h1|teeeeeeee|s0,1|tSUC n|]|n|teeeeeeee|ta|]|t==>|]|[v2|t)|s0,1|tdddd|]|s1,3|[H2|s1,2|tSUC n|tx + y|thhhhhhhhhhhhhhhh|teeeeeeee|]|]|]|t!x.|tx + y|s2,1|[H0|[H2|tccc|tccc|]|tccc|[o1|s1,3|]|t(|t)|]|t!x.|]|t!x.|[H4|tx + y|[b2|tx + y|s0,0|[v0|tx + y|ta|]|s1,2|n|t(|]|s0,0|]|s1,2|tbb|[H2|tgg|tdddd|[H1|tx + y|t!x.|]|tx + y|]|[v0|s1,1|s1,1|s1,1|[b3|teeeeeeee|s1,3|s2,0|s1,2|]|teeeeeeee|]|n|s1,3|tSUC n|s1,3|tbb
  #|30;3;thhhhhhhhhhhhhhhh|tdddd|s1,0|s1,3|s0,1|n|tbb|tbb|[H1|[b2|s2,1|s2,1|tccc|s0,2|]|tx + y|[H3|s1,2|[o0|[v4|s1,0|t/\|t(|[v2|n|[o4|s1,1|t)|teeeeeeee|tx + y|]|t)|s1,2|t==>|teeeeeeee|]|[H3|tx + y|thhhhhhhhhhhhhhhh|[o3|tSUC n|s1,1|]|]|]|]|]|[h1|s1,1|]|]|tSUC n|ta|tccc
  #|20;100;t)|s2,3|tf|tx + y|s2,3|tSUC n|[b0|s1,3|[o1|s1,1|tgg|[v1|[H2|n|t(|s0,1|s0,0|[b4|s1,0|teeeeeeee|s1,2|[b3|tccc|tSUC n|s1,0|]|]|[b4|[b3|t)|s1,3|s2,2|]|]|]|tdddd|[b2|tbb|]|[H3|[H0|tbb|tbb|tgg|]|]|tbb|t(|]|s2,1|t==>|t!x.|]|s0,3|]|t)|s0,0|tbb|tccc|[v3|tdddd|s1,1|tf|t(|]|t(|s2,1|n|ta|t!x.|[h2|n|s1,0|t/\|thhhhhhhhhhhhhhhh|]|[H0|[b2|tgg|[v3|n|t/\|s2,1|[v1|s0,0|tdddd|]|teeeeeeee|[H0|[H1|[h2|n|t/\|]|s0,0|tx + y|s1,3|[h1|tf|t/\|tdddd|tbb|]|tx + y|]|ta|t)|s1,3|[o4|ta|tf|[H4|s0,1|s1,3|s2,0|s1,0|teeeeeeee|]|t/\|[o2|tccc|ta|]|]|]|]|[H3|s1,0|[b1|tx + y|s2,0|s0,2|s0,1|s2,2|tdddd|]|s0,1|[b4|s1,2|tgg|tSUC n|[o3|tf|t!x.|n|]|s2,2|s0,1|]|s0,2|s1,1|]|tbb|]|]
  #|40;100;thhhhhhhhhhhhhhhh|ta|s2,0|tSUC n|[h3|s1,3|s2,0|]|[h0|tccc|[v4|s1,2|t(|s0,0|t==>|[H3|[v3|[v1|t)|]|t!x.|s2,1|tf|[h1|s1,3|tbb|tdddd|[H4|s1,0|tx + y|teeeeeeee|t!x.|]|[H1|t)|s1,2|s1,2|s1,0|s1,1|s0,1|]|[o3|s2,3|n|tdddd|t==>|teeeeeeee|]|]|]|t!x.|]|s0,2|]|]|tx + y|[H1|t/\|teeeeeeee|s1,2|[H0|[h2|t)|ta|]|]|ta|[H0|tgg|teeeeeeee|]|]|n|s1,0|s2,3|tccc|t)|[b0|tgg|teeeeeeee|s0,3|s1,3|]|teeeeeeee|[o0|[v0|[H0|[h0|tccc|teeeeeeee|s2,3|tx + y|[H3|tf|]|[o4|s0,0|s0,3|[v2|tx + y|s1,3|]|]|]|s1,1|[o4|s1,1|]|s0,0|s2,2|]|[o0|s0,1|[h1|tf|s1,1|[h4|s1,2|]|s2,1|t==>|[o4|tccc|[o4|t(|s1,3|ta|]|]|]|s2,2|[v2|[b3|s1,2|[h2|s1,3|s1,0|tx + y|s1,2|thhhhhhhhhhhhhhhh|s0,3|]|]|s1,0|tf|[v4|[H4|s1,0|t==>|s2,0|s2,3|tSUC n|]|s2,3|tbb|[v1|s1,0|s1,3|s1,1|]|s2,0|]|[o2|[b0|t)|tgg|s1,3|n|]|s0,1|]|[H0|tgg|[H4|tx + y|s1,3|s1,1|]|]|]|s1,0|]|tSUC n|[b4|t!x.|thhhhhhhhhhhhhhhh|n|[o3|s1,0|]|]|s1,1|[H1|s1,0|[v0|s1,3|t)|]|s1,3|t==>|]|]|[v2|thhhhhhhhhhhhhhhh|s1,0|thhhhhhhhhhhhhhhh|]|tdddd|tgg|t(|]|s0,3|t==>|[h1|s0,3|s1,1|[b3|t!x.|t==>|[o2|s1,3|[h0|[v1|tbb|s0,0|[h4|s0,1|s1,0|s0,2|s1,1|]|[o0|s1,3|]|tgg|s1,0|]|[h0|[b3|s1,3|s1,2|tx + y|s1,0|tdddd|t==>|]|t(|[h4|s1,3|]|s0,0|]|s0,1|[o0|tccc|thhhhhhhhhhhhhhhh|]|]|t)|thhhhhhhhhhhhhhhh|]|[H2|t(|[o1|t==>|tx + y|t/\|teeeeeeee|tx + y|]|[v3|t(|tbb|s0,0|s2,3|]|[b1|[v2|ta|[o2|s1,3|s1,2|s1,1|]|[H4|s1,0|t!x.|tdddd|]|[v0|s0,3|s0,0|]|s2,1|]|t)|tx + y|s2,2|tx + y|]|[b0|[v1|s1,2|]|ta|s1,3|s2,1|s1,0|]|t==>|]|teeeeeeee|]|]|tf
  #|20;3;t/\|s0,0|tgg|tccc|t/\|tbb|[H1|[h4|[b4|s1,0|[b2|tSUC n|s2,3|[v2|tx + y|]|ta|]|]|]|tx + y|t)|tSUC n|tSUC n|]|[v4|t(|s1,1|t==>|s0,0|]|ta|[o0|ta|[H0|[o4|t!x.|tdddd|s1,1|[b1|[b0|tccc|[b0|s1,0|t(|s2,2|t==>|]|tf|[o3|tbb|t)|s0,1|]|s2,2|s1,3|]|]|]|s2,2|s1,0|tSUC n|t==>|]|[b2|s1,1|]|n|tgg|]|s0,2|s1,1|t(|tgg|s1,0|[b0|teeeeeeee|]
  #|20;100;[b1|[H3|ta|tf|t/\|[v1|[h3|tgg|thhhhhhhhhhhhhhhh|tbb|]|s0,3|]|t!x.|]|s2,0|s1,1|s1,2|s1,1|]|s0,1|[H4|tf|s0,2|]|t/\|[h0|[b2|ta|s2,1|[v3|[H0|teeeeeeee|tgg|]|tf|tgg|tx + y|tbb|]|[H1|tbb|[b0|teeeeeeee|]|tf|s1,2|]|t(|[o2|tf|[v2|[h4|[o4|s1,2|s0,2|]|s1,3|s1,0|[v2|s1,0|s1,2|s1,2|s1,2|]|[b1|thhhhhhhhhhhhhhhh|s0,1|t==>|]|tbb|]|ta|[h1|s1,0|[v0|s1,0|thhhhhhhhhhhhhhhh|teeeeeeee|]|]|s1,3|[v2|s2,1|s1,3|tbb|[b4|s1,2|]|[o1|teeeeeeee|teeeeeeee|s0,3|s2,1|]|t(|]|]|[b3|[b4|teeeeeeee|[o0|s1,3|s1,1|]|[h1|tbb|s1,0|]|s0,3|[H0|s1,2|s1,2|s1,2|tx + y|s0,0|t/\|]|]|]|tdddd|]|]|teeeeeeee|n|]|[H4|t==>|[o4|thhhhhhhhhhhhhhhh|tgg|]|s2,3|]|t==>|[v4|ta|[v3|[v0|s1,1|]|[v0|s1,3|tgg|]|t)|]|tx + y|]
  #|30;100;s1,1|[o2|s1,1|s0,3|]|[o4|[H4|tx + y|s1,1|s1,2|]|]|[o1|tbb|[H3|[h3|thhhhhhhhhhhhhhhh|[v3|tf|t(|s2,0|thhhhhhhhhhhhhhhh|]|s1,0|[v0|[H2|s1,0|[h0|s2,0|]|[b1|s0,1|s1,0|s1,3|t)|]|s0,0|thhhhhhhhhhhhhhhh|]|]|]|s1,3|t(|[v3|t!x.|]|s1,2|]|thhhhhhhhhhhhhhhh|t==>|]|[v3|thhhhhhhhhhhhhhhh|tSUC n|s0,2|tccc|tSUC n|]|s0,2|[h0|[o2|[h0|[b2|n|]|s2,0|[o0|[v0|s1,2|t==>|t==>|[b3|n|s1,3|ta|s1,2|s0,0|s2,0|]|s0,3|]|s1,3|]|]|s0,2|s1,2|[H4|s1,2|s0,1|]|[b4|tf|s0,2|]|]|n|tbb|[v4|teeeeeeee|]|s1,2|]|ta|t)|t==>|[H1|s1,1|tx + y|[b2|[o3|[o1|t/\|s1,1|t(|[o1|tSUC n|s1,3|[v2|thhhhhhhhhhhhhhhh|]|t==>|ta|tbb|]|s0,2|s2,2|]|[h4|[h3|tf|ta|]|[h1|t==>|[v4|s2,1|tbb|t(|]|teeeeeeee|]|tccc|tbb|teeeeeeee|]|s1,1|[H4|tdddd|s1,2|t==>|[v3|tSUC n|[v4|t(|tSUC n|s1,2|]|s2,1|[h3|s1,0|s1,0|s0,3|]|tccc|]|]|s0,1|]|s2,1|s1,1|]|t==>|]|s1,0|thhhhhhhhhhhhhhhh
  #|10;100;n|s1,3|thhhhhhhhhhhhhhhh|[h2|s1,2|s1,2|[H3|t(|teeeeeeee|[o2|[o0|t!x.|tbb|t==>|[h1|tbb|]|ta|[v3|tf|]|]|[h0|s1,0|t!x.|tccc|t)|[h0|s1,3|]|tf|]|tf|]|[v3|tbb|t/\|tf|s0,3|s2,0|]|tf|[H4|[h0|t==>|tdddd|tbb|tSUC n|tccc|s2,3|]|[b2|tbb|]|]|]|[H3|t!x.|[H2|[v1|tf|[o1|[o4|ta|]|t)|[H4|s1,2|s1,0|]|s1,0|s2,3|thhhhhhhhhhhhhhhh|]|[b4|[h2|teeeeeeee|s1,0|]|[h0|n|s2,3|]|[b2|s1,3|s1,0|t/\|]|[o0|s1,1|s0,0|]|s2,3|tx + y|]|tSUC n|]|t==>|t!x.|]|[o4|s2,0|[o3|t==>|s1,1|[v2|[o0|ta|s1,2|s1,0|s2,1|s1,2|s2,2|]|[H2|s1,0|t!x.|s1,3|s1,2|s2,2|]|ta|]|t/\|]|]|s2,0|]|s0,0|]|tdddd|teeeeeeee|s1,3|t==>|tgg|tf|n|n
  #|78;100;[b1|[H1|[v3|[v0|t)|[v4|s1,3|[h3|t(|s2,3|s2,2|tgg|s1,1|s2,1|]|tx + y|[v1|tbb|s0,3|]|s1,1|[b0|s1,1|s1,0|t(|]|]|n|[b4|tgg|s1,0|s1,2|[h0|thhhhhhhhhhhhhhhh|s2,1|tSUC n|t)|tgg|]|t/\|]|]|n|t)|]|]|s1,3|[H3|[b1|t)|t(|s2,2|t)|[v2|[o3|[h1|tf|tdddd|]|tdddd|t)|t==>|s0,2|]|]|[b1|t==>|tbb|]|]|s0,0|tSUC n|tdddd|t)|[b1|s1,1|[v3|[b2|[b0|s1,1|s1,3|s2,3|s0,2|]|tf|s0,2|ta|]|]|t!x.|s1,0|]|]|tf|s2,3|[h2|teeeeeeee|tccc|[b1|tgg|]|]|]|tccc|t/\|t/\|[H3|t)|s0,3|tx + y|s2,2|[h1|[v0|tx + y|s2,0|t)|t)|]|tbb|n|[b3|tdddd|s2,0|s2,2|s1,1|[b0|tgg|tx + y|[b3|s1,0|s1,3|s1,1|]|[h2|t(|s1,3|t/\|tx + y|]|[H4|s1,3|t/\|[v1|tbb|s1,2|t(|tSUC n|s2,0|ta|]|tSUC n|]|]|s1,1|]|teeeeeeee|]|[v0|[o4|s1,0|teeeeeeee|tgg|tgg|]|]|]|[o4|tbb|s2,1|[o1|[H3|tgg|]|[o0|[o1|[b0|n|[h0|s2,1|s0,1|]|]|s1,0|tbb|t(|[o1|ta|[H3|s1,0|s2,0|tf|s1,1|tbb|]|]|tbb|]|[o4|[H2|tx + y|[v2|tdddd|tccc|ta|s0,1|]|[v3|s1,2|t)|s0,1|s1,1|]|]|teeeeeeee|t/\|s1,0|thhhhhhhhhhhhhhhh|]|[b2|s1,3|]|[h2|[h4|t==>|s2,0|s1,0|tx + y|t)|]|thhhhhhhhhhhhhhhh|]|tSUC n|[h0|s2,1|t(|thhhhhhhhhhhhhhhh|teeeeeeee|s1,3|]|]|tf|ta|]|s1,2|tx + y|]|s1,2|[v1|t==>|[o2|teeeeeeee|s1,1|]|[h2|s2,1|s1,0|[h1|s1,0|]|[h2|[o4|s2,2|t==>|[H2|tdddd|s2,0|tdddd|tccc|tSUC n|s1,2|]|t(|tgg|s2,1|]|[o4|[b0|[h0|s2,0|s1,3|s1,1|s2,1|s1,0|s1,3|]|[v4|t!x.|teeeeeeee|]|[H0|tx + y|]|]|s2,0|]|tf|s1,2|]|s1,3|[H4|s2,2|t(|]|]|s1,3|s1,1|]|t!x.|[h1|tbb|tdddd|tx + y|[h1|[H3|[v0|s1,0|[h0|tgg|t)|]|]|ta|tf|tgg|tf|n|]|tgg|tbb|]|]|tbb|[b1|tbb|t(|tdddd|n|]|t(|tSUC n|tf|t(|s1,1|[h2|s1,2|tgg|t!x.|]
  #|78;100;[v1|[H2|t!x.|]|[h0|tgg|]|tbb|n|s2,2|s0,3|]|[o0|tdddd|t==>|[b0|tdddd|[v3|thhhhhhhhhhhhhhhh|t(|t==>|]|tgg|[h3|s2,3|tccc|[b0|s0,3|s1,2|]|]|[v1|s0,1|s1,0|ta|]|]|s1,0|]|tSUC n|[h0|s1,0|]|t==>|n|s1,1|s1,1|tgg|t!x.
  #|10;100;t/\|[h3|[o0|t!x.|[v1|t!x.|tf|]|[H4|[v4|[H4|[H2|s1,3|]|tdddd|s0,3|tf|]|t/\|t(|[o1|teeeeeeee|[b2|tSUC n|s1,3|t!x.|t!x.|tgg|]|t(|]|[o1|teeeeeeee|[h3|s1,1|teeeeeeee|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|[o3|s2,2|t/\|s0,1|s2,1|tdddd|s1,0|]|]|]|tgg|tccc|]|s1,2|tbb|]|]|n|t!x.|[H3|s0,1|[H2|ta|[o0|[v4|tSUC n|[h3|thhhhhhhhhhhhhhhh|s2,2|[h3|s0,2|t/\|tf|s1,3|tdddd|s0,1|]|]|[b0|s2,2|thhhhhhhhhhhhhhhh|]|t(|]|tdddd|s1,2|s0,0|]|[o0|s1,1|ta|s0,0|t)|s2,3|t)|]|[h3|n|[o1|[h3|[b2|s2,3|tbb|]|]|tgg|s1,0|t/\|[h3|t)|[H0|tSUC n|tx + y|thhhhhhhhhhhhhhhh|]|tdddd|]|s1,2|]|tSUC n|]|tSUC n|]|t!x.|s1,2|t/\|s1,1|]|tSUC n|tSUC n|tccc|[H1|s1,1|tdddd|[H0|s1,2|s1,1|]|]|[b1|t/\|t(|tSUC n|s2,0|tbb|]|thhhhhhhhhhhhhhhh|s1,3|[h1|tbb|n|t)|n|tSUC n|]
  #|20;5;[H2|thhhhhhhhhhhhhhhh|s1,0|[v0|t==>|s1,2|tdddd|tgg|t==>|]|tSUC n|thhhhhhhhhhhhhhhh|]|t/\|[o4|s0,0|tccc|]|s1,3|tccc|s1,1|[H2|s1,2|]|s1,0|t!x.|[h2|[v4|thhhhhhhhhhhhhhhh|s1,2|s1,3|[H1|t/\|[h3|t)|[H0|[b1|tSUC n|s1,1|n|]|[H3|thhhhhhhhhhhhhhhh|]|t/\|t==>|]|]|]|tf|n|]|[v0|ta|s0,2|thhhhhhhhhhhhhhhh|s0,2|[H3|tSUC n|n|tSUC n|]|]|s0,2|[o0|[b3|thhhhhhhhhhhhhhhh|[v0|t/\|[o3|s1,3|thhhhhhhhhhhhhhhh|[o3|s0,3|]|s0,1|tdddd|]|s1,0|[H2|[o0|tccc|s1,2|s2,1|teeeeeeee|s1,1|s1,2|]|tccc|]|[H4|thhhhhhhhhhhhhhhh|n|]|]|]|[v2|t(|t==>|]|[b3|[H3|tgg|thhhhhhhhhhhhhhhh|t)|teeeeeeee|[H4|[H4|tgg|s2,1|s1,1|ta|tf|]|[h3|tbb|]|[o2|teeeeeeee|t==>|]|]|tdddd|]|t(|]|]|]|tx + y|s2,3
  #|20;3;tf|tdddd|tf|s0,3|tx + y|tccc|[H1|[v1|n|[b3|[v2|tdddd|t==>|]|]|s2,2|]|s1,2|[v4|tf|s0,3|s1,3|teeeeeeee|tgg|]|tf|s1,2|t==>|]|s1,0|[o3|s1,2|s1,0|[o0|[b1|s1,0|tccc|]|t(|s1,2|[h3|[H0|[o1|tgg|[o0|s0,0|]|t)|tgg|]|]|[h3|s1,3|teeeeeeee|t)|tSUC n|[b3|teeeeeeee|tx + y|[H2|s1,0|]|[h2|s1,2|]|tSUC n|]|]|tSUC n|s1,0|]|]|[h1|s1,3|[H3|s1,0|t==>|t(|[h3|[o1|s0,0|]|ta|t(|t==>|s0,2|]|]|[H1|s0,0|s1,3|tx + y|tccc|]|ta|s1,1|t==>|]|[o4|ta|t/\|s1,2|[H1|t==>|s1,1|[o4|tccc|ta|tgg|]|[v3|ta|[o2|[h2|s1,3|s1,2|s1,1|t==>|]|]|s1,1|[o1|[v4|s2,3|s1,1|s0,1|thhhhhhhhhhhhhhhh|ta|]|t!x.|]|[h4|tgg|[o4|s1,0|]|[h4|tf|s0,2|s2,3|s1,2|]|]|]|s1,3|]|s1,1|]|]|teeeeeeee|[h2|s2,2|s0,2|[o3|[H0|teeeeeeee|tx + y|]|t(|teeeeeeee|]|tdddd|t(|thhhhhhhhhhhhhhhh|]|t==>|t)|tccc|s1,3|[o3|[o1|[v2|tccc|]|[b4|[h4|[h3|[b1|s1,1|tdddd|t(|tSUC n|s0,1|]|t==>|teeeeeeee|[h1|s1,3|s1,1|s1,3|s1,2|]|]|tx + y|thhhhhhhhhhhhhhhh|ta|teeeeeeee|tf|]|s1,0|s1,0|ta|]|n|[h0|t)|[o3|tf|t!x.|]|]|[b2|ta|[h3|s2,3|thhhhhhhhhhhhhhhh|s1,3|n|]|t/\|[o4|t!x.|tx + y|n|t)|tSUC n|tSUC n|]|thhhhhhhhhhhhhhhh|tdddd|]|t(|]|s2,3|t==>|[o1|tdddd|tbb|[b4|t/\|[v0|s1,3|s1,0|tf|tgg|tdddd|]|s1,3|t==>|s2,1|]|[o1|tSUC n|tx + y|s1,0|[h1|[v3|s2,1|tx + y|s1,3|]|tccc|[h3|[b2|s2,1|]|t/\|tbb|s1,1|]|[v1|s1,1|t!x.|[H4|tccc|tSUC n|s0,2|s0,3|]|teeeeeeee|[o3|s2,0|s0,2|s1,1|s1,0|tf|t(|]|teeeeeeee|]|[b1|tbb|s1,3|tgg|[o1|tdddd|s0,3|s1,1|s1,2|]|tSUC n|]|]|s2,2|tccc|]|[v4|tgg|n|s1,3|]|]|s1,2|]|s2,2|[b1|[v3|ta|[v4|t(|tgg|]|s1,2|[o0|teeeeeeee|t==>|]|[h2|tdddd|s0,0|[h0|s1,3|]|tdddd|n|[o0|tx + y|[v0|[v1|s1,1|s1,1|s1,1|]|s2,1|[h4|s1,0|thhhhhhhhhhhhhhhh|t)|s2,0|s1,3|]|]|tgg|s1,0|]|]|]|teeeeeeee|s0,0|[v4|teeeeeeee|tbb|tbb|tx + y|s1,1|]|]|tx + y
  #|78;5;tdddd|t)|tdddd|[H0|teeeeeeee|teeeeeeee|[h4|ta|]|n|[o1|s1,0|[H4|s1,0|[h0|t==>|tf|s1,1|tf|]|]|[h3|[h2|tbb|t==>|ta|[o1|t(|ta|[h3|s1,0|]|[v0|tgg|tbb|ta|]|[b1|tccc|teeeeeeee|s1,0|tgg|s1,1|s1,0|]|[o4|t/\|s0,2|t(|s2,2|]|]|s1,3|]|tx + y|[h2|s2,0|s1,0|tbb|]|s0,3|[h0|n|[b3|[o3|s2,0|s1,0|]|]|]|t/\|]|[o4|n|[o2|ta|[o2|[o1|s1,1|]|[H2|tdddd|s0,2|s2,1|teeeeeeee|]|[H2|s0,3|tdddd|s0,0|s0,2|]|n|tgg|]|t!x.|[h4|tf|s1,2|s1,3|[H2|tx + y|tSUC n|s1,2|]|[H1|thhhhhhhhhhhhhhhh|tccc|t!x.|]|]|s1,1|]|[h2|t(|s0,2|s1,2|[v3|[h3|n|s2,1|s0,2|t==>|]|teeeeeeee|tx + y|[v0|s1,3|s1,3|s2,0|]|s1,0|s1,3|]|[h2|t(|[o1|tdddd|]|s1,1|]|[o4|[v2|tgg|]|s0,2|s1,0|s1,2|thhhhhhhhhhhhhhhh|tccc|]|]|s1,2|[H4|s0,3|]|]|tdddd|]|t)|]|tbb|t!x.|s0,3|teeeeeeee|[H1|[v4|t)|]|]
  #|10;100;t/\|n|ta|[H2|s1,1|s1,2|[v0|tccc|s1,0|s1,3|s2,2|]|[v0|[b0|[h2|s1,1|t)|ta|t(|s1,2|s1,0|]|]|tSUC n|]|]|tf|n|[h0|[v1|[o3|t!x.|]|s1,1|[h2|[v3|[h2|s1,2|[o2|s1,0|tgg|]|]|s2,2|tccc|]|]|[o0|[H1|t==>|[H4|[b0|t!x.|t!x.|tSUC n|s1,0|tSUC n|]|[v4|n|s1,2|tSUC n|teeeeeeee|]|s1,2|tf|]|s1,2|tdddd|]|[h4|s1,0|[v1|t/\|]|]|[v2|[o2|t!x.|tf|[h3|tccc|tccc|s1,1|s1,2|t!x.|]|tx + y|]|]|]|]|tSUC n|s2,1|s1,3|]|[b2|tdddd|s1,2|[H1|[v2|teeeeeeee|]|]|tSUC n|n|s1,3|]|ta|[b4|s1,1|s0,2|]|[h0|[h3|t==>|tSUC n|s0,3|]|[h4|t/\|tx + y|s2,2|tx + y|]|[v2|teeeeeeee|t/\|n|s1,0|]|t==>|s1,2|tgg|]|t==>|t!x.
  #|40;100;[H1|t)|[b1|tdddd|[o4|[o4|teeeeeeee|]|tdddd|s1,2|]|[o4|s2,0|t/\|tccc|tx + y|s2,0|]|tccc|]|s1,1|tbb|]|t)|s1,2|tdddd|thhhhhhhhhhhhhhhh|[h4|tx + y|s2,0|tbb|[v2|[o4|teeeeeeee|tgg|tx + y|[o4|tx + y|s1,1|]|s1,2|]|]|]|[o4|tx + y|thhhhhhhhhhhhhhhh|]|tSUC n|s0,3|s1,0|ta|tdddd|[o3|[b0|s1,2|[H4|t)|s1,0|tdddd|]|s1,3|[b0|s0,2|[b3|s1,3|[v3|[H4|s0,0|tf|t!x.|t/\|t)|]|n|tf|[b1|s1,0|s1,2|t(|s2,2|tf|tx + y|]|n|]|[o4|[v1|ta|tSUC n|n|t/\|tdddd|]|t==>|]|t)|]|tx + y|]|]|t)|[H0|s2,0|]|[H1|t==>|[b4|[h3|tccc|[v0|s2,0|[v1|t(|t==>|s0,3|tbb|ta|]|s1,1|[v3|s0,0|s1,3|ta|]|[o0|s0,1|s1,3|s1,2|ta|]|[b1|s1,1|s1,0|s1,3|s1,2|]|]|]|tgg|s1,3|]|tbb|s0,1|]|]|[o4|s0,0|[b1|tgg|tf|]|[v2|s0,2|]|tbb|]|s1,0
  #|30;100;n|s2,2|t!x.|s0,2|[b2|[v4|thhhhhhhhhhhhhhhh|s0,0|[o1|[o1|tSUC n|[h2|[o0|thhhhhhhhhhhhhhhh|s2,2|s1,0|tccc|s1,1|s2,2|]|[h1|s1,1|tx + y|s0,1|s1,3|n|s1,0|]|[v0|t==>|thhhhhhhhhhhhhhhh|s0,0|n|]|[o1|t!x.|tgg|t(|]|[o2|s2,1|tx + y|]|]|ta|]|[H4|s0,1|s2,1|t==>|s1,3|s2,3|]|[v2|s0,2|s1,1|tbb|s1,1|n|tf|]|t==>|[h3|n|[H2|tdddd|[o4|t/\|tf|s1,3|s1,3|tdddd|]|s2,0|[H3|s1,1|ta|thhhhhhhhhhhhhhhh|s0,1|tf|]|s2,2|]|[v1|[o0|s1,1|tbb|tf|ta|]|tgg|t==>|tbb|t!x.|tx + y|]|[h0|[o0|t!x.|s1,3|]|s0,0|s1,1|n|[v4|t==>|]|[h4|s2,3|s0,0|s1,1|s2,2|]|]|[o2|[o0|s2,1|s2,0|t==>|t(|s0,3|]|t!x.|s1,2|s1,1|t!x.|]|]|s2,3|]|]|s1,3|t(|[v2|s1,3|s1,3|]|s1,0|n|]|[v2|tgg|[h2|[H1|s2,1|t)|t)|tgg|tdddd|[h1|s1,3|tbb|s1,3|]|]|[b3|tSUC n|s2,1|]|]|t/\|]|s2,3|[v0|s1,3|[H3|tbb|s1,0|[v2|teeeeeeee|[h1|tccc|]|tSUC n|n|[b3|s1,0|s1,1|s1,3|s1,3|s2,1|]|]|[H3|s1,3|[v2|[b1|[H4|s1,1|s1,1|s0,2|t)|s1,1|]|tccc|s0,2|t(|]|s1,2|s1,0|[o2|s1,2|tccc|]|s2,0|s1,0|]|[v2|s0,0|[H1|[h4|s1,1|s0,0|tf|teeeeeeee|]|s1,1|tdddd|]|s1,0|s1,3|t==>|]|]|t/\|tgg|]|t/\|[H0|s1,0|s1,1|[v4|[H4|t/\|[b2|s0,2|[h1|thhhhhhhhhhhhhhhh|t!x.|t)|s0,0|tf|tbb|]|tbb|[v1|tbb|s2,3|teeeeeeee|]|t(|]|tccc|[H0|tSUC n|]|]|[h1|s1,3|tSUC n|tf|tgg|t)|]|]|[b0|[v0|s2,3|[o2|[H0|t(|tf|s1,2|t!x.|s1,1|tSUC n|]|thhhhhhhhhhhhhhhh|t/\|]|tx + y|s1,3|]|t)|s0,0|tdddd|]|tx + y|s0,3|]|tccc|teeeeeeee|]|[h2|[v3|[o3|ta|s0,3|t/\|s1,2|t==>|t(|]|n|[h2|tx + y|[h2|s2,3|tSUC n|[h2|[H4|s1,2|tf|s1,3|s1,2|]|[v2|thhhhhhhhhhhhhhhh|s1,0|s1,2|t)|]|[v1|tccc|tbb|s1,3|s1,0|s1,0|teeeeeeee|]|]|s2,3|s2,1|]|teeeeeeee|]|s1,1|s1,1|]|]|[v1|[v2|[h0|tx + y|tbb|[h1|s1,2|tf|s1,1|[h2|s1,2|[b4|s2,2|s1,2|tccc|tf|t/\|]|[v0|ta|s2,1|s2,1|s2,0|tgg|s1,1|]|t!x.|[h2|tdddd|s1,2|]|]|tSUC n|tf|]|ta|t(|[H2|tSUC n|]|]|s2,3|s2,2|[v1|[v4|[v4|tdddd|tf|tgg|s1,1|[h0|t!x.|t)|]|tccc|]|s2,0|]|t!x.|[o3|[o2|s1,0|[H1|s1,2|s1,2|]|[H1|s1,1|t)|]|[o1|s1,0|t==>|n|s2,2|s2,0|s1,2|]|]|t/\|[b4|[v2|s1,1|s0,2|t(|]|t(|n|t==>|t!x.|]|t(|]|t!x.|s1,3|n|]|[b3|s1,1|[H4|t)|s1,1|s1,3|t==>|]|[o2|tSUC n|t)|]|]|s0,3|]|s0,0|[H3|s0,1|s1,3|s1,3|]|[b2|[H3|s1,1|thhhhhhhhhhhhhhhh|[b3|tccc|thhhhhhhhhhhhhhhh|[v2|s1,3|s1,1|]|s1,0|t==>|t==>|]|]|t)|[h3|tccc|s1,1|tgg|[b2|teeeeeeee|tf|[b0|ta|]|n|]|s1,3|]|s1,0|[v1|[v1|t)|[o4|[b0|tccc|tbb|s1,2|s1,3|]|s1,3|t/\|s2,0|s0,2|[b4|teeeeeeee|teeeeeeee|n|tdddd|s0,0|]|]|s1,2|s0,2|]|]|[v1|n|tbb|]|]|s2,2|]|s1,0|tSUC n|s1,3|tbb|s1,3
  #|10;5;tx + y|[b4|[h4|[h4|ta|t!x.|[H1|s1,1|s2,0|tSUC n|s1,3|]|]|]|tbb|]|tf|[b2|tf|tbb|[v2|teeeeeeee|t/\|[b0|s1,2|[b1|[v3|[b0|ta|thhhhhhhhhhhhhhhh|]|t)|[v1|tf|s1,1|s1,2|]|t(|[o1|tbb|s0,0|s2,1|]|]|[v2|s1,2|tSUC n|t)|s2,2|t)|s2,1|]|]|s1,3|s0,3|[h2|tdddd|s0,2|]|tf|]|s0,3|[h3|t/\|s1,3|]|]|s1,3|]|s1,3|[o1|s2,0|]|tSUC n|ta|[b2|t/\|tx + y|[v4|tx + y|[h2|tf|[v0|s1,2|t)|[o1|s1,0|s1,1|s1,1|[H2|t(|s1,2|tccc|s0,2|]|]|s0,2|[b3|t(|tgg|t)|s1,3|[b1|n|]|[h1|t==>|tbb|s0,3|t(|s1,2|]|]|s1,3|]|]|]|]|tf|tgg|s0,2|[v4|thhhhhhhhhhhhhhhh|ta|thhhhhhhhhhhhhhhh|s1,1|]|s2,3|s1,3|[b4|s2,3|[H4|teeeeeeee|tSUC n|]|s1,3|[v4|thhhhhhhhhhhhhhhh|[v2|[b4|tbb|[v1|s1,2|t==>|t)|tgg|[H2|tf|s0,1|]|[v4|tx + y|]|]|[h0|[v3|teeeeeeee|s1,2|s0,2|tbb|s1,0|]|tccc|[b0|s1,2|s1,3|tx + y|tx + y|]|]|[v0|s0,2|]|tx + y|[v3|s2,2|s1,2|]|]|[H3|[h1|[H0|tdddd|s1,1|tSUC n|tccc|thhhhhhhhhhhhhhhh|teeeeeeee|]|[H0|s1,2|thhhhhhhhhhhhhhhh|teeeeeeee|s0,0|]|s2,3|]|tf|[b3|[o0|tSUC n|thhhhhhhhhhhhhhhh|s1,1|tSUC n|]|s2,2|s1,2|]|[b3|[v0|s0,3|]|[v4|t!x.|tgg|s0,1|t!x.|]|]|]|[o0|tx + y|s2,0|thhhhhhhhhhhhhhhh|]|[v0|[h4|s2,2|tccc|]|ta|]|t(|ta|]|t)|tSUC n|tdddd|t!x.|]|t!x.|t!x.|]
  #|78;100;[H2|tSUC n|s1,1|[o3|[v1|s2,3|]|n|]|]|[H0|tSUC n|s0,2|t/\|]|t(|s0,0|s2,2|s0,0|tgg|tbb|[o1|tgg|[b4|[v0|[o2|tx + y|[o2|thhhhhhhhhhhhhhhh|[H3|s0,3|s2,1|]|tbb|[h1|t==>|s1,3|tf|s1,0|n|]|]|s0,3|t==>|s1,3|tf|]|ta|tgg|tbb|[h1|tccc|n|s1,1|]|tdddd|]|[o4|[v3|[v2|s0,1|tf|tbb|]|[H3|t)|[h1|s1,1|tbb|]|s1,3|s1,3|s1,2|]|[b2|tx + y|s2,0|[v3|s1,1|t==>|tgg|tbb|]|[b0|s0,0|t/\|tbb|s0,1|]|]|]|teeeeeeee|]|t!x.|tbb|s1,0|s0,3|]|thhhhhhhhhhhhhhhh|[H0|[h2|s1,1|t(|tdddd|[H3|s2,3|[h3|tccc|[o4|s1,1|t(|t==>|s2,0|]|t==>|s2,1|tgg|t!x.|]|t(|s2,0|]|tbb|]|]|[h4|tdddd|]|]|tx + y|tdddd|s0,2|[b0|thhhhhhhhhhhhhhhh|tf|s1,2|s0,3|[b0|[o3|[b0|t!x.|s0,3|s1,2|]|s1,1|]|]|]|t==>|s0,1
  #|20;100;t/\|[v2|s1,0|tf|]|s1,2|[h2|s1,0|s2,2|[h4|s2,3|[v1|s1,2|ta|t!x.|tSUC n|]|[v0|tx + y|s2,0|[v1|[H2|thhhhhhhhhhhhhhhh|s2,3|]|s1,0|[h2|t==>|[b1|s1,0|s2,3|s1,2|]|ta|[v0|s1,3|t/\|]|s1,3|]|tx + y|[o2|[H3|s1,3|s1,0|]|s1,3|]|]|]|tx + y|n|[v3|t(|[o0|t)|[b0|s2,2|]|s2,2|]|teeeeeeee|s1,3|]|]|]|s1,3|[b2|[o0|s1,0|]|s2,3|s1,0|[H1|n|tccc|[b4|s2,0|]|[b0|t)|thhhhhhhhhhhhhhhh|]|s1,2|]|[b1|t(|s1,3|s2,3|]|]|s1,1|ta|tSUC n|n|n|[v4|s1,2|s2,1|[o2|t)|teeeeeeee|ta|]|]|s2,0|[H0|tx + y|[o4|tdddd|]|s0,3|]|[v0|thhhhhhhhhhhhhhhh|[v1|s1,3|s1,0|]|[H4|thhhhhhhhhhhhhhhh|n|]|t(|]|[H0|s1,2|[H0|[b2|s2,2|]|]|s1,0|s1,2|[b3|[b3|s2,0|s1,2|[h4|n|[h3|s1,3|]|[H0|t!x.|t)|[v3|s1,1|s1,0|s1,2|s0,2|s1,0|s1,3|]|tSUC n|]|]|[v3|s2,2|[h2|t!x.|t)|teeeeeeee|tdddd|]|]|[o2|[v3|[b0|tSUC n|thhhhhhhhhhhhhhhh|tbb|]|[v4|s2,0|s0,2|s1,0|]|[b4|tx + y|s0,0|s2,0|tf|]|ta|thhhhhhhhhhhhhhhh|n|]|[H1|t(|s2,1|thhhhhhhhhhhhhhhh|n|s1,3|[H3|s2,0|s1,0|s1,1|tdddd|s1,2|]|]|t(|[v0|s2,2|tdddd|s0,2|]|]|]|]|s1,0|]|[o1|[v4|s1,3|tx + y|[o3|s1,2|s1,0|t(|]|s1,1|s1,1|[o3|[H0|teeeeeeee|tbb|[v2|t/\|ta|]|s1,2|]|tdddd|[H1|[h4|thhhhhhhhhhhhhhhh|]|t/\|s1,2|ta|[b4|tf|]|]|s2,0|s1,1|]|]|[h1|[b0|ta|[o0|[v0|t(|s0,3|tSUC n|]|s1,2|s1,0|tdddd|n|s0,1|]|[h3|s1,3|tbb|[o0|tccc|tdddd|s0,0|t/\|t)|]|s1,3|[o3|[h3|s0,1|tSUC n|]|teeeeeeee|[h4|thhhhhhhhhhhhhhhh|s1,1|tSUC n|s1,0|s1,0|tSUC n|]|s2,1|ta|[h4|s1,3|s1,2|tgg|thhhhhhhhhhhhhhhh|s1,1|s2,2|]|]|]|[o3|[o3|[H1|ta|]|t/\|tSUC n|t)|]|t)|tdddd|[H1|[H2|t(|ta|]|s1,3|tccc|]|]|tccc|t/\|]|t)|]|s1,3|t)|]
  #|78;100;t)|n|tccc|t/\|[o2|[o1|s2,0|[v1|[o4|tx + y|s0,0|[b4|tx + y|]|t==>|]|]|t)|[b0|[o3|[o4|tccc|thhhhhhhhhhhhhhhh|]|s2,3|]|[v4|t==>|]|tf|ta|n|]|tdddd|[h0|t!x.|[b2|tgg|[H0|[H0|s1,1|tccc|s1,0|s1,2|n|]|s0,2|t)|[H2|s2,1|]|teeeeeeee|[v0|tx + y|ta|]|]|]|s1,1|]|]|tSUC n|[H4|t/\|]|tgg|t/\|]|t)|tf|s1,0|ta|t)|tf|s1,2
  #|20;100;[v0|[h4|t(|[b2|[v4|s1,1|n|s1,2|]|[H4|ta|t/\|]|]|s1,0|teeeeeeee|[v3|s0,2|teeeeeeee|n|]|[b1|s1,2|ta|s1,1|[h1|t/\|tSUC n|t!x.|[h3|n|t/\|t(|[o1|s0,1|s0,0|s1,2|s0,1|]|[H1|tx + y|s2,2|s2,3|ta|ta|ta|]|tf|]|t!x.|]|[b2|s1,0|[b2|n|]|thhhhhhhhhhhhhhhh|[o3|tdddd|t==>|s1,2|s1,1|tgg|[v2|t(|s1,3|s1,1|ta|]|]|s1,0|[o2|tccc|tbb|s2,0|[o4|tx + y|t!x.|]|[H2|s2,1|tx + y|n|tf|]|s2,2|]|]|tdddd|]|]|tgg|thhhhhhhhhhhhhhhh|t!x.|s2,3|s0,0|]|t!x.|[H2|[H0|t==>|s1,2|]|[b0|s1,1|]|[v0|tbb|tf|s1,3|[v1|s2,0|[H4|t(|]|[H0|tdddd|[h0|tSUC n|t)|t/\|]|s0,1|s0,0|[h3|[h0|s1,1|thhhhhhhhhhhhhhhh|s2,3|]|t/\|[o4|tccc|tdddd|s1,1|tSUC n|]|[v1|s2,1|tgg|tSUC n|]|t(|s1,1|]|]|[v0|t!x.|tx + y|t(|]|]|]|[h2|[h4|ta|tdddd|]|s1,3|]|t)|]|s1,0|t!x.|[o4|thhhhhhhhhhhhhhhh|[H1|[o1|tx + y|[H4|tf|ta|t)|[b2|[b4|s1,3|]|t!x.|s0,2|[o4|s2,0|t==>|s1,3|tf|ta|]|s2,1|t(|]|]|]|tbb|s1,3|s1,3|tf|]|]|s1,1|s1,1|t!x.|teeeeeeee|ta
  #|20;100;[o3|s1,0|[v3|s1,3|tx + y|s2,3|tf|]|]|[v3|t==>|]|tdddd|ta|s2,3|t==>|s0,3|t/\|s2,0
  #|30;3;[H3|t!x.|[v4|s1,0|]|n|t==>|s1,0|]|s1,0|[b3|tccc|s1,3|t==>|]|[v2|tccc|[v0|t/\|[H0|n|tf|t==>|tf|s1,2|]|tgg|]|s1,3|tf|s1,1|tf|]|[b2|tSUC n|tSUC n|s1,0|]|s1,0|tccc|t==>|[v0|tgg|[h2|s1,3|s1,1|[v0|[h4|t(|s1,0|]|tSUC n|[h0|[o3|tdddd|[v3|s1,3|t(|tgg|s1,0|]|]|]|]|tf|s1,0|n|]|t)|[v1|s0,0|tf|s1,1|]|tbb|[o1|[b2|s1,3|[o0|[H2|t(|[v3|tdddd|s1,1|]|teeeeeeee|s1,3|tx + y|]|[b0|s2,0|ta|[b0|ta|tgg|]|[v0|n|s1,0|s1,3|n|]|]|s1,3|]|[h0|s0,2|tx + y|]|[b3|s2,0|[h0|s0,2|[h3|tbb|s0,2|s1,2|]|t(|[v3|t/\|t!x.|]|]|]|s1,2|[h2|tf|]|]|[v2|[o0|[b4|t==>|tx + y|tgg|s1,3|teeeeeeee|tbb|]|[b2|s0,0|[v1|t==>|s2,0|t!x.|s1,3|tx + y|]|t/\|ta|]|s1,0|t!x.|t!x.|[b3|tdddd|[h4|s2,3|t==>|t(|s0,1|s0,3|]|t==>|[o1|s0,0|t/\|s0,0|s2,1|s1,3|tSUC n|]|[H1|t(|teeeeeeee|tx + y|s0,2|]|]|]|s1,1|s1,2|s1,1|]|teeeeeeee|[o2|tccc|]|[v2|teeeeeeee|tccc|]|]|]
  #|20;3;tSUC n|ta|t!x.|n|tbb|[H4|s0,0|tx + y|[h2|t(|[b1|[b0|s1,1|tgg|]|]|s1,2|s1,3|[v2|teeeeeeee|s1,3|s0,3|tx + y|]|[h0|t==>|tccc|]|]|]|tgg|[H4|s1,2|[H4|[b0|t)|s1,0|s0,1|]|]|[b4|t)|tf|s1,3|tSUC n|[o0|s1,3|[b0|t)|t(|s1,3|s1,1|s1,3|]|[o4|t!x.|[v3|tccc|s0,2|]|t/\|]|tccc|]|s0,1|]|[o4|s0,0|[b2|s0,3|tgg|]|tccc|[b0|tdddd|ta|n|[b4|[H4|s0,2|s1,0|]|t)|]|ta|[b1|[h0|teeeeeeee|]|tgg|[H4|t!x.|s1,0|ta|s1,0|]|[H2|[o0|s2,1|s0,3|s0,1|tccc|s0,2|s1,3|]|]|s2,3|]|]|s0,2|s1,2|]|tx + y|]|s1,1|t==>|tbb|t==>|s1,2
  #|30;100;[b2|[o1|s2,2|s1,3|t)|s1,3|]|[b2|s1,1|]|s1,1|[v3|tgg|tSUC n|[h1|tf|s1,1|t/\|s1,2|t!x.|]|t(|t!x.|s1,3|]|tx + y|[h3|s1,2|s1,1|t!x.|tccc|t==>|s1,3|]|]|[v1|[H1|s2,3|s1,0|s1,0|tbb|s0,2|[o2|[H4|[o2|s1,1|tSUC n|t)|s0,2|]|tccc|tf|s0,2|s1,2|]|s1,1|]|]|[o4|[h1|thhhhhhhhhhhhhhhh|]|s0,3|]|tSUC n|s2,2|[h0|tgg|t/\|s1,2|[h2|[b0|tf|[o2|thhhhhhhhhhhhhhhh|[v1|s0,2|s0,1|t!x.|s2,2|s0,3|s1,1|]|tdddd|]|]|[v0|tf|]|t==>|[b4|tf|tbb|]|]|t)|t)|]|[v1|ta|s1,2|]|]|tx + y|t(|s1,1|tSUC n|[b3|s0,1|tbb|s1,1|s1,3|s1,2|]|s0,0|[o2|teeeeeeee|[h1|n|]|s0,0|tbb|]|[o2|s1,1|tccc|ta|s1,2|[b4|n|[o1|s1,0|s0,0|teeeeeeee|t(|tccc|s1,2|]|thhhhhhhhhhhhhhhh|s0,2|s1,1|]|s2,3|]|[o3|s1,2|t==>|tbb|t/\|tgg|s1,0|]|tccc|tgg|s1,3|[h2|tgg|]|s1,2
  #|40;100;[H4|[H3|[H2|tSUC n|s1,2|]|tbb|t!x.|s2,0|]|]|s1,3|[v0|t)|t==>|[v1|[H1|tSUC n|t/\|tSUC n|tccc|[o4|[H2|[h3|s1,0|s1,0|s2,2|s2,1|tf|]|]|]|s1,1|]|tgg|t/\|[o1|ta|[o4|tx + y|tgg|[v4|tSUC n|tdddd|s0,1|]|t(|tf|s2,2|]|s1,1|[o1|tbb|]|[H2|tx + y|[h3|[H1|s0,0|]|tdddd|[b3|tSUC n|tSUC n|s0,1|s0,0|]|tccc|tccc|]|[H3|s1,2|t!x.|[h4|s1,0|s1,0|t!x.|s0,0|tf|s1,1|]|[H0|s1,0|s1,3|t(|s1,0|]|s1,2|]|s2,0|]|[H3|s2,3|t!x.|tbb|tx + y|teeeeeeee|]|]|teeeeeeee|]|]|[o4|[v4|tdddd|[H2|tx + y|t!x.|[b3|[b0|s0,3|ta|tccc|s1,2|]|s0,3|t)|[h3|[o0|tdddd|s1,0|n|]|t==>|t)|tbb|tx + y|]|[b0|n|teeeeeeee|[v3|s2,2|s1,0|teeeeeeee|s2,2|s1,2|]|t!x.|tSUC n|]|t(|]|teeeeeeee|t==>|thhhhhhhhhhhhhhhh|]|t)|n|]|n|[v1|s1,3|s1,3|[v4|s1,3|s1,0|thhhhhhhhhhhhhhhh|]|[o1|s1,1|]|tccc|s1,3|]|]|tdddd|t)|[b4|s1,1|tdddd|tgg|]|[o1|[v4|s2,3|s1,1|[v4|s1,3|[b2|s1,1|[o1|[h1|tSUC n|s1,2|ta|s2,0|t)|]|[o4|t(|s1,0|s1,3|]|]|]|]|[h2|s1,2|[b1|s0,2|n|]|]|tx + y|t==>|]|tccc|[h1|tgg|]|tbb|s1,1|tbb|]|[H1|teeeeeeee|s1,1|tccc|]
  #|78;100;[b4|[v0|[v3|s0,0|[H2|n|s1,2|t!x.|t==>|tbb|]|tx + y|]|s1,0|]|[o2|[o1|[v3|tdddd|[o0|tSUC n|[H1|t(|]|]|]|]|ta|[o0|tccc|s1,0|s2,1|s1,3|[b1|[h1|[v3|teeeeeeee|]|tdddd|]|]|]|[h3|tf|teeeeeeee|[b3|tbb|[h0|t/\|[H4|t)|tf|]|]|[h1|s2,0|thhhhhhhhhhhhhhhh|[b4|teeeeeeee|t==>|s1,3|s1,2|s2,0|s1,2|]|]|teeeeeeee|]|s1,1|]|]|]|tccc|s0,1|tf|tgg|[v2|[h0|t)|]|s2,1|s0,3|[o3|[b1|s1,3|tSUC n|tx + y|t(|]|t==>|[b4|[v2|s1,2|n|t==>|]|[h1|tbb|[b1|n|tf|t/\|tgg|tbb|]|[o3|[o4|tx + y|s1,0|t)|t/\|teeeeeeee|s1,3|]|s1,3|s0,3|s0,2|t!x.|[H0|s1,1|]|]|]|[h1|thhhhhhhhhhhhhhhh|tdddd|]|]|[H2|s2,1|[b3|s2,0|tx + y|t!x.|]|tf|t/\|]|s1,1|]|]|t/\|n|tf|tf|[b3|teeeeeeee|[b3|[h2|[v1|t)|]|s2,3|]|[h1|[v0|s1,1|t==>|]|t/\|s0,2|t/\|]|thhhhhhhhhhhhhhhh|t(|]|]|[b3|[H1|[v1|teeeeeeee|s0,2|[H1|thhhhhhhhhhhhhhhh|s2,0|[v3|n|[o1|s1,0|s1,1|]|tbb|[v3|s2,2|s2,1|s1,3|]|[o0|s1,2|]|]|t/\|]|[v0|tSUC n|]|]|s2,1|]|]|tf
  #|78;100;[b1|[h0|[H3|[b1|[o1|t)|tdddd|t(|]|s1,0|s1,1|s2,0|[b0|s1,0|[v2|t/\|t/\|]|s2,2|t/\|]|]|teeeeeeee|s1,1|t!x.|tbb|]|thhhhhhhhhhhhhhhh|[h1|s1,0|s1,2|thhhhhhhhhhhhhhhh|s1,0|]|]|s1,3|[H0|[v2|t(|thhhhhhhhhhhhhhhh|teeeeeeee|tdddd|[b4|s0,0|s1,1|[v4|[h1|tf|]|]|[o2|t(|s1,0|tSUC n|s1,0|t==>|]|n|t==>|]|t)|]|s1,3|[o3|[v0|[o4|s2,0|t(|[H4|t!x.|s1,0|s1,3|s0,1|]|ta|]|s1,1|t)|tbb|tSUC n|]|tf|tx + y|[b2|[h4|tbb|tdddd|[H4|ta|tbb|tgg|s1,0|tx + y|s2,0|]|thhhhhhhhhhhhhhhh|tSUC n|thhhhhhhhhhhhhhhh|]|ta|]|]|]|[o3|[o3|s1,1|teeeeeeee|]|tgg|tbb|s1,3|s1,2|tdddd|]|]|tSUC n|[h1|t/\|t!x.|[H3|thhhhhhhhhhhhhhhh|s0,0|t==>|s2,2|s1,0|s1,3|]|s0,1|]|t==>|[v3|t(|[H0|tdddd|s1,3|]|]|teeeeeeee|s0,0|teeeeeeee|s1,1|ta|[h0|s0,1|t!x.|[h4|s2,1|[h2|t)|thhhhhhhhhhhhhhhh|[b3|t!x.|s2,1|tf|[o3|t!x.|teeeeeeee|tgg|[h4|s2,0|]|thhhhhhhhhhhhhhhh|n|]|[b3|[v1|s0,2|s1,0|s1,0|n|s2,0|]|s1,3|tx + y|tccc|]|thhhhhhhhhhhhhhhh|]|tSUC n|[v4|tccc|[H3|n|s1,1|[b3|t==>|s2,0|s1,1|]|[H1|tccc|s1,3|tbb|s1,1|t/\|teeeeeeee|]|tgg|]|ta|n|t)|[o4|s1,2|t!x.|[H1|s1,0|tx + y|]|tf|]|]|]|s1,3|tbb|s1,2|teeeeeeee|]|s1,2|]|tccc|s1,2|[H3|tSUC n|t(|t/\|[v4|s1,1|t==>|tccc|s1,3|tccc|[h4|tdddd|s1,0|ta|tf|s2,1|]|]|tf|t!x.|]|[H2|t/\|tSUC n|ta|s0,2|s1,3|]|tf|t==>|t!x.|[b2|s1,0|]
  #|30;100;[v0|[H3|[v4|[h1|teeeeeeee|[h2|[b3|t(|tf|s0,3|]|tdddd|t)|tf|]|tccc|[h1|[v0|s0,2|s1,1|t)|tdddd|tgg|]|tf|t(|thhhhhhhhhhhhhhhh|t(|t/\|]|s2,1|[H4|s0,1|]|]|t==>|t/\|[o3|t/\|[h0|[o3|tf|tx + y|s1,2|tgg|s1,2|s1,3|]|[h3|s1,0|tccc|s1,1|s0,2|]|]|[H2|[H1|thhhhhhhhhhhhhhhh|t(|s1,2|]|[h3|s2,2|s0,1|tgg|s0,2|t/\|s1,0|]|]|t)|]|s0,2|tccc|]|[h0|t(|s2,3|]|tbb|[h2|tgg|s0,2|[o3|[b0|s1,3|s1,1|[h4|tccc|s1,0|tf|ta|]|]|s1,3|t(|tx + y|s1,2|s2,3|]|]|tx + y|[v0|[H4|tdddd|s2,2|]|]|]|t(|tx + y|]|[h3|s1,2|tdddd|[h2|thhhhhhhhhhhhhhhh|[b1|thhhhhhhhhhhhhhhh|t)|n|s1,1|]|]|t)|s0,2|[H4|[H3|[h1|[b3|tSUC n|]|s0,3|[H3|t!x.|tf|[h2|t!x.|tf|tf|]|n|[h1|s1,1|s1,0|s0,0|]|]|[h4|thhhhhhhhhhhhhhhh|]|[b2|tx + y|t==>|s1,2|s1,1|tf|]|]|s0,0|tf|]|[o4|tSUC n|n|[h3|[H1|s0,2|]|s0,0|]|t(|]|ta|]|]|t!x.|[b3|[v2|[H0|[h3|s1,1|t==>|t(|[o3|t!x.|]|teeeeeeee|]|tx + y|ta|s0,0|tbb|]|[h4|s1,0|ta|s1,2|s1,1|tgg|tf|]|t/\|]|t)|[H4|tSUC n|[h0|tgg|[H1|[b2|[H1|s1,1|tgg|tf|n|]|[v0|s1,3|s1,2|s2,1|s0,1|]|[v0|t/\|s2,3|]|t!x.|[o1|s1,0|]|tf|]|tccc|tx + y|s1,0|t/\|n|]|s2,3|]|]|t/\|s2,2|]|[o0|s1,0|tx + y|t)|]|s2,1|s0,2|t!x.|s1,0|[o4|s1,0|s2,3|]|t(|n|tSUC n|tgg|[o0|s2,2|s0,3|s2,0|t/\|]
  #|10;3;tccc|s1,0|tgg|t/\|[h2|[o2|tdddd|[o0|t)|s1,1|t(|]|s1,1|s1,0|[o3|s1,3|[H0|ta|]|]|n|]|t(|[H0|s2,2|]|[b1|t==>|t/\|[o0|s0,2|s2,0|]|ta|]|s1,1|s2,2|]|tf|s1,2|t!x.|s1,2|s0,1
  #|78;100;s1,0|[H3|teeeeeeee|tdddd|tccc|]|t)|n|[v3|thhhhhhhhhhhhhhhh|[H4|t!x.|tSUC n|s0,1|t)|]|[h2|[h1|ta|[o0|s1,1|s0,3|t!x.|s1,2|]|n|tf|teeeeeeee|]|]|teeeeeeee|]|s1,2|t(|t==>|s1,0|[H1|[o3|tgg|tccc|s1,3|]|]|tf|tf|s1,0|t==>|[o4|ta|tx + y|t)|[o4|t!x.|]|]|tccc
  #|10;100;t)|[H4|[b2|[h1|thhhhhhhhhhhhhhhh|tx + y|tccc|[b2|[H4|[v3|s1,0|s1,1|]|s1,0|[v2|s1,2|s0,2|tx + y|s1,2|]|[h0|s1,3|thhhhhhhhhhhhhhhh|]|t/\|]|tccc|]|ta|tgg|]|tf|tf|]|]|s1,2|[o2|tx + y|t/\|t==>|tx + y|tx + y|s0,3|]|tx + y|s1,1|[o3|s0,0|tccc|[o4|s1,0|tgg|]|t/\|]|t)|s0,2|[h2|s1,3|[H3|thhhhhhhhhhhhhhhh|n|[o4|[H1|[o2|s0,1|]|s1,0|thhhhhhhhhhhhhhhh|]|[b4|s1,0|n|tccc|]|[b2|teeeeeeee|[b3|s0,1|thhhhhhhhhhhhhhhh|t)|ta|]|tgg|s1,1|]|]|s0,1|tbb|t(|]|s0,3|]|[v2|[v4|tx + y|tSUC n|[v2|[h1|s1,3|tccc|[b4|[H2|s2,3|s2,3|s0,0|s1,1|]|tbb|[H0|s1,1|ta|s0,0|]|tdddd|]|[h0|s2,3|t/\|[b1|t==>|t)|]|tccc|tf|[b3|s1,3|tccc|s1,0|]|]|n|]|s0,0|teeeeeeee|]|t)|[o2|t(|]|[b2|tgg|tbb|[b4|tgg|[b1|[b3|tdddd|s1,1|s2,2|]|ta|s2,2|]|tgg|n|tx + y|ta|]|t)|[v0|tccc|s0,2|s1,1|t(|teeeeeeee|ta|]|]|]|teeeeeeee|[v2|tx + y|[H0|[h2|t==>|]|[H1|tdddd|t(|tdddd|]|s2,0|[o0|s1,3|tccc|s2,3|[h1|t==>|thhhhhhhhhhhhhhhh|]|t)|s2,1|]|]|s2,3|[h4|s1,1|t/\|tdddd|t==>|[h2|s0,2|]|tccc|]|t/\|]|]|[H4|[v0|tx + y|s2,2|]|s1,0|n|]|teeeeeeee|[b4|teeeeeeee|tSUC n|[o2|s1,3|[H3|s2,1|[o4|tx + y|s1,0|s1,3|teeeeeeee|[v4|t)|s1,2|]|]|[o0|t==>|[v3|t==>|s1,0|]|ta|tgg|]|]|s1,0|s1,0|]|[b3|tbb|s1,3|tSUC n|s1,0|]|]|s1,0|tSUC n|n|[o2|[o0|t==>|[H1|teeeeeeee|]|tx + y|]|tgg|t!x.|t)|]
  #|10;100;t/\|tbb|[h3|tx + y|t/\|[o3|tdddd|[v0|tf|tx + y|]|]|tbb|tccc|]|ta|thhhhhhhhhhhhhhhh|[o2|t)|n|t!x.|]|s1,2|s1,3|[v0|s1,2|s0,3|tSUC n|[v2|[o0|[b3|s1,0|tgg|s0,1|]|tbb|]|tf|tdddd|]|t/\|]|t/\|t/\|t==>|t==>|[v3|t!x.|tgg|s2,2|tdddd|t/\|]|s1,3
  #|78;5;tgg|s1,2|s0,2|ta|tccc|tbb|[h2|s1,0|t==>|]|tf|[o1|tgg|[h4|[v2|[h4|[H3|[b3|t!x.|s0,2|s1,2|s0,0|teeeeeeee|t(|]|tbb|]|]|]|[o1|tdddd|s1,2|tx + y|]|s2,1|[H3|thhhhhhhhhhhhhhhh|tgg|ta|s2,2|t)|[o3|[v1|teeeeeeee|[H0|teeeeeeee|t/\|]|[h0|t(|t!x.|s2,0|s1,2|]|[h0|t(|tbb|s0,2|]|]|t)|]|]|]|tf|s1,3|tx + y|]|s2,2|[o0|t/\|]|tdddd
  #|10;3;tSUC n|[b4|s1,1|t!x.|[H4|s0,1|[b3|t/\|s1,2|]|teeeeeeee|[h0|s1,3|s1,2|tdddd|[b0|[o2|s1,0|[h0|s1,1|tdddd|ta|tf|s1,1|]|tf|[H3|s1,1|s2,1|t==>|s1,1|]|s1,0|]|t(|]|]|t/\|t)|]|[o4|s1,1|s0,3|s0,3|[o1|s1,1|t)|t/\|n|]|[v2|s1,2|[v0|teeeeeeee|s1,3|[h3|tccc|]|]|]|[o2|s1,1|s1,3|]|]|t)|]|ta|teeeeeeee|[o0|[v4|tx + y|t!x.|t(|tSUC n|]|]|[H0|s1,1|[H4|tx + y|s0,3|tccc|s1,2|]|teeeeeeee|n|]|s0,3|[h3|s1,0|t(|]|t(|[v2|[h2|s2,2|[H2|tgg|[b1|[H3|ta|t!x.|[H0|s0,2|s2,1|]|tgg|]|tf|]|t)|tSUC n|[H4|s0,2|]|]|tgg|tdddd|tccc|s1,1|]|s1,2|s1,3|]|n|s2,2
  #|10;5;[b0|[b3|s1,2|tx + y|]|tccc|tSUC n|s2,2|tSUC n|thhhhhhhhhhhhhhhh|]|teeeeeeee|t/\|[o3|[h3|t(|t)|]|t!x.|tf|t!x.|tf|[v0|[o3|t/\|]|s1,0|s2,2|]|]|[b4|[H1|tx + y|tf|s1,2|[h2|tx + y|s0,3|[H2|n|]|]|s1,2|]|tf|s1,0|s1,1|]|tgg|t(|tf|[h0|s1,2|]
  #|78;3;[H3|tdddd|]|[b1|t(|t/\|tSUC n|t/\|[o0|[b0|thhhhhhhhhhhhhhhh|s1,3|tf|[h4|[b0|ta|t==>|]|[h1|[H4|t/\|tccc|s0,2|n|s2,0|s1,3|]|]|s1,3|t(|t!x.|]|s1,1|]|s0,2|tx + y|s1,3|[h4|s2,3|s1,2|]|]|]|n|thhhhhhhhhhhhhhhh|[v1|s1,2|s0,1|thhhhhhhhhhhhhhhh|]|s1,3|s2,3|teeeeeeee|tSUC n|t/\|s2,1|s1,1|t)
  #|10;5;[b4|s1,1|tSUC n|tbb|s1,0|s1,2|]|t==>|tx + y|tf|[b4|tbb|tdddd|]|ta|[H1|s1,2|]|[h4|ta|tdddd|[b2|tgg|tbb|]|ta|t!x.|]|n|[v4|[H0|s1,0|t/\|s1,1|]|s1,3|[h1|s1,3|s1,2|thhhhhhhhhhhhhhhh|[h4|t(|[h4|t)|]|teeeeeeee|s2,0|tbb|ta|]|]|n|]|s0,0
  #|10;100;tgg|teeeeeeee|tx + y|t!x.|tSUC n|teeeeeeee|t/\|t/\|[o2|s0,2|]|s0,1
  #|30;100;s0,1|[v1|[h3|ta|]|]|[b0|t/\|]|t(|s1,0|tdddd|[v0|tgg|t)|]|t)|tSUC n|[v2|[v2|s2,0|tf|]|tccc|s2,3|t)|]|tccc|[v1|tccc|[H0|[v3|s1,0|s1,1|[h1|t==>|[H3|s1,3|s1,2|tdddd|]|tSUC n|]|[b4|[b4|thhhhhhhhhhhhhhhh|[o2|teeeeeeee|]|tgg|[H2|t)|s1,1|tdddd|s1,2|]|]|s1,1|t)|s1,2|[b0|t==>|thhhhhhhhhhhhhhhh|tdddd|s1,3|]|]|]|]|t)|[h3|s2,3|]|]|[o1|tSUC n|]|t!x.|[h3|tdddd|]|t!x.|[v4|t==>|[h4|s1,3|tSUC n|[v0|s0,1|[v3|tSUC n|t!x.|tbb|]|]|s1,2|]|]|n
  #|78;5;s1,2|t==>|s0,0|tccc|s1,0|tdddd|tccc|[b2|s2,3|s1,0|]|[h2|[b4|tdddd|t(|]|t==>|]|tdddd|t!x.|tccc|[b0|tbb|s1,0|[v4|s1,3|]|[H2|s1,3|teeeeeeee|teeeeeeee|t)|tSUC n|t)|]|]|tdddd|t)|n|ta|t)
  #|10;3;teeeeeeee|t)|tbb|s2,2|[b1|tSUC n|s0,3|t/\|tf|[v2|tSUC n|t/\|[H0|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|s1,2|s0,3|[b0|s1,0|[H4|s0,1|s1,0|[b4|tSUC n|s1,0|s1,2|s0,3|]|[H0|s2,0|]|]|[b3|tbb|n|tdddd|[v2|s0,0|]|ta|s1,1|]|[h3|s2,2|[H0|s1,2|s2,0|ta|s1,0|tgg|]|[v2|thhhhhhhhhhhhhhhh|tSUC n|]|[b1|tdddd|]|[o4|t)|]|[o1|s1,0|s1,1|tx + y|tdddd|s2,2|tdddd|]|]|]|]|[o2|tccc|[v3|[h1|s2,3|[v1|s1,3|]|[o0|s1,0|s1,2|t/\|s0,0|s2,3|]|s1,0|[o4|s2,3|tbb|n|s1,0|]|[v1|tdddd|thhhhhhhhhhhhhhhh|t(|thhhhhhhhhhhhhhhh|s1,2|ta|]|]|tgg|teeeeeeee|]|s1,2|]|[h2|s1,2|]|]|tf|]|teeeeeeee|tgg|[v0|s1,2|t==>|thhhhhhhhhhhhhhhh|tf|t==>|[b1|s0,0|[h3|s1,1|[v0|s1,0|n|t!x.|]|[h3|t!x.|n|n|tx + y|]|[H0|t(|[o3|s1,3|]|]|tbb|]|[h2|t!x.|[h4|[v1|[h0|tdddd|s2,1|ta|s0,1|s2,1|]|tbb|[h2|s2,2|]|[v4|ta|s1,0|s1,1|s1,1|t(|s1,3|]|tx + y|]|]|[o0|[h1|[v4|s0,2|s0,3|tccc|s1,1|s1,0|s1,1|]|tSUC n|tccc|]|s1,1|tf|[b1|[v3|t)|t!x.|]|]|tf|t==>|]|]|tx + y|t!x.|]|]|[h3|[b0|tgg|s2,3|ta|s2,3|[h2|tf|]|]|s1,3|tgg|[b3|teeeeeeee|s1,1|[H0|[o1|t)|]|]|tgg|[b4|[H3|thhhhhhhhhhhhhhhh|[v1|t(|[o0|tSUC n|s0,1|]|]|]|thhhhhhhhhhhhhhhh|tf|[H1|t(|n|s1,2|ta|]|tbb|s2,2|]|]|s0,0|]|t(|tgg|s2,2|[o0|t==>|tccc|[h2|s1,3|t)|tf|t==>|s1,1|s1,2|]|s1,2|[o3|t/\|]|[H4|tccc|t!x.|[H3|t(|t(|thhhhhhhhhhhhhhhh|ta|teeeeeeee|tSUC n|]|s1,1|tbb|ta|]|]|s1,1|s1,2|[v4|[b4|thhhhhhhhhhhhhhhh|[b0|s2,1|[o4|tdddd|ta|t==>|s1,2|[H3|t!x.|tccc|tf|t/\|s2,2|]|tccc|]|teeeeeeee|s1,2|s1,0|]|]|[h1|ta|tgg|tccc|t(|]|n|s1,2|]|[v0|[H1|[v3|tbb|[o4|[v2|t/\|t/\|s0,0|t(|]|[o3|tdddd|s1,1|s2,2|[h3|s1,3|ta|s1,2|s1,0|s1,1|]|t!x.|n|]|]|s1,0|tdddd|[v4|[h4|n|[o1|s1,1|s0,0|ta|s1,0|thhhhhhhhhhhhhhhh|tgg|]|tbb|tbb|]|[h3|s1,0|tbb|t==>|]|tbb|t!x.|]|tgg|]|]|s0,2|]|[H2|t==>|tbb|]
  #|20;100;s2,0|t!x.|tbb|[b2|[b1|s2,2|[H0|s2,1|[h1|tgg|]|]|[b1|[b3|s1,0|s1,0|tx + y|s0,3|t==>|]|[v0|s0,0|s1,1|]|n|[v1|t/\|s0,3|]|]|]|[H1|[h1|[o4|s1,3|s0,1|[o0|s1,2|[h2|tbb|ta|s1,0|s0,0|t!x.|]|teeeeeeee|t(|s0,0|tSUC n|]|s0,2|]|[b2|s0,2|]|tSUC n|tx + y|s1,1|]|s1,3|thhhhhhhhhhhhhhhh|t!x.|[h0|s1,1|]|s0,2|]|]|[h2|t(|tccc|t/\|[H0|s0,2|[H1|tccc|t)|tbb|tbb|s2,0|[h4|[o1|t)|]|s1,0|t(|s1,0|[H4|t!x.|]|s1,1|]|]|[o0|[v4|[h1|s1,0|n|[h0|t(|]|tgg|]|tx + y|s1,3|tx + y|tbb|tbb|]|]|tdddd|[h4|[h2|thhhhhhhhhhhhhhhh|]|teeeeeeee|s0,1|[h4|[o1|s1,1|[b2|tx + y|s1,3|s1,3|s1,1|s2,3|s2,1|]|t==>|]|s0,0|tx + y|]|[v3|s2,1|[b3|tccc|tgg|[H2|s0,3|tdddd|tbb|]|]|[b1|s1,2|]|[o4|s1,1|ta|s1,2|thhhhhhhhhhhhhhhh|]|tdddd|n|]|n|]|t/\|]|tf|]|t)|s2,3|t)|[h0|s1,1|tSUC n|tbb|[b2|[h3|tx + y|tdddd|t/\|tgg|s1,2|[H2|[v4|[o1|s0,0|teeeeeeee|]|tdddd|[v3|s2,3|s2,2|s1,2|s1,0|s1,0|]|tccc|]|]|]|s2,3|tgg|t)|n|tdddd|]|]|[h4|t!x.|tx + y|]|[o4|s1,1|tf|tccc|]|tccc
  #|30;5;[o2|t/\|tgg|s2,3|s0,3|n|]|[h1|s1,0|t(|s0,3|[v1|s1,2|thhhhhhhhhhhhhhhh|s1,2|tdddd|]|]|s1,2|[b4|tx + y|[H0|s2,2|]|]|teeeeeeee|tdddd|[H3|[v3|[b4|[v4|tdddd|[v4|n|]|s2,1|]|]|[b4|s1,2|[o1|t==>|s1,3|n|[v4|ta|thhhhhhhhhhhhhhhh|]|]|s0,2|]|s1,1|t==>|tccc|tSUC n|]|s0,0|s1,0|]|tgg|s0,0
  #|20;3;n|[b2|[h0|ta|[H3|[H3|tbb|[b2|[v2|s0,0|s0,2|t)|s1,2|tccc|]|]|s0,2|[v3|thhhhhhhhhhhhhhhh|[h2|t)|]|[H2|s2,0|tx + y|t/\|s1,3|]|s1,2|s0,0|[o4|t/\|t)|s1,1|s1,2|tccc|]|]|n|teeeeeeee|]|thhhhhhhhhhhhhhhh|tbb|tdddd|[H1|[v0|s2,0|tgg|s1,1|thhhhhhhhhhhhhhhh|t==>|]|s0,3|[H2|thhhhhhhhhhhhhhhh|[h3|tbb|thhhhhhhhhhhhhhhh|s1,1|s1,2|]|t(|[o4|t==>|s1,3|s2,1|s1,0|]|]|s1,2|]|]|s2,2|]|[o4|[b2|[o4|[v2|[v4|s1,3|teeeeeeee|]|[h3|s0,0|s1,2|thhhhhhhhhhhhhhhh|]|]|teeeeeeee|tSUC n|tf|[b1|[b0|t(|s1,3|]|tdddd|t/\|s1,2|]|t(|]|tf|s1,1|]|s1,2|]|t!x.|]|tbb|s0,0|t(|t==>|[H0|[H2|t!x.|[v2|s1,1|tdddd|tccc|n|[b0|t==>|n|[h3|tf|[v0|s1,1|s1,0|]|[b1|s0,0|]|s1,3|]|]|tf|]|tccc|]|tccc|[b3|[b3|[o4|t==>|]|s1,2|s0,1|[b4|[H2|tbb|s1,1|[v1|s1,2|s1,1|s1,2|s1,0|]|t/\|[o1|s1,3|s2,0|tdddd|s1,0|]|]|s2,3|[b2|[v2|s2,3|]|]|s0,1|]|t/\|t)|]|s1,0|]|t)|t)|s1,0|]|s0,1|thhhhhhhhhhhhhhhh|[h2|tf|thhhhhhhhhhhhhhhh|s1,0|s0,2|[v0|n|t!x.|tbb|]|]|[v3|teeeeeeee|thhhhhhhhhhhhhhhh|[b3|s1,1|]|]
  #|10;3;tccc|s1,3|s1,0|[H4|tbb|[H4|tdddd|]|[h2|t(|[h4|[v3|s0,1|tccc|thhhhhhhhhhhhhhhh|tf|tdddd|]|thhhhhhhhhhhhhhhh|[b4|tgg|tbb|t)|s1,3|]|n|n|s1,1|]|n|[v2|tccc|t/\|[v4|tx + y|[o4|s1,1|s1,3|s1,3|]|]|s1,1|[H3|s0,0|]|]|[h1|tf|]|tbb|]|s1,1|]|s0,1|teeeeeeee|[o4|thhhhhhhhhhhhhhhh|[H0|s0,0|s1,2|tdddd|[H2|s0,0|ta|t/\|[b2|t)|]|[h4|s2,0|s1,3|tSUC n|tSUC n|tSUC n|]|tx + y|]|s1,1|[h2|t(|]|]|s1,3|]|[h2|[H4|[b0|tSUC n|[H1|[H3|tSUC n|s0,0|s1,3|s1,3|]|s1,3|tf|]|]|tccc|]|s2,3|[v4|s1,1|s2,2|t(|[b4|n|[h3|s2,3|[o3|tx + y|s0,2|[b0|s0,1|]|]|[h1|tx + y|s1,2|[o4|t==>|s1,1|s0,2|t!x.|]|teeeeeeee|t==>|]|[o3|tbb|]|s1,2|t)|]|[v3|tSUC n|[h1|tccc|[v4|s0,0|tx + y|t==>|]|]|]|s1,1|]|]|t)|]|[v0|t==>|s0,3|]
  #|10;100;[v4|n|tbb|s1,0|s1,3|s1,0|]|thhhhhhhhhhhhhhhh|t==>|[o1|[o1|tgg|s1,2|s1,1|tSUC n|teeeeeeee|]|]|[h4|s1,0|t)|n|thhhhhhhhhhhhhhhh|[b3|[o4|tdddd|t(|]|]|]|[v0|n|s2,0|]|[H4|tSUC n|]|thhhhhhhhhhhhhhhh|s1,0|s1,0|tbb|tx + y|tdddd|[v0|[H0|ta|s0,1|s1,0|tdddd|]|s0,3|[b2|[h3|[b4|t/\|]|[v2|s1,2|]|tgg|s1,1|tx + y|t(|]|]|t==>|t/\|tgg|]|[o0|t)|s0,1|s1,2|s0,1|s2,2|]
  #|20;100;tf|s1,0|[h3|t==>|s2,0|ta|]|n|tx + y|[o2|[h2|s1,2|ta|[o2|tbb|tf|[b3|[b2|[H1|s1,0|s1,1|]|n|teeeeeeee|]|s1,1|s1,1|s1,3|[v1|tx + y|[H0|t(|n|s1,2|s1,3|]|n|t(|]|]|]|[v3|thhhhhhhhhhhhhhhh|t)|[h1|s1,3|[b3|s1,3|thhhhhhhhhhhhhhhh|s2,1|s1,1|[b4|s2,3|]|t==>|]|[o2|t)|s1,3|]|s0,0|[v3|tSUC n|[H1|t==>|s2,2|]|[v0|s0,1|tdddd|s1,0|s1,3|]|tdddd|n|]|]|]|tgg|t)|]|[o2|tbb|]|]|s1,0|tSUC n|[o0|[o3|[v0|s0,0|s2,2|[o1|t/\|tf|s2,2|]|]|]|tf|ta|[v2|tdddd|s1,2|s1,0|s0,2|]|]|s1,1|[o4|t/\|s0,0|tgg|]|n|s0,0
  #|10;100;[h2|ta|[h1|s1,0|s1,3|]|[h0|s1,0|tx + y|[o0|tgg|s0,1|[v3|[b4|tgg|[h0|teeeeeeee|tx + y|t(|s1,3|s1,1|s1,0|]|]|[v0|t==>|tx + y|tf|s1,2|]|[H0|t==>|teeeeeeee|s1,2|[H4|s1,2|s0,3|]|]|tdddd|]|s1,0|]|[o4|[h1|[b1|tdddd|tdddd|]|]|]|[H0|s1,2|]|tdddd|]|tccc|teeeeeeee|]|tccc|[H0|s1,3|s0,1|s2,3|tdddd|ta|s2,3|]|[v4|tbb|[o2|tSUC n|tSUC n|s1,3|ta|[v3|tccc|s1,1|tbb|]|t==>|]|s1,3|s1,1|[v2|[o4|t/\|[h0|[b1|s1,1|s1,3|]|s2,2|]|s1,0|tgg|tdddd|]|]|[b0|s0,3|[v3|t/\|[h0|[b1|[v3|s2,0|ta|tSUC n|ta|s1,0|]|]|[v3|[H1|teeeeeeee|tccc|s2,2|s2,1|t/\|]|]|]|]|[h3|s1,0|]|thhhhhhhhhhhhhhhh|tSUC n|tSUC n|]|]|t==>|s2,0|[H0|t)|tSUC n|]|s1,1|tx + y|s1,0
  #|40;5;[h3|tbb|teeeeeeee|[o4|s0,1|s1,3|tbb|s2,3|]|t!x.|]|s2,2|s0,3|s0,3|s1,1|t==>|[v1|[H0|s1,1|]|t)|]|s2,0|tSUC n|s1,2|s1,3|[b4|[v1|tccc|]|t==>|]|t(|s1,3|tgg|tgg
  #|30;100;s1,3|[v4|[b0|s1,2|ta|]|]|t(|s1,1|n|s1,3|s1,0|t(|s1,2|s1,2|[h3|tgg|tbb|t/\|]|tccc|s1,1|s1,0|[h4|[H3|[b4|tSUC n|[o1|tdddd|[v3|t/\|tf|[H3|tSUC n|s2,3|]|s1,1|]|[h0|[v1|s0,2|]|n|[v4|tSUC n|]|tccc|]|[v1|[b0|tgg|s1,0|t!x.|]|s1,2|s1,2|[b0|ta|t/\|thhhhhhhhhhhhhhhh|tccc|s0,0|s2,0|]|tdddd|]|]|thhhhhhhhhhhhhhhh|tgg|]|t)|t==>|t(|[h4|thhhhhhhhhhhhhhhh|s1,2|]|[b2|[o1|ta|t)|tdddd|[o0|tSUC n|]|[b0|thhhhhhhhhhhhhhhh|[b2|t/\|]|]|]|[h0|t!x.|]|ta|tccc|[h3|[v4|tbb|s1,1|s1,0|tgg|]|tf|[o0|s1,0|[b1|tbb|thhhhhhhhhhhhhhhh|s1,1|s1,0|tbb|]|s1,1|tf|]|s1,2|s1,3|[v2|s0,2|t!x.|[o4|t==>|]|thhhhhhhhhhhhhhhh|]|]|]|]|]|ta
  #|30;5;t/\|thhhhhhhhhhhhhhhh|tx + y|s1,3|s0,2|s1,3|tx + y|[H2|[h0|[H0|t!x.|tSUC n|tdddd|t!x.|s1,1|]|n|tx + y|s2,1|]|]|s2,1|t!x.|s1,0|s2,2
  #|40;100;t==>|[o3|s2,1|s0,2|[h3|t==>|s1,0|t)|teeeeeeee|[o1|s1,2|tf|[H2|s2,1|t==>|]|[v0|tf|[o4|s1,3|[o4|thhhhhhhhhhhhhhhh|s2,1|t)|thhhhhhhhhhhhhhhh|]|s0,1|t(|]|tf|]|]|]|s1,3|thhhhhhhhhhhhhhhh|]|tSUC n|s1,0|t(|[b3|[H0|s2,2|[H0|teeeeeeee|tf|[H3|s1,3|tbb|[b2|teeeeeeee|t(|]|]|tx + y|t/\|]|tx + y|s1,1|tx + y|]|s0,0|s1,3|s2,3|n|s1,2|]|[h2|[h1|[H3|tSUC n|t==>|tSUC n|t==>|]|tgg|]|[v3|t!x.|[H2|t(|tdddd|t(|s1,2|tgg|]|[o4|[H2|s1,0|[b4|[h3|s0,2|s1,2|s2,2|s1,1|t!x.|]|ta|]|[h0|s1,1|tSUC n|thhhhhhhhhhhhhhhh|]|s0,1|ta|]|s1,1|]|t)|]|tdddd|t!x.|]|[o0|[h2|tdddd|tSUC n|[H2|[h3|s1,2|]|]|]|[b0|t!x.|[v3|tgg|n|teeeeeeee|]|tgg|[o3|s1,2|t)|ta|s1,1|t==>|n|]|tbb|]|t!x.|]|s1,1|tdddd|tx + y|tdddd|t)|ta|s2,2|t(|n|ta|tSUC n|t!x.
  #|78;5;[h4|[v2|tdddd|]|tx + y|[H3|s0,0|tf|n|tx + y|]|[H0|[H2|tx + y|s2,2|[v3|tbb|[H4|tf|[H4|s1,2|s1,0|t/\|s1,1|s1,0|]|tx + y|[b3|s1,3|tf|thhhhhhhhhhhhhhhh|s1,3|]|t==>|]|s0,1|[b1|[h3|tbb|tgg|]|[o4|s1,1|t(|s0,0|s1,3|tdddd|]|thhhhhhhhhhhhhhhh|[H1|s2,1|t!x.|teeeeeeee|t(|]|]|]|tf|tgg|]|tbb|teeeeeeee|t==>|]|tx + y|]|[b4|tx + y|]|[v3|[v0|tSUC n|t)|]|]|[o4|s1,0|s2,3|s1,0|[v0|n|s0,3|n|tf|]|]|[b1|[v0|s1,2|t)|s1,3|t(|s1,0|]|n|[o3|[b4|s0,1|]|[H1|thhhhhhhhhhhhhhhh|[b3|tbb|s1,3|ta|[H3|tgg|tgg|s0,2|]|[v0|thhhhhhhhhhhhhhhh|s0,3|tf|ta|tbb|[b4|s1,0|s1,3|s1,1|s1,1|t/\|tSUC n|]|]|]|[H0|[b0|tbb|teeeeeeee|tbb|]|]|]|[H4|t==>|n|]|s1,3|[h2|s1,3|s2,0|]|]|tSUC n|ta|n|]|[b0|[o4|s1,3|]|tbb|[b1|[b4|teeeeeeee|t/\|s1,2|]|]|s0,1|]|[h0|s0,2|]|tgg|tbb|s1,2|[o4|[H1|tbb|tccc|tSUC n|t(|tccc|]|[b3|t==>|n|t)|]|t)|s2,0|tf|]|ta|tdddd|[v1|s1,0|s2,2|]|t==>
  #|78;100;[o3|ta|tSUC n|s1,3|[o3|[h2|tccc|]|[h1|tgg|t!x.|t!x.|tdddd|tdddd|s1,2|]|tgg|t)|s2,0|n|]|t!x.|s1,0|]|n|s1,3|s1,2|[b0|s0,0|tccc|[v1|tSUC n|s2,3|s1,0|]|t)|]|t)|t==>|s2,3|s1,2|t!x.|t==>|s0,3|thhhhhhhhhhhhhhhh|s1,1|tbb|[b3|t(|]
  #|10;100;tf|s1,3|[h1|[h3|t/\|[H4|tSUC n|[H4|teeeeeeee|]|[H4|[o1|[H1|s1,1|t!x.|s1,0|tSUC n|s1,1|s1,3|]|[v1|s2,3|s0,3|t!x.|teeeeeeee|]|]|tdddd|s1,0|[b2|tdddd|tgg|[H1|s1,3|teeeeeeee|]|s2,3|s2,2|]|s2,3|ta|]|tccc|]|thhhhhhhhhhhhhhhh|]|t/\|]|[v1|[H4|[o2|s1,2|s1,2|]|[b1|[b4|teeeeeeee|]|tx + y|s1,0|]|s1,3|s2,3|]|s0,0|tf|s1,1|s2,2|]|s1,0|teeeeeeee|s1,3|s0,3|t(|[h3|teeeeeeee|tbb|[H0|tccc|s0,1|tdddd|]|]|tx + y|[v2|[h0|s1,0|s1,1|tf|s0,2|[h4|[h4|s1,1|thhhhhhhhhhhhhhhh|s0,1|s1,3|t/\|[h2|ta|[o4|tf|s1,3|t(|tccc|s2,1|tdddd|]|s1,3|]|]|s0,2|s1,1|[H1|[o4|t==>|]|s1,1|]|]|]|]|t/\|[v4|[H2|tccc|t(|tx + y|t)|s0,0|]|t)|]|tSUC n|[h0|tgg|teeeeeeee|s1,2|tccc|s1,3|]|t==>|t)
  #|30;100;[H0|teeeeeeee|[v0|t!x.|]|tx + y|s1,1|tSUC n|tdddd|]|s1,3|t==>|s2,1|s0,1|[o3|t(|tbb|s1,3|]|ta|thhhhhhhhhhhhhhhh|tf|s0,0|thhhhhhhhhhhhhhhh|t==>|t==>|[v4|s1,3|tgg|[v4|tdddd|s1,0|[o4|[o2|thhhhhhhhhhhhhhhh|t==>|s1,2|tf|]|thhhhhhhhhhhhhhhh|tbb|s0,1|]|s0,2|s0,2|t==>|]|[b3|[h1|t)|[h1|t==>|ta|t!x.|ta|[h1|s1,3|[v4|t/\|s1,1|s1,0|t/\|ta|]|s1,2|[b0|s1,1|tx + y|s1,0|thhhhhhhhhhhhhhhh|t(|t/\|]|]|[h2|tgg|s1,0|[h1|tbb|]|tSUC n|s1,2|thhhhhhhhhhhhhhhh|]|]|s1,2|[o0|[v2|t)|s1,2|[H1|ta|s1,2|]|s0,2|tccc|tSUC n|]|tbb|]|[b4|tSUC n|t(|[o0|[H0|s0,0|tgg|t(|s2,0|tdddd|t(|]|[v2|s2,1|s1,1|t(|]|n|s0,1|t!x.|]|[o4|thhhhhhhhhhhhhhhh|tdddd|[v4|s2,0|tx + y|s0,0|s1,2|s0,0|s2,2|]|teeeeeeee|]|tSUC n|s1,1|]|s0,0|]|s1,1|[b1|[o2|s2,3|[h4|teeeeeeee|s2,0|s0,1|tf|]|]|s1,3|]|]|]|ta|[H3|tgg|tdddd|s2,2|]|tdddd|tbb|n
  #|30;100;s1,1|s1,3|tf|ta|s1,2|t!x.|s2,2|t/\|n|[o0|s1,3|s1,1|s1,3|]|s2,1|[v1|tx + y|]|[o1|tgg|[h0|t(|s2,0|[H0|tf|[H3|[o4|s1,0|t/\|tdddd|]|]|[o1|ta|s1,3|]|tccc|tx + y|teeeeeeee|]|s2,3|s1,1|[o0|s1,3|t==>|[o4|tSUC n|n|[o3|tSUC n|t!x.|[H3|s1,0|s0,2|tf|]|tccc|t(|s1,3|]|[v3|tbb|]|n|t/\|]|[H1|s1,0|tSUC n|s1,0|tx + y|ta|t/\|]|tgg|]|]|[b4|s1,3|s0,2|tccc|[h2|[b1|t)|t!x.|[o2|t)|s2,3|[o3|s1,2|s0,2|s1,3|]|s2,1|t(|]|[o2|s1,1|tSUC n|s2,1|t(|tbb|]|]|thhhhhhhhhhhhhhhh|s2,3|tx + y|]|]|tdddd|s2,1|]|[b2|s0,2|[v3|s1,2|tSUC n|]|[H3|t(|s1,1|tdddd|[o0|s1,3|s1,1|s0,1|tdddd|tSUC n|]|s2,2|]|]|tx + y
  #|40;5;s2,2|s1,2|t!x.|n|tx + y|s2,2|tccc|s1,2
  #|10;5;[h3|t==>|n|]|[H0|tgg|t!x.|[v0|thhhhhhhhhhhhhhhh|s1,2|s1,1|t(|s0,0|]|n|tgg|tx + y|]|tgg|t(|t)|tf|s1,3|s2,1|[v2|tf|]|tf|[b1|tf|]|s1,3|s1,2|tx + y|s1,2|t)|[b2|thhhhhhhhhhhhhhhh|t(|[H2|[h4|[v1|thhhhhhhhhhhhhhhh|[v4|s1,0|t)|t)|t(|]|tccc|[o3|t!x.|]|]|[h0|n|s1,3|t==>|n|s1,2|]|n|]|t/\|[h3|[v2|s0,3|[H0|s1,2|s2,0|ta|[h4|t==>|tf|ta|s1,2|t(|t/\|]|s1,1|[h1|t)|s2,1|s1,0|s1,3|]|]|[b0|t!x.|tf|[H1|s0,3|n|t!x.|t!x.|]|tgg|[o1|t/\|]|]|ta|s2,3|[h3|[h0|tgg|s1,2|s1,3|tf|s2,3|t!x.|]|]|]|]|s0,3|[H2|ta|]|[o2|t==>|[v0|s1,2|tdddd|]|]|]|tgg|]|tSUC n
  #|30;100;[b1|tx + y|]|[h1|s0,1|tx + y|s0,2|[h3|teeeeeeee|tgg|t)|[v4|[h4|t/\|thhhhhhhhhhhhhhhh|s1,2|ta|]|ta|]|]|[o2|s0,1|n|t/\|tccc|s1,3|t(|]|]|s1,2|[v0|s0,3|tSUC n|tSUC n|t(|[b1|s1,1|tSUC n|teeeeeeee|[o2|[v4|[H4|n|teeeeeeee|[h3|s1,2|t)|tdddd|]|thhhhhhhhhhhhhhhh|tdddd|s0,1|]|s1,2|[b2|tdddd|]|tf|[o3|t==>|ta|tbb|s1,0|t!x.|]|tccc|]|[o0|s1,0|t(|[H1|[o3|s1,1|]|tx + y|]|s2,3|]|]|]|tx + y|]|t(|[h0|[o2|t(|thhhhhhhhhhhhhhhh|s1,1|[v0|n|s1,0|t(|tf|tbb|s1,1|]|s1,0|]|ta|[h4|teeeeeeee|t/\|]|]|tccc|[b1|tdddd|t(|]|[v4|[v4|[o4|[v2|s0,3|]|[h4|s1,2|s1,3|s2,0|[b1|[b0|tx + y|]|]|]|s0,2|t)|teeeeeeee|]|[h1|[v0|[H3|t/\|tdddd|[b1|s1,0|s1,1|s2,3|]|[h0|s2,0|s0,0|]|]|tx + y|[o0|t)|]|tSUC n|]|[b2|s1,3|tdddd|t)|teeeeeeee|s0,3|[H3|n|[v4|tgg|tdddd|s2,0|s2,2|s1,1|tccc|]|t/\|thhhhhhhhhhhhhhhh|]|]|tbb|s2,0|s1,2|]|[H1|ta|]|[o3|s1,3|thhhhhhhhhhhhhhhh|[H4|[h3|ta|tccc|]|]|s1,1|]|[o0|t/\|ta|tccc|tbb|]|]|[v3|n|]|s2,0|t/\|thhhhhhhhhhhhhhhh|s2,3|]|s1,1|t!x.|thhhhhhhhhhhhhhhh|tbb
  #|20;3;t(|tbb|[o2|tf|t==>|t/\|[h4|s1,2|tbb|thhhhhhhhhhhhhhhh|tgg|]|tx + y|[o4|ta|[v3|s1,2|s2,3|s1,3|t==>|]|[b0|[H4|[H1|[o1|n|]|s1,3|[o4|tx + y|t)|teeeeeeee|s1,0|s0,3|]|t(|[b3|teeeeeeee|n|s2,0|s1,3|s1,2|tccc|]|tx + y|]|[H0|s1,0|[v3|s1,1|t!x.|t!x.|ta|]|[h0|ta|tdddd|tccc|tSUC n|t)|s0,2|]|thhhhhhhhhhhhhhhh|]|t/\|s2,2|tdddd|]|[v0|t/\|]|tccc|tccc|]|tbb|[o3|tf|s2,0|[h3|t!x.|tf|]|tx + y|]|]|]|[b3|thhhhhhhhhhhhhhhh|[o4|s1,0|]|[H1|tgg|tx + y|t!x.|t/\|tf|s0,0|]|s0,3|[o3|t(|s2,0|]|]|[b1|s0,2|[v3|t!x.|[v2|t!x.|[o4|teeeeeeee|[o3|[H3|s1,3|s2,2|tccc|]|]|[h3|[H4|tbb|s1,0|]|t!x.|[o3|tx + y|s1,2|]|s1,3|[v0|s1,1|s2,3|tdddd|t)|]|]|[H2|s1,2|t(|t==>|teeeeeeee|]|]|]|s1,1|ta|]|tccc|tbb|]|tbb|s1,3|tf|[v0|thhhhhhhhhhhhhhhh|]|s1,2|[v2|tSUC n|[h4|s0,1|]|]|s0,1
  #|20;100;t!x.|[H0|t)|s1,1|tx + y|]|s1,0|[v2|ta|thhhhhhhhhhhhhhhh|tSUC n|]|n|tSUC n|[h0|s2,2|s0,2|[h0|s1,1|[H3|[H1|tx + y|tgg|[o4|[o0|s1,3|n|tSUC n|n|s1,1|]|]|]|s1,1|]|[o3|s1,1|s1,0|tbb|]|s1,3|[h1|t(|tgg|[H1|tbb|]|t==>|t/\|[v2|[v0|tccc|[h0|tf|s0,1|s1,0|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|]|tccc|[h4|s1,3|t)|]|]|tSUC n|s0,3|[h0|[v0|teeeeeeee|s2,0|s0,1|s2,0|s0,0|tdddd|]|]|]|]|tdddd|]|tf|]|tx + y|[h3|tgg|t(|[o1|[h2|tx + y|s1,3|[h1|[H4|s1,2|thhhhhhhhhhhhhhhh|tdddd|t)|[v1|t)|s1,0|]|tf|]|[o0|s2,1|[b4|tgg|s1,3|s0,0|]|]|]|t)|[b1|s0,1|s1,3|]|tx + y|]|t==>|[o2|s1,3|tSUC n|[H2|s2,3|tdddd|n|[v2|ta|s0,0|teeeeeeee|tccc|tdddd|[v0|s1,0|s0,1|]|]|]|[b0|[v2|n|t)|]|[H1|t==>|[o0|s1,2|t)|s1,3|s1,0|tdddd|tdddd|]|tf|tf|]|[o2|tbb|[v2|s1,3|s1,2|]|tdddd|[b1|t(|n|t!x.|s1,1|s0,2|s1,1|]|teeeeeeee|tf|]|]|tgg|[o1|[o1|[o2|s0,0|teeeeeeee|]|[H3|t==>|]|[o1|s1,2|ta|]|s1,2|[h4|tgg|tx + y|t)|s1,2|]|[h1|s1,3|]|]|ta|]|]|[o0|tdddd|[b1|thhhhhhhhhhhhhhhh|t!x.|t(|]|[h1|tx + y|t!x.|[b3|s0,1|[h4|thhhhhhhhhhhhhhhh|s0,0|s1,1|]|tSUC n|t)|tccc|ta|]|[b3|s1,1|teeeeeeee|[o2|n|s1,1|tf|]|s1,2|tSUC n|s0,3|]|[h0|s0,0|[h4|s2,1|thhhhhhhhhhhhhhhh|t!x.|thhhhhhhhhhhhhhhh|t/\|]|tSUC n|[h0|teeeeeeee|]|]|]|]|t!x.|[b1|t/\|s0,3|t(|]|]|[H4|[h2|tf|t==>|]|s1,3|[b1|s1,2|ta|tbb|n|[b1|[v2|tdddd|t)|[b0|tx + y|tccc|s2,1|s1,3|s1,3|]|teeeeeeee|s1,1|[o1|tbb|s1,3|teeeeeeee|tf|tdddd|thhhhhhhhhhhhhhhh|]|]|thhhhhhhhhhhhhhhh|s1,2|s1,2|t!x.|[o0|[v1|t==>|t)|s1,2|s0,0|]|s1,2|teeeeeeee|t(|[h1|teeeeeeee|s2,0|s0,2|s1,1|s0,0|]|s2,0|]|]|]|]|]|[h4|[v3|s1,1|]|tdddd|thhhhhhhhhhhhhhhh|]|tgg|t)|t(|thhhhhhhhhhhhhhhh|n|teeeeeeee|t/\|tgg|tdddd
  #|78;100;s2,2|s1,1|n|[o0|s1,3|s0,0|]|s1,2|s1,3|tccc|t(|s1,2|tbb
  #|30;100;[o2|tf|[o4|t==>|teeeeeeee|t)|[o2|[v0|s1,0|]|s0,0|s0,3|t!x.|thhhhhhhhhhhhhhhh|[h0|[b3|[b2|s1,2|s1,0|s0,3|t(|s1,3|]|ta|s1,1|]|t==>|s1,2|]|]|]|]|[b3|[H2|s1,0|[h1|[b0|s2,1|tx + y|]|t==>|tccc|[h2|tx + y|[H2|tccc|]|s1,2|tccc|t/\|]|tf|]|]|[v1|[v1|[h3|s1,3|]|t==>|[b0|s0,3|t)|t/\|[v4|[v1|tx + y|tbb|]|tccc|s1,2|t==>|]|]|[b2|s0,3|t/\|teeeeeeee|s0,2|]|tf|]|s1,3|t/\|t/\|[h4|t)|t)|tgg|]|[v0|t)|]|]|s1,1|s1,0|s1,1|]|[v3|s1,1|tSUC n|tdddd|]|s1,1|[o2|s1,1|tx + y|[v2|t/\|tccc|tccc|[v1|n|]|s1,3|]|s2,1|s1,3|[o4|t)|[h1|[b0|[o0|t!x.|[b3|s0,0|s0,0|tdddd|t(|s1,2|]|tgg|s2,2|]|[b1|[h3|tccc|tSUC n|s1,1|]|[o3|s1,0|s2,3|s0,2|tgg|s2,2|]|s1,2|[o4|ta|s2,1|s1,0|t!x.|]|s0,1|]|]|tdddd|tf|n|s1,3|s0,3|]|]|]|t==>|tx + y|s2,2|s2,1|[h1|ta|t==>|[v0|[o2|n|n|]|s1,2|tgg|s1,1|[h2|t)|s1,3|n|]|[o0|[b1|s1,0|tgg|tgg|s1,3|]|tgg|t!x.|]|]|]|[o3|s1,2|s0,0|s1,1|[H3|s0,2|t!x.|[h0|tccc|n|s2,1|]|t/\|]|]|[h3|s1,1|teeeeeeee|ta|[b0|[v0|[b1|s2,0|s1,2|]|tx + y|]|t!x.|]|]|s1,3|s0,2|tbb|[h0|teeeeeeee|]|[h2|s1,2|]
  #|30;100;[b4|s1,3|]|s0,3|[h1|[o3|[h2|s0,2|tdddd|ta|[v2|ta|[o2|s0,0|tgg|t)|n|s1,2|[v1|t/\|s2,0|s2,3|s2,0|tx + y|s1,2|]|]|s1,0|[h0|tgg|t==>|[o4|tbb|n|tf|]|tSUC n|s1,2|]|tx + y|]|]|[H4|[b0|[H3|[o0|t(|s0,1|]|tbb|t==>|]|tx + y|]|tx + y|]|]|thhhhhhhhhhhhhhhh|s1,1|tx + y|tccc|]|s2,0|s1,0|tx + y|[b1|[b2|s1,2|[v4|[b3|s1,3|[H2|tSUC n|tgg|[h2|n|s0,3|t!x.|s2,1|t)|s1,0|]|]|s1,1|s1,3|[o0|s0,2|tgg|[h2|s0,1|teeeeeeee|s0,1|]|t!x.|s1,3|]|s1,3|]|]|]|[o3|tdddd|s2,1|]|[H4|s0,2|[b4|s2,1|t/\|]|]|tSUC n|]|[b4|tgg|[h3|[b0|t/\|teeeeeeee|[b2|[H3|[v3|tf|ta|]|t/\|]|s1,3|[H2|[h0|s1,1|n|n|]|s1,2|teeeeeeee|tbb|[b1|s2,1|thhhhhhhhhhhhhhhh|s0,0|]|]|[v0|[H3|tf|s2,2|]|tf|[h0|tdddd|t(|t(|t(|teeeeeeee|]|s0,0|ta|]|t!x.|[b1|[o3|s1,3|s1,1|tgg|n|tf|]|t(|[v1|s0,1|s1,2|t/\|]|]|]|[h1|ta|thhhhhhhhhhhhhhhh|[o1|s1,1|tccc|[H1|tgg|s1,0|s0,3|]|s1,2|s0,0|]|s1,0|tx + y|t!x.|]|tgg|]|]|[o1|[b3|s1,1|]|teeeeeeee|tccc|t(|]|[o0|tf|s1,1|t!x.|]|[o1|t(|s0,1|s2,3|s2,3|[v3|tdddd|tccc|[H0|s1,3|[H4|t)|t/\|s0,1|s1,3|s1,1|s1,3|]|t)|s0,0|s1,1|]|]|]|]|[b0|tSUC n|s1,2|]|tdddd|s0,3|tgg|ta|thhhhhhhhhhhhhhhh|s0,0
  #|30;3;[h1|t(|[H1|[o0|[b2|t==>|s1,3|s0,1|s1,0|tSUC n|]|]|[v4|tSUC n|tdddd|t==>|[v4|[o1|[b2|s1,3|n|s1,0|t==>|]|s1,1|]|tgg|]|]|s1,0|[b4|thhhhhhhhhhhhhhhh|]|t!x.|[v1|[H4|tdddd|[b1|teeeeeeee|t)|tSUC n|s1,0|]|[H4|[H1|tgg|tSUC n|]|ta|]|tccc|tgg|tdddd|]|]|]|[o0|s0,2|teeeeeeee|thhhhhhhhhhhhhhhh|s0,1|]|[H1|tf|tx + y|t(|s1,3|[o4|s1,2|tSUC n|[H2|n|[b0|[o1|t==>|s2,0|s1,3|s1,3|s0,0|]|[h1|teeeeeeee|s1,0|s2,3|s1,2|]|[H0|s1,2|s2,1|t==>|tbb|]|[b1|s2,0|s0,2|s1,1|tx + y|t==>|]|]|s0,2|[o0|teeeeeeee|[h4|s0,1|]|[b0|s2,2|]|[h3|s1,2|s2,2|s2,1|]|thhhhhhhhhhhhhhhh|]|t(|t(|]|[b0|s1,2|thhhhhhhhhhhhhhhh|]|]|t==>|]|[v3|s1,1|[h1|[b3|s1,2|]|s1,1|[H2|ta|n|tccc|[H1|tgg|s1,0|s1,2|]|]|]|]|tf|]|[h4|s2,3|[b0|n|t)|]|s2,1|]|[v0|t)|s1,0|]|[H3|s1,3|s0,3|[H4|s1,2|s2,3|s0,3|tgg|s1,2|]|]|s1,3|s1,0|s1,2|t==>|t!x.|tgg|[h3|n|]|s1,2|tccc|[v1|t)|tf|[o3|[h3|teeeeeeee|t==>|[o3|[o3|s2,3|tx + y|s2,3|s1,1|ta|]|teeeeeeee|s1,1|[v0|ta|[H0|tx + y|s1,1|t(|]|s1,2|t!x.|]|]|[o0|t(|tSUC n|[v2|s1,0|[v2|tx + y|s2,3|]|]|]|s1,2|]|[h3|[H4|t)|t(|s2,3|[b1|tgg|s1,0|tdddd|]|]|s0,1|]|s1,1|teeeeeeee|]|tx + y|tgg|tx + y|]|s1,0|[h3|[o3|s2,3|]|s0,1|tSUC n|t!x.|s1,2|]
  #|10;100;[h3|[b4|tf|]|[v4|tgg|]|s2,3|s1,2|[h1|teeeeeeee|s1,1|s2,1|s1,0|[o3|[b1|teeeeeeee|s1,0|]|[H1|[H4|tx + y|s0,2|]|[h4|s1,3|]|[H4|[o3|tccc|s0,0|s1,3|ta|]|s1,3|tgg|[b4|tccc|tdddd|s1,1|s1,3|]|[h1|s2,0|s0,2|thhhhhhhhhhhhhhhh|s2,2|s1,0|s1,1|]|[h2|s1,0|t(|t(|s0,3|]|]|tbb|n|]|s1,3|thhhhhhhhhhhhhhhh|]|[v3|[H1|t)|tccc|[v1|tSUC n|t==>|s1,3|s1,3|]|]|[h1|t(|s1,3|t(|tf|]|tgg|]|]|teeeeeeee|]|tccc|tSUC n|n|teeeeeeee|s1,1|t==>|s0,2|n|t==>|s1,2|[b1|ta|[H4|tdddd|s1,2|]|s0,1|s1,3|]|t==>
  #|10;100;[v0|t(|[o1|s1,2|]|t==>|]|[v3|tf|tgg|s1,2|ta|t!x.|[h3|t/\|tdddd|]|]|s1,0|t!x.|s2,3|s1,1|s1,2|tx + y|t!x.
  #|10;100;t/\|tccc|tSUC n|s2,0|t/\|ta|teeeeeeee|s1,2|ta|tSUC n|t!x.|[h4|s0,3|[h1|tSUC n|tccc|tSUC n|[h2|s0,0|[b2|s2,0|[H0|tdddd|]|s2,2|[h1|thhhhhhhhhhhhhhhh|tx + y|]|]|tccc|s1,2|t(|]|tccc|tccc|]|[o3|[H1|t)|[H4|t)|s2,2|s0,2|[b3|s1,3|t(|]|s1,3|]|ta|[b4|s2,0|n|s1,0|]|[v1|s1,1|[o1|[v4|n|t(|s1,2|s0,3|tgg|]|teeeeeeee|]|tbb|[v2|t==>|]|]|t/\|]|[o4|s0,1|[v4|n|]|]|thhhhhhhhhhhhhhhh|s1,0|]|]
  #|78;100;tgg|[H4|t(|thhhhhhhhhhhhhhhh|[H3|[v4|thhhhhhhhhhhhhhhh|teeeeeeee|]|tccc|]|thhhhhhhhhhhhhhhh|s1,2|s1,0|]|[b4|s1,3|]|s1,1|s1,1|[b1|[H4|tccc|[h1|[v2|s1,1|[o2|ta|s0,0|s1,2|tbb|[b3|s1,2|thhhhhhhhhhhhhhhh|s2,0|tbb|]|]|[H1|[o3|s0,1|tdddd|s1,2|]|tdddd|tf|s2,3|]|]|[o3|s1,0|s0,3|t/\|tccc|thhhhhhhhhhhhhhhh|[h0|tccc|thhhhhhhhhhhhhhhh|s0,0|]|]|]|s2,0|tSUC n|s1,2|]|n|[H2|[v1|tccc|s1,3|tbb|s0,0|]|tgg|t(|]|[v3|n|thhhhhhhhhhhhhhhh|[h4|[b4|[b4|[H3|s1,0|s0,2|t(|tSUC n|s2,3|]|]|[b0|[v1|tSUC n|s1,1|s1,0|teeeeeeee|s2,3|s1,1|]|t)|[H2|s2,1|s1,1|]|]|t(|tbb|]|t/\|tbb|teeeeeeee|s1,1|s2,1|]|t!x.|]|]|t(|[h4|s2,0|tSUC n|s1,1|[o2|[H3|[o1|thhhhhhhhhhhhhhhh|]|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|s0,3|]|t!x.|]|tdddd|thhhhhhhhhhhhhhhh|]|[o3|s1,3|tf|t==>|[h0|s0,2|s2,1|[v3|tbb|s2,2|]|]|tbb|]|[h3|s1,1|]|s0,0|t==>|[b4|t==>|t(|n|s2,0|s1,2|t!x.|]|tdddd|s1,1|t)|tf
  #|30;100;[b2|tgg|[b2|ta|[h2|[o1|ta|[h3|[H3|t(|t!x.|tx + y|tbb|tgg|s2,2|]|[h2|n|s1,1|s1,3|s1,2|]|ta|]|]|s1,0|s1,0|tf|]|tf|s1,0|tSUC n|[H2|t==>|n|thhhhhhhhhhhhhhhh|[H1|tbb|]|s1,1|]|]|tSUC n|[o0|teeeeeeee|tSUC n|s1,2|t/\|s0,2|ta|]|]|s1,1|[b3|[h2|n|]|s1,2|t/\|s0,0|]|[h4|[H2|t)|s1,0|tccc|]|s1,2|tccc|[o4|[b3|s2,0|s2,0|[b1|s1,2|t)|teeeeeeee|[b1|tSUC n|s1,0|[h1|s2,1|]|s2,2|s1,3|]|t!x.|]|ta|[o4|[h4|[b1|t/\|ta|s1,1|s1,1|ta|s1,3|]|s1,3|[v2|s0,1|s1,2|s1,2|]|s2,0|s0,1|s0,0|]|[H3|s1,3|n|teeeeeeee|s1,2|]|tdddd|]|t!x.|]|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|s1,3|s1,3|]|]|tbb|s1,0|[H0|t==>|tgg|thhhhhhhhhhhhhhhh|[H1|s1,2|tSUC n|s1,2|]|t(|tccc|]|tx + y|thhhhhhhhhhhhhhhh|[H4|s0,3|s1,2|]|[v1|n|[o1|tdddd|[b1|[v1|s2,2|t)|t/\|tx + y|s1,3|]|tgg|[h4|s1,1|t)|[o2|s0,1|tf|tx + y|]|teeeeeeee|]|teeeeeeee|]|[v2|tx + y|]|]|tx + y|s1,2|]|tx + y|s1,1
  #|78;5;s1,1|tbb|tdddd|tgg|s2,3|tbb|tSUC n|teeeeeeee
  #|40;3;[b1|t)|s1,0|]|s2,0|s1,1|tgg|t!x.|s1,1|t/\|t/\|s1,2|tdddd|n|tbb|tx + y
  #|10;100;s1,1|[h2|t==>|]|n|[b1|s2,3|]|[H0|[v4|[o4|[o0|[v4|t!x.|tgg|t!x.|[v1|tdddd|s0,2|s1,1|s1,3|]|s0,2|]|t(|]|[b2|[h3|ta|tSUC n|s1,0|ta|]|[o4|s1,0|tf|[h4|tccc|s1,1|]|n|[o4|s1,3|s1,2|tx + y|s1,1|t)|n|]|t(|]|s1,0|tSUC n|]|]|thhhhhhhhhhhhhhhh|[h1|[H3|tccc|[v2|tf|]|tgg|[v4|t/\|tf|[H4|s2,2|]|]|ta|]|tf|teeeeeeee|]|]|ta|[o1|t!x.|tgg|s1,1|tccc|[o2|tccc|teeeeeeee|t/\|teeeeeeee|s1,1|]|s1,2|]|s1,3|t(|]|tf|thhhhhhhhhhhhhhhh|s1,3|[b4|[b2|ta|[b2|tdddd|s1,0|]|[v2|n|[o2|[b0|thhhhhhhhhhhhhhhh|s1,3|[v3|s1,2|s0,3|tgg|]|[h1|s1,1|s2,2|]|tccc|[v0|tx + y|s1,0|s0,1|s1,2|s1,1|]|]|[b3|[v3|s1,0|s1,2|]|]|[h4|s2,1|]|]|[h4|s1,2|[b0|n|[b2|tbb|t/\|n|]|thhhhhhhhhhhhhhhh|thhhhhhhhhhhhhhhh|[H0|s1,2|tbb|s0,0|s0,3|s1,2|]|[o1|t!x.|s0,0|n|s1,3|]|]|ta|]|[v3|[H3|s2,0|]|[o2|[v4|s1,0|s1,3|t==>|t/\|s0,2|s2,1|]|t==>|]|[v3|s2,2|n|thhhhhhhhhhhhhhhh|tx + y|[o4|s2,0|s1,3|s1,2|]|]|]|[H0|n|t/\|s1,1|]|[h3|tdddd|tf|t/\|[h1|tx + y|s2,3|[H3|s1,0|s0,0|s1,0|tdddd|s2,3|]|s1,1|tf|t)|]|]|]|]|tSUC n|tSUC n|s1,0|ta|s1,1|]|tSUC n|t!x.|s1,1|[h3|s1,2|]|tdddd
  #|10;3;s0,2|[h3|t(|s1,3|]|[H3|s1,0|s1,0|tccc|[H0|[b0|s1,1|tf|tx + y|[b2|[v0|thhhhhhhhhhhhhhhh|tx + y|ta|s2,0|[h4|t!x.|s2,0|tx + y|ta|]|]|ta|s1,0|s1,1|]|]|thhhhhhhhhhhhhhhh|s1,0|[o0|tccc|[v0|tSUC n|]|tccc|t(|]|]|[H0|[o3|s1,3|s1,0|teeeeeeee|s0,1|]|]|]|[h0|[v2|ta|]|]|t)|[h1|tdddd|s2,0|s1,1|t==>|[v0|tdddd|[H3|s0,3|s1,3|s1,1|]|t==>|[b1|t/\|s0,0|]|]|tccc|]|t)|[H3|s0,2|s1,2|s2,1|tdddd|]|s2,2|s1,1
  #|40;5;n|t)|[b1|[H2|n|tbb|[b2|[b3|tSUC n|[v3|[b1|s0,2|]|teeeeeeee|[H1|tgg|s1,2|tx + y|t(|t/\|tgg|]|[H3|t)|teeeeeeee|teeeeeeee|t!x.|]|[b4|s1,2|s2,0|tSUC n|s2,2|s0,3|]|[b2|teeeeeeee|s1,3|teeeeeeee|]|]|[b0|[o1|s2,0|]|[o2|t/\|tccc|s0,0|teeeeeeee|s0,1|s0,0|]|t)|teeeeeeee|tdddd|tf|]|[H3|[v1|ta|tccc|tSUC n|]|[o1|s1,3|s2,0|s1,3|]|]|]|s1,2|thhhhhhhhhhhhhhhh|tx + y|]|]|s1,3|s1,1|n|tSUC n|]|[v0|tdddd|[v0|tf|s2,3|]|thhhhhhhhhhhhhhhh|s1,3|s1,2|s1,1|]|s2,2|ta|t)|n|s1,2|tx + y|n|[b4|[v2|t(|s1,1|t==>|]|[h2|s1,0|]|tSUC n|[o3|[o0|tgg|tccc|t==>|s1,2|[b2|tgg|tdddd|tgg|]|]|s2,3|s1,1|]|]|s1,1|s1,0|s1,3|[v0|t)|]|[b3|[o1|[o3|[v0|tbb|teeeeeeee|teeeeeeee|[o3|[o2|s2,0|ta|t==>|s1,3|]|ta|s1,2|[H3|s2,1|thhhhhhhhhhhhhhhh|tbb|]|t!x.|s2,1|]|tbb|]|[h3|[o1|tSUC n|t)|[o0|ta|s1,1|t)|s0,2|s0,1|]|s0,2|[b4|t!x.|tgg|s2,2|s0,0|]|]|t!x.|s1,0|]|thhhhhhhhhhhhhhhh|tx + y|[v2|[b1|t/\|]|]|s1,2|]|s1,3|]|s2,0|]|tSUC n|s1,2
  #|30;100;[o2|s1,0|[o0|ta|thhhhhhhhhhhhhhhh|t)|s0,1|]|[v3|[o4|[b1|tx + y|tdddd|]|[b4|teeeeeeee|]|thhhhhhhhhhhhhhhh|t(|]|[o1|tgg|]|]|]|s1,0|ta|[h2|n|]|tf|[H0|thhhhhhhhhhhhhhhh|tdddd|]|[h2|teeeeeeee|[o4|t!x.|s1,1|t!x.|]|]|[v1|teeeeeeee|s0,0|s1,3|s1,0|[b1|t)|[o0|tdddd|[v3|[H3|t/\|s2,2|]|[h1|tbb|]|s2,3|thhhhhhhhhhhhhhhh|[v1|ta|t)|tx + y|[v1|s1,1|s1,3|tgg|]|t/\|tx + y|]|tx + y|]|n|s0,0|tgg|[H3|tbb|[o4|tx + y|t)|[v4|tx + y|s1,1|s0,0|tx + y|s1,3|]|s1,3|]|]|]|tx + y|teeeeeeee|]|s1,2|]|ta|t/\
  #|30;5;[o3|[o4|ta|[v2|[o3|[o2|tx + y|[v3|t==>|s1,0|teeeeeeee|]|[o0|t==>|s1,0|tccc|]|[o4|s0,0|s1,2|t)|s1,0|s1,2|s1,3|]|s2,2|]|s0,2|[H3|t(|[H3|ta|tdddd|]|[b0|s1,3|t/\|]|ta|]|tx + y|]|]|s1,3|]|t!x.|[o2|teeeeeeee|]|tbb|s1,0|[H4|[H0|[o0|tf|tf|[v3|tdddd|tSUC n|s2,1|]|t(|]|[H4|[H4|[o0|tbb|tSUC n|t)|s2,0|tccc|s2,2|]|s2,1|]|[b2|[H2|s1,1|s2,0|tSUC n|s1,0|t(|s1,1|]|s1,0|]|s0,1|tdddd|s2,2|]|thhhhhhhhhhhhhhhh|[b2|ta|[o0|t==>|t/\|t!x.|n|tf|]|t)|]|t==>|]|s0,2|tx + y|tf|tccc|tccc|]|]|t!x.|t!x.|t(|s0,2|t(|s1,0|t(|[h0|s1,3|s0,0|]|[b2|t)|teeeeeeee|[o0|tf|t!x.|[b0|t==>|]|n|]|]
  #|78;3;tgg|s1,2|[b3|[b0|s1,3|]|thhhhhhhhhhhhhhhh|[v0|thhhhhhhhhhhhhhhh|tgg|t/\|s2,0|t)|s1,3|]|tccc|thhhhhhhhhhhhhhhh|]|s1,3|[v1|tccc|s2,0|s1,2|teeeeeeee|]|s1,0|tSUC n|s1,0|[h1|t(|tSUC n|tbb|[o1|s0,2|[b0|tdddd|s1,2|tdddd|[H1|s0,3|t/\|[H1|[v0|s1,0|tx + y|]|ta|tSUC n|s1,2|]|]|t!x.|]|s1,0|n|tSUC n|n|]|[b2|t==>|n|tgg|]|]|t(|[b1|[v3|tSUC n|]|]|tgg
  #|20;5;t)|tSUC n|s1,2|tccc|teeeeeeee|[b4|s1,3|tccc|]|[o0|t==>|[h1|[v0|[H2|s1,2|s1,3|t!x.|[o2|tbb|[h1|s1,2|s0,0|s1,1|tdddd|s0,3|]|[h4|s1,2|tx + y|s2,3|s1,3|]|[v1|s1,1|s1,1|teeeeeeee|tbb|]|s1,3|]|[v4|s1,2|tSUC n|s1,1|t)|teeeeeeee|]|]|s2,1|t(|]|t==>|thhhhhhhhhhhhhhhh|s2,0|]|[o4|tbb|tf|[h1|s0,3|[h2|s2,3|]|tbb|s1,0|tgg|[o0|s1,3|]|]|teeeeeeee|tbb|[b2|[h3|[h1|n|[h2|s1,2|s1,2|tx + y|teeeeeeee|s1,3|]|s2,3|s2,0|]|tccc|tbb|s2,3|thhhhhhhhhhhhhhhh|[h3|[b0|tx + y|t/\|]|s2,2|[h3|s1,1|ta|thhhhhhhhhhhhhhhh|s1,1|s1,3|]|[h3|n|]|s1,2|]|]|]|]|t)|s1,2|]|s1,1|ta|s1,2|t(|t==>|t!x.|teeeeeeee|[b0|s0,1|s1,2|tdddd|tbb|]|t!x.|tSUC n
  #|40;3;tx + y|[v3|s1,2|[h3|tccc|tbb|[v1|[b3|s1,1|]|[b1|t/\|[b0|s1,2|tf|[b0|n|tf|s0,1|tx + y|s1,2|]|s1,3|]|t(|]|[H3|[h2|s2,0|]|t!x.|[h4|s1,0|s2,1|]|thhhhhhhhhhhhhhhh|]|]|]|t(|]|tf|s1,1|[h0|ta|s1,3|]|[H0|t==>|t==>|tbb|tSUC n|s1,0|]|t!x.|n|tbb|t/\|tf|tdddd|t==>|thhhhhhhhhhhhhhhh|s2,0|tf|[o3|[o3|s0,1|n|thhhhhhhhhhhhhhhh|[H4|[b4|s2,2|n|t/\|s2,2|[H1|t)|[b2|tgg|ta|s1,1|]|[H0|tSUC n|s0,1|tdddd|s1,1|]|s2,3|[h3|s1,2|tx + y|s2,1|]|]|]|]|tdddd|]|t!x.|s2,1|tccc|[H1|n|[h4|tx + y|t(|]|]|]|[v2|[b0|ta|s1,3|[v1|[h1|[h4|[H4|s1,1|]|[H1|s1,1|s1,1|]|]|s2,0|[o2|s2,1|]|s1,2|tccc|[h2|s2,0|s1,2|[b4|t(|]|]|]|s1,1|tdddd|s0,3|s1,3|s1,1|]|]|s2,2|]|tSUC n|[o4|s0,1|s0,3|[h2|[b0|t==>|[b1|tdddd|]|s1,0|]|s2,3|[o4|[H3|[H2|tccc|[o3|tdddd|s1,3|tx + y|t==>|t/\|s1,0|]|[H2|s1,0|s0,2|tgg|t/\|s1,2|n|]|tccc|t)|s0,1|]|tSUC n|]|tccc|]|n|]|t/\|[b3|t!x.|ta|[H1|s1,2|thhhhhhhhhhhhhhhh|t==>|t/\|s1,2|ta|]|]|tbb|]
  #|10;3;[h3|s1,1|n|tf|s2,3|tdddd|teeeeeeee|]|s1,1|tccc|[b0|t/\|tx + y|teeeeeeee|s1,0|[o1|s2,0|]|]|[h1|s1,3|t!x.|tf|[h4|t(|s2,1|s2,3|]|]|t(|s1,1|[h4|tbb|s1,2|]|tccc|[v1|t)|t)|teeeeeeee|[h1|[v2|s0,2|[v3|tf|tgg|[b2|thhhhhhhhhhhhhhhh|s1,2|[o3|t!x.|s0,2|s1,1|s0,1|tccc|s0,3|]|]|t==>|]|s0,1|tccc|]|tgg|[o4|s2,3|]|tccc|]|tgg|]|s1,2|t==>|[b1|s1,3|[v0|s1,0|tccc|[o3|n|]|[b3|s1,1|tx + y|tSUC n|]|s1,3|tx + y|]|teeeeeeee|[H1|[v3|s1,1|[h0|[h4|[v3|s2,2|tccc|s1,2|]|s1,2|[v1|ta|thhhhhhhhhhhhhhhh|s0,2|s0,0|]|s2,2|]|]|]|[b2|s1,3|[b0|tdddd|t!x.|s1,2|s1,2|s2,1|]|[b3|s1,2|t==>|s1,1|t==>|[h0|tbb|tSUC n|thhhhhhhhhhhhhhhh|]|]|tSUC n|]|tbb|t/\|tf|]|[v4|tf|tSUC n|s0,3|tgg|tf|]|s0,1|]|[h3|s1,0|ta|]|t!x.
  #|20;100;[v2|[o3|t/\|tgg|[v0|tx + y|teeeeeeee|tdddd|[h4|s1,1|]|tf|]|t==>|s0,1|]|[H0|s0,0|n|tbb|tdddd|s0,3|]|t!x.|thhhhhhhhhhhhhhhh|[h1|s1,1|tx + y|ta|t)|[H2|[v4|[H0|tf|]|t)|tgg|teeeeeeee|tccc|tbb|]|tdddd|[h2|tdddd|[b2|s1,1|[H1|s2,3|s1,3|s1,3|]|[o1|s1,1|]|]|]|]|]|tbb|]|tbb|t!x.|thhhhhhhhhhhhhhhh|s0,3|[h0|tccc|tdddd|]|tgg|t(|t!x.|teeeeeeee|t(|t)|s1,1
  #|20;100;[H2|t==>|teeeeeeee|]|t)|[b2|[b3|s0,3|s1,2|[o0|s2,1|[h2|[v0|t/\|n|]|tgg|s1,1|[b1|tccc|]|s1,1|]|t/\|s2,2|]|]|]|[v4|[o3|[h1|s0,2|ta|s2,3|n|t!x.|]|]|teeeeeeee|tccc|]|[o2|[o4|[H0|n|s2,1|[o2|[h3|s1,3|teeeeeeee|]|]|t(|]|]|[b3|tSUC n|[o0|tccc|[b4|tf|]|s1,2|tSUC n|s1,1|[h0|tgg|tx + y|[h2|t(|s1,1|s1,1|]|[H1|ta|[h1|tf|s2,3|s1,3|s1,2|]|t)|s1,3|s0,3|]|[v1|[b3|t/\|tgg|t==>|]|tgg|tccc|s1,1|]|]|]|[H1|t)|[v0|s2,3|[b0|t/\|s2,1|]|]|[h3|tccc|[b2|[b4|s0,1|s1,1|tccc|s1,1|s1,2|]|[H0|tSUC n|s2,1|tSUC n|s1,0|ta|s1,0|]|]|teeeeeeee|s1,3|s1,2|s2,0|]|[h2|tgg|s1,2|]|]|tbb|]|[h0|[b4|[b1|s2,2|t!x.|s1,3|]|[v4|tx + y|[H4|s0,1|t/\|s2,3|s1,2|t!x.|[H1|t!x.|s0,3|]|]|[H1|[v1|s2,3|ta|s1,1|s0,2|s2,3|s0,1|]|[o1|s1,2|]|[h2|s1,2|n|t/\|s1,3|tSUC n|s2,1|]|]|]|]|t==>|]|tdddd|s1,1|n|]|s1,1|[o1|n|[H0|s1,2|tdddd|s1,3|[H0|tx + y|[H2|[v3|s2,0|tbb|]|[v4|t(|s1,1|tgg|tccc|]|[H4|n|s1,3|]|]|]|t/\|]|thhhhhhhhhhhhhhhh|]|s1,0|s1,2|tdddd|tccc|tdddd|[h0|thhhhhhhhhhhhhhhh|]|n|tdddd|t/\|s0,2|s1,3|s0,2|t(
  #|30;3;[b3|thhhhhhhhhhhhhhhh|n|]|[o3|s1,1|]|[b3|thhhhhhhhhhhhhhhh|t==>|]|[v1|t==>|[h3|n|tx + y|[v1|t)|]|t/\|]|[v3|t==>|]|t!x.|tccc|[o0|teeeeeeee|t)|[h4|s1,3|tbb|]|]|]|s1,0|[v1|[h2|t!x.|[H2|t(|t!x.|thhhhhhhhhhhhhhhh|s1,0|]|[v1|[o1|n|s2,1|]|tdddd|]|]|thhhhhhhhhhhhhhhh|[b3|s0,1|[o2|tbb|t!x.|s0,0|t!x.|tx + y|]|s0,0|]|]|t/\|tf|teeeeeeee|s1,3|s1,1|s1,1
  #|78;5;teeeeeeee|tccc|[h4|s1,3|s1,3|t==>|s1,3|]|ta|n|tf|s1,2|[o2|[v0|t/\|[v0|s1,3|[b0|[v0|t/\|]|[o3|t/\|[H2|s2,2|s1,3|tx + y|s0,0|s0,1|tf|]|tf|[o0|thhhhhhhhhhhhhhhh|]|]|[v3|t(|tf|s1,1|[o0|s0,0|t)|t(|t)|]|tbb|]|[b1|teeeeeeee|tbb|t)|[h3|tf|t)|t)|s2,3|]|]|[b2|s1,3|s2,2|thhhhhhhhhhhhhhhh|]|]|t!x.|t!x.|teeeeeeee|[b3|[v4|t/\|[H1|t(|tdddd|s1,1|]|t/\|t(|]|]|]|tbb|[o2|[o4|teeeeeeee|s1,1|tdddd|tccc|t(|[v2|tdddd|t==>|s1,3|n|]|]|]|ta|n|]|s0,2|]|thhhhhhhhhhhhhhhh|[h0|[H3|[b1|t(|s1,1|thhhhhhhhhhhhhhhh|[b1|thhhhhhhhhhhhhhhh|s1,0|t!x.|s2,1|]|tbb|teeeeeeee|]|t/\|[H4|t/\|tdddd|[h2|[o4|t!x.|s1,3|]|]|]|]|s2,3|s0,1|thhhhhhhhhhhhhhhh|tSUC n|]|s1,1
  #|20;100;[h0|tccc|s1,1|]|s1,2|[h0|tSUC n|s1,1|tSUC n|]|[o0|n|[H1|thhhhhhhhhhhhhhhh|[h1|s2,1|n|[o2|[v4|s1,2|]|[H3|[v1|s1,3|s0,0|]|t)|tgg|]|s1,0|s1,3|]|t==>|]|s2,2|[H3|ta|s0,1|tx + y|[b3|s2,0|s1,3|s1,2|]|tgg|tdddd|]|s0,1|]|[o2|[b2|t)|]|tdddd|tSUC n|[o1|[h4|s1,2|]|]|]|[H4|s2,0|s1,1|s1,1|]|]|ta|s2,2|[H1|thhhhhhhhhhhhhhhh|tbb|]|s0,0|t==>|t)|s2,2|s1,2|[h3|tdddd|s1,1|]|tgg|s1,3|thhhhhhhhhhhhhhhh
  #|78;100;tx + y|s1,1|[v1|[H3|[h4|s2,0|ta|n|[H1|[h4|tdddd|s2,3|s1,3|tdddd|s2,2|tSUC n|]|]|]|[H1|tf|s1,1|t/\|t(|]|s1,2|]|s1,3|]|s0,1|t(|s1,3|s1,1|n|[H3|tccc|]|thhhhhhhhhhhhhhhh|s1,3
  #|10;5;ta|[h0|t/\|[b0|tx + y|t!x.|[b3|t!x.|s1,3|[v1|s1,0|s1,1|t)|t/\|]|]|]|s1,1|]|tgg|ta|s1,3|s1,0|s1,0|s1,0|[H0|ta|[b4|teeeeeeee|[h0|tccc|s1,1|[v0|[b0|s1,3|t/\|t/\|]|s1,3|s2,0|ta|]|tccc|t/\|]|tSUC n|tbb|]|t!x.|]|[v2|tf|tx + y|t!x.|s1,3|]|s1,3|s1,2|[v1|s0,0|thhhhhhhhhhhhhhhh|s1,2|tSUC n|]|s1,1|[v3|[H1|tSUC n|]|s1,2|tgg|[v2|[v0|t==>|[o0|[H1|[h1|t==>|s1,0|s2,1|s0,3|]|tx + y|s1,1|tbb|thhhhhhhhhhhhhhhh|t)|]|]|]|tSUC n|s1,2|]|]|t)|t/\
  #|78;3;s0,0|tccc|[v3|[H1|[v4|[o0|s1,3|s1,3|tSUC n|tSUC n|s2,3|teeeeeeee|]|teeeeeeee|s1,3|]|]|s0,1|n|s0,0|]|tccc|[b3|s1,1|[H4|[H4|t==>|tf|s1,1|[h4|s1,0|tx + y|s2,1|tx + y|t!x.|[o1|s0,3|[H3|s1,3|s1,2|thhhhhhhhhhhhhhhh|s1,3|]|teeeeeeee|tx + y|]|]|[v4|[b3|s1,0|thhhhhhhhhhhhhhhh|s1,0|s1,2|[H2|ta|]|tx + y|]|]|t==>|]|]|[h3|thhhhhhhhhhhhhhhh|t/\|]|tgg|]|tx + y|t==>|[v1|[o0|[h3|[H1|s1,2|s2,3|s1,2|]|s1,1|ta|[h0|s1,3|teeeeeeee|s2,2|s1,1|s1,0|]|t/\|]|t!x.|t==>|thhhhhhhhhhhhhhhh|]|s1,2|[o1|[H2|t/\|s0,2|]|]|s0,0|t)|teeeeeeee|]|tccc|thhhhhhhhhhhhhhhh|s2,2|s1,3|tSUC n|s1,0|[b0|s0,0|s1,3|ta|]
  #|30;3;tdddd|[o0|teeeeeeee|s1,3|[o3|t(|s0,2|]|tf|]|[o2|tdddd|[b4|s1,2|s1,1|s1,0|s1,2|s1,0|]|tf|[v4|s2,0|s0,2|[b1|[v3|ta|t(|[H4|[v3|s1,0|s2,1|t==>|tf|tSUC n|ta|]|t==>|]|[H4|t==>|]|n|[v0|[o4|s1,1|t/\|ta|]|s1,1|s1,2|]|]|[o3|[H4|ta|s2,0|ta|]|]|]|[o0|[H1|s0,3|s1,2|]|tccc|[v0|s1,3|[H2|s0,2|s2,2|ta|s1,2|thhhhhhhhhhhhhhhh|[v1|s2,2|t!x.|s1,1|s2,0|teeeeeeee|s1,1|]|]|]|[H1|n|s1,1|n|t!x.|s1,0|]|]|tgg|]|[b0|[H2|t!x.|tbb|tbb|[b3|s1,2|[v0|[b0|t)|t!x.|]|]|n|[o2|[h0|tgg|s1,2|s1,1|s1,1|s0,0|]|[v3|teeeeeeee|s1,2|s1,3|s1,0|s1,2|s1,3|]|[o0|tdddd|]|tdddd|tccc|]|s1,1|[b3|tgg|thhhhhhhhhhhhhhhh|t!x.|[o4|n|s0,2|s0,2|s1,1|s2,2|thhhhhhhhhhhhhhhh|]|]|]|tccc|s1,0|]|t!x.|]|tgg|]|s1,2|teeeeeeee|teeeeeeee|[v4|t)|tgg|[o2|[h2|[v4|tgg|s1,0|s0,2|]|]|[h2|s2,0|s0,0|t!x.|ta|]|[v3|[H4|t(|tbb|tbb|tgg|t)|]|]|s0,1|[H2|[H1|ta|s1,1|[v3|thhhhhhhhhhhhhhhh|[H3|tSUC n|s2,2|tdddd|t!x.|s1,1|tccc|]|s2,3|[b4|tSUC n|s1,3|s1,1|t==>|tccc|]|s1,2|]|[v1|[b2|n|s1,0|s2,2|tgg|]|tccc|[H3|s0,1|s1,0|s0,2|t(|s1,1|s1,1|]|tSUC n|]|[H2|[h4|s1,1|tbb|s1,1|]|s0,3|]|n|]|]|s2,2|]|]|[b2|s0,3|s0,3|tccc|]|tdddd|t(|t/\|[b2|[b4|[v0|tdddd|[o0|[o4|s1,3|[o2|teeeeeeee|]|tx + y|]|[h2|[v1|tccc|s1,2|s0,0|t(|]|[o1|s1,1|s1,3|teeeeeeee|s2,3|]|tx + y|s1,1|tgg|[H2|s1,1|s1,0|s0,0|s2,3|]|]|]|tdddd|[h1|tSUC n|s0,1|[h4|[b4|s1,2|s1,3|thhhhhhhhhhhhhhhh|t(|]|tgg|[h2|s0,2|s1,2|tdddd|s0,3|]|s1,2|t!x.|]|]|[H4|s2,1|s1,0|s0,0|[h0|n|]|n|tdddd|]|t==>|]|]|tdddd|thhhhhhhhhhhhhhhh|t/\|tbb|]|[h2|t!x.|t/\|s1,1|[H4|n|[H0|s1,3|]|[o1|n|t/\|t!x.|[H0|t(|[H1|s1,3|n|tbb|]|]|s0,2|]|]|]|[o3|s2,3|t)|[v4|ta|]|[v2|[v1|s1,2|s1,1|tx + y|tx + y|]|]|t==>|[b1|t)|t(|t!x.|[H3|tSUC n|s1,2|s1,3|[v3|s2,0|s1,1|tx + y|s1,3|]|]|tSUC n|]|]|[h0|s1,0|tccc|tbb|[h3|teeeeeeee|s1,1|s1,3|s1,2|]|s2,0|]|[o2|s1,3|s1,2|]|ta|[h4|[v4|t/\|tSUC n|[b4|s1,1|s1,0|tx + y|]|s0,1|]|s1,2|[o4|t!x.|s1,2|s1,1|[h3|tx + y|[v2|t!x.|s0,1|[h0|tccc|tbb|[b0|tbb|]|]|s1,0|]|ta|tSUC n|tgg|]|]|s1,3|t(|s2,0|]
  #|78;100;[h3|tgg|s1,1|teeeeeeee|tdddd|s0,2|s1,2|]|tdddd|tx + y|tgg|tSUC n|t(|s1,0|n|s1,1|[v1|thhhhhhhhhhhhhhhh|t==>|t==>|s1,3|[b1|s1,0|t)|s1,3|]|]
  #|40;5;s1,3|t)|s0,2|t/\|tdddd|[o1|ta|s1,3|t!x.|tccc|s1,2|]|[h2|n|[b4|teeeeeeee|t/\|]|[H4|s0,2|[o4|[h3|[h2|[v2|s1,0|ta|s1,3|]|tf|]|s2,0|t==>|s1,3|]|]|[b3|[h3|s0,3|s1,1|]|thhhhhhhhhhhhhhhh|]|teeeeeeee|]|s0,0|s1,0|]|s1,1|tbb|tccc|n|[H2|tccc|s2,3|[o1|t/\|[H3|t(|[H2|t/\|tx + y|[v4|s2,0|[o3|s2,2|s1,1|t==>|tbb|]|tccc|[v3|n|s1,3|s1,2|s0,2|s1,3|s1,1|]|]|n|]|[h0|tx + y|[v3|t/\|[H1|s1,2|s0,2|t/\|]|]|t(|t(|t)|]|[H4|[o0|[b0|ta|s1,2|tf|s1,1|tgg|tdddd|]|s1,3|[o0|teeeeeeee|s1,0|s1,3|n|t/\|]|ta|tSUC n|t)|]|[v4|s1,2|[o0|thhhhhhhhhhhhhhhh|]|tf|tbb|]|tSUC n|]|tSUC n|[o4|tccc|[b0|t)|[b4|s2,3|tgg|s1,3|s1,3|]|n|tbb|[h0|s1,0|teeeeeeee|s1,0|]|]|[v0|s1,1|t!x.|[b3|t!x.|s1,3|]|[H3|s1,3|s1,2|s1,2|s1,3|t==>|s1,0|]|t==>|]|tSUC n|t==>|]|]|[b1|s0,3|tf|t==>|[h4|tx + y|t/\|s1,3|n|ta|[b0|t)|tgg|]|]|]|[h3|s1,2|s1,2|tf|]|]|]
  #|78;100;[o0|tf|t!x.|tSUC n|s1,2|s1,1|]|[o0|[v2|[h2|s0,3|t(|[H3|s2,3|[H4|s1,1|[o1|s2,0|s1,1|tx + y|s2,2|]|[v0|s1,3|t)|t!x.|]|s0,2|s1,1|tf|]|s1,1|]|ta|s1,3|tf|]|t(|[v4|t)|]|s1,3|tgg|]|[h2|tSUC n|t/\|s0,1|n|]|tx + y|]|n|s1,3|[h1|t/\|tSUC n|tbb|]|[h1|[h0|[H0|n|[o0|[o3|s1,2|s1,2|t==>|tbb|s1,1|s1,0|]|t==>|s1,0|s1,3|n|[b0|s1,1|[v1|s1,3|tbb|tccc|s2,0|s0,3|t)|]|[h3|t)|s1,3|]|tgg|[v1|tdddd|s0,1|s2,2|]|]|]|s2,1|s0,2|]|[b3|t)|[H3|s0,3|tbb|]|thhhhhhhhhhhhhhhh|]|t(|]|thhhhhhhhhhhhhhhh|]|s2,3|s1,3|t)
  #|40;100;t!x.|s0,2|t)|[h2|[h2|s1,1|[H1|teeeeeeee|s2,3|]|[b4|tbb|s0,0|t!x.|s1,0|n|]|[h0|s1,0|]|s1,2|]|t/\|tdddd|]|s1,2|tf|s1,0|t(|s2,3|t!x.|tbb|t/\|t(

///|
fn run(margin : Int32, max_boxes : Int32, doc : String) -> String raise {
  let buf = StringBuilder()
  let fmt = @pp.formatter_of_buffer(buf)
  fmt.set_max_boxes(max_boxes)
  fmt.set_margin(margin)
  for op in doc.split("|") {
    let op = op.to_owned()
    if op == "" {
      continue
    }
    match op[0] {
      '[' => {
        let n = @string.parse_int(op[2:])
        match op[1] {
          'h' => fmt.open_hbox()
          'v' => fmt.open_vbox(n)
          'H' => fmt.open_hvbox(n)
          'o' => fmt.open_hovbox(n)
          _ => fmt.open_box(n)
        }
      }
      ']' => fmt.close_box()
      's' => {
        let parts = op[1:].split(",").collect()
        fmt.print_break(
          @string.parse_int(parts[0]),
          @string.parse_int(parts[1]),
        )
      }
      'n' => fmt.force_newline()
      't' => fmt.print_string(op[1:].to_owned())
      _ => fail("bad op " + op)
    }
  }
  fmt.print_flush()
  buf.to_string()
}

///|
priv struct Log {
  buf : StringBuilder
}

///|
test "Format engine matches OCaml's Format" {
  let log = { buf: StringBuilder(), }
  let mut i = 0
  for line in cases.split("\n") {
    let parts = line.split(";").collect()
    let out = run(
      @string.parse_int(parts[0]),
      @string.parse_int(parts[1]),
      parts[2].to_owned(),
    )
    log.buf.write_string("case " + i.to_string() + "\n")
    for l in out.split("\n") {
      log.buf.write_string("|" + l.to_owned() + "|\n")
    }
    i += 1
  }
  inspect(
    log.buf.to_string(),
    content=(
      #|case 0
      #||==>ggSUC n|
      #||          hhhhhhhhhhhhhhhh|
      #||          a  |
      #||          gg/\eeeeeeee|
      #||          |
      #||                (f|
      #||          SUC n(   |
      #||           |
      #||          |
      #||          (!x.|
      #||          |
      #||           |
      #|| /\x + yeeeeeeee/\dddd|
      #||    !x.)(|
      #||          fhhhhhhhhhhhhhhhh(x + y/\==>|
      #||   |
      #|| |
      #|case 1
      #||bb|
      #|||
      #|| ..ccc|
      #||     hhhhhhhhhhhhhhhhgg|
      #||  |
      #||  x + y|
      #||/\!x....|
      #||..==>a(.|
      #||...x + y|
      #||   ax + y|
      #||   bbafdddd|
      #|case 2
      #|||
      #||     hhhhhhhhhhhhhhhh|
      #||                         |
      #||                             a!x.cccddddSUC n|
      #||bbccc     gg bbeeeeeeee==>dddd|
      #||SUC n  eeeeeeeea  bbx + ybbx + y|
      #||                            aSUC n(x + y|
      #||  ==>)hhhhhhhhhhhhhhhh|
      #||            ()SUC n)f  adddda  )|
      #|||
      #||    ddddccc|
      #||                eeeeeeeebbx + y !x.dddd!x.==>/\)ccc|
      #||                 (/\gg/\bb|
      #||                      a==>|
      #||                        (  ==>eeeeeeeebbccc|
      #||                       |
      #|case 3
      #||eeeeeeeehhhhhhhhhhhhhhhheeeeeeee|
      #||                           cccccc |
      #||                          |
      #||                           !x.f|
      #||            eeeeeeeeSUC n|
      #||               x + y/\dddd     |
      #||                            !x.hhhhhhhhhhhhhhhh|
      #||                              bb|
      #||                              fx + y(   (|
      #||                              eeeeeeee dddd|
      #||                              ddddeeeeeeee (a|
      #||                              ==>|
      #||                              /\|
      #||                              |
      #||                              a|
      #||                              |
      #||                              /\|
      #||                              a!x.ccc!x.  |
      #||                              x + ya|
      #||                              bb|
      #||                              eeeeeeee|
      #||                              /\|
      #||                              f)ccc cccx + y|
      #||                               ()x + y!x.|
      #||                              )SUC n  |
      #||                              |
      #||                              /\|
      #||                              gg|
      #||                              eeeeeeee|
      #|||
      #||   /\|
      #||   )eeeeeeee(|
      #|case 4
      #||.eeeeeeeea|
      #||    eeeeeeee.. ==>a|
      #||  ccc/\..|
      #||          x + y(|
      #||SUC n|
      #||  hhhhhhhhhhhhhhhh|
      #|case 5
      #||(  x + y|
      #||    x + ybb  /\ )bbggccc/\cccf|
      #||     |
      #||     f|
      #||     bb|
      #||     !x.|
      #||     !x.|
      #||     ff!x.ddddgg|
      #||        |
      #||        |
      #||     x + y|
      #||     |
      #||     eeeeeeee|
      #||     ccc|
      #||     aa!x.SUC n/\|
      #||       ==> |
      #||     fccc|
      #||hhhhhhhhhhhhhhhhgg|
      #||     )/\(|
      #||     SUC nhhhhhhhhhhhhhhhh|
      #|| |
      #||   ==>|
      #||     ==>|
      #||     hhhhhhhhhhhhhhhhggeeeeeeeef|
      #|||
      #||    |
      #||    f|
      #||    ccc|
      #||    dddd|
      #||     !x.|
      #||     gg|
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     a |
      #||     |
      #||     x + y!x.|
      #|||
      #||     bb(SUC n!x.|
      #||  ccc|
      #|| (==>bb|
      #||   |
      #|case 6
      #||x + yx + y  |
      #||gg))  !x.|
      #||..!x..gg |
      #|| ddddddddccc(.x + y  !x..)|
      #|case 7
      #||dddddddd|
      #||  |
      #||     fbb==>==>|
      #||      /\x + y|
      #||!x.  ==>ax + y|
      #|||
      #||        a ..bb x + y|
      #||    !x.x + y  |
      #||      ccc feeeeeeee/\|
      #|||
      #||   dddd|
      #||    .eeeeeeee.|
      #||hhhhhhhhhhhhhhhh)bbeeeeeeee   ==>|
      #|case 8
      #||/\ f  f|
      #||fcccx + y fx + y |
      #||  dddd|
      #||bb(dddd(ccchhhhhhhhhhhhhhhh|
      #||     bbeeeeeeee|
      #||     ... |
      #||     |
      #||     /\hhhhhhhhhhhhhhhh|
      #||       dddd|
      #||ff  |
      #||     |
      #||  hhhhhhhhhhhhhhhh|
      #|case 9
      #|||
      #||   cccSUC nggccc|
      #||ddddhhhhhhhhhhhhhhhh|
      #||    |
      #||    gg==>SUC n|
      #||  x + y|
      #||  dddd|
      #||     hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||     .|
      #||  .|
      #||     !x..x + y|
      #||     |
      #||  x + ya.|
      #||     ...|
      #||     ..SUC ngg|
      #||     . a.ggccc|
      #||     a|
      #||     |
      #||     (SUC n|
      #|||
      #||  /\|
      #||     |
      #||     )!x.eeeeeeeebb==>|
      #|| /\   |
      #||   |
      #|case 10
      #||/\ hhhhhhhhhhhhhhhh |
      #|| eeeeeeeegg!x.SUC nccc|
      #||   gg|
      #||   |
      #|case 11
      #||ccc.|
      #||     gg|
      #||.af|
      #||  eeeeeeee!x.|
      #||  /\|
      #||!x.a==>!x.==>|
      #||     .|
      #||gg |
      #|case 12
      #||fa|
      #||    /\|
      #||     eeeeeeee|
      #||     .|
      #||     . eeeeeeeeccc|
      #||bb==>...|
      #||  |
      #||   |
      #||   |
      #|||
      #||    )gg|
      #||hhhhhhhhhhhhhhhhccc|
      #|||
      #||  eeeeeeee|
      #||     |
      #|||
      #|case 13
      #||gg(a|
      #||     dddd|
      #|| af|
      #|| dddddddd(SUC na|
      #||  |
      #||  gg)     ccc|
      #||   |
      #|case 14
      #||SUC na|
      #||           eeeeeeeebbSUC n|
      #||                        eeeeeeeef|
      #||                       )/\)f|
      #||             eeeeeeeecccdddda|
      #||         |
      #||      SUC n ggccca|
      #||   ddddSUC nbba/\  gg|
      #||                        (  gg  ccc)dddd |
      #||                         |
      #||                              |
      #||                              gggg|
      #||                              ddddf|
      #||                           bb|
      #||                              /\  bb==>cccdddd==>|
      #||                               (hhhhhhhhhhhhhhhh/\|
      #||                              ddddggf|
      #||                              ==>(|
      #||                               eeeeeeee|
      #||                               f |
      #||                                gg|
      #||                              ccc dddd|
      #||                              !x.|
      #||                              SUC nSUC n|
      #||                              a|
      #||                              eeeeeeee|
      #||                              SUC n|
      #||                               hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                              |
      #||                              x + y|
      #||                              SUC n |
      #||                              !x.cccddddSUC n|
      #||                              gg  |
      #||                              SUC n|
      #||                              |
      #||                              gga()eeeeeeee|
      #||                              ddddx + ygga|
      #||                              /\|
      #||                              )  eeeeeeee   gg   bbSUC nccc|
      #||                              /\  |
      #||                              /\  |
      #||                              bb!x.|
      #||                              gg|
      #||                              x + y(|
      #||                              aeeeeeeeeeeeeeeee|
      #||                              ( /\|
      #||                              |
      #||                              bbabb  )/\SUC n|
      #||                              ==>==>f(|
      #||                              gg(|
      #|||
      #||   |
      #|case 15
      #||f|
      #||SUC n)) ccc==>|
      #||f|
      #||  !x.bbggeeeeeeee|
      #|| ggfx + y|
      #||       SUC n)|
      #||        .  .)gg|
      #||   ccc|
      #|case 16
      #||==>!x.==>ddddggdddd|
      #||                ccca!x.ccca ==>/\SUC n|
      #||a|
      #||   gg/\)  ccc|
      #||          gggga  bbhhhhhhhhhhhhhhhh|
      #||                         |
      #||                      |
      #||                       |
      #||                        !x. hhhhhhhhhhhhhhhhdddd==> dddd!x.|
      #||                                                       )dddd!x.|
      #||                                                                bb|
      #||                                                                    |
      #||                                                                    |
      #||                                                                    |
      #||                                                                    |
      #||                                                                    |
      #||                                                                    f|
      #||                                                                    )|
      #||                                                                    SUC n/\|
      #||                                                         dddd     (fa|
      #||                                                     bbfx + yx + ySUC n!x./\|
      #||                                                                    ==>|
      #||                                                                    f|
      #||                                                                    SUC nhhhhhhhhhhhhhhhh|
      #||                                                                    ==>|
      #||                                                                    !x.|
      #||                                                                    f bb|
      #||                                                                    |
      #||                                                                    |
      #||                                                                    |
      #||                                                                    fa)f|
      #||   |
      #|case 17
      #||(SUC nhhhhhhhhhhhhhhhhSUC nx + ygg)==>f)!x.((SUC n    dddd(|
      #||        hhhhhhhhhhhhhhhhaaccc)SUC n|
      #||                                        a   )x + y  hhhhhhhhhhhhhhhh  (  !x.|
      #||==>) x + y|
      #|case 18
      #||==> |
      #||   ccc==>bb/\|
      #||            eeeeeeee /\|
      #||          x + ydddd|
      #||            cccSUC nhhhhhhhhhhhhhhhh  ==>|
      #||          !x.|
      #||          dddd a)x + y|
      #||           ff  x + y SUC n|
      #|| |
      #||   eeeeeeee|
      #|| bb|
      #|| x + ydddd==> |
      #||  |
      #|case 19
      #||fSUC n!x.hhhhhhhhhhhhhhhh|
      #||   fgg|
      #|||
      #||  bb|
      #||      )x + y/\|
      #||  hhhhhhhhhhhhhhhh|
      #||(  |
      #||     gg|
      #||  dddd|
      #||  f)|
      #||     dddd|
      #||     |
      #||     ccc!x.f|
      #||     |
      #||     ccc!x.!x.aSUC n(|
      #||!x.dddd|
      #||   ccc|
      #||     SUC n|
      #||     bb|
      #||     dddd|
      #||     |
      #||     bbeeeeeeee|
      #||     gg/\hhhhhhhhhhhhhhhhdddd|
      #||      |
      #||     accc hhhhhhhhhhhhhhhh|
      #||     x + y|
      #||   |
      #|| )f|
      #||  x + y|
      #||f|
      #|| (ggx + yhhhhhhhhhhhhhhhh|
      #|| !x.eeeeeeee|
      #|| |
      #||     !x.|
      #||    ==>|
      #||      /\x + y|
      #||     ccc!x.f)|
      #||      !x.gg)ccc|
      #|||
      #|| SUC n|
      #||     x + ybb|
      #||     |
      #||     ==>a|
      #|| ==> |
      #||     |
      #||     |
      #||     gg x + y==>SUC n|
      #||       x + y!x.|
      #||    eeeeeeee)|
      #|| ccc|
      #|| x + y|
      #||   (|
      #||     x + y|
      #||     |
      #||   !x.!x.|
      #||      |
      #||ccc|
      #|| |
      #|case 20
      #|||
      #||f/\fgg(  |
      #||        /\ ) fbb(hhhhhhhhhhhhhhhhddddbb    x + y   (( |
      #||                                                        f  x + yf f bb    ==>|
      #|| ax + yf)hhhhhhhhhhhhhhhh==> ==> a |
      #||                                        dddd|
      #||                                           |
      #||                                           ==>a     )eeeeeeee==>eeeeeeee|
      #||                                                                    |
      #||                                                                    |
      #||                                                               |
      #||     x + yggSUC n/\/\SUC n|
      #||                            (x + y(/\  x + ybbSUC n)SUC nggbb  SUC nbb|
      #||                          hhhhhhhhhhhhhhhhccceeeeeeee)|
      #||                                                         |
      #||                                                         SUC n|
      #||                                                          ==>SUC nx + y|
      #||                          f(dddd SUC n  bb(x + y|
      #||                                          eeeeeeeedddd!x.dddd|
      #|| |
      #||   hhhhhhhhhhhhhhhhx + y) hhhhhhhhhhhhhhhheeeeeeee|
      #||                                                    ggf|
      #||                                                      ccc x + ySUC nSUC n|
      #||    |
      #||         ccc|
      #||      |
      #||      |
      #||            cccSUC n(|
      #||                     !x.  x + ycccdddd|
      #|case 21
      #|||
      #||ddddbb==>hhhhhhhhhhhhhhhhx + yeeeeeeee==>  cccccc|
      #||                                             |
      #||                                           ==>ccc  eeeeeeeedddd|
      #||                                                    f|
      #||                                                   aeeeeeeee|
      #||                                                    /\SUC na|
      #||                                                          SUC n (  x + y==>eeeeeeee/\==>)|
      #||                                                            eeeeeeee fgg|
      #||                                                          ggcccx + y|
      #||                                                                    fccc|
      #||                                                              ccc|
      #||                                                            |
      #||                                                           SUC n|
      #||                                                            hhhhhhhhhhhhhhhh|
      #||   bbcccx + ya/\   bb  |
      #||                           eeeeeeee|
      #||                         dddd==>ddddccc dddda!x.|
      #||                                                 |
      #||                                                 bb/\ fhhhhhhhhhhhhhhhhfccc|
      #||                                                 x + yx + y x + y|
      #||   ccc(ggddddfbbeeeeeeee|
      #|case 22
      #|||
      #||(cccf fSUC n|
      #||  gg |
      #||     |
      #||     )hhhhhhhhhhhhhhhh|
      #||     !x.SUC n)|
      #||     dddd|
      #||     !x.  |
      #||     |
      #||     /\/\eeeeeeee)!x.x + y|
      #||  |
      #||    x + y|
      #||     eeeeeeee|
      #||         |
      #||      x + yhhhhhhhhhhhhhhhh|
      #||  |
      #||     ccc)==>eeeeeeee|
      #||     !x.(ccc)|
      #||     dddd|
      #||     ==>bb  bb SUC n|
      #||/\bbccc|
      #||     /\|
      #||   cccSUC n|
      #||bb|
      #||  |
      #||    dddddddddddd/\|
      #||  ccca)|
      #||       ffSUC n|
      #||     x + yx + y|
      #||     /\eeeeeeee( ggggcccbbbb|
      #|case 23
      #||ddddgg|
      #|| gg|
      #||      |
      #||        cccddddf   |
      #||                  ccc|
      #||        ==>eeeeeeee ==> /\|
      #||               a|
      #||                 |
      #||                    |
      #||                  /\|
      #||                |
      #||                    )dddd|
      #||       |
      #||      gg/\  x + ySUC n|
      #||gg)!x.|
      #||   gg==>/\==>eeeeeeee!x./\/\|
      #||                 bbSUC n gg bb==>|
      #||                    )(x + y|
      #||    ()eeeeeeee|
      #||               !x.dddd(|
      #||               ddddgg|
      #||                 eeeeeeee|
      #||                       |
      #||                     )dddd|
      #||       cccf==>|
      #|||
      #|case 24
      #||cccgg /\ccc bb|
      #||               )a)!x../\|
      #||a|
      #|case 25
      #||f  hhhhhhhhhhhhhhhhx + y|
      #||                              eeeeeeee  x + y/\ )  f  |
      #||   /\|
      #|case 26
      #|||
      #||   ddddax + y ddddSUC n==>ddddccc SUC nx + y|
      #||     aeeeeeeee    ) (ggeeeeeeeebbggccc|
      #||          /\x + y|
      #||            gghhhhhhhhhhhhhhhhfSUC n==>(|
      #||         /\  )dddd  bbccc==>==>!x.|
      #|| hhhhhhhhhhhhhhhh|
      #|case 27
      #||ccc(!x.gg|
      #||     ggx + y)|
      #||     |
      #||     |
      #||     dddd( (!x.!x.eeeeeeeebb|
      #||     dddd|
      #||     |
      #||     dddd(SUC ngghhhhhhhhhhhhhhhh|
      #||ccceeeeeeeegg |
      #||x + y)|
      #||f|
      #|| a gg!x./\dddd|
      #||  |
      #|case 28
      #|||
      #||   )x + yf |
      #||          eeeeeeee|
      #||          |
      #||            ccc)abbax + y|
      #||      ggbb==>|
      #||     )!x.|
      #||hhhhhhhhhhhhhhhh|
      #||ccc ==>gg|
      #||  eeeeeeeeccchhhhhhhhhhhhhhhh|
      #||          |
      #||          |
      #||           )gg==>aeeeeeeee|
      #||          |
      #||            (feeeeeeee|
      #||            fx + y)|
      #||          SUC n|
      #||            cccf|
      #||   |
      #||    |
      #||       fhhhhhhhhhhhhhhhh|
      #||   |
      #||f(==>|
      #|||
      #|case 29
      #||hhhhhhhhhhhhhhhh  |
      #||  eeeeeeee(|
      #||..)bbSUC n ..x + y)|
      #|| )..a==>|
      #||==>|
      #|case 30
      #||.a.hhhhhhhhhhhhhhhh|
      #|| |
      #||a  bb.hhhhhhhhhhhhhhhh  |
      #|| |
      #||     .|
      #||  /\.==>bb(eeeeeeeedddd|
      #|| SUC na  ...f.|
      #||fhhhhhhhhhhhhhhhhSUC n|
      #||      |
      #|||
      #|case 31
      #||fhhhhhhhhhhhhhhhhdddd|
      #||      ==>)(/\ f|
      #||                   eeeeeeeeSUC n  bbeeeeeeee|
      #||                                            SUC n/\f|
      #||                                                          eeeeeeeebb/\==>|
      #|| ccc eeeeeeee|
      #|| f f/\==>)SUC nhhhhhhhhhhhhhhhh!x.)    |
      #||    |
      #||      f)ccc) x + y  )x + y accc ggeeeeeeee ggeeeeeeee hhhhhhhhhhhhhhhha|
      #||ccc   f SUC n==>)/\f|
      #||                      hhhhhhhhhhhhhhhh|
      #||                                         eeeeeeee|
      #||                                      ==>ccc|
      #||gg|
      #||   |
      #|case 32
      #||ccc|
      #||==>dddd|
      #||hhhhhhhhhhhhhhhhccc|
      #||.|
      #||     .f|
      #||gghhhhhhhhhhhhhhhh....|
      #||x + yx + y|
      #||     )  )gg|
      #|| ccc/\.|
      #||   |
      #|case 33
      #||ddddbbgggghhhhhhhhhhhhhhhhgg|
      #||                                 hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                                                  hhhhhhhhhhhhhhhh|
      #||                                                   ccc)|
      #||                                                            dddd|
      #||                                                            f a !x. !x.|
      #||   cccbb/\ x + yfSUC n   |
      #||                          bbf eeeeeeee  )(/\ |
      #||   f( a f  )bb|
      #||               |
      #||                |
      #||                ==>|
      #||                ggccc !x.bb(|
      #||                               |
      #||                            ==>fccc|
      #||                                   x + y|
      #||                  |
      #|case 34
      #||af|
      #||    fccc(|
      #||     |
      #||     |
      #||     |
      #||     !x.|
      #||     gg))x + y)a   |
      #||      SUC n|
      #||       f|
      #||     (|
      #||      |
      #||     |
      #||     |
      #||      ==>|
      #||     |
      #||     hhhhhhhhhhhhhhhh!x.|
      #||     |
      #||     |
      #||     |
      #||     |
      #||     !x.!x.|
      #||     ggdddd|
      #||     /\|
      #||     (|
      #||    (!x.) |
      #||   SUC n)|
      #||   cccf|
      #||!x.f==>eeeeeeee|
      #|| x + y|
      #|case 35
      #|| eeeeeeee|
      #|||
      #||bbx + yddddgg|
      #||            bbhhhhhhhhhhhhhhhheeeeeeee  f)SUC n|
      #||                                            ==>SUC nx + y hhhhhhhhhhhhhhhh |
      #||  hhhhhhhhhhhhhhhh x + y|
      #||   x + y|
      #|case 36
      #||hhhhhhhhhhhhhhhheeeeeeeex + ya/\|
      #||                   dddd|
      #||                           hhhhhhhhhhhhhhhh/\|
      #||                                            SUC n  dddd x + ybb (   dddd |
      #||                                                                    |
      #||                                                                    )|
      #||                                               (ax + yf  hhhhhhhhhhhhhhhh ggbb|
      #||                                                            )|
      #||                                                               !x.|
      #||                                                        |
      #||                                                        eeeeeeeebb gga( !x.|
      #|| |
      #||  hhhhhhhhhhhhhhhh==>f|
      #||gg|
      #|case 37
      #|| .SUC n|
      #||        |
      #||         .gggg|
      #||       (. .f|
      #||./\/\. )  ddddbb/\|
      #||  . dddd). ccc.|
      #||hhhhhhhhhhhhhhhhahhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #|case 38
      #|||
      #||  dddd|
      #||  ==>.ccc.  gg!x.dddddddd|
      #||          ccc==>SUC n|
      #||/\agg).... /\|
      #||    x + y!x.gg|
      #||a/\fbbhhhhhhhhhhhhhhhh==>|
      #||     ..|
      #||          hhhhhhhhhhhhhhhhf.|
      #||     .../\!x.a|
      #||eeeeeeeehhhhhhhhhhhhhhhh|
      #||x + y!x.|
      #||          |
      #||          hhhhhhhhhhhhhhhhaeeeeeeee|
      #||           |
      #|||
      #|| |
      #|case 39
      #||fdddd  .)  SUC n|
      #||       abbf/\dddd  ()) SUC n !x.  bbccc|
      #||   f/\..ccc ..  bb|
      #||                f|
      #|case 40
      #||cccx + ySUC n )eeeeeeee./\.x + ySUC n )a f  /\|
      #|||
      #||  |
      #|case 41
      #||dddd|
      #||ccc |
      #||     bb(/\hhhhhhhhhhhhhhhhSUC n|
      #||   dddd bb/\|
      #||==> SUC n(|
      #||           |
      #||          bbggSUC n|
      #||          ccc|
      #||          !x.|
      #||          |
      #||          |
      #||           f==>(|
      #||   hhhhhhhhhhhhhhhh|
      #||   x + y /\a|
      #||       ==>==>|
      #||      ==> ccc  (  |
      #||       a  )/\  bbaSUC n|
      #||     |
      #||      |
      #||      |
      #||       !x.))|
      #||      )|
      #||     |
      #||   !x. |
      #||  |
      #||        SUC n|
      #||  SUC n|
      #|| hhhhhhhhhhhhhhhh|
      #|||
      #||     |
      #||     dddd|
      #||          |
      #||          |
      #||          eeeeeeee|
      #||          !x./\|
      #|case 42
      #||a|
      #|| (bb)|
      #||     bbSUC n|
      #||     !x.!x.f|
      #||     |
      #||     eeeeeeeex + y|
      #||     |
      #||     |
      #||     |
      #||     |
      #||     af|
      #||     |
      #||     (eeeeeeee|
      #||       |
      #||     a|
      #||     f|
      #||     SUC nSUC n |
      #||       hhhhhhhhhhhhhhhh==>|
      #||     |
      #||      (!x.)x + yhhhhhhhhhhhhhhhh/\/\a|
      #||     !x.==>hhhhhhhhhhhhhhhh|
      #||     |
      #||     bb!x.|
      #||     ==>|
      #||      bb|
      #||     SUC n|
      #||     |
      #||     !x.bb(  x + y|
      #||     bbdddd/\|
      #||     |
      #||     ==>|
      #||     afaeeeeeeee==>|
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     ==>a/\|
      #||     !x.|
      #||     ( ==>gg|
      #||x + y   !x.|
      #||     |
      #||     bbhhhhhhhhhhhhhhhh|
      #||     ==>ccc|
      #||     eeeeeeee|
      #||     )|
      #||     gg==>SUC n|
      #||     (a|
      #||     )|
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     eeeeeeee|
      #||     |
      #||     SUC nSUC n|
      #||     ==>|
      #||     )(|
      #||     ==>aSUC n|
      #|||
      #||  |
      #||  a|
      #|| |
      #|case 43
      #|| bb. .  |
      #||( . ggf( |
      #||   gg==>  |
      #||     bb|
      #||     .. .eeeeeeee  |
      #||     a==>|
      #||     ==>|
      #||     |
      #||   x + y|
      #|| bbdddd|
      #||eeeeeeee|
      #||ccc/\ccc|
      #||     .|
      #||     eeeeeeee(|
      #|| |
      #|| !x.|
      #||!x. SUC n|
      #||    bb|
      #|||
      #|case 44
      #||!x.)|
      #||  eeeeeeeebb|
      #||      |
      #||     |
      #||     hhhhhhhhhhhhhhhh.(|
      #||     gg ccc==>|
      #||bb .(.|
      #||   eeeeeeee |
      #||     cccx + yhhhhhhhhhhhhhhhh|
      #||     ((a.hhhhhhhhhhhhhhhhx + ybb|
      #||  bb |
      #||   |
      #||     a|
      #||       !x.|
      #||      ccceeeeeeeeeeeeeeeebb|
      #||     (f.   |
      #||  a|
      #||    hhhhhhhhhhhhhhhhSUC ndddd|
      #|case 45
      #|||
      #||   !x.( x + yhhhhhhhhhhhhhhhh)!x. |
      #||                              ccc a|
      #||==>ff ccc)dddddddd  bbx + y|
      #||gg|
      #|||
      #|case 46
      #||/\SUC n(gg /\ eeeeeeeeSUC n/\|
      #||hhhhhhhhhhhhhhhh|
      #|case 47
      #|||
      #||/\==>(|
      #||     /\|
      #||     /\|
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     ggaf ddddeeeeeeee(a|
      #||     a|
      #||     hhhhhhhhhhhhhhhhx + y|
      #||     gggg|
      #||       bbddddhhhhhhhhhhhhhhhh|
      #||      !x.SUC nx + y|
      #||ccc|
      #|| |
      #|||
      #|case 48
      #||   bbagg.|
      #||        .   |
      #||(  gg/\|
      #||       ccc==>|
      #||   dddd|
      #|case 49
      #||/\aSUC n)==>   SUC n  x + y==>SUC n|
      #||   ((af|
      #|case 50
      #||gg  /\aSUC nhhhhhhhhhhhhhhhheeeeeeeef eeeeeeee/\|
      #||                                                 |
      #||                                              !x.)|
      #||        eeeeeeeex + y!x. ccc/\hhhhhhhhhhhhhhhhSUC n|
      #||                  SUC n (dddd!x.==>)dddd /\dddd==>ggx + y|
      #||                  ==>a |
      #||    bbbb(SUC ngg    hhhhhhhhhhhhhhhh )(  x + y==>hhhhhhhhhhhhhhhh  x + yeeeeeeeex + y(|
      #||                                                                    /\|
      #||                                             gggg dddd==>  ddddgg ccc|
      #||                                          eeeeeeeegg|
      #||                                               |
      #||                                            ) ( dddd==>f!x.)|
      #||a(|
      #|| |
      #|case 51
      #||dddd|
      #||   |
      #||   cccccc.)bbhhhhhhhhhhhhhhhhggdddd...SUC nbb(a|
      #|case 52
      #||fgghhhhhhhhhhhhhhhhccc    |
      #|| |
      #|case 53
      #|||
      #||    x + y(eeeeeeeehhhhhhhhhhhhhhhhgg|
      #||                                    ==>==>hhhhhhhhhhhhhhhh|
      #||                                                ccchhhhhhhhhhhhhhhh   x + y  ccc|
      #||                                              |
      #||                                                   (==>f|
      #||                                                        ==>SUC nhhhhhhhhhhhhhhhh(|
      #||                                                 SUC n!x.!x.bb|
      #||                                    )f!x.cccSUC nddddhhhhhhhhhhhhhhhhgg|
      #||  !x.bb  ==> |
      #||                !x.|
      #||                 f==>gg|
      #||   |
      #|case 54
      #||(|
      #|| x + yx + ydddd)SUC ncccx + y|
      #||        ggggeeeeeeee!x. ()ddddSUC n)|
      #||   !x..  !x./\|
      #|||
      #|case 55
      #||     )|
      #||dddd.gg  .bbSUC nahhhhhhhhhhhhhhhh(x + ya.x + y.|
      #||dddd.x + yfa|
      #|| ../\ |
      #||          |
      #||          |
      #||          .ccc.|
      #|case 56
      #|||
      #||  fggcccgg|
      #||        (afdddd==>  (|
      #||   |
      #||       ggfSUC n|
      #||      |
      #||     |
      #||     ccc)==>|
      #||  )!x.|
      #||  |
      #||   |
      #||     !x. |
      #||      x + y    hhhhhhhhhhhhhhhh|
      #||      SUC n|
      #||          |
      #||         |
      #||                 )|
      #||      gg  |
      #||            SUC n|
      #||     eeeeeeeegg|
      #||      !x.ccc(==>!x.|
      #||  gg)|
      #||==>|
      #||      ==>SUC n|
      #||          ddddbbf|
      #||          ccc  |
      #||      |
      #||        |
      #||      |
      #||      |
      #||   SUC n|
      #||         /\bb|
      #||         bbgg|
      #||         /\!x.|
      #||          |
      #||          |
      #||          ccc|
      #||          /\|
      #||            gg|
      #||          SUC n|
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||           ==>|
      #||          (ggbb|
      #||             )  |
      #||          |
      #||          ==>|
      #||          (ggdddd)x + yf|
      #|case 57
      #||eeeeeeee!x.==>a|
      #||                ccc   accc|
      #||                    SUC n|
      #||                          |
      #|| |
      #||       eeeeeeee  gg|
      #||                       x + y( )eeeeeeee feeeeeeee/\fSUC nccchhhhhhhhhhhhhhhh |
      #|||
      #|||
      #||   ggbb|
      #||     ) SUC n ccc|
      #||                     )/\)|
      #||                            x + ya  fccc  f |
      #||SUC nx + y/\a|
      #|case 58
      #||/\cccgg   SUC n/\x + ygg.a..|
      #||                bbSUC n!x.|
      #||                            /\|
      #||                          ..SUC n  ( !x.bb|
      #||                .)  /\/\.hhhhhhhhhhhhhhhh|
      #||                     )|
      #||==>(dddd)(|
      #|case 59
      #||SUC n==>  hhhhhhhhhhhhhhhh|
      #|| bb|
      #|| |
      #||  (|
      #|case 60
      #|||
      #||  bbSUC n(aSUC nddddbbeeeeeeeea/\x + yccc/\dddd|
      #||                                                 cccafddddSUC n     !x.|
      #||hhhhhhhhhhhhhhhhSUC n)hhhhhhhhhhhhhhhhf|
      #|case 61
      #|| ddddccc|
      #||bb|
      #||    aSUC nx + y|
      #||ccc|
      #|| eeeeeeeedddd|
      #|case 62
      #||!x.!x.gg|
      #||   ffdddd|
      #||          cccx + y|
      #||          dddda|
      #||          ==>)/\(f|
      #||           a|
      #||          |
      #||aeeeeeeee/\hhhhhhhhhhhhhhhhddddSUC n|
      #||)x + y|
      #||          f|
      #||           ==>  |
      #||          eeeeeeee|
      #||          fbbx + y|
      #||eeeeeeee|
      #||          )|
      #||          |
      #||          |
      #||          !x.)|
      #||          /\==>bb|
      #||          |
      #||          |
      #||          dddd|
      #|case 63
      #||ggdddd|
      #||          (x + y/\hhhhhhhhhhhhhhhh|
      #||           !x.(x + ybb|
      #||            bb ccc /\x + yccchhhhhhhhhhhhhhhhcccSUC n|
      #||        /\|
      #||              |
      #||              |
      #||                ==>)ccc|
      #||                     SUC n|
      #||                    fddddhhhhhhhhhhhhhhhhggeeeeeeee|
      #|||
      #||   dddd==>SUC n!x.hhhhhhhhhhhhhhhh|
      #||                ccc (eeeeeeee|
      #||                )|
      #||                   bb a|
      #||   hhhhhhhhhhhhhhhhfgg|
      #||                    SUC n |
      #||   |
      #||         ddddbb|
      #||         !x.|
      #||        /\/\hhhhhhhhhhhhhhhh( f|
      #||          gg( bb ==>==> |
      #||                     dddd    |
      #||                     |
      #||                    ggbb|
      #||                    !x.hhhhhhhhhhhhhhhh)!x.|
      #||                    |
      #||                    |
      #||                    |
      #||                    bb|
      #||                    f|
      #||                    a)|
      #||                    x + yggbb|
      #||                    bb)|
      #||                    gg  |
      #||   hhhhhhhhhhhhhhhhx + yeeeeeeee|
      #||    |
      #||    gg  !x.   |
      #||                    /\ f|
      #||      bbSUC n!x.|
      #|| |
      #|case 64
      #||/\/\|
      #||  eeeeeeeehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #|||
      #||      bb(bb/\    gg a|
      #||                    x + y|
      #||                    |
      #||                    |
      #||                    |
      #||               |
      #||                ( |
      #||                  |
      #||                x + y|
      #||                  !x.  )abbccc|
      #||         |
      #||        |
      #||     hhhhhhhhhhhhhhhh(|
      #||     f|
      #||        |
      #||            |
      #||               x + yx + ydddd|
      #||                    |
      #||                  (==>|
      #||           )|
      #||               |
      #||                 |
      #||                 SUC nfa|
      #||     |
      #||     dddd|
      #||        gg==> x + y==>  |
      #||       eeeeeeee!x.==>|
      #||  aggx + y |
      #||        (x + ydddd==>|
      #||  |
      #|case 65
      #|| SUC ngg   a(|
      #||  aggaddddggdddd|
      #||                a gg/\x + ybb|
      #||                           a|
      #||                x + yf|
      #||   |
      #||          ccc!x.)|
      #||       |
      #||       f|
      #||              )(ddddgg==>|
      #||                           )bb|
      #||                              ==>/\gg(|
      #||                         |
      #||                         /\a|
      #||                             x + y|
      #||                              |
      #||                              ==>==>|
      #||                              bb|
      #||                    ()/\adddd|
      #||                              /\gg|
      #||                              ==>ccc|
      #||                              cccSUC n  bb  !x.|
      #||                              |
      #||                              a  eeeeeeee)hhhhhhhhhhhhhhhh==>|
      #||                               /\(dddd|
      #||                              bbhhhhhhhhhhhhhhhh|
      #||                              x + y|
      #||                              |
      #||                              f!x.hhhhhhhhhhhhhhhh|
      #||                              dddddddd|
      #||   SUC nafgg|
      #||            |
      #||            |
      #||              |
      #||                 |
      #||                 ==>|
      #||            eeeeeeeebb ccc==>|
      #||           ccc|
      #||  |
      #|case 66
      #||!x.   (  |
      #||   x + yeeeeeeee|
      #||!x.  |
      #|case 67
      #|| dddd(/\dddd|
      #|| a/\!x.cccx + ycccbb|
      #||                       hhhhhhhhhhhhhhhh|
      #||                    /\  |
      #||                     SUC n|
      #||                       gg|
      #||                     bb|
      #||                    !x.gg|
      #||                    |
      #||                    |
      #||                    (x + y|
      #||                    |
      #||                    |
      #||                    hhhhhhhhhhhhhhhh(|
      #||                    SUC n|
      #||                    abbfhhhhhhhhhhhhhhhh==>dddd!x.|
      #||      |
      #||            |
      #||                (  /\(|
      #||                    bb  /\|
      #||                    gg)aeeeeeeee|
      #||                    x + y!x. dddd|
      #||                     |
      #||                /\ bb  a|
      #||                   |
      #||                    |
      #||                    ccc|
      #||                   |
      #||                    hhhhhhhhhhhhhhhh|
      #||               a   hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                    eeeeeeee  ==>|
      #||                    f    |
      #||           eeeeeeee  |
      #|| hhhhhhhhhhhhhhhh)hhhhhhhhhhhhhhhhgg==>bb)|
      #||  )|
      #|case 68
      #|| af==>  ax + y|
      #||              |
      #||  !x..|
      #||      .|
      #||   x + y)SUC nhhhhhhhhhhhhhhhh|
      #||  bb(.  gghhhhhhhhhhhhhhhh|
      #||        hhhhhhhhhhhhhhhhSUC n|
      #||ccc)dddd. .eeeeeeee /\(|
      #||          |
      #||==>cccf..hhhhhhhhhhhhhhhh|
      #||   |
      #|||
      #|case 69
      #|||
      #||    ==>eeeeeeeeggbbx + y |
      #||     (  (/\/\(()gg   |
      #||                |
      #||                   bbbb|
      #||          !x.hhhhhhhhhhhhhhhhx + yf|
      #|| a==>!x.x + ya/\bb  |
      #|| bb==>|
      #||        |
      #||           |
      #||           |
      #||            |
      #||f==>|
      #||   f hhhhhhhhhhhhhhhh(|
      #||           ==>/\)f  !x.eeeeeeee|
      #||                     f!x.|
      #||                          |
      #|||
      #||   |
      #||ddddeeeeeeee|
      #|case 70
      #|| hhhhhhhhhhhhhhhhf|
      #||x + ybb==>eeeeeeeedddd|
      #||          eeeeeeee|
      #|||
      #||      )hhhhhhhhhhhhhhhh|
      #||          SUC n(|
      #||          x + y |
      #||          ==>f|
      #||          ddddbb|
      #||          |
      #||          )|
      #||          |
      #||          |
      #||          |
      #||          ==>(( |
      #||          a/\!x.|
      #||          ccc   bb|
      #||           eeeeeeee|
      #||    (|
      #||          cccccc/\|
      #||          dddd!x.|
      #||      gg      f!x.|
      #||          gg|
      #||          |
      #||          |
      #||              x + y(bb|
      #||      |
      #||      /\   |
      #||    )    |
      #||  |
      #|case 71
      #||.SUC n |
      #|| .f.eeeeeeeeSUC n|
      #||    SUC n|
      #|| ggdddd|
      #|| /\).a|
      #||   ..|
      #||    )|
      #|case 72
      #|| eeeeeeee)bb|
      #|| |
      #||      |
      #||             x + y  x + y)bb|
      #||          |
      #||          ==>!x.|
      #||          |
      #||          (eeeeeeee|
      #||            cccccc|
      #||          |
      #||          eeeeeeee)eeeeeeee|
      #||    ff )eeeeeeee/\ccc|
      #|||
      #|||
      #||a( |
      #|| |
      #|case 73
      #||  bb  bbeeeeeeeedddd  ccc|
      #||       ggx + y!x.(bbSUC ndddd!x.|
      #||  cccSUC nSUC n/\|
      #||eeeeeeeebb|
      #||  ccc  f|
      #||    )(|
      #||  )ggccc|
      #||      ) |
      #||        (|
      #||     |
      #||     f|
      #||     ccc!x.(f|
      #||   x + y|
      #||     eeeeeeee|
      #||     |
      #||     |
      #||     |
      #||       hhhhhhhhhhhhhhhh|
      #||         /\|
      #||     f eeeeeeee!x.|
      #||    ((ax + y|
      #||  !x.!x.|
      #||  |
      #||   |
      #||   cccfhhhhhhhhhhhhhhhh|
      #||     )gg|
      #||     dddd|
      #||      |
      #||     f|
      #||     hhhhhhhhhhhhhhhh|
      #||     |
      #||     x + y|
      #||      ) |
      #||hhhhhhhhhhhhhhhh|
      #||!x.a)eeeeeeeex + yggx + ybba|
      #|case 74
      #||f|
      #||ccc..|
      #||     ccc.|
      #||     hhhhhhhhhhhhhhhh|
      #||    |
      #||   SUC n!x.|
      #||   |
      #||      |
      #||   eeeeeeee|
      #|case 75
      #||SUC n... !x.   eeeeeeee|
      #||               SUC n|
      #||  hhhhhhhhhhhhhhhh|
      #|| )bbSUC n ccc!x..==>!x.bb|
      #|||
      #||   !x.ggccc|
      #|case 76
      #||cccaf!x.|
      #|| bb==>  /\|
      #||   )acccx + yggff|
      #|| |
      #||bb(!x.eeeeeeeehhhhhhhhhhhhhhhh|
      #||      hhhhhhhhhhhhhhhh|
      #||       ccc|
      #||          |
      #||          dddd|
      #||          !x.bb|
      #||          /\ dddd==>|
      #||      |
      #||          |
      #||          |
      #||          ccc/\|
      #||            )   |
      #||           |
      #||          SUC n|
      #||          bbbb  |
      #||       bbeeeeeeee|
      #|case 77
      #|||
      #|| eeeeeeeeeeeeeeee/\|
      #||   ccca!x.eeeeeeee./\|
      #||   /\gg..aSUC n|
      #||.  bb .==>bb|
      #|||
      #|case 78
      #||  |
      #||==>cccx + y|
      #||     ==> |
      #||f)ggf  )|
      #|||
      #||    |
      #||     f|
      #||   a|
      #||    f(!x.|
      #||    ==>eeeeeeee|
      #||hhhhhhhhhhhhhhhh|
      #||a(ccc |
      #||     |
      #||     |
      #||     x + ySUC n|
      #||     |
      #||     bb     |
      #||     |
      #||     bb |
      #||     /\SUC n|
      #||      (|
      #||(|
      #||     bbbb|
      #||      dddd|
      #||     ccc|
      #||      (  |
      #||          |
      #||     fx + ydddd)a|
      #||     x + y(f gg  |
      #||     ==>SUC ncccccc|
      #||gg) a f|
      #||        SUC n|
      #||  x + y|
      #||    bb!x.==>x + ybba|
      #||     !x.)==>!x.(ccc|
      #||        hhhhhhhhhhhhhhhh|
      #||    )hhhhhhhhhhhhhhhh|
      #||     dddd|
      #||       ccc!x.|
      #||     )SUC n|
      #||     |
      #||     fSUC na)|
      #||     |
      #||     |
      #||     |
      #||     dddd)|
      #||     (  |
      #||         |
      #||     |
      #||     (f|
      #||      |
      #||     |
      #||     |
      #||     hhhhhhhhhhhhhhhh dddd|
      #||      )f )f|
      #||    |
      #||   (dddda   ==>feeeeeeeex + y|
      #||     |
      #|| ggccc|
      #|case 79
      #||agg(bb(!x.==>dddd!x.SUC n)a|
      #||..  .|
      #|| bbggbba.hhhhhhhhhhhhhhhh|
      #|case 80
      #||  ==>/\==>.x + y.hhhhhhhhhhhhhhhh/\ bb)ccc)|
      #||                                           /\  fSUC n|
      #||  gg|
      #|case 81
      #||(==>/\==>   fa ccc|
      #||SUC na SUC nx + y...|
      #|||
      #||    bb..hhhhhhhhhhhhhhhh|
      #||     a  hhhhhhhhhhhhhhhh.eeeeeeee)ddddgg |
      #||   x + y/\gg/\bbbb|
      #||                        )f(|
      #||                 |
      #|case 82
      #||/\   (eeeeeeeefeeeeeeeedddd==>(!x. f|
      #||   ggfbbeeeeeeee eeeeeeeegg fhhhhhhhhhhhhhhhh a )  eeeeeeee ==>|
      #||                                                                  ccc|
      #||                                                                  /\ccc) ==>|
      #||                                                                  SUC n |
      #||                                                                  !x.==>|
      #||                                                                      |
      #||                                                                   |
      #||                                                                     x + y a|
      #||                                                                    |
      #||                                                                    SUC n|
      #||                                                                   fa|
      #||                                                                     |
      #||                                                                   hhhhhhhhhhhhhhhh|
      #||                                                                      |
      #||                                                                   |
      #||                                                                    |
      #||                                                                    |
      #||                                                                    x + ya|
      #||                                                                     |
      #||                                                                   eeeeeeeegg|
      #|case 83
      #||dddd )==> gggg( a SUC nx + y|
      #||                            |
      #||                                 |
      #||                                    |
      #||                                  |
      #||                                  |
      #||                                    |
      #||                                    /\|
      #||                                 x + yf)f x + y(|
      #||                                                  bbeeeeeeeegg|
      #||                                                        )    ( hhhhhhhhhhhhhhhh|
      #||                                                                 bbgg   x + yhhhhhhhhhhhhhhhh|
      #||  ==>/\|
      #||( !x. )SUC n|
      #|| )|
      #|case 84
      #||(|
      #||   eeeeeeeeSUC n|
      #||  (x + y   /\(a|
      #|case 85
      #||  eeeeeeeebb)x + y|
      #||              |
      #||              SUC nbb|
      #||                    bb|
      #||                    eeeeeeee |
      #|| |
      #||      hhhhhhhhhhhhhhhh|
      #||     x + y)     gg|
      #||                    ==>|
      #||        |
      #||         |
      #||        SUC n|
      #||             |
      #||             |
      #||                |
      #||             |
      #||  ccc|
      #||       eeeeeeee==>==>f|
      #||                 |
      #||                  hhhhhhhhhhhhhhhhccc/\|
      #||                   /\f|
      #||==>(eeeeeeeebb )  f!x. )|
      #||      /\x + y ) |
      #|| eeeeeeeeeeeeeeee    eeeeeeee|
      #||  |
      #||      )   SUC n   |
      #||dddd |
      #||        ccc  bbx + y|
      #||           ccc!x.|
      #||                   eeeeeeee|
      #||                  x + y|
      #||                    |
      #||                      |
      #||                     |
      #||                    |
      #||                    !x.|
      #||                    !x.cccf!x.|
      #||                  eeeeeeee|
      #||    gg!x.ccc|
      #||                   SUC n|
      #||                    (  fccc |
      #||                      ccc  a/\|
      #||                    )) bb|
      #||                     ==>)dddd |
      #||                a|
      #||                  !x.hhhhhhhhhhhhhhhh f|
      #||                  |
      #||                  |
      #||                    a|
      #||                    ccceeeeeeee|
      #||                |
      #||                      ) bbff |
      #||       eeeeeeeeeeeeeeeef|
      #|||
      #||    bb/\   x + yadddddddd|
      #||                    |
      #||                    SUC nbb|
      #||                    ==>a|
      #||                    ==>|
      #||                    |
      #||                    f |
      #||           x + ybb|
      #||    !x.==>|
      #||  a|
      #|case 86
      #|| )hhhhhhhhhhhhhhhh==>   a|
      #||                          (|
      #||     )())/\(eeeeeeeecccdddd==>eeeeeeee|
      #||ccchhhhhhhhhhhhhhhh  eeeeeeeegg))  |
      #||                                eeeeeeee|
      #||    ==>f|
      #||           bb|
      #||           /\/\eeeeeeee      !x.(|
      #||                         |
      #||                              ddddx + yhhhhhhhhhhhhhhhhbb|
      #||                           )ccc|
      #||         ==>))SUC n|
      #||eeeeeeee|
      #||   acccax + y       !x. !x.  |
      #||                              (SUC n|
      #||                                |
      #||                              |
      #||                              |
      #||      x + y  |
      #||   |
      #|case 87
      #||SUC nddddx + y(  /\x + y|
      #||                           |
      #||                           |
      #||                            |
      #||                             )|
      #||                              eeeeeeee|
      #||                 SUC n ( x + y  /\|
      #||                            eeeeeeee|
      #||                                      (/\|
      #||                                      (  |
      #||                                            dddd==>!x.!x. /\|
      #||                                                              /\|
      #||                                           bbccceeeeeeeeadddd  !x.)dddd|
      #||    a==>cccbb )x + y(acccccc/\(f      hhhhhhhhhhhhhhhhdddd|
      #||                                          ==> |
      #||                                   bbhhhhhhhhhhhhhhhh /\!x.hhhhhhhhhhhhhhhh|
      #|||
      #||     fx + y)dddd|
      #||      ccc!x./\)!x.((bb==>|
      #|case 88
      #||bb(hhhhhhhhhhhhhhhh|
      #|||
      #||   |
      #||   () abbgg|
      #||ddddbb|
      #||      ==>eeeeeeee  |
      #||bb ==>|
      #||  adddd   x + y|
      #|| cccbba SUC n==>eeeeeeeex + y|
      #||  |
      #||    |
      #||     (ccc|
      #||          ddddeeeeeeee==>|
      #||          (|
      #||          ==>dddd|
      #||          |
      #||      ==>       |
      #||          )|
      #||))|
      #||    ddddSUC n ==>|
      #||    |
      #||bbgghhhhhhhhhhhhhhhh|
      #|| eeeeeeee  |
      #|| x + y )eeeeeeee|
      #||dddda!x.bb!x.|
      #||          |
      #||          |
      #||           bb   |
      #|| |
      #||     eeeeeeee) |
      #||SUC n|
      #||   ==>!x.x + ygg|
      #|case 89
      #||a|
      #||  ==>!x.a|
      #||   hhhhhhhhhhhhhhhh./\!x.|
      #||     ./\ |
      #||   ==>..|
      #||        ==>/\SUC ndddd..|
      #|case 90
      #|||
      #||    f==> ((|
      #||          ==>|
      #||          |
      #||          ==>|
      #||          /\hhhhhhhhhhhhhhhhx + y|
      #||          /\eeeeeeeeSUC n(  |
      #||   eeeeeeee|
      #||       |
      #||          hhhhhhhhhhhhhhhh|
      #||          /\ccc|
      #||    a|
      #||       hhhhhhhhhhhhhhhh|
      #||       |
      #||          x + ygg(==>|
      #||          ccc  |
      #||          x + y/\hhhhhhhhhhhhhhhh|
      #||          fSUC n|
      #||          |
      #||            ==>eeeeeeee|
      #||       !x.ggccc!x.|
      #||          /\|
      #||eeeeeeee  |
      #||  ax + ygg ccc!x. |
      #||          ==> |
      #||          ( x + y |
      #||          |
      #||          ==>eeeeeeee|
      #||          /\|
      #||          /\ )ggSUC n|
      #||          |
      #||          |
      #||          ==>|
      #||          SUC n|
      #||            /\|
      #||          |
      #||          a  !x.  !x.|
      #||          a==> ccc|
      #||==>  |
      #||   hhhhhhhhhhhhhhhh|
      #||       )accc|
      #||          )/\|
      #||          hhhhhhhhhhhhhhhhgg/\|
      #||          f fx + y|
      #||            |
      #||          /\ggSUC n)ddddx + y==>/\ |
      #||(a|
      #||       hhhhhhhhhhhhhhhh!x.|
      #|case 91
      #|||
      #||f |
      #|| x + y|
      #||     hhhhhhhhhhhhhhhhf agga|
      #||        )|
      #||     |
      #||     ((==>|
      #||     |
      #||       )ggfhhhhhhhhhhhhhhhha    SUC nhhhhhhhhhhhhhhhhfaggf|
      #||     |
      #||     |
      #||     dddd|
      #||     |
      #||     |
      #||     a|
      #||     |
      #||     eeeeeeeeSUC n|
      #||     |
      #||     /\hhhhhhhhhhhhhhhh|
      #||      bb/\a|
      #||     SUC n|
      #||     a|
      #||     /\ a/\/\)abbccc!x.!x.SUC n|
      #|case 92
      #||dddd|
      #||  ggddddeeeeeeeegg.SUC nccchhhhhhhhhhhhhhhhccc|
      #||   .  |
      #||         agg. hhhhhhhhhhhhhhhh ./\.f|
      #||/\.|
      #|case 93
      #||!x.|
      #||!x.|
      #||   /\/\|
      #||  dddd /\ |
      #||   SUC n )|
      #|case 94
      #||)SUC n eeeeeeeea  hhhhhhhhhhhhhhhh  dddd|
      #||gg.()|
      #||     a|
      #|||
      #|||
      #|case 95
      #|||
      #|||
      #||ccc(...|
      #||     bbSUC n|
      #||     bbeeeeeeeegga|
      #||/\/\eeeeeeee|
      #||   !x.hhhhhhhhhhhhhhhh)SUC neeeeeeee|
      #||      |
      #||  SUC n.|
      #||          hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||          .  !x.!x.|
      #||          eeeeeeeehhhhhhhhhhhhhhhh|
      #||          !x.|
      #||          |
      #|case 96
      #||  .feeeeeeeeccc|
      #||   |
      #||  dddd|
      #||eeeeeeee.a   ==>|
      #|||
      #|case 97
      #||hhhhhhhhhhhhhhhh|
      #||  ccc==>ggddddbba!x.|
      #||      |
      #||           (  |
      #||              |
      #||              aSUC nhhhhhhhhhhhhhhhh)|
      #||                  feeeeeeee cccdddd!x.|
      #||                /\/\bbccc|
      #||    |
      #|case 98
      #||hhhhhhhhhhhhhhhh  !x.|
      #||                      ==>  dddd|
      #||)cccx + y f|
      #|| a SUC nhhhhhhhhhhhhhhhh)eeeeeeee   |
      #||     ggbb!x.(( ) /\ gg      |
      #||                               ccchhhhhhhhhhhhhhhha)ddddbbdddd ==>(f/\  |
      #||                                                                    ccc SUC nagg|
      #||                                                                    cccgg|
      #||                                                                    |
      #||                                                                    ddddbb)f  SUC n|
      #||                                   |
      #||                                     |
      #||                                       SUC n |
      #||                                      |
      #||                                     cccddddddddSUC n|
      #||                                                      SUC nbbax + yf   ==>==>  |
      #||==>ggccc|
      #||           hhhhhhhhhhhhhhhh|
      #||         ccc eeeeeeeegg|
      #||                         SUC n(( f|
      #||                                      f!x.x + y)   |
      #||                                            x + y!x.!x.==>(f|
      #||                                                             ==>|
      #||                                                            fa|
      #||                                        |
      #||                                        |
      #||                                        /\x + y  gg)!x. a   ddddf  !x.==>bbeeeeeeee|
      #||                                       eeeeeeee f      ax + y/\ !x. |
      #||                                         a)|
      #||                                            |
      #||                                           SUC n(  (x + y|
      #||                                     |
      #|||
      #||     (|
      #||      !x. fx + y|
      #||    eeeeeeee!x.  |
      #|case 99
      #|||
      #||    (|
      #||      |
      #||    dddd dddd bb|
      #||                   f ==>cccggccc==>SUC naggbb |
      #||                                                  /\|
      #|| |
      #|case 100
      #||hhhhhhhhhhhhhhhh  SUC n   gg   |
      #||   |
      #|case 101
      #||bb) SUC n/\a|
      #||hhhhhhhhhhhhhhhh|
      #||   |
      #||     ==>x + yccceeeeeeee|
      #|| hhhhhhhhhhhhhhhh|
      #||    |
      #||  /\)!x.  f|
      #||eeeeeeeeccc(|
      #||  a!x.==>|
      #||   )|
      #|case 102
      #|||
      #||   dddd|
      #||bb  dddd |
      #||     |
      #||     ==>|
      #||==>  dddd|
      #||       hhhhhhhhhhhhhhhh|
      #||ccc!x. |
      #||SUC naf|
      #||     |
      #||     |
      #||     SUC nx + y SUC n |
      #||      hhhhhhhhhhhhhhhhccc(aSUC n|
      #||       |
      #||     |
      #||     |
      #||     |
      #||     |
      #||      ax + y|
      #||(hhhhhhhhhhhhhhhh|
      #||==>hhhhhhhhhhhhhhhh|
      #|case 103
      #||ggx + ygg!x.|
      #|| /\==> !x. |
      #|||
      #||a )!x.==>/\ (eeeeeeeeSUC nx + y(|
      #||                       x + y(|
      #||                              /\eeeeeeeehhhhhhhhhhhhhhhh|
      #||                                |
      #|case 104
      #||ccc. ./\gg!x..|
      #||x + y(bb)SUC nhhhhhhhhhhhhhhhhfx + y|
      #||                                  SUC n!x.)|
      #|case 105
      #|| ccceeeeeeee !x.  |
      #||     f/\x + y|
      #||   |
      #||     |
      #||     a|
      #||         !x.|
      #||          /\bb   |
      #||          eeeeeeee|
      #||          /\==>|
      #||          SUC n|
      #||           !x. f!x.|
      #||      x + y|
      #||    |
      #||    ) ccc     |
      #||           ==>SUC n|
      #||       gggg|
      #||        dddd  !x.x + yhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||        (|
      #||        |
      #||          |
      #||           |
      #||          cccSUC nccc|
      #||          hhhhhhhhhhhhhhhh|
      #||          |
      #||          |
      #||          )fcccx + ySUC n|
      #||     a)bbx + y  |
      #||   ddddhhhhhhhhhhhhhhhh|
      #||x + yhhhhhhhhhhhhhhhh|
      #||   bb|
      #||    ggf|
      #||     |
      #||     bb|
      #||      ==>|
      #||  SUC n    )|
      #||        SUC n/\|
      #||            )SUC ngg|
      #||          gg|
      #||          SUC nddddSUC na|
      #||          gg|
      #||!x.  |
      #||x + yeeeeeeeea|
      #|case 106
      #||==>f|
      #||   x + ybbbb|
      #||   (|
      #||   |
      #|case 107
      #|||
      #||     /\f|
      #||   ccc(  eeeeeeee|
      #||      |
      #||      a|
      #||     (==>|
      #||     |
      #||     a    dddd|
      #||     eeeeeeee/\!x.|
      #||     |
      #||     |
      #||     |
      #||     bb(eeeeeeeeSUC n  fddddbb==>|
      #||     x + y  f  SUC nfbb|
      #||     bb|
      #||SUC n!x.==>abb==>|
      #||      )/\|
      #||fx + yhhhhhhhhhhhhhhhh|
      #||      hhhhhhhhhhhhhhhhfccc|
      #||   |
      #||     bb  SUC n|
      #|| |
      #||   gg|
      #||SUC n|
      #||  bbfgg|
      #||    SUC n|
      #||     |
      #||     |
      #||     |
      #||     |
      #||     |
      #|case 108
      #||f|
      #||     |
      #||    |
      #||      |
      #||     cccddddhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||            ==> |
      #||   eeeeeeee/\!x.) /\)|
      #||                    !x.|
      #||                       eeeeeeee gg|
      #||                       hhhhhhhhhhhhhhhh|
      #||                  fccc(|
      #||                    |
      #||                       gg)==> hhhhhhhhhhhhhhhh !x.|
      #||                    )  a   |
      #||                            cccfgg|
      #||                         (dddd|
      #||                          |
      #||                              hhhhhhhhhhhhhhhheeeeeeee|
      #||                                 ggx + y/\|
      #||                            |
      #||                    |
      #||                       |
      #||                     !x.abb!x.gg|
      #||                          dddd)==>|
      #||                             hhhhhhhhhhhhhhhh|
      #||                            (gg|
      #||                     a eeeeeeee/\|
      #||x + y==>a (|
      #||  |
      #|case 109
      #||f .x + yhhhhhhhhhhhhhhhh|
      #||    !x.  .hhhhhhhhhhhhhhhhbb.  |
      #|| (bbf  /\)SUC n  SUC nx + y/\bb.bb(!x.|
      #||                                          |
      #||                                     ==>!x.|
      #||                                   ==>  |
      #||                                         .ccc|
      #||                                                  x + y|
      #||                                                    /\. .eeeeeeee|
      #||                                                       cccgg|
      #||                                                                  ..!x.hhhhhhhhhhhhhhhhfabb|
      #||                                                     hhhhhhhhhhhhhhhhf==>x + y|
      #|| hhhhhhhhhhhhhhhhSUC n(|
      #|case 110
      #||eeeeeeee)dddd|
      #||dddd|
      #||  gg!x.SUC n|
      #||     hhhhhhhhhhhhhhhh|
      #||     ==>  |
      #||     f|
      #||     |
      #||     /\|
      #||     feeeeeeeeeeeeeeee|
      #||     hhhhhhhhhhhhhhhhccc|
      #||         gg  hhhhhhhhhhhhhhhh/\bbgg|
      #||     /\hhhhhhhhhhhhhhhh|
      #||     hhhhhhhhhhhhhhhh|
      #||     cccbbx + y|
      #||     |
      #||     |
      #||     |
      #||     eeeeeeee==>fdddd|
      #||   |
      #||  hhhhhhhhhhhhhhhhggccc|
      #||!x.a|
      #|case 111
      #|||
      #||    |
      #||     SUC n(( f ==>a|
      #||                       eeeeeeee     eeeeeeee accc/\   bb/\|
      #||                                                               eeeeeeee|
      #||                                                              ) hhhhhhhhhhhhhhhh   |
      #||                                                              f|
      #||                                                                 hhhhhhhhhhhhhhhh!x.|
      #||                                                               |
      #||                                                               x + y(|
      #||                          ccc|
      #||                       SUC nahhhhhhhhhhhhhhhha  eeeeeeee|
      #||                                                     |
      #||                                                         eeeeeeeecccaeeeeeeee|
      #||                                                                        ((/\ fa|
      #|||
      #||     (|
      #||      bb!x.|
      #||            |
      #||         !x.dddd/\(==>  |
      #||    cccdddddddd a |
      #||           accc|
      #||   /\bb ccca)x + ySUC nhhhhhhhhhhhhhhhhf|
      #|case 112
      #||eeeeeeeeeeeeeeee  () |
      #|| ggSUC n   SUC nbb  hhhhhhhhhhhhhhhhf|
      #||                    ggSUC na|
      #||  bb|
      #||        )|
      #||       |
      #||      |
      #||       bb/\!x.|
      #||          SUC n ==>  )ggccc|
      #||                    |
      #||    (dddd  |
      #||   hhhhhhhhhhhhhhhh|
      #|case 113
      #|| aSUC n eeeeeeeeaf==>|
      #||   gg|
      #|case 114
      #||(ddddfax + yddddx + ygg|
      #||                             eeeeeeee!x. hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                              dddd|
      #||                              eeeeeeee bb|
      #||                           hhhhhhhhhhhhhhhhddddeeeeeeeeeeeeeeee   |
      #||                           |
      #||                            hhhhhhhhhhhhhhhh|
      #||                              |
      #||                              ==>|
      #||                              /\|
      #||                          ddddccc|
      #||                         f)ccchhhhhhhhhhhhhhhhbb|
      #||                             |
      #||                              SUC n|
      #||                              dddd|
      #||                              f|
      #||                              |
      #||                              ff /\|
      #||                              ggfccc|
      #||                              abb|
      #||bb( ==>bbfgg(   !x.    dddddddd  |
      #||==>==>  gg|
      #||/\|
      #|case 115
      #||  ..eeeeeeee /\ f!x.==>.==> ..|
      #||                                a|
      #||                                 .hhhhhhhhhhhhhhhhf/\x + y().(bbdddd./\|
      #|||
      #||  |
      #|case 116
      #||/\|
      #||     )a|
      #||     x + y|
      #||    (bb )!x.|
      #||     x + y|
      #||     !x.|
      #||     ccc|
      #||     bb|
      #||     |
      #||     (eeeeeeee|
      #||     !x.|
      #||     |
      #||     |
      #||     |
      #||        x + y|
      #||      SUC n|
      #||     dddd)|
      #||     f|
      #||     (|
      #||     |
      #||     bb))cccbbSUC n(|
      #||  /\SUC ndddd|
      #|| )|
      #|case 117
      #||bb|
      #||   (SUC n==>   bbgg/\.|
      #||                     bb) ccc.==>|
      #||  |
      #||       ...bb|
      #||     eeeeeeeeeeeeeeeeSUC n(  f==>|
      #||                              (hhhhhhhhhhhhhhhh.    |
      #||                              dddd . !x./\|
      #||                             (f==>.(SUC n((hhhhhhhhhhhhhhhhgg|
      #||hhhhhhhhhhhhhhhh  fbb..( f.))dddddddd|
      #|case 118
      #||!x. /\dddd) ..    (|
      #||   eeeeeeee(/\|
      #||                /\..ahhhhhhhhhhhhhhhha|
      #||                    x + y|
      #||                    .ggSUC nbb.ddddbb/\bbSUC nf|
      #||eeeeeeee|
      #||      x + y==>x + y.ccc..|
      #||           dddd.).|
      #||                 ggggdddd |
      #||( f  bb |
      #||  ==>==>dddd    bb/\eeeeeeee|
      #||                    |
      #||                    |
      #||                    |
      #||                    (|
      #||                    |
      #||                    |
      #||                    |
      #|| (|
      #|case 119
      #|| a|
      #||       |
      #|||
      #||    dddd  ==>|
      #|| dddd/\|
      #||     cccbb|
      #||     |
      #||     |
      #||     |
      #||      (   |
      #||     bb|
      #||     ggccc|
      #||     ==>|
      #||     ==>bb)hhhhhhhhhhhhhhhh|
      #||     bb==>  |
      #||     |
      #||     |
      #||     eeeeeeeecccdddd|
      #||       |
      #||     fSUC n|
      #||     |
      #||        gga==>SUC nccc) /\|
      #||     hhhhhhhhhhhhhhhh|
      #||     )fSUC n|
      #||         (/\bb|
      #||  gg|
      #||   eeeeeeee(ddddccc|
      #||(bb)|
      #||  |
      #|| bb |
      #||     !x.|
      #||     SUC nSUC nccc|
      #||   |
      #|case 120
      #||eeeeeeee|
      #||         a(. |
      #||        (|
      #||          a|
      #||          aSUC neeeeeeee.|
      #||          a|
      #||eeeeeeeehhhhhhhhhhhhhhhh|
      #|| ..f (.hhhhhhhhhhhhhhhh|
      #||.==>  a|
      #||    (ccc|
      #||          gg.|
      #||gghhhhhhhhhhhhhhhh|
      #||dddddddd|
      #||   |
      #||  !x.|
      #|case 121
      #||ddddeeeeeeee==>  dddddddd==>a|
      #|||
      #|case 122
      #|||
      #|||
      #||    |
      #||       bbhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhccc|
      #||           |
      #||           dddd|
      #||                     |
      #||                    |
      #||                  |
      #||                     |
      #||                   )dddddddd  eeeeeeeex + y|
      #||                              hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh!x.|
      #||                              x + ygg)|
      #||                              )|
      #||                              !x.|
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              eeeeeeee|
      #||                                 )  !x.a|
      #||                              ==>  |
      #||                              x + y ==>(|
      #||                              hhhhhhhhhhhhhhhh==>|
      #||                              !x.a|
      #||                              |
      #||                              |
      #||                              |
      #||                              bb/\x + yccc|
      #||                              eeeeeeee|
      #||                              hhhhhhhhhhhhhhhh|
      #||                                |
      #||                              |
      #||                              (   |
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              (|
      #||                              ccc(|
      #||                              ==>|
      #||                                 |
      #||                              |
      #||                               |
      #||                              |
      #||                              )|
      #||                              bbhhhhhhhhhhhhhhhhdddd|
      #||                              hhhhhhhhhhhhhhhh|
      #||                                bb|
      #||                              f  (|
      #||                              |
      #||                              hhhhhhhhhhhhhhhh|
      #||                                bbbbccc|
      #||                              bbx + yf)|
      #||a|
      #||  SUC n bb|
      #||  eeeeeeeex + y==>/\)|
      #||                       hhhhhhhhhhhhhhhhSUC n|
      #|case 123
      #|||
      #||   |
      #||/\hhhhhhhhhhhhhhhh|
      #||    gg!x.|
      #||  gg|
      #|case 124
      #||ccc /\bb   cccddddadddd f/\!x.bb !x.!x.ccc hhhhhhhhhhhhhhhh )x + y|
      #|| x + yhhhhhhhhhhhhhhhh  (x + y|
      #||                      bbhhhhhhhhhhhhhhhhdddd (|
      #||                                                  ==>   (eeeeeeeeSUC nf/\|
      #||                                                              hhhhhhhhhhhhhhhhbb eeeeeeee((!x.|
      #||                                                                    ccc!x.|
      #||                                                               !x.|
      #||                                                                    eeeeeeee fx + y|
      #||                                                                    eeeeeeee|
      #||                                                                    ==>SUC n|
      #||                                                                    /\eeeeeeeea|
      #|case 125
      #||hhhhhhhhhhhhhhhh ==>|
      #||  f/\!x.(eeeeeeee|
      #||               ccc bbgg  |
      #||                           dddd)|
      #||                              |
      #||                        eeeeeeeedddd|
      #||     |
      #||        f  ccc|
      #||               eeeeeeee  )bb(gg!x./\() (|
      #||                             )==>  SUC nhhhhhhhhhhhhhhhh  |
      #||                             hhhhhhhhhhhhhhhhdddd|
      #||        )|
      #||           |
      #||          ==>!x.fx + y)==>hhhhhhhhhhhhhhhh|
      #||                           f ccc|
      #||                        )|
      #||                           gg|
      #||                              hhhhhhhhhhhhhhhh|
      #||                              |
      #||                                |
      #||/\a!x.eeeeeeeedddd  |
      #||       x + y|
      #|case 126
      #||feeeeeeeeeeeeeeee|
      #||                    SUC n|
      #||                  cccabb==>(x + y/\|
      #|||
      #||  |
      #||ddddeeeeeeeex + yx + y|
      #||  |
      #|case 127
      #||  hhhhhhhhhhhhhhhh|
      #||                   !x.gg==>(!x. bb  |
      #||ccc==>|
      #|case 128
      #|| |
      #||   /\ f|
      #|||
      #||     /\ hhhhhhhhhhhhhhhh SUC nfgg!x.gg!x.|
      #||     bb  dddd  ccc==>/\SUC nddddbb==>ccc|
      #||                              |
      #||                              x + y ==> f  feeeeeeee|
      #||                              dddd   |
      #||                               f  fbb|
      #||                              x + yeeeeeeee|
      #||                              ccc  |
      #||                              hhhhhhhhhhhhhhhh|
      #||                              eeeeeeeef/\|
      #||                              |
      #||                              |
      #||                              SUC n!x.ddddccc|
      #||SUC neeeeeeee|
      #||  bbdddd|
      #|| |
      #||/\|
      #||   )dddd|
      #||          |
      #||         x + ydddd   a gg  a|
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              ggccc )  |
      #||                              !x. |
      #||              |
      #||              |
      #||        |
      #||    |
      #|||
      #|case 129
      #||ccc SUC n==>|
      #||            feeeeeeeeSUC n|
      #||            f  x + yf  SUC n eeeeeeee|
      #||!x.eeeeeeeeSUC nSUC nSUC nx + y  |
      #|||
      #||  |
      #||  eeeeeeeehhhhhhhhhhhhhhhhbb/\hhhhhhhhhhhhhhhh|
      #||    |
      #||      /\ddddhhhhhhhhhhhhhhhh  cccx + ySUC n|
      #||                              hhhhhhhhhhhhhhhh/\|
      #||            hhhhhhhhhhhhhhhhf|
      #||             x + y ccc    fdddd|
      #||                                x + y()eeeeeeee|
      #||                |
      #||               dddd SUC n/\!x.x + y|
      #||  /\  gg|
      #||       hhhhhhhhhhhhhhhh==>  bb bb|
      #||        ==>|
      #||   |
      #|case 130
      #||ccc|
      #||   |
      #||   hhhhhhhhhhhhhhhhbb|
      #||                   |
      #||                   ccc|
      #||                    |
      #||                    hhhhhhhhhhhhhhhhccchhhhhhhhhhhhhhhh  |
      #||                      x + ybb(ddddff|
      #||                    |
      #||                    /\x + y)ddddeeeeeeee|
      #||                    /\ |
      #||                    cccSUC neeeeeeee|
      #||                    gg|
      #||                    |
      #||                    |
      #||                    ggeeeeeeee|
      #||                    |
      #||                    ccc|
      #||                    !x./\(ddddf==>|
      #||                      |
      #||                     x + ybb|
      #||                      x + y )|
      #||                     bbx + yx + ybb!x.|
      #||                    hhhhhhhhhhhhhhhheeeeeeee|
      #||                    feeeeeeee(==>|
      #||                    |
      #||                    (|
      #|| hhhhhhhhhhhhhhhh )(SUC n|
      #||                    |
      #||                    |
      #||                    SUC n|
      #||                    hhhhhhhhhhhhhhhh(|
      #||                    eeeeeeeehhhhhhhhhhhhhhhhbb|
      #||                    |
      #||                    eeeeeeeegg|
      #||                    |
      #||                    |
      #||                    |
      #||                    hhhhhhhhhhhhhhhhdddd|
      #||                      (f)|
      #||                    |
      #||                    |
      #||                    ccc==>SUC n  |
      #||   SUC neeeeeeee|
      #||                    !x.==>eeeeeeee|
      #||                 hhhhhhhhhhhhhhhh|
      #||                    )|
      #||                  (!x.) gg)|
      #||                  eeeeeeeehhhhhhhhhhhhhhhh|
      #||                      (  |
      #||                  ccc gg==>(|
      #||                        |
      #||                           gg|
      #||                      !x.bbx + y|
      #||            |
      #||   )hhhhhhhhhhhhhhhh==>|
      #|||
      #|| |
      #||   (eeeeeeee|
      #||         bb  |
      #||   cccSUC n!x.gg==>|
      #|| !x.eeeeeeee(eeeeeeee !x./\|
      #||            a|
      #||               f!x.|
      #||            hhhhhhhhhhhhhhhh|
      #||            x + y ccc  |
      #||                    a(|
      #||                    |
      #||                     ggeeeeeeee==>!x.bbhhhhhhhhhhhhhhhh|
      #||                    ddddbb (  |
      #||                    /\hhhhhhhhhhhhhhhhfhhhhhhhhhhhhhhhh|
      #||                    ccc|
      #||                    !x.x + y|
      #||                    hhhhhhhhhhhhhhhh|
      #||                    f dddd|
      #||                    ==>  )/\|
      #||                    ( bbabb!x.)|
      #||                    hhhhhhhhhhhhhhhh|
      #||                    bb gg|
      #||  |
      #||   |
      #|case 131
      #|||
      #||  hhhhhhhhhhhhhhhh|
      #||        afaSUC n)|
      #||                   gg|
      #||                  |
      #||                  |
      #||                    x + y|
      #||         |
      #||               !x.(eeeeeeeehhhhhhhhhhhhhhhh|
      #||            |
      #||             f |
      #||                  ccc|
      #||                   )|
      #||                    |
      #||                 dddd!x.(|
      #||                    hhhhhhhhhhhhhhhh|
      #||                    !x.ccc|
      #||                    gg|
      #||                    |
      #||                    bbgg|
      #||                    |
      #||                    eeeeeeee|
      #||        x + y  eeeeeeee   bbhhhhhhhhhhhhhhhhbb|
      #|||
      #||    |
      #||      x + yhhhhhhhhhhhhhhhh  SUC n|
      #||  cccddddhhhhhhhhhhhhhhhh|
      #|| hhhhhhhhhhhhhhhh|
      #||     ax + yeeeeeeeeggfgg!x.a/\hhhhhhhhhhhhhhhhx + y|
      #||                    )|
      #||                    |
      #||                    |
      #||                    |
      #||                     bbf|
      #||       hhhhhhhhhhhhhhhhf (gggg|
      #||        a(!x.|
      #|case 132
      #|| gg  dddd. . . ==>!x.  ..hhhhhhhhhhhhhhhhccc==>)x + y|
      #||                                                   x + y gghhhhhhhhhhhhhhhh.(|
      #||   |
      #|case 133
      #|||
      #|||
      #||  bbccc==>f(ccc(|
      #||!x.  |
      #||         a!x. ccc|
      #||              |
      #||   eeeeeeeebb |
      #||a|
      #|case 134
      #||fhhhhhhhhhhhhhhhh!x.|
      #||                    ggfhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                    dddd/\|
      #||                           |
      #||                             eeeeeeee|
      #||                           eeeeeeeefx + ya|
      #||                          )cccccc|
      #||                       dddd|
      #||     ==>SUC ngg SUC n  bbdddd )eeeeeeee|
      #||  |
      #||   |
      #||       |
      #||       SUC n  ) SUC n    bb==>|
      #||    hhhhhhhhhhhhhhhh/\)f |
      #||                         /\|
      #||                              ==>eeeeeeeegg|
      #||                              aSUC neeeeeeee|
      #||                              eeeeeeeea/\bb aggSUC n|
      #||                              !x.|
      #||                              x + y|
      #||                                hhhhhhhhhhhhhhhhf|
      #||                                gg|
      #||dddd|
      #||    feeeeeeee(()dddddddd)==>==>adddd|
      #|||
      #||  |
      #||  |
      #||  (f  fbbddddbb |
      #||SUC nSUC n|
      #|case 135
      #||!x.SUC n==>.SUC na.hhhhhhhhhhhhhhhhf|
      #||hhhhhhhhhhhhhhhh.|
      #|||
      #|case 136
      #||!x.  x + y|
      #||ccc|
      #||    x + y==>bbddddbb|
      #||          !x.ddddSUC nbb))|
      #||   |
      #||       gg|
      #||     eeeeeeee|
      #||     |
      #||          dddd(addddhhhhhhhhhhhhhhhh|
      #||        |
      #||          |
      #||          |
      #||          |
      #||           f)gghhhhhhhhhhhhhhhhf(|
      #||    |
      #||        ggccc    SUC nSUC n|
      #||        /\==>|
      #||          x + y|
      #||          |
      #||          |
      #||          SUC n|
      #||           cccSUC n)SUC nhhhhhhhhhhhhhhhhfSUC n!x.f|
      #||  |
      #||SUC n(  |
      #|| (x + y)|
      #||          !x.|
      #||           gg==>|
      #||         gg|
      #||          |
      #||           SUC ndddd|
      #||          SUC n|
      #||         dddd|
      #||            |
      #||       |
      #||       SUC na|
      #|| f   /\/\  |
      #|||
      #|case 137
      #||f |
      #||bbcccSUC n|
      #||         /\==>ccc!x. hhhhhhhhhhhhhhhh|
      #||          eeeeeeee|
      #||      /\aa|
      #||           eeeeeeee|
      #||     ==>SUC n!x.|
      #||  )dddd!x.!x.hhhhhhhhhhhhhhhh|
      #||      eeeeeeeeccc==>|
      #||   |
      #||   gg(f|
      #||          fbbx + y|
      #||          (  |
      #||          |
      #||          gg|
      #||          |
      #||          cccadddd|
      #||            (|
      #||          ==>/\SUC n SUC n|
      #||          /\==>/\|
      #|| dddd|
      #||   !x.|
      #||   gg  /\ fx + y==>eeeeeeee|
      #||           eeeeeeee|
      #||                ax + y|
      #||           dddd  eeeeeeee)a)!x.|
      #||     bb!x. SUC n|
      #|case 138
      #||gg |
      #|| /\eeeeeeee|
      #||                  gg  |
      #||                    eeeeeeeehhhhhhhhhhhhhhhhSUC n(|
      #||!x.  |
      #||eeeeeeee a SUC n)hhhhhhhhhhhhhhhhggx + y|
      #||                    ggSUC n==>|
      #||   SUC nfx + y|
      #||                 ccc/\f|
      #||   !x.SUC nbb|
      #||                  !x.SUC n|
      #||               eeeeeeeeeeeeeeee|
      #||                   |
      #||                    !x.|
      #||                    (|
      #||                    f|
      #||                    ==>|
      #||                    |
      #||                    |
      #||                    x + yf|
      #||                    bb|
      #||                    /\==>|
      #||                    a  /\ f|
      #||                   ==>|
      #||                      )SUC n|
      #||                    x + yf==>|
      #||                   |
      #||                    hhhhhhhhhhhhhhhh|
      #||                 |
      #|| (ccchhhhhhhhhhhhhhhh|
      #||SUC na  gg|
      #||       ahhhhhhhhhhhhhhhheeeeeeee|
      #||hhhhhhhhhhhhhhhh|
      #||                hhhhhhhhhhhhhhhh(|
      #||                |
      #|case 139
      #|| ). ..dddd|
      #||             |
      #||)|
      #||a|
      #|case 140
      #||SUC n!x.gg==>|
      #||                bbhhhhhhhhhhhhhhhh|
      #||                                      |
      #||                 f/\hhhhhhhhhhhhhhhh dddd|
      #||                                            |
      #||                                           |
      #||                                           dddd|
      #||                                          |
      #||                                           |
      #||             |
      #||            bb/\/\x + yx + y)|
      #||                                    /\|
      #||                                         |
      #||                                         |
      #||                                       gg|
      #||                                       /\x + y  ==>  |
      #||                                                           |
      #||                                                           |
      #||                                                           hhhhhhhhhhhhhhhh|
      #||                                                                  cccx + y|
      #||  abb(!x.|
      #||          ==> |
      #||                   (SUC n|
      #||                  |
      #||                   dddd) eeeeeeeeccceeeeeeee|
      #||   ==>|
      #|case 141
      #|||
      #||    SUC n)|
      #||  |
      #||      |
      #||        gg ( |
      #||             bb|
      #||                   |
      #||                   |
      #||                 dddd|
      #||                    !x. SUC n  ==>==> (x + y|
      #||  x + y|
      #||     |
      #||  dddd==>)gggg!x. |
      #|case 142
      #||)|
      #||   eeeeeeeecccccc(|
      #||                    () |
      #||                    /\ f|
      #||                    ==>|
      #||                    fSUC n|
      #||                    |
      #||                    !x.|
      #||dddd(/\ |
      #||        )|
      #||             cccSUC nx + y  |
      #||        dddddddd==>|
      #||                bb|
      #||                  ggSUC nx + y==>|
      #||                    )SUC n(|
      #||         x + ya!x.|
      #||   |
      #|case 143
      #||SUC n|
      #||dddd|
      #||    |
      #||    a/\ddddcccbbccc|
      #||     |
      #||     agg|
      #||     ggx + y|
      #||     (|
      #||    |
      #||     |
      #||     x + y|
      #||     )|
      #||     !x.SUC n|
      #||     fa|
      #||   /\) |
      #||  dddd|
      #|| |
      #||dddda|
      #||     |
      #||   bbhhhhhhhhhhhhhhhh|
      #|||
      #|case 144
      #||x + y|
      #||SUC n adddd)a|
      #||                  ==>|
      #||  )a   (  /\|
      #||           eeeeeeee==>|
      #||                      aeeeeeeeecccx + ydddd(SUC n hhhhhhhhhhhhhhhhx + y|
      #|||
      #||  fccc|
      #||       |
      #||        dddd/\ |
      #||     )(cccddddf)|
      #||                   |
      #||                 eeeeeeeeddddeeeeeeee|
      #||                 f  ) gg==>f!x.|
      #||                                SUC nddddx + ycccdddd  hhhhhhhhhhhhhhhh/\|
      #||                                                                    hhhhhhhhhhhhhhhh==>(|
      #||hhhhhhhhhhhhhhhh|
      #|case 145
      #||  (  |
      #||bbhhhhhhhhhhhhhhhh==>gghhhhhhhhhhhhhhhhccc|
      #||  )/\x + y|
      #||  |
      #|case 146
      #|| ggeeeeeeee|
      #||     dddd)|
      #|| )eeeeeeee|
      #|| ddddx + y|
      #||   !x.|
      #||eeeeeeee  )|
      #|| accc!x./\|
      #||  bbccc )    a|
      #|| (bb ==>a|
      #||  |
      #|case 147
      #|| |
      #||  bb!x.)bb/\bb|
      #||               !x.!x./\dddd|
      #||                        )bbx + y|
      #||                            dddd !x./\    |
      #||                                      SUC n |
      #||                                                 (aa!x.==>  |
      #||                                                                ccca|
      #||                                                                |
      #||                                                                dddd |
      #||                 |
      #||               eeeeeeeea==>!x.|
      #||                             |
      #||                                !x./\ |
      #||   /\a|
      #||  ==>  af x + y|
      #|case 148
      #|||
      #||  f a|
      #||         addddf|
      #||     |
      #||     SUC n|
      #||      ddddf!x.   x + y|
      #||/\ SUC n|
      #|||
      #|| |
      #|case 149
      #|||
      #||  !x.f!x.|
      #||         eeeeeeeeddddbbahhhhhhhhhhhhhhhhSUC nhhhhhhhhhhhhhhhh|
      #||                                                                   SUC n|
      #||                                                                    ==> |
      #||                                                                   |
      #||                                                                 ( |
      #||                                                                     )|
      #||                                                                    f|
      #||                                                                    |
      #||                                                                    |
      #||                                                                    eeeeeeee|
      #||                                                                    |
      #||                                                                    x + y|
      #||                                                                      x + ygg|
      #||                                                                      /\ |
      #||                                                                    x + y)(|
      #||                                                                  dddda bb|
      #||                                                                 x + y|
      #||                                                                    a==>cccagg|
      #||                                                                    x + y|
      #||                                                                         |
      #||                                                                    dddd(bb x + ybb/\SUC n /\SUC nccc|
      #||/\|
      #|||
      #|case 150
      #|||
      #||   |
      #|| ddddgg|
      #|||
      #|| fx + y|
      #|| )|
      #||  ==>|
      #||     x + y|
      #||     ==>!x.|
      #||  ccc x + y/\==>ggccc|
      #|case 151
      #||fSUC neeeeeeeeSUC nggcccfhhhhhhhhhhhhhhhheeeeeeee|
      #||                                                     |
      #||                                                     )|
      #||                                                    |
      #||  ==>.==>dddd==>bb.SUC na .|
      #||       bb|
      #||            /\.ccc|
      #||                  x + y.  .|
      #||                               |
      #||                               (x + y|
      #|case 152
      #||  |
      #|| (|
      #||  |
      #||  f hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #|| aa|
      #||     ==>|
      #||     !x.|
      #||     gg|
      #||  |
      #||    |
      #||   |
      #||   )gg|
      #||SUC n ccc!x..a|
      #||     .x + y|
      #||     SUC n|
      #||bbccc|
      #||     hhhhhhhhhhhhhhhh|
      #||     a|
      #||  |
      #||     f(==>|
      #||   hhhhhhhhhhhhhhhh|
      #||     |
      #||   .f|
      #||    |
      #||  eeeeeeee|
      #||!x.==>/\|
      #||   a hhhhhhhhhhhhhhhheeeeeeeeeeeeeeee/\|
      #||   (f|
      #||     hhhhhhhhhhhhhhhh.|
      #||       .. |
      #||     ccc..a  .ccc|
      #||     f|
      #||hhhhhhhhhhhhhhhheeeeeeee|
      #|case 153
      #||!x.f  eeeeeeeex + y  |
      #|||
      #|case 154
      #||bb|
      #||   a!x. )ccc ==>bbaSUC n)x + y..a==>bb ==>  !x.x + yeeeeeeee!x.eeeeeeee|
      #||                                                                   . SUC n.|
      #||                                                                  bb)!x.|
      #|| gg(x + y|
      #|case 155
      #||f|
      #||  ggfSUC n|
      #||               ==>cccbb==>   (|
      #||                              x + ygg   |
      #||                               )bb  ==>hhhhhhhhhhhhhhhh|
      #||                                 ggccc  |
      #||                              (  )cccaSUC n|
      #||                              |
      #||                              ==>ccca|
      #||                              |
      #||                              )f|
      #||                              |
      #||                              gg|
      #||                              |
      #||                              ==>bbbbf|
      #||                              bbf     |
      #||  SUC neeeeeeee|
      #||     )ddddccc|
      #||           |
      #||                )eeeeeeeedddddddd==>eeeeeeee|
      #||                          hhhhhhhhhhhhhhhh|
      #||                              |
      #||                              /\ccc!x.|
      #||                    |
      #||            !x.fdddd () |
      #||   |
      #||      SUC neeeeeeeeccc/\ccc|
      #|| x + y|
      #|case 156
      #||==>/\aSUC n..     |
      #||            .==>    SUC n|
      #||==>SUC nhhhhhhhhhhhhhhhh ..   |
      #||eeeeeeee..|
      #||       x + y)() !x..hhhhhhhhhhhhhhhhSUC n.bbbb|
      #|case 157
      #|||
      #|| x + y/\|
      #||x + y /\ |
      #|| |
      #||SUC naSUC n|
      #||     |
      #|||
      #||SUC n  |
      #||      ccc|
      #||     /\!x.|
      #||        |
      #||        |
      #||      (   |
      #||     |
      #||      cccx + yf(|
      #||       ccc(|
      #||     fa|
      #||     |
      #||     abbf|
      #|case 158
      #||afbb/\fccc  (/\(eeeeeeee/\|
      #||              dddd ==>/\|
      #||                    cccx + y  |
      #||                    |
      #||                    |
      #||                       hhhhhhhhhhhhhhhh|
      #||                     (|
      #||              |
      #||                !x. x + yadddd accc dddd|
      #||  |
      #||   x + y|
      #|case 159
      #||SUC n!x.|
      #||dddd  ccc dddd  |
      #||eeeeeeee|
      #||      )agg==> |
      #||          |
      #||           |
      #||          ddddccc|
      #||          !x.  |
      #||          eeeeeeee /\)ccc|
      #||          /\|
      #||      dddd!x.hhhhhhhhhhhhhhhh|
      #||          ddddaaf|
      #||dddd(x + y|
      #||      (( |
      #||          |
      #||                (|
      #|| bbafSUC nf|
      #|| |
      #||    hhhhhhhhhhhhhhhh|
      #||      |
      #||          |
      #||         |
      #||        |
      #||        f)bb( bb  |
      #||    eeeeeeee|
      #||       )gg(|
      #||     hhhhhhhhhhhhhhhhx + y|
      #|||
      #||       fbb|
      #||          ==>(gg    |
      #|case 160
      #||   |
      #||    /\hhhhhhhhhhhhhhhh|
      #||        (gg(bb)|
      #||      x + y|
      #||          !x.ccc|
      #||          eeeeeeeea!x.|
      #||          |
      #||          a==>cccf|
      #||              (|
      #||          hhhhhhhhhhhhhhhheeeeeeee|
      #||          dddd|
      #||          |
      #||          cccccc|
      #||          |
      #||             x + y   |
      #||          ==>eeeeeeee|
      #||          (   ggccc|
      #||(f|
      #||      a)==>|
      #||   |
      #||   |
      #||         eeeeeeeef|
      #||          ( bbdddd|
      #||     |
      #||       aSUC n|
      #||       eeeeeeeex + y|
      #||           |
      #||          !x.|
      #|||
      #|||
      #|| x + y(|
      #||x + yfccc==>ccc|
      #||       )==>ccc|
      #|||
      #|case 161
      #|||
      #|| |
      #||   x + y    dddd|
      #||   |
      #||    gg.dddd.|
      #||           feeeeeeeeeeeeeeee  ( SUC n |
      #||   /\ |
      #||ggx + ygg==>|
      #|case 162
      #||( |
      #|| )x + y)f|
      #||          SUC n|
      #||          |
      #||          )x + y|
      #||           SUC nhhhhhhhhhhhhhhhhf|
      #||        |
      #|| a/\x + y|
      #||       !x.hhhhhhhhhhhhhhhh|
      #||       !x. )  /\)|
      #||      |
      #|||
      #|| ==>dddd ==>( f|
      #||          eeeeeeee|
      #||    gg |
      #||          (bba|
      #||          SUC n|
      #||          f|
      #|||
      #||   SUC nf|
      #||  bbbbeeeeeeee!x.|
      #|case 163
      #||ddddeeeeeeeef(==>ccc!x.SUC n|
      #||==>!x.cccccc.f|
      #|||
      #|case 164
      #|||
      #||   gg ddddhhhhhhhhhhhhhhhh|
      #||  SUC ncccaf|
      #|||
      #||    |
      #||  aSUC n|
      #|| ahhhhhhhhhhhhhhhh|
      #||   /\ |
      #|| |
      #||    |
      #||  f|
      #||    hhhhhhhhhhhhhhhh|
      #||      |
      #||     hhhhhhhhhhhhhhhh|
      #||     ggeeeeeeee!x.bb|
      #||a==>|
      #|| a|
      #||  adddd f|
      #|| x + ya(|
      #||    gg|
      #||     |
      #||     |
      #||     x + y|
      #||     dddd|
      #||       ==>|
      #||         x + y eeeeeeee|
      #||    |
      #||     eeeeeeee|
      #||    )|
      #||     gg|
      #||     f!x.gg|
      #||       |
      #||     bb |
      #||     |
      #||     !x.|
      #||     |
      #||     !x.f|
      #||     x + yeeeeeeeefhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhax + y|
      #||  |
      #||     SUC n|
      #||     |
      #|case 165
      #||x + y (|
      #||           |
      #||        f|
      #||           hhhhhhhhhhhhhhhh  gg|
      #||            )ddddcccSUC n|
      #||         x + y!x.(dddd x + y  (bb |
      #||                              |
      #|||
      #||   x + y)    !x.a  |
      #||   SUC n==>|
      #||               |
      #||               (|
      #||              |
      #||             hhhhhhhhhhhhhhhhgghhhhhhhhhhhhhhhh|
      #||                              |
      #||                                |
      #||                              !x.x + y|
      #||                              /\cccgg|
      #||                              x + y|
      #||                f      |
      #||                    (f !x.  bb!x.|
      #||                          ==> hhhhhhhhhhhhhhhh  |
      #||                      |
      #||    |
      #||      )==>dddd|
      #||       )|
      #||       |
      #||eeeeeeee  fgg|
      #||   |
      #|case 166
      #||. .!x.|
      #|| |
      #||  a  ==>!x.x + y|
      #|||
      #||    .dddd.  x + y|
      #|||
      #|case 167
      #||   |
      #||      |
      #||        (|
      #||       |
      #|||
      #||    bbbb |
      #||bbx + y/\ccc|
      #||==>|
      #||   ==>eeeeeeeehhhhhhhhhhhhhhhh|
      #||               |
      #||              ccc|
      #||                 bb   eeeeeeeex + yhhhhhhhhhhhhhhhh ggx + y|
      #||                 gg)|
      #||                    eeeeeeeeSUC n) |
      #||              eeeeeeee  ==>x + y(f  |
      #||               f) SUC nhhhhhhhhhhhhhhhh   a  |
      #||                   x + yddddgga/\   eeeeeeeecccgg) )f hhhhhhhhhhhhhhhh/\!x.(a)|
      #||  ( eeeeeeee!x.x + y/\|
      #||    SUC nhhhhhhhhhhhhhhhh  gggg|
      #||                                ggax + y|
      #|case 168
      #||hhhhhhhhhhhhhhhh |
      #||  ddddccc|
      #||          a==>!x.|
      #||          ==>dddddddd|
      #||           hhhhhhhhhhhhhhhh|
      #||             ==>  |
      #||          f==>  |
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||          |
      #||            (!x.   hhhhhhhhhhhhhhhh|
      #||          aggbbhhhhhhhhhhhhhhhhx + y|
      #||          !x.|
      #||  /\|
      #|case 169
      #||bb|
      #||f  gg|
      #|| !x.  cccSUC n|
      #||          hhhhhhhhhhhhhhhh/\|
      #||eeeeeeee==>SUC n|
      #||!x.(!x.)   |
      #||       bb)x + y|
      #||          |
      #||          x + y|
      #||          !x.==>|
      #||          ggx + y|
      #||          SUC ndddd|
      #||          gg|
      #||          cccx + yfhhhhhhhhhhhhhhhh/\x + y/\|
      #|||
      #||gg!x.ccc/\fccc|
      #|case 170
      #||ccc==>==>bbdddd/\|
      #||        ==> !x.|
      #||  /\ ( (/\.hhhhhhhhhhhhhhhh(SUC n|
      #||          |
      #||          eeeeeeee|
      #||          x + y|
      #||          a.eeeeeeee .|
      #||          bbhhhhhhhhhhhhhhhh|
      #|| eeeeeeee|
      #||  eeeeeeeehhhhhhhhhhhhhhhh|
      #||   ccc ..ccc f(SUC n ... |
      #||          .  |
      #||eeeeeeee ccc|
      #|case 171
      #||/\a|
      #|| eeeeeeee).gg.|
      #||          |
      #||             |
      #||  . . !x.dddd ddddccc!x.f|
      #||.!x.bb /\/\  bb..|
      #|| .|
      #|| .eeeeeeeefSUC n|
      #|case 172
      #|| x + ya/\hhhhhhhhhhhhhhhha|
      #||                                ().bbSUC naeeeeeeee|
      #||   hhhhhhhhhhhhhhhh  x + y    |
      #||                               .==>ccc.. hhhhhhhhhhhhhhhheeeeeeee|
      #||                                                                 |
      #||  bbeeeeeeee|
      #||   ccc!x.==>bb!x...x + yahhhhhhhhhhhhhhhhfeeeeeeeehhhhhhhhhhhhhhhh.==>/\ SUC n)|
      #|case 173
      #||fhhhhhhhhhhhhhhhhgg   |
      #||                     /\feeeeeeeeSUC n|
      #||                         gg |
      #||                           /\|
      #||                              ==>a==>bb|
      #||                              ==>a ==>  (|
      #||                               ==>/\bb|
      #||   |
      #|| !x.fbbbbhhhhhhhhhhhhhhhh)    !x.|
      #||                               ==>) bb|
      #||                               eeeeeeeebb|
      #||                              |
      #||                            SUC n|
      #||                              )!x.==>|
      #||                              |
      #||                              |
      #||                              /\|
      #||                              |
      #||                              hhhhhhhhhhhhhhhh)hhhhhhhhhhhhhhhh==>|
      #||                              /\|
      #||                            bbhhhhhhhhhhhhhhhh|
      #||                            eeeeeeeeggaa|
      #||                           x + ya|
      #||                           |
      #||                            afhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                           f  x + y !x.|
      #||                               !x.|
      #||ddddx + y  )|
      #|| |
      #|case 174
      #||fbb  /\SUC nfa|
      #|| )(x + ydddd x + y|
      #||           !x.gg |
      #||     eeeeeeee|
      #||       |
      #|| |
      #|case 175
      #|| ggeeeeeeee|
      #||         f(|
      #||                |
      #||               (x + y|
      #||               a|
      #||                    |
      #||                  x + y)==>|
      #||                          dddd eeeeeeee|
      #||                              /\|
      #||                               SUC nhhhhhhhhhhhhhhhh|
      #||     gg|
      #||            |
      #||         |
      #||           |
      #||               hhhhhhhhhhhhhhhh|
      #||              x + yx + yccc gg|
      #||               |
      #||                   |
      #||                   |
      #||                    |
      #||                   SUC n==>  dddd|
      #||                |
      #||                |
      #||              |
      #||          !x./\)|
      #||                     |
      #||                  |
      #||                     eeeeeeeef  |
      #||                      ddddhhhhhhhhhhhhhhhhbb(accc|
      #|case 176
      #||==>dddd==>bb |
      #||  !x./\ccc|
      #||a|
      #||     hhhhhhhhhhhhhhhh|
      #||   bbeeeeeeee|
      #||   |
      #||       eeeeeeee!x.|
      #||       bbf|
      #||         |
      #||       ahhhhhhhhhhhhhhhh|
      #||          )|
      #||          (|
      #||         |
      #||          eeeeeeeebb|
      #||          |
      #||          ==>|
      #||       |
      #||         )(x + y|
      #||          a==>!x.bb|
      #||          |
      #||            |
      #||          |
      #||          |
      #||          SUC nhhhhhhhhhhhhhhhh|
      #||          (==>x + y|
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||        hhhhhhhhhhhhhhhh==>eeeeeeeeccc|
      #||          |
      #||          |
      #||          bb/\|
      #||              /\   |
      #||          ==>|
      #||      f|
      #||    bb|
      #|||
      #|| ax + y)|
      #||          ((x + y|
      #||          x + y  |
      #||           addddhhhhhhhhhhhhhhhh !x.|
      #||          |
      #||          !x.hhhhhhhhhhhhhhhh|
      #||          (f|
      #||          gg|
      #||          |
      #||          SUC n|
      #||          |
      #||          |
      #||          |
      #||          x + yccc|
      #||          dddd|
      #||          a)gg|
      #||          |
      #||          |
      #||          |
      #||          |
      #||          /\SUC n |
      #||)  |
      #||         SUC ngg  |
      #||                SUC n|
      #||          x + ySUC n|
      #||          !x. f|
      #||          |
      #||           ==>/\eeeeeeee|
      #||          ggeeeeeeee|
      #||           a  |
      #||          a((|
      #||          SUC ngg|
      #||          (ccc  |
      #||          |
      #||          (|
      #||          dddd|
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||          SUC n|
      #||          !x.|
      #||          aa|
      #||          )ddddfddddf==>|
      #||hhhhhhhhhhhhhhhh|
      #|| ccc|
      #||    ==>ggbb|
      #||ccc|
      #||       |
      #||    |
      #||      ccc|
      #||          hhhhhhhhhhhhhhhh|
      #||          hhhhhhhhhhhhhhhhahhhhhhhhhhhhhhhhbb|
      #||          |
      #||          fdddd|
      #||          SUC nx + y==>a   a|
      #||          eeeeeeee|
      #||          bb ccc!x. (|
      #||          (eeeeeeee|
      #||          (   |
      #||          fSUC n|
      #||          ==>|
      #||      |
      #||      eeeeeeeedddd(SUC n|
      #|case 177
      #||.. |
      #||   ccc(==>ccc  ./\ .hhhhhhhhhhhhhhhh.bb|
      #||    hhhhhhhhhhhhhhhh  .|
      #||   .. .a|
      #|case 178
      #|| cccdddd    )   f/\bb  gg   )ggccc/\|
      #||                              hhhhhhhhhhhhhhhh|
      #||                              |
      #||                              hhhhhhhhhhhhhhhh|
      #||                              |
      #||                              eeeeeeeegg|
      #||                              ==>|
      #||                              |
      #||                              |
      #||                              |
      #||                                !x.bb  ==>|
      #||                              bba|
      #||                              )SUC n(|
      #||                              |
      #||   SUC n|
      #||  |
      #||      |
      #||         !x.(   ccc   a|
      #||         )cccccccccf|
      #||                          |
      #||                              |
      #||                             |
      #||                             feeeeeeee|
      #||                             ( SUC nbbbbhhhhhhhhhhhhhhhh|
      #||                (ddddeeeeeeeecccfSUC n|
      #||                              /\==>ccc|
      #||                                  |
      #||                               ggdddd)bbhhhhhhhhhhhhhhhh|
      #||                              bb   |
      #||                              |
      #||                              gg==>|
      #||                                !x. |
      #||                              gg)|
      #||                              (|
      #||                              |
      #||                              bb|
      #||                              x + y |
      #||                              (|
      #||                              ==>|
      #||                              dddd|
      #||                              eeeeeeee!x.|
      #||                              SUC n!x.!x.|
      #||ccc    accc|
      #||                gg|
      #||                  f!x.==>dddd  SUC n==>ccc(f|
      #|| |
      #|case 179
      #||..a (  f|
      #|||
      #||   !x.|
      #||  .SUC nccc.|
      #|| ..!x.!x.|
      #|||
      #||dddd|
      #||  |
      #||  SUC n|
      #||f   .!x. |
      #||   ..|
      #|case 180
      #||..hhhhhhhhhhhhhhhh|
      #||    x + ybb|
      #|| .. ==>f|
      #||   bbggdddd|
      #||  ==>ddddx + ya|
      #||eeeeeeee ==>  |
      #|||
      #|case 181
      #||bb   |
      #||  (==>/\ |
      #||              bbcccddddSUC n!x.|
      #||                      hhhhhhhhhhhhhhhheeeeeeeehhhhhhhhhhhhhhhh==>gg     dddd |
      #||                                                                    ==>bb|
      #||                                                                   |
      #||                                                                    /\|
      #||                                                                    eeeeeeee|
      #||                                                                       dddd |
      #||                                                                          /\x + y|
      #||!x.(|
      #||         ccc af|
      #||                /\/\SUC nbb|
      #||                             !x.)    !x.ggeeeeeeeex + y)x + y (|
      #||                                                                   bbbb|
      #||                                                                    SUC n|
      #||                                                                      x + yhhhhhhhhhhhhhhhh|
      #||                                                                    eeeeeeee/\|
      #||                                                                 |
      #||                                                                  hhhhhhhhhhhhhhhh|
      #||    eeeeeeeeSUC nf) bbSUC n|
      #||x + yhhhhhhhhhhhhhhhhf cccgg|
      #|case 182
      #|||
      #|| )ccc|
      #||    bbccc==>SUC n|
      #||eeeeeeeebbhhhhhhhhhhhhhhhh.gg|
      #|||
      #|case 183
      #|||
      #|| SUC n ax + y|
      #||          |
      #||          SUC nbb|
      #|||
      #||     )a!x./\|
      #||   ==>|
      #||            /\SUC n|
      #||          hhhhhhhhhhhhhhhh|
      #||             !x. ggbb  |
      #||          ==>|
      #||          ddddx + y|
      #||          f|
      #||          hhhhhhhhhhhhhhhh) |
      #||          hhhhhhhhhhhhhhhh|
      #||   |
      #|| |
      #||   !x.))bb/\()a |
      #||            eeeeeeee|
      #||          |
      #|case 184
      #|| |
      #||  ccccccagg|
      #||     eeeeeeeedddd|
      #|| x + yhhhhhhhhhhhhhhhh|
      #|| dddd!x./\ddddfccceeeeeeee|
      #|| f..eeeeeeee|
      #||.af!x.a|
      #||a)/\.bb|
      #||     !x.aeeeeeeee|
      #||  |
      #||     |
      #||        )|
      #|case 185
      #||  (  |
      #||   x + ydddd|
      #||hhhhhhhhhhhhhhhhgg|
      #|| |
      #||     dddd|
      #||   !x.)    f|
      #|| hhhhhhhhhhhhhhhhSUC nccchhhhhhhhhhhhhhhh|
      #||      |
      #||  ==>x + yhhhhhhhhhhhhhhhh|
      #|| ccc|
      #||   |
      #|case 186
      #||!x.a ccc|
      #||     |
      #||     x + y|
      #||     |
      #||     dddd|
      #||     hhhhhhhhhhhhhhhh|
      #||       accc|
      #||     |
      #||     |
      #||       f f |
      #||     ==>|
      #||     )|
      #||     |
      #||     |
      #||     f|
      #||     f|
      #||     )!x.|
      #||     a  |
      #||     ccc)==>cccgg!x.|
      #||     /\(|
      #||     (|
      #||     hhhhhhhhhhhhhhhh|
      #||     |
      #||     x + y|
      #||      !x.SUC n)|
      #||     f!x.bb|
      #||     ggf)|
      #|| ==>dddd |
      #||  |
      #|case 187
      #|||
      #||  bb==>x + y/\!x.|
      #||          ccc|
      #||          hhhhhhhhhhhhhhhheeeeeeee|
      #||          |
      #||          |
      #||          (x + y|
      #||          !x. f|
      #||            hhhhhhhhhhhhhhhheeeeeeee!x.x + y|
      #||          /\!x.aSUC nx + ycccccc|
      #||    )bb  |
      #||   !x./\|
      #||      hhhhhhhhhhhhhhhheeeeeeee|
      #||        )/\   bb|
      #||          /\dddd|
      #||          )eeeeeeee|
      #||            ==>SUC nf|
      #||           ddddgg ccc  |
      #||          f)ddddbba |
      #||           bbSUC n|
      #||        ==>|
      #||        SUC n hhhhhhhhhhhhhhhhSUC n==>(!x.|
      #||         dddd|
      #||        (|
      #||          |
      #||           ccc(bb|
      #||          /\(==>ddddSUC n)|
      #||        |
      #||         /\  !x.(hhhhhhhhhhhhhhhh|
      #||          )|
      #||          |
      #||          (|
      #||          eeeeeeee|
      #|| hhhhhhhhhhhhhhhhbb|
      #|| !x.bb  |
      #||      ==>a   ==>f|
      #||    ccc      )f|
      #||     aSUC n|
      #||      |
      #||        ccchhhhhhhhhhhhhhhh|
      #||      ) |
      #||      SUC n/\gg|
      #|| (eeeeeeee==>!x.==> |
      #||          |
      #||          f    hhhhhhhhhhhhhhhh|
      #|||
      #|| )|
      #|| x + ycccf(|
      #||          !x./\(|
      #||             gg gg bb|
      #||          /\|
      #||    |
      #||        /\(x + y|
      #||           ggbb(/\|
      #|||
      #||       (|
      #|case 188
      #||()SUC n|
      #||hhhhhhhhhhhhhhhh|
      #||     ==>|
      #||     |
      #||     SUC n|
      #||gg |
      #||    x + ybb|
      #|||
      #||   x + ya|
      #||     bb==>x + y|
      #||   cccdddd|
      #||     |
      #||     |
      #||     /\  |
      #||      gg|
      #||     SUC n!x.|
      #||     x + y)|
      #||     )|
      #||     |
      #||     |
      #||     bbbb |
      #||   |
      #||  /\/\|
      #||     eeeeeeeehhhhhhhhhhhhhhhh|
      #||     /\|
      #||     aggeeeeeeee|
      #||     !x.x + y|
      #||     !x.|
      #||     x + y|
      #||     gg|
      #||     |
      #||     |
      #||       |
      #||     gggg|
      #||     eeeeeeeegg|
      #||     !x.bb|
      #||     |
      #||     )eeeeeeeeccc!x.|
      #||      cccfdddd|
      #||     ==>|
      #||     hhhhhhhhhhhhhhhh|
      #||     |
      #||     bbccc|
      #||     |
      #||     ccc|
      #||     |
      #||     |
      #||     eeeeeeee|
      #||        !x.hhhhhhhhhhhhhhhh |
      #||      SUC n|
      #||      SUC n|
      #||      hhhhhhhhhhhhhhhhgg!x.|
      #||     |
      #||     eeeeeeee|
      #||      SUC n==>x + y==>|
      #||      bb(SUC neeeeeeee|
      #||     |
      #||     ==>/\(a|
      #||     ddddf|
      #||     gg|
      #||     |
      #||     SUC nSUC n  cccx + y|
      #|||
      #|| f|
      #||    ()|
      #||     )gg|
      #||     dddd |
      #||        |
      #||     !x. |
      #||      a)|
      #||     |
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     f)|
      #||     dddd|
      #||       !x.SUC ndddd |
      #||     hhhhhhhhhhhhhhhh|
      #||      x + y==>|
      #||     |
      #||     |
      #||     ddddf|
      #||     a)eeeeeeee|
      #||     |
      #||     /\ gg/\gg|
      #||     |
      #||     |
      #||     f==>|
      #||     ==>|
      #||     f|
      #||     |
      #||     bb==>)!x.|
      #|| bb|
      #|case 189
      #|| |
      #||   a|
      #||a!x.|
      #||      hhhhhhhhhhhhhhhheeeeeeee|
      #||                              |
      #||                              |
      #||                               /\|
      #||                              dddd|
      #||                              hhhhhhhhhhhhhhhh)|
      #||                              f)|
      #||                              dddd|
      #||                              eeeeeeee==>/\|
      #||                              )fx + yhhhhhhhhhhhhhhhheeeeeeeef|
      #||eeeeeeeex + y()hhhhhhhhhhhhhhhhgg|
      #|case 190
      #||==>|
      #||==>ahhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||      hhhhhhhhhhhhhhhh==>eeeeeeeeSUC n|
      #||  )ccc)!x./\|
      #||          ccc/\(ccc|
      #||           aSUC ngg |
      #||            eeeeeeee|
      #||          ddddhhhhhhhhhhhhhhhh==>(|
      #|||
      #|||
      #||  gg|
      #||  bbf  !x.SUC nbb==>bb|
      #||     ==>(bb  |
      #||    !x.|
      #||       bb  |
      #||          |
      #||          hhhhhhhhhhhhhhhhSUC n|
      #||          (|
      #||          x + yeeeeeeee(|
      #||eeeeeeeegg(|
      #||          /\dddddddd|
      #||          ddddSUC n|
      #|| )/\ccc|
      #|| |
      #|case 191
      #||ddddSUC n!x.fSUC n|
      #||  bb|
      #||   ggf|
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||           f f    |
      #||  gg|
      #||       gg)|
      #||          dddda|
      #||          |
      #||          |
      #||          (ffdddd==>eeeeeeee(gghhhhhhhhhhhhhhhha|
      #||==>|
      #||hhhhhhhhhhhhhhhhf|
      #||)|
      #|case 192
      #||)hhhhhhhhhhhhhhhh|
      #|| cccddddhhhhhhhhhhhhhhhh     |
      #||                              bbSUC nddddfx + ygg|
      #|case 193
      #|| (|
      #||  eeeeeeee==>|
      #||    |
      #||   hhhhhhhhhhhhhhhhf|
      #|case 194
      #|| ccchhhhhhhhhhhhhhhhbb|
      #||                        |
      #||                         dddd)==>f |
      #||   ddddx + y|
      #|| /\af) ggeeeeeeee)bb ff/\  bb  /\|
      #||                              |
      #||                              /\a|
      #||hhhhhhhhhhhhhhhh|
      #||                  hhhhhhhhhhhhhhhh|
      #||                      x + y|
      #||                        |
      #||                         /\|
      #||                          |
      #||                        |
      #||                          ==>)ccc|
      #||                 ==>/\!x.  |
      #||    |
      #||  |
      #||     |
      #||     ccc|
      #||     /\aaSUC n(dddda/\)f==>bb|
      #|case 195
      #||==>!x.  ..a!x.x + y|
      #|| |
      #||ddddfaf|
      #|case 196
      #||ahhhhhhhhhhhhhhhh(|
      #||ccc    |
      #||          ./\   (|
      #||agg  ) (SUC n|
      #||        !x.f==>a|
      #||        |
      #||          (eeeeeeeebbf|
      #||)|
      #||  dddd|
      #||  bbSUC nSUC nf|
      #||eeeeeeee(x + y|
      #||          ccc==>|
      #||         f .eeeeeeee|
      #||x + y|
      #|case 197
      #||==>|
      #||  |
      #||    eeeeeeee|
      #||   eeeeeeee|
      #||       hhhhhhhhhhhhhhhha|
      #|| hhhhhhhhhhhhhhhh/\|
      #||   ==>eeeeeeee|
      #||     /\bbSUC n |
      #||     eeeeeeee |
      #||    ==> |
      #||        hhhhhhhhhhhhhhhh|
      #||        ==>|
      #||          |
      #||          ==>|
      #||          hhhhhhhhhhhhhhhh|
      #||          !x.SUC nddddgg|
      #||        f  |
      #||          |
      #||          !x.|
      #||          (x + ybb|
      #||          bbccc|
      #||          hhhhhhhhhhhhhhhh(|
      #||   x + y|
      #||cccbb |
      #|| )  gg|
      #||     ccc|
      #||          |
      #||          eeeeeeeehhhhhhhhhhhhhhhh|
      #||          |
      #||          |
      #||          aeeeeeeee|
      #||          f/\SUC n  |
      #||          bb!x.|
      #||           SUC n|
      #||          |
      #||           f|
      #||        eeeeeeee|
      #|case 198
      #|||
      #||/\f(bb/\   bb|
      #||  f(x + y/\/\|
      #||f|
      #||    (  gg/\f dddd|
      #||  |
      #||   abbx + yhhhhhhhhhhhhhhhh|
      #|| (|
      #||   |
      #||         (eeeeeeee |
      #||          (|
      #||          hhhhhhhhhhhhhhhhccc|
      #||          bb|
      #||          |
      #||          |
      #||          |
      #||          ==>|
      #||      ==>|
      #||          !x.)  |
      #|| |
      #|case 199
      #|| |
      #||  dddd(hhhhhhhhhhhhhhhhggbb|
      #||          f |
      #||                 !x.hhhhhhhhhhhhhhhh|
      #||                    eeeeeeee a)|
      #||              |
      #||                 /\ccc|
      #||                  ahhhhhhhhhhhhhhhh|
      #||                  bb  hhhhhhhhhhhhhhhh(fx + y|
      #|| bb|
      #||a)hhhhhhhhhhhhhhhhSUC n|
      #||    dddd==>!x.|
      #||               ( bb/\ ccc|
      #||       bbccc  bbeeeeeeeeccc|
      #||          ccc  a|
      #||                     |
      #||                 |
      #||                    dddda !x.|
      #||                   SUC ngg==>|
      #||    |
      #|| )f    ccca|
      #||     |
      #||       (hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh(ddddaa|
      #|||
      #|case 200
      #||   )eeeeeeee |
      #||  |
      #||fggSUC ndddd).eeeeeeeehhhhhhhhhhhhhhhh/\!x..|
      #||(|
      #|case 201
      #||x + y(( a/\..SUC n  .hhhhhhhhhhhhhhhh/\f) ...f.dddd|
      #||                                         dddd)/\!x.     eeeeeeee |
      #||bb  cccddddgg|
      #||   gga/\!x..bb).SUC n|
      #||                  |
      #||                     ..|
      #||                   ( )   |
      #||                        ...   |
      #||      !x.ddddgg)==>!x.)dddd(.|
      #||                      eeeeeeee(....|
      #||                                   dddd  /\a==>==> dddda==> )  |
      #||  cccaSUC n|
      #|case 202
      #|| f|
      #||   (eeeeeeeeeeeeeeeex + y|
      #||     ccc SUC n(  ddddeeeeeeee/\|
      #||                  SUC nx + y|
      #||                     |
      #||                    SUC n ==>x + yax + yhhhhhhhhhhhhhhhhf|
      #||                    fSUC nbb  |
      #|| !x.)|
      #||     bbx + yeeeeeeee |
      #||       (   ==>ccceeeeeeee|
      #||                |
      #||                bbgg /\   |
      #||                 ccc|
      #||                 bb|
      #||          gg!x.==>==> |
      #||                    ==>|
      #||                    dddd|
      #||                    ddddeeeeeeeehhhhhhhhhhhhhhhh|
      #||                    /\SUC nhhhhhhhhhhhhhhhh|
      #||                    |
      #||                    bb (|
      #||                    eeeeeeeef|
      #||                    x + yddddhhhhhhhhhhhhhhhh |
      #||                        )bb|
      #||                    !x.==>|
      #||                    dddd/\eeeeeeee|
      #||                   ==> SUC n/\|
      #||   f  )x + y==>)cccSUC n|
      #||          !x.x + y==>|
      #|||
      #||  |
      #||fSUC n /\  bb|
      #||             eeeeeeee|
      #||                |
      #||                   cccdddd/\hhhhhhhhhhhhhhhh !x. ) |
      #||                   gg|
      #||                   |
      #||            /\|
      #|case 203
      #||gg|
      #||dddd==>x + yaeeeeeeee|
      #|| eeeeeeee)eeeeeeeeaddddccc|
      #|||
      #||   dddd |
      #||          SUC nSUC n==>ccc/\x + ydddd  |
      #||                       ccc|
      #|| ccca/\/\ ==>  |
      #||           |
      #||           f|
      #||             eeeeeeeex + y|
      #||                        hhhhhhhhhhhhhhhh|
      #||                     ==>|
      #||                       eeeeeeeeSUC n|
      #||                       eeeeeeeea==>|
      #||             )|
      #||                dddd|
      #||                |
      #||                    SUC nx + yhhhhhhhhhhhhhhhheeeeeeee!x.x + y|
      #||          ccccccccc ()!x.!x.x + y|
      #||                              x + y|
      #||                              x + ya |
      #||                              (|
      #||                              |
      #||  bbggddddx + y!x.x + y|
      #||                        |
      #||                        |
      #||                        eeeeeeee    eeeeeeee|
      #|| SUC n|
      #||   bb|
      #|case 204
      #||hhhhhhhhhhhhhhhhdddd  |
      #|| |
      #||bbbb.x + y..SUC naccc|
      #|case 205
      #||)  fx + y|
      #||   SUC n|
      #||          |
      #||          gg|
      #||          |
      #||          (|
      #||          |
      #||           eeeeeeee|
      #||          cccSUC n |
      #||          )   dddd|
      #||          bb|
      #||          bbbbggbb(|
      #||          ==>!x.)|
      #||bbcccdddd|
      #||         f((|
      #|| |
      #||a!x.|
      #||     /\hhhhhhhhhhhhhhhh|
      #||gg|
      #||     /\|
      #||      |
      #||       ddddeeeeeeee|
      #||     |
      #||     /\|
      #||      x + y|
      #||         f/\ddddbbx + ya)|
      #||        af|
      #||          |
      #||          |
      #||          |
      #||          eeeeeeee/\|
      #||          ccca|
      #||  |
      #||     x + y    dddd|
      #||       ggSUC nf!x.|
      #||            |
      #||       |
      #||      bb|
      #|case 206
      #||hhhhhhhhhhhhhhhha|
      #||SUC n   ccc|
      #||                 (|
      #||               ==>)!x.|
      #||                      f bbdddd|
      #||                              x + yeeeeeeee!x.)|
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              |
      #||                              dddd==>eeeeeeee!x.|
      #||                 x + y/\eeeeeeee|
      #||                         )aaggeeeeeeee|
      #|| |
      #||   ccc)ggeeeeeeee eeeeeeeeccceeeeeeee  x + yf|
      #||                              x + y|
      #||                              |
      #||                            |
      #||                          |
      #||                            |
      #||                             f    ==>ccc(|
      #||                              a|
      #||                                 x + y hhhhhhhhhhhhhhhh|
      #||                              f|
      #||                              ==>|
      #||                              |
      #||                              SUC n|
      #||                              bb|
      #||                              |
      #||                              |
      #||                              |
      #||                              )gg |
      #||                              ggx + y   SUC n|
      #||                          !x.hhhhhhhhhhhhhhhh|
      #||                               |
      #||                            |
      #||                              ) ==>|
      #||                          hhhhhhhhhhhhhhhh|
      #||                            hhhhhhhhhhhhhhhhddddgg(|
      #||   ==> !x.==>|
      #||                  bb|
      #||                      gg|
      #||                     x + y dddd==>( ccchhhhhhhhhhhhhhhh)hhhhhhhhhhhhhhhh|
      #||          (==>x + y/\eeeeeeeex + y|
      #||            (bb|
      #||               |
      #||                  a    !x.dddd|
      #||                              |
      #||                              |
      #||                     )x + y  x + y|
      #||            |
      #||               a    ==>eeeeeeeef|
      #|case 207
      #||/\|
      #||ggccc/\bb.x + y)SUC nSUC n|
      #||(|
      #||     ==>|
      #||    aa..|
      #||     gg (gg|
      #||eeeeeeee|
      #|case 208
      #||af/\gghhhhhhhhhhhhhhhhbb|
      #||        !x.|
      #||    |
      #|| f/\a|
      #||       eeeeeeeeggfggx + ybb|
      #||      bbeeeeeeeef|
      #||         (f   |
      #||          |
      #||          |
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||          ==>bba|
      #||           |
      #||          hhhhhhhhhhhhhhhheeeeeeee|
      #||          |
      #||          |
      #||          bb |
      #||          eeeeeeeeeeeeeeee|
      #||            (|
      #||          eeeeeeee|
      #||            bb |
      #||          |
      #||          |
      #||          |
      #||          x + y|
      #||          /\ddddeeeeeeee|
      #||    ==>hhhhhhhhhhhhhhhhgg|
      #||          ==>|
      #||a|
      #||  |
      #||     gg)x + y|
      #|case 209
      #|||
      #||  x + y  bbhhhhhhhhhhhhhhhhf(|
      #||                    hhhhhhhhhhhhhhhh |
      #||                        )|
      #||                    hhhhhhhhhhhhhhhh|
      #||                 (!x.|
      #||                hhhhhhhhhhhhhhhh==>|
      #||hhhhhhhhhhhhhhhhSUC n|
      #||     cccSUC n|
      #||  |
      #||      |
      #||        ==>==>|
      #||                  a   |
      #||            f|
      #||  bbeeeeeeee a)==>|
      #||                    x + y|
      #||                   /\|
      #||                    (|
      #||                    SUC n|
      #||                    hhhhhhhhhhhhhhhh==>abb|
      #||                      fa==>|
      #||                    bb(eeeeeeeecccbbeeeeeeee|
      #||                    dddd|
      #||                    ==>SUC n|
      #||                    (SUC n|
      #||                    |
      #||                      ccc   ==>|
      #||hhhhhhhhhhhhhhhh|
      #|case 210
      #|||
      #|||
      #||   hhhhhhhhhhhhhhhh|
      #||  (eeeeeeee|
      #||     !x.bb==>|
      #||     bba|
      #||     f !x.ccc) ff|
      #||     bb/\f|
      #||     |
      #||     f|
      #||     ==>ddddbbSUC nccc  |
      #||     bb!x.fa)|
      #||        |
      #||     hhhhhhhhhhhhhhhh|
      #||     eeeeeeee |
      #||     |
      #||         /\|
      #||        x + ySUC n==>!x.|
      #||     |
      #||     ==>|
      #||     a  |
      #||        |
      #||     |
      #||     !x.|
      #||     |
      #||     |
      #||     a/\|
      #||     ddddeeeeeeee|
      #||   ==>ggf|
      #|||
      #|||
      #|case 211
      #||)|
      #||        (    gg   x + ybb|
      #||                           |
      #||        (|
      #||gg  hhhhhhhhhhhhhhhh  SUC n)gg/\|
      #||   ) )(  )fdddddddd)==>==>bbSUC ndddd)     fa!x. f  eeeeeeeecccggccc/\/\|
      #||)|
      #||      x + y|
      #||     x + y|
      #||     ))bb|
      #||     dddd     ggx + y   ( /\x + y /\bb|
      #||                                       (SUC n|
      #||                                     aSUC n eeeeeeee eeeeeeeeggggbb|
      #||                                                                    gg|
      #||                                                                    |
      #||                                                                      |
      #||                                                                    bb(|
      #||                                                                    a   f bbbb|
      #||                                                                    x + y|
      #||                                                                    ddddccca|
      #||                                                                    |
      #||                                                                    )|
      #||                                                                    |
      #||                                                                    eeeeeeee/\|
      #||                                                                    hhhhhhhhhhhhhhhh|
      #||                                                                     |
      #||                                                                    ==>   x + y)hhhhhhhhhhhhhhhhSUC n|
      #||                                                                      (hhhhhhhhhhhhhhhheeeeeeee fa|
      #||                                                                    x + y|
      #||  ==>eeeeeeee       ==>dddd  ddddcccSUC n (gg          !x.eeeeeeeex + y  f  |
      #||                                                                    (|
      #||      |
      #||    !x.bbddddx + y|
      #||                  gg)afggf|
      #||                     ggbbbbbb(dddd|
      #||                            (SUC nf(|
      #||  gg!x.|
      #|case 212
      #||!x.ggbb|
      #|| |
      #||   |
      #||    dddd==>ddddhhhhhhhhhhhhhhhh(==>gg  ccc |
      #||                                             |
      #||                                            a SUC n ==>|
      #|| |
      #|| gg!x.|
      #|case 213
      #||/\!x.!x.f|
      #||   ddddf/\(|
      #||     eeeeeeee|
      #||     SUC n|
      #||     !x.!x.gg(|
      #||     eeeeeeee|
      #||      eeeeeeeehhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||       /\|
      #||     |
      #||     dddd ggccc|
      #||    bb|
      #||!x.|
      #||     aSUC n|
      #||     hhhhhhhhhhhhhhhh  /\f dddd|
      #||       hhhhhhhhhhhhhhhh(dddd|
      #||      a)|
      #||     )|
      #||       bbgg|
      #||     /\|
      #||     )SUC nx + yhhhhhhhhhhhhhhhhdddd|
      #||     SUC nSUC n!x.|
      #||     /\|
      #||     SUC nSUC nccc|
      #|||
      #||  dddd|
      #||   /\(SUC n|
      #||    bbhhhhhhhhhhhhhhhh|
      #||   bb|
      #||   )|
      #||   SUC n|
      #|case 214
      #||hhhhhhhhhhhhhhhh|
      #||  ==>|
      #||    ddddgg==>SUC nhhhhhhhhhhhhhhhh/\|
      #||ccc ccc  |
      #||!x.hhhhhhhhhhhhhhhh|
      #||         |
      #||          /\.f|
      #||       a|
      #||         hhhhhhhhhhhhhhhh|
      #||         SUC n|
      #||          SUC nhhhhhhhhhhhhhhhh.|
      #||          (==>.(x + y|
      #||   |
      #|case 215
      #||fddddf|
      #||   x + yccc|
      #||. .f ==>|
      #||  ...eeeeeeee|
      #||  .dddd(hhhhhhhhhhhhhhhh==>)ccc|
      #||   .  ==>. |
      #||  .eeeeeeee.x + y|
      #|case 216
      #||dddd)ddddeeeeeeeeeeeeeeeea|
      #||           ..x + y../\|
      #||                          .. .dddd)bb!x.|
      #||   eeeeeeee)|
      #|case 217
      #||/\|
      #||a|
      #||    |
      #||     ccc|
      #||     |
      #||     |
      #||      )a(  SUC nf|
      #||!x.|
      #||    gg|
      #||     ccc|
      #|| ==>!x.!x.SUC n|
      #||    SUC n|
      #||     |
      #||     |
      #||     SUC neeeeeeee|
      #||     f|
      #||    dddd|
      #||  /\!x.f|
      #||     cccccc  !x.x + ySUC n   |
      #||dddd|
      #||    eeeeeeeeSUC n|
      #||   a ==>SUC n/\x + y  x + yeeeeeeee/\|
      #||     |
      #||     ==> gg==>!x.|
      #|case 218
      #||)ddddeeeeeeeedddd   /\cccx + y  ccc bb)|
      #||  ddddhhhhhhhhhhhhhhhhx + y  bbeeeeeeeeggx + y|
      #||                              x + y  |
      #||x + yhhhhhhhhhhhhhhhhSUC n|
      #||adddd ) dddd|
      #||         f!x./\)|
      #||            f  (  fx + y|
      #||            aSUC n|
      #||             /\dddd==>)x + y)  |
      #||        ==>ccc|
      #||              (==>|
      #||                  bba|
      #||               |
      #||                  |
      #||                     a  a    gg bb|
      #||          ggf|
      #||                 bb|
      #|||
      #|case 219
      #|||
      #||  !x.|
      #||  hhhhhhhhhhhhhhhh|
      #||      SUC nhhhhhhhhhhhhhhhh  |
      #||           ccc    x + y |
      #||                  ==>hhhhhhhhhhhhhhhh|
      #||                  |
      #||                  !x.gg(|
      #||                    x + ya|
      #||       |
      #||            |
      #||            ==>|
      #||              |
      #||              |
      #||                  |
      #||                 bb|
      #||                 |
      #||                f==>|
      #||                    dddd|
      #||                    /\f  dddd|
      #||                    |
      #||                    ahhhhhhhhhhhhhhhh|
      #||                    f|
      #||                     bbfagg==>bb!x.x + y!x.|
      #||                     |
      #||                    ==>     |
      #||                      ==>(!x.|
      #||                     !x.  |
      #||       (|
      #||             |
      #||              |
      #||    gg  ))ggdddd bb SUC n  /\|
      #||   |
      #||      bb|
      #||         eeeeeeeecccSUC n|
      #||                 |
      #||                      ) ccc(|
      #||                    |
      #||                     ccc|
      #||                    |
      #||                    |
      #||                     feeeeeeee|
      #||                    dddd|
      #||                    |
      #||                    ==>/\gg/\|
      #||   |
      #||   |
      #||    /\|
      #||          hhhhhhhhhhhhhhhh!x.)fbbbb|
      #||        bb|
      #||            eeeeeeee(ccc|
      #||        SUC n SUC nfgg)|
      #||   |
      #||      (f !x. SUC nhhhhhhhhhhhhhhhh/\x + y|
      #||      )|
      #||   ddddx + y|
      #||      ccceeeeeeeea/\ ==>(|
      #||                    x + y  SUC n|
      #||                    f|
      #||                    |
      #||                    hhhhhhhhhhhhhhhh|
      #||                    |
      #||                    )cccbb|
      #||                    |
      #||                    |
      #||                    eeeeeeee    eeeeeeee|
      #||                    |
      #||                    x + ybb f  |
      #||                     cccf/\a|
      #||                    |
      #||                    |
      #||                    gg|
      #||                    !x.dddd SUC nfa(SUC n|
      #||                    |
      #||                    ddddfgg|
      #||                    !x.)ccc|
      #||                    !x.|
      #||                    |
      #||                       )|
      #||                     ==>|
      #||                         /\|
      #||                    |
      #||                    |
      #||                    ((|
      #||                    ==>!x.(!x.|
      #||                    |
      #||                     )  ==>|
      #||                    SUC n)|
      #||                    |
      #||                      |
      #||                    |
      #||                    hhhhhhhhhhhhhhhh|
      #||                    ccchhhhhhhhhhhhhhhh|
      #||                    |
      #||                    |
      #||                     ==>==>)|
      #||                    ccc ggeeeeeeeef|
      #||                    a|
      #||                      )cccbb  |
      #||                    /\  |
      #||                    eeeeeeeeeeeeeeee|
      #||                    dddd|
      #||                    |
      #||                    |
      #||                    bb|
      #||                     SUC n bb|
      #||   |
      #|case 220
      #||x + ya!x..bbf|
      #||fbbeeeeeeee/\|
      #||      . |
      #||     .f|
      #||     /\  |
      #||     SUC na|
      #||/\x + y|
      #||  x + y|
      #||     f.fgg|
      #||  hhhhhhhhhhhhhhhhahhhhhhhhhhhhhhhh|
      #||       |
      #||     eeeeeeeeSUC n|
      #||     hhhhhhhhhhhhhhhh|
      #||     ....(a)SUC ndddd!x.!x.!x.|
      #|case 221
      #||SUC n |
      #||          |
      #||         SUC n/\(  |
      #||ggbbggx + yhhhhhhhhhhhhhhhh  bb==> f |
      #||                               ==> faggbbccc|
      #||                                          dddd|
      #||                                                 fbb) bb   x + y  |
      #||                                                                    ==>ggbb|
      #||                                                                    /\bbeeeeeeee!x.bb|
      #||          hhhhhhhhhhhhhhhh (dddd  ccc (==>  ==>  gg!x.(  bbddddx + ydddd|
      #||  hhhhhhhhhhhhhhhhf !x.  ==>|
      #|| |
      #|case 222
      #||/\|
      #||    f|
      #||       |
      #||          a!x.SUC nx + y|
      #||          hhhhhhhhhhhhhhhh|
      #||          |
      #||          ==>    a|
      #||          /\ x + y|
      #||             x + y|
      #||     ()    eeeeeeee|
      #||          |
      #||       |
      #||        ccc|
      #||          )hhhhhhhhhhhhhhhh|
      #||          (   |
      #|| aSUC n|
      #|||
      #|||
      #||      |
      #||     )eeeeeeeea|
      #||x + yddddhhhhhhhhhhhhhhhh|
      #||         |
      #||          |
      #||          hhhhhhhhhhhhhhhh|
      #||          (|
      #|||
      #||    |
      #|||
      #||     |
      #||      !x.)|
      #||          |
      #||          |
      #||          |
      #||          |
      #||          |
      #||          SUC n|
      #||     |
      #||          !x.)eeeeeeeedddd|
      #||     SUC nhhhhhhhhhhhhhhhhbb|
      #||        |
      #||          |
      #||          |
      #||          x + y  fahhhhhhhhhhhhhhhh|
      #||        (|
      #||          hhhhhhhhhhhhhhhh|
      #||         |
      #||              dddd (|
      #||       |
      #||         dddd|
      #||         |
      #|||
      #||       x + y|
      #||      (|
      #||     |
      #||     eeeeeeeebb/\a dddd|
      #||        hhhhhhhhhhhhhhhh/\|
      #||          a|
      #||         f   |
      #|| a(|
      #||     SUC n  dddd|
      #||   bbcccdddd/\) SUC neeeeeeee|
      #||          hhhhhhhhhhhhhhhh SUC n  SUC n|
      #||          a  gghhhhhhhhhhhhhhhh   |
      #|| a/\SUC n))dddd|
      #||    (a|
      #||        cccccc/\) )|
      #|case 223
      #||)|
      #||ccc/\|
      #||      x + yx + y==>)ccchhhhhhhhhhhhhhhh  ==>fa|
      #||                    dddd!x.gg ccc  |
      #||                             )  eeeeeeeex + ya SUC n/\gg/\)f a)f|
      #||  |
      #|case 224
      #||(|
      #||      |
      #||     |
      #||       a/\ eeeeeeee|
      #||          eeeeeeee|
      #||           a|
      #||          /\SUC n!x.|
      #||          /\( x + y|
      #||          |
      #||          aaaf!x.|
      #||           |
      #||          hhhhhhhhhhhhhhhh|
      #||          dddd==> |
      #||          gg(|
      #||          |
      #||          a|
      #||          cccbb|
      #||          x + y!x.|
      #||          |
      #||          x + y|
      #||          f  ddddgghhhhhhhhhhhhhhhh!x.|
      #||   |
      #||!x.==>  bbf|
      #||          |
      #||          (dddd|
      #||          SUC n)/\|
      #||          |
      #||           hhhhhhhhhhhhhhhh  /\cccdddd|
      #||          SUC n|
      #||          ggSUC n( |
      #||          !x.x + y(|
      #||     adddd )|
      #||!x.hhhhhhhhhhhhhhhh|
      #||       x + y|
      #||        fa) !x.|
      #||            ==> fa|
      #||          (bb|
      #||          |
      #||          f |
      #|| !x.eeeeeeeea|
      #|case 225
      #|| |
      #||       x + y|
      #||       f==>dddda|
      #||   ==>/\|
      #|||
      #|case 226
      #||!x..|
      #||   ==> |
      #||ccc ==>ccc.|
      #||            f|
      #||          fSUC nSUC n |
      #||ccc==>gg.).bb.|
      #|case 227
      #||SUC na!x.|
      #||bbx + y.gg ...x + y|
      #|| ==>bb==>|
      #||  |
      #|case 228
      #||   )  |
      #||   ggSUC nf /\ !x.(!x.|
      #||         x + y  !x.ccc==> |
      #||    bb SUC n)cccf  hhhhhhhhhhhhhhhh|
      #||                    SUC n|
      #||   gg/\ fhhhhhhhhhhhhhhhh|
      #||           |
      #||              |
      #||             !x.|
      #||              |
      #||               |
      #||             ddddf==>fbb))|
      #|| a|
      #||    x + y( SUC nbb   |
      #||eeeeeeee|
      #||        bb ccca|
      #||              |
      #||                   |
      #||                   eeeeeeee(ccc|
      #||                    hhhhhhhhhhhhhhhh|
      #||                       |
      #|| ==>bb/\gg cccgg gg|
      #||  |
      #|case 229
      #||SUC n bb!x.  |
      #||   )==>SUC n/\SUC nccc      f gg/\|
      #||        ax + yggSUC ndddd|
      #||                     (f  |
      #||          bbx + yddddSUC nSUC ncccccc|
      #||              |
      #||                   !x.  !x.f   ( |
      #||                   |
      #||                !x.bbx + yeeeeeeeeeeeeeeee|
      #||ddddx + y!x.accc |
      #||                  )dddd |
      #||                   ==>)bbx + y|
      #||                              eeeeeeee|
      #||                              |
      #||                              |
      #||                              eeeeeeee|
      #||                              |
      #||                              !x.SUC n(eeeeeeee==>hhhhhhhhhhhhhhhh)|
      #||    |
      #||    |
      #||        |
      #||        |
      #||               |
      #||            hhhhhhhhhhhhhhhh ccc|
      #||        dddd) ddddgg|
      #||                           |
      #||                         |
      #||                               SUC n a  )|
      #||                              (  |
      #||                         |
      #||                          x + y==>ccc|
      #||                     ggbb bbeeeeeeee|
      #||                              ccc|
      #|case 230
      #|||
      #||   |
      #||      !x.==>bbx + y|
      #||ddddSUC n(accc    eeeeeeeeddddfeeeeeeeebb/\)f  hhhhhhhhhhhhhhhheeeeeeee==>  |
      #||                                                                    eeeeeeee ccc|
      #|| fgg)|
      #||       |
      #||          SUC nx + y(==>|
      #||                            |
      #||                          ==>bb|
      #||                                f/\ggbbx + y )/\eeeeeeee  !x. hhhhhhhhhhhhhhhhdddd|
      #||            |
      #||                 x + y!x.f/\ /\|
      #||ffeeeeeeee)  |
      #||              ==>/\/\hhhhhhhhhhhhhhhh(eeeeeeee|
      #||                                         hhhhhhhhhhhhhhhh  |
      #||                                                                bb|
      #||                                                                    |
      #||                                                                    |
      #||                                                                     /\|
      #||                                       SUC n|
      #||                                        f|
      #|case 231
      #||)dddd(     /\/\  /\eeeeeeee !x.bbhhhhhhhhhhhhhhhh  hhhhhhhhhhhhhhhh |
      #||    (hhhhhhhhhhhhhhhheeeeeeeedddd f( SUC n ==>|
      #||                                     ==>)|
      #||         (!x.  a|
      #||        )bbSUC nfx + ybbddddabbgg x + y  hhhhhhhhhhhhhhhhSUC nhhhhhhhhhhhhhhhha|
      #||  eeeeeeeeggbb  ddddSUC n/\!x.hhhhhhhhhhhhhhhh==>    ==>(dddd eeeeeeee|
      #||eeeeeeee|
      #|| a!x.  )hhhhhhhhhhhhhhhh!x.|
      #||                            f!x.eeeeeeeegg  hhhhhhhhhhhhhhhh|
      #||                                |
      #||                                   |
      #||                                 |
      #||                                 |
      #||                                 |
      #||                                  x + yccchhhhhhhhhhhhhhhhSUC nccc|
      #||                                                                    |
      #||                                                                    ==>   |
      #||                                                                    ccc|
      #||                                                                    bb|
      #||                                                                    /\eeeeeeeegga|
      #||                                                                   )|
      #||                                                                    !x. x + yf bb eeeeeeee ccc|
      #||  SUC n(/\|
      #||               ==>ccc|
      #||                 cccdddd af  f!x./\SUC na f==>!x. |
      #|case 232
      #||eeeeeeee(fdddd)fccc|
      #||                    |
      #||                    )ddddggf(hhhhhhhhhhhhhhhh(/\  |
      #||                    ==>/\|
      #||    /\fx + y gg   ccc |
      #||       hhhhhhhhhhhhhhhh( |
      #||           gg/\ )|
      #||      ccc(  bbgg  ccc fa|
      #||                    (x + y   x + y|
      #||   dddd  (x + y ddddhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh)|
      #||                     )SUC n!x.f|
      #||                    !x.ff|
      #||                      hhhhhhhhhhhhhhhhx + y==>|
      #||                     f|
      #||                    fSUC n|
      #||                    (a!x.|
      #|| ==>(!x.eeeeeeeex + yabb|
      #||   a  ggf/\)SUC ngg ggf|
      #||                    |
      #||                    |
      #||                    |
      #||                    |
      #||                    /\|
      #||                    !x.|
      #||                     fcccx + y|
      #||                    /\|
      #||                      /\|
      #||      x + y)  !x.|
      #||   (|
      #||SUC ngg    /\|
      #|case 233
      #||ccc|
      #||gg/\.(..   f|
      #||  !x. |
      #|| |
      #|case 234
      #|| eeeeeeeeddddccc)|
      #||hhhhhhhhhhhhhhhh!x.SUC n)a !x. |
      #||                         feeeeeeeeeeeeeeee (==> ggccc ff|
      #||==>ax + y)!x.ccc|
      #|case 235
      #||)hhhhhhhhhhhhhhhhx + yccc|
      #||     |
      #||     |
      #||     |
      #||     |
      #||     x + y|
      #||      hhhhhhhhhhhhhhhh/\cccaggff|
      #||  x + y/\==>x + yx + y|
      #||     x + y|
      #|| ccc gg/\)|
      #||   hhhhhhhhhhhhhhhh|
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||      |
      #||     ccceeeeeeee|
      #||     hhhhhhhhhhhhhhhh)agg|
      #||     |
      #||     bb(|
      #||x + ySUC n|
      #||     ccc|
      #||     |
      #||     |
      #||     |
      #||     bb adddd  /\==>)cccf|
      #||     ccc |
      #||    |
      #||     eeeeeeee)|
      #||    (ggbb|
      #||     ggdddd|
      #||       a  gg|
      #||     x + ya)|
      #||     ccc|
      #||     |
      #||     (eeeeeeeeaeeeeeeee|
      #||  x + y|
      #||    ==>|
      #||    dddd(dddd|
      #||     ccc|
      #||     ==>hhhhhhhhhhhhhhhh)|
      #||     |
      #||      /\dddd==>ccc/\|
      #||x + y|
      #||  |
      #||    |
      #||    eeeeeeee|
      #||eeeeeeeeSUC n|
      #||    |
      #||     |
      #||     x + y|
      #||     |
      #||     eeeeeeee|
      #||     )|
      #||     ==>|
      #||     ==>|
      #||     agg  |
      #||    bb|
      #||     SUC n|
      #||     |
      #||SUC n|
      #||==>eeeeeeeex + ygg!x.)|
      #|case 236
      #||/\bbx + y/\dddd|
      #||     fx + ybbcccahhhhhhhhhhhhhhhh|
      #||)|
      #||  !x. |
      #||   |
      #||     |
      #||     SUC n|
      #||    ggbbfdddd/\/\/\==>==>|
      #||!x.gg|
      #||     dddd/\|
      #||   |
      #|case 237
      #||gg acccbb ==>fgg.dddd x + y  hhhhhhhhhhhhhhhhgga  ).f x + y|
      #||  /\dddd|
      #|case 238
      #||SUC n|
      #||     !x...)aeeeeeeee|
      #||.|
      #||  .eeeeeeee|
      #||  ((.|
      #||     |
      #||     |
      #|||
      #||  |
      #|case 239
      #|| x + ycccSUC n|
      #||  SUC nhhhhhhhhhhhhhhhheeeeeeee/\|
      #||()!x.f!x.f|
      #||   /\|
      #||   |
      #||     x + yf|
      #||     x + y.|
      #||     f  gg(f|
      #|| |
      #|case 240
      #||dddd(/\SUC n/\.|
      #||hhhhhhhhhhhhhhhh|
      #||                   |
      #||                  hhhhhhhhhhhhhhhh   eeeeeeeeSUC n/\  |
      #|| )|
      #|case 241
      #|| SUC nbb  ==>x + yf|
      #||bbdddda|
      #|| addddggbba!x.|
      #|| /\ |
      #||       hhhhhhhhhhhhhhhh(.eeeeeeee  bba|
      #||    |
      #|||
      #|case 242
      #||ggeeeeeeeex + y!x.SUC neeeeeeee/\/\|
      #|||
      #|| |
      #|case 243
      #||a/\(|
      #||ddddgg))SUC n|
      #||               fccc|
      #||                  )ccc|
      #||ccc|
      #||      |
      #||       ==>  ddddSUC n|
      #||      hhhhhhhhhhhhhhhh|
      #||          eeeeeeeegg) dddd  )|
      #||            ==>hhhhhhhhhhhhhhhhdddd|
      #||               )  SUC n!x.|
      #||dddd!x.==> SUC n|
      #||                 SUC n!x.bb |
      #|||
      #|case 244
      #|| ==>ccc|
      #||ddddccc   dddd(==>dddd!x.cccbb |
      #||                                       eeeeeeeeeeeeeeee)SUC n)dddd)|
      #||a)|
      #|case 245
      #||eeeeeeee)bb|
      #||  SUC n|
      #||     /\f.feeeeeeeegg|
      #|||
      #||  ==>hhhhhhhhhhhhhhhhf==>.|
      #||. gg.(gg|
      #||  ==>ccc.|
      #||    .. |
      #||  ..|
      #||     |
      #||     .|
      #||     ==>bb|
      #|case 246
      #|||
      #||!x.bb|
      #||          gg|
      #||        x + y==>|
      #||       |
      #||       |
      #||        |
      #||       /\|
      #||           |
      #||          |
      #||          bba !x.eeeeeeee(|
      #||          SUC nSUC nx + y |
      #||          hhhhhhhhhhhhhhhh!x.|
      #||           |
      #||          (ccc/\|
      #||          ccc)bbbb|
      #||          ) ( !x. |
      #||           |
      #||          (ggx + y|
      #||          x + ybbbbdddd|
      #||          hhhhhhhhhhhhhhhheeeeeeee|
      #||          x + y   |
      #||            ==>x + y|
      #||          cccgg|
      #||          |
      #||          ddddbb  a|
      #||          hhhhhhhhhhhhhhhhdddd|
      #||          |
      #||          /\f)|
      #||   ) SUC nbbx + ydddd/\gg |
      #||          eeeeeeeedddd|
      #||          |
      #||          |
      #||          |
      #||          |
      #||          ccc|
      #||          gg)|
      #||          dddd|
      #||!x.x + y fcccccc|
      #|case 247
      #||/\gg  |
      #||   (|
      #||       hhhhhhhhhhhhhhhh|
      #||       dddd|
      #||  x + y  eeeeeeeedddd|
      #||. .|
      #||    ==>cccSUC n|
      #||   |
      #||   gg|
      #|||
      #|case 248
      #|||
      #||..!x.bb(==>|
      #||.ccc.)) |
      #|| hhhhhhhhhhhhhhhh|
      #||fhhhhhhhhhhhhhhhh .|
      #||eeeeeeeehhhhhhhhhhhhhhhh.|
      #|case 249
      #||ccc  bb.. |
      #|| eeeeeeee|
      #||hhhhhhhhhhhhhhhh.|
      #||     .  .)|
      #||==>|
      #||   |
      #|case 250
      #|||
      #||    bb|
      #||    |
      #||     |
      #||    hhhhhhhhhhhhhhhh==>|
      #||gg |
      #||  SUC neeeeeeee|
      #|| )|
      #||hhhhhhhhhhhhhhhhdddd(|
      #|||
      #|||
      #||SUC nhhhhhhhhhhhhhhhh|
      #|||
      #||bbx + ydddd|
      #||a dddd|
      #||   /\|
      #||     gg x + y(==>/\gg|
      #||)   |
      #|case 251
      #||f|
      #||==>  a|
      #||x + y abbf  |
      #||          eeeeeeee |
      #||           x + y|
      #||          (|
      #||            |
      #||          (hhhhhhhhhhhhhhhh)|
      #||            hhhhhhhhhhhhhhhh|
      #||             ==>) SUC n|
      #||          ==>|
      #||          |
      #||          dddd|
      #||          |
      #||          dddd|
      #||          gg)|
      #||       bb|
      #||SUC n|
      #||     |
      #||       /\f  fadddd|
      #||          |
      #||          |
      #||           |
      #||/\gg|
      #|||
      #|||
      #|case 252
      #||a   x + ygg|
      #||     ggeeeeeeeex + y(   |
      #||     ==>x + yf|
      #||     ==>eeeeeeee|
      #||      dddd|
      #||     dddddddd|
      #||     ddddccceeeeeeeeccc|
      #|||
      #||   |
      #|| |
      #||   dddda|
      #||   bbSUC nSUC n|
      #||     accc|
      #||     bb==>|
      #||     |
      #||     /\    |
      #||     ggdddd|
      #||     /\|
      #||     aSUC na|
      #||     eeeeeeeeccc|
      #||     |
      #||     /\|
      #||      hhhhhhhhhhhhhhhhSUC nSUC n==>|
      #||)SUC n|
      #|| x + y|
      #|||
      #|case 253
      #||bbeeeeeeee bb  !x.   ==> )  SUC n |
      #||   ccc==>(|
      #||   gggg|
      #|case 254
      #||  a( |
      #||  (  ggbb/\ccc |
      #||SUC ndddd/\fSUC n  |
      #||             |
      #||                |
      #||             SUC nccc|
      #||      gg !x.|
      #||         |
      #||         a/\hhhhhhhhhhhhhhhhccc|
      #||           ddddhhhhhhhhhhhhhhhhgg)==>(|
      #||   hhhhhhhhhhhhhhhh a)dddd|
      #||                    SUC n|
      #||                    hhhhhhhhhhhhhhhh|
      #||                    /\!x.accc|
      #||                    bb|
      #||                    |
      #||                    ggf|
      #||                    bbhhhhhhhhhhhhhhhh|
      #||                     bb f  |
      #||                    !x.==>hhhhhhhhhhhhhhhha|
      #|case 255
      #||/\hhhhhhhhhhhhhhhhx + y |
      #||   x + y!x.SUC ndddd!x. |
      #||        x + y    !x. |
      #||  |
      #|case 256
      #||==>  |
      #||        ==> )eeeeeeee|
      #||                        f  ==>f|
      #||                              |
      #||                              hhhhhhhhhhhhhhhh|
      #||                              )hhhhhhhhhhhhhhhh|
      #||                              (f|
      #||         hhhhhhhhhhhhhhhhSUC n|
      #||(|
      #||   eeeeeeeef bbeeeeeeee(x + y/\x + y|
      #||  x + y   |
      #||     SUC n==>SUC n==>gg!x.(dddd( gg|
      #||                          |
      #||                                !x.a|
      #||                             SUC nhhhhhhhhhhhhhhhh|
      #||                             a )dddd!x.|
      #||ddddSUC n !x.gg|
      #||                eeeeeeeegg )a ==>|
      #||                             bb!x.|
      #|| ddddx + ydddd)a|
      #||  (|
      #||aSUC n!x.|
      #|case 257
      #||ddddx + yf|
      #||            x + yx + y  .fggbbeeeeeeee==>x + yx + ySUC n)    |
      #||                                                             |
      #||                                                                |
      #||                                                             f|
      #||                                                                )|
      #||                                                                 (|
      #||                                                              |
      #||                                                               hhhhhhhhhhhhhhhh..|
      #||                                                                  ==>|
      #||                                                                     |
      #||                                                                     SUC na|
      #||                                                                bbeeeeeeee/\ |
      #||ggbb|
      #||  bbcccSUC n(ccc==>|
      #||                   ))  fadddd|
      #||                              |
      #||                                ==>|
      #|case 258
      #||aSUC n cccgg!x.!x.dddddddd gg)  |
      #||          !x. |
      #||  cccSUC n|
      #||         |
      #||      ))==>   !x.==>hhhhhhhhhhhhhhhh|
      #|| bb(|
      #|case 259
      #||f|
      #||   /\SUC n|
      #||     eeeeeeee|
      #||     |
      #||     !x.|
      #||     SUC n|
      #||     |
      #||     |
      #||     |
      #||     !x.eeeeeeeedddd|
      #||     ddddgg|
      #||     |
      #||     eeeeeeee|
      #||       |
      #||     accchhhhhhhhhhhhhhhh/\|
      #||  eeeeeeeex + y|
      #||   |
      #||     |
      #||     |
      #|| f|
      #||  |
      #||   |
      #||eeeeeeee |
      #||   (eeeeeeeebbccc|
      #||     ddddx + y|
      #||  f hhhhhhhhhhhhhhhh /\af|
      #||     (ccc|
      #||     dddd  ==>|
      #||     /\|
      #||ccc(x + y)|
      #||  )SUC n|
      #||ggeeeeeeee ccc ==>)|
      #|case 260
      #||eeeeeeee!x.x + y SUC ndddd|
      #||   ==>  |
      #|| (bb ahhhhhhhhhhhhhhhhf|
      #||hhhhhhhhhhhhhhhh==>==>|
      #|||
      #||       ggdddd|
      #||             hhhhhhhhhhhhhhhh==>|
      #||                 fhhhhhhhhhhhhhhhhbb|
      #||                  |
      #||               |
      #||               ==>)==>a!x.a /\|
      #||                    |
      #||                    /\a |
      #||                    x + y|
      #||                    hhhhhhhhhhhhhhhh(/\gg bbSUC n hhhhhhhhhhhhhhhh )|
      #||                    a |
      #||                    cccSUC nbbSUC n(|
      #||                    |
      #||                    gg(|
      #||                    dddd(|
      #||                    |
      #||                    |
      #||                    (|
      #||                    !x.hhhhhhhhhhhhhhhhdddd|
      #||                    |
      #||                    x + y|
      #||                    |
      #||                    |
      #||                    |
      #||                    eeeeeeeeSUC n|
      #||                     |
      #||                    eeeeeeee  f|
      #||                    a|
      #||ggdddd  ddddbb|
      #|||
      #|case 261
      #||  fa !x.  /\|
      #||   |
      #|| x + ygg(  f /\dddda cccx + yeeeeeeee   |
      #||                    ==>SUC n|
      #||                    SUC n!x.|
      #||                    |
      #||                    |
      #||                    fccc( bb|
      #||                    /\|
      #||                    SUC n|
      #||                    x + ya/\gg|
      #||        ccc)!x.)      (|
      #||             SUC n  (bbhhhhhhhhhhhhhhhh  x + ydddd|
      #||        |
      #||             SUC n(|
      #||                    dddd|
      #||                      |
      #||                    ddddSUC n|
      #||                    x + y|
      #|case 262
      #||   !x.|
      #||x + y  ccc|
      #||  |
      #|case 263
      #||==>|
      #||gg!x.hhhhhhhhhhhhhhhh|
      #||     |
      #||     (|
      #||     |
      #||ggx + ygg()f|
      #||     ff|
      #||f  x + y|
      #||  )hhhhhhhhhhhhhhhh(|
      #||     ..|
      #||     /\.|
      #||     a==>.ggSUC n|
      #|case 264
      #||x + yx + yeeeeeeeegg)/\hhhhhhhhhhhhhhhh aa|
      #||                    |
      #||                    /\ccc (|
      #||  |
      #||     SUC nSUC n(|
      #||                  SUC neeeeeeee|
      #||                 |
      #||                    eeeeeeee|
      #||                     )ddddhhhhhhhhhhhhhhhhdddd|
      #||                    |
      #||                    ddddf|
      #||                    ==>abb|
      #||                    !x.ccc|
      #||                    (|
      #||                    x + y  x + y(|
      #||(hhhhhhhhhhhhhhhh |
      #||                  |
      #||                  (fbb|
      #||                    aeeeeeeee/\ccc|
      #||dddd(|
      #||              x + y)eeeeeeee|
      #||         /\dddd      x + y|
      #||         )SUC n dddd)eeeeeeee|
      #||                    |
      #||                    ggdddd|
      #||                    |
      #||                    |
      #||                    ccc/\hhhhhhhhhhhhhhhhbb   |
      #||         a|
      #||                hhhhhhhhhhhhhhhh|
      #||             accc /\acccbb|
      #||         |
      #||            |
      #||         /\hhhhhhhhhhhhhhhh|
      #||            |
      #|| !x.hhhhhhhhhhhhhhhhbb|
      #|case 265
      #||(bbf==>/\.x + y.|
      #||hhhhhhhhhhhhhhhh...|
      #||.cccbbbb|
      #||   fhhhhhhhhhhhhhhhh|
      #||  SUC n.|
      #|| |
      #|case 266
      #||!x.) x + y|
      #||ahhhhhhhhhhhhhhhhSUC n|
      #||SUC n   x + ygg|
      #||          |
      #||         SUC n|
      #||          |
      #||            bb (ggbb==>/\ccc|
      #||          f hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhccc|
      #||           )SUC n|
      #||          eeeeeeee|
      #||          |
      #||          |
      #||          |
      #||          ddddddddfx + y|
      #||gg(x + y |
      #||          hhhhhhhhhhhhhhhhdddd)|
      #||          )|
      #||          f  gg ) x + y==>|
      #||    |
      #||         SUC n|
      #||      |
      #||          dddd|
      #||        a|
      #||          eeeeeeeecccdddd|
      #||          |
      #||          |
      #||          |
      #||          )|
      #||          ==>|
      #||           ) |
      #||          ddddddddff|
      #||          bb|
      #||          |
      #||          dddd|
      #||          (|
      #||          !x.  eeeeeeeefgg|
      #||      eeeeeeee|
      #||       ==> a|
      #||         ggx + y) |
      #||        adddd|
      #||         hhhhhhhhhhhhhhhh!x.(|
      #||         x + y!x.|
      #||          hhhhhhhhhhhhhhhh SUC n)ccca|
      #||          eeeeeeee|
      #||           f SUC n  hhhhhhhhhhhhhhhh!x.hhhhhhhhhhhhhhhh/\SUC neeeeeeee!x.|
      #||    /\(f==>|
      #||           abb|
      #||          dddd)|
      #||          x + yccc|
      #||            eeeeeeee|
      #||          bb|
      #||          eeeeeeeefddddhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||           !x.|
      #||          ==>)|
      #||          |
      #||          |
      #||          eeeeeeee(|
      #||          eeeeeeee   |
      #||          |
      #||          ddddhhhhhhhhhhhhhhhhgg)(hhhhhhhhhhhhhhhh|
      #||eeeeeeee/\ggdddd|
      #|case 267
      #||   |
      #||   ccc(|
      #||  bb|
      #|case 268
      #||f==>eeeeeeee)|
      #||             |
      #||                  !x.hhhhhhhhhhhhhhhh|
      #||                 ( a ==> |
      #||   x + y==>cccx + yccc ccc/\f|
      #||    ==>)/\x + ybbccc|
      #||                ==>/\eeeeeeeef|
      #||       /\/\))gg)|
      #||      |
      #||          SUC ndddd|
      #||  x + y/\cccccc|
      #||                |
      #||              |
      #||      )!x.dddd( gg  cccSUC n |
      #||                       gg  |
      #||                    a   !x.ddddf|
      #||        ==>x + y  |
      #|| a==>|
      #||       |
      #||       |
      #||       gg|
      #||      ) |
      #||       gggg gg!x.  !x.ccc|
      #||                      /\|
      #|| eeeeeeeea   x + y!x. |
      #||  bbeeeeeeee |
      #|case 269
      #|| |
      #||   ddddaagg)|
      #||            /\|
      #||             |
      #||                |
      #||             x + y|
      #||               |
      #||          gg==>bb|
      #||                   fSUC n x + y|
      #||      (bb==>x + yx + yhhhhhhhhhhhhhhhh x + yccc|
      #|||
      #||x + y|
      #||          SUC ngg|
      #||                 !x.  ) |
      #||              ggeeeeeeee!x.  |
      #||      dddd    /\SUC n|
      #||gg/\eeeeeeeefa/\|
      #||                  |
      #||                 |
      #||                 |
      #||                    eeeeeeeebb|
      #||                     hhhhhhhhhhhhhhhh|
      #||                    f  f|
      #||                    dddd(((eeeeeeee|
      #||                    a!x.|
      #||                gg|
      #||                 f(|
      #||                    |
      #||                    /\|
      #||  ahhhhhhhhhhhhhhhh cccgg   x + y!x.gg|
      #||     eeeeeeeeccc(f !x.|
      #||    (    ddddccc )/\   ) |
      #||SUC n ddddggahhhhhhhhhhhhhhhh|
      #|||
      #|case 270
      #||(....f  .  )|
      #||            .   ==>!x.gg|
      #|||
      #|| ccc)f.x + yggx + y|
      #||.SUC n!x. |
      #|case 271
      #||fgg   eeeeeeee    eeeeeeee|
      #||     x + y|
      #||      ccc|
      #||     a|
      #||     ggcccdddd|
      #||        hhhhhhhhhhhhhhhh    |
      #||      ((bb|
      #||     |
      #||     hhhhhhhhhhhhhhhh)ccc|
      #||     SUC n==>|
      #||     |
      #||     ( (fggeeeeeeeecccSUC n|
      #||eeeeeeee|
      #|| ==>|
      #||==>|
      #||  adddd  ==>|
      #|case 272
      #||( ==>fgg|
      #||     a!x.|
      #||     /\dddd|
      #||!x.   |
      #||  x + y!x.|
      #|case 273
      #||/\cccSUC n|
      #||/\aeeeeeeee|
      #||  aSUC n!x.|
      #||SUC ncccSUC n|
      #||     dddd|
      #||     hhhhhhhhhhhhhhhhx + yccc (cccccc))|
      #||     |
      #||      (|
      #||     a  |
      #||      |
      #||     |
      #||     (|
      #||     |
      #||     ggeeeeeeeebb|
      #||     ==>/\|
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     |
      #|case 274
      #||gg(hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhheeeeeeeeccchhhhhhhhhhhhhhhh    |
      #|| ccc|
      #||       a bb hhhhhhhhhhhhhhhh  bbdddd ddddf   |
      #||                                                  /\ccchhhhhhhhhhhhhhhh|
      #||                                               ccchhhhhhhhhhhhhhhh|
      #||     SUC n|
      #||       |
      #||  ccc|
      #||      bb|
      #||   gg(|
      #||         hhhhhhhhhhhhhhhh (SUC n  SUC n|
      #||                                    |
      #||                                   eeeeeeee|
      #||                                      |
      #||                                    )   (bb/\bbeeeeeeee   !x.(  SUC n hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                                                                    !x.ddddhhhhhhhhhhhhhhhh|
      #|| f==>  bb|
      #||            bb ==>==>(|
      #||                         !x.dddd|
      #|| )f|
      #|case 275
      #||ggaa(!x.x + ybbgg  |
      #||                      a  ff|
      #||    SUC n==>|
      #||           hhhhhhhhhhhhhhhh|
      #||           bb|
      #||            SUC neeeeeeeeSUC n|
      #||                   /\a|
      #|| |
      #||  /\) ccc ccc  |
      #||                 )eeeeeeee|
      #||                 SUC n |
      #||                       !x.a|
      #||                /\a  a  |
      #||                    |
      #||                    |
      #||                      |
      #||                    |
      #||                    |
      #||                    eeeeeeee|
      #||                    dddd!x.hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||                     bb|
      #||==>gghhhhhhhhhhhhhhhh|
      #|| SUC n (cccx + yhhhhhhhhhhhhhhhh|
      #|| |
      #||  dddd|
      #||         )/\x + y|
      #||          gg )fx + yeeeeeeeeeeeeeeee|
      #||   x + yx + y|
      #||    x + y|
      #|| |
      #|case 276
      #|| bbddddgg|
      #||   bbSUC neeeeeeee|
      #|case 277
      #||)    gg!x. /\/\|
      #||  dddd|
      #||bbx + y|
      #|case 278
      #|||
      #|| ==>|
      #||  !x.gg!x.|
      #||     dddd|
      #||     |
      #||     |
      #||     |
      #||     (aSUC n a|
      #||     |
      #||     fccc |
      #||      |
      #||     x + y|
      #||     )|
      #||     (|
      #||     SUC nhhhhhhhhhhhhhhhh|
      #||     cccfgg|
      #||     /\f  afeeeeeeeea|
      #||  !x.gg|
      #||    ccc|
      #||   ccceeeeeeee/\eeeeeeee|
      #||      |
      #||     (fhhhhhhhhhhhhhhhh|
      #||   adddd |
      #||     |
      #||     hhhhhhhhhhhhhhhh|
      #||     |
      #||     |
      #||     gg|
      #||        ccc|
      #||     x + y|
      #||     |
      #||     |
      #||     |
      #||     |
      #||     |
      #||        |
      #||     bb/\|
      #||     hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh|
      #||     |
      #||     bb|
      #||     |
      #||     |
      #||     !x.|
      #||      a  |
      #||     |
      #||     ==>/\|
      #||     |
      #||     ==>|
      #||     |
      #||     hhhhhhhhhhhhhhhhx + y|
      #||         |
      #||     |
      #||     /\|
      #||     ddddf/\x + y  |
      #||     |
      #||     |
      #||     dddd|
      #||      f)SUC nSUC n|
      #||     a SUC n!x.|
      #||  dddd|
      #|case 279
      #|||
      #||  ( |
      #||     |
      #||     ccc..|
      #||.)dddd   ==>.ccc)|
      #|||
      #||     |
      #||     |
      #||    dddd|
      #||  |
      #|| |
      #|case 280
      #|||
      #||)|
      #||   bb. hhhhhhhhhhhhhhhhx + y  |
      #||  SUC nddddf|
      #||              hhhhhhhhhhhhhhhh|
      #||          |
      #||         |
      #||          a)|
      #|| x + y|
      #||(|
      #||   ==> SUC nggccc==> .     |
      #||   )..hhhhhhhhhhhhhhhhx + y.    SUC n|
      #||  |
      #|case 281
      #|||
      #||  ahhhhhhhhhhhhhhhh)x + ydddd|
      #||                    eeeeeeeehhhhhhhhhhhhhhhh(|
      #||                    gg|
      #||a|
      #|| fhhhhhhhhhhhhhhhhdddd|
      #||eeeeeeee!x. !x.eeeeeeee|
      #||                |
      #||                   |
      #||                )dddd|
      #||                 /\  |
      #||                    bb|
      #||                    hhhhhhhhhhhhhhhh|
      #||                    a)x + y|
      #||                    |
      #||                    |
      #||                    gg/\x + yx + y|
      #||                 |
      #||                 ggbbx + y)|
      #||                    x + y|
      #||                    |
      #||                    x + y|
      #||                     x + yeeeeeeee|
      #||                  a/\|
      #|case 282
      #||a. !x.eeeeeeeebb|
      #||   ..hhhhhhhhhhhhhhhh.==>|
      #||         x + yfcccccc!x.!x.((|
      #||( )eeeeeeeef!x.==>|
      #||           |
      #|case 283
      #||gg .hhhhhhhhhhhhhhhh.ccchhhhhhhhhhhhhhhh ccc|
      #||                                          |
      #||                                            eeeeeeee SUC n|
      #||(SUC nbb..(.gg|
      #|case 284
      #||)SUC n|
      #||  ccceeeeeeee|
      #|| ccc==>.|
      #||        (==>hhhhhhhhhhhhhhhh  |
      #||    bbf.bb gg.eeeeeeeebb|
      #||        .)  a|
      #||  (==>!x.eeeeeeee|
      #|| ddddbb!x.SUC n|
      #|case 285
      #||x + y|
      #||          .(f|
      #|| a ==>==>bbSUC n !x.|
      #||bb/\fdddd==>hhhhhhhhhhhhhhhh|
      #||f.!x.  ccc..|
      #||               SUC n./\.bb|
      #|case 286
      #|| |
      #||f  ddddeeeeeeee|
      #|| ccc/\x + yeeeeeeee|
      #||    . !x.f.(|
      #|| bb ccc|
      #||))eeeeeeee.gg|
      #||  ==>|
      #||     .eeeeeeee..|
      #||      a!x.|
      #|case 287
      #||/\ggx + yeeeeeeeedddd|
      #||     f==>|
      #||         bbdddd!x.hhhhhhhhhhhhhhhh|
      #||   x + ya)f)ggeeeeeeeecccbbdddd|
      #||          dddd      bbbb!x.hhhhhhhhhhhhhhhh|
      #||   cccddddgg(!x.eeeeeeee()|
      #|| |
      #|case 288
      #||==>eeeeeeee)|
      #||   /\|
      #||   gg ccc /\  |
      #||a  |
      #||!x.eeeeeeeeccc|
      #|||
      #||   eeeeeeee(|
      #||  SUC ncccf SUC n|
      #||        ggx + y(  af    )|
      #||          |
      #||          /\gg==>ggccc|
      #||          )|
      #||          /\  |
      #||          ccc ccc  |
      #||          SUC n|
      #||          SUC n|
      #||          a|
      #||          eeeeeeee    |
      #||          gg bb|
      #||    !x. x + y|
      #||          |
      #||          /\|
      #||          |
      #||          !x.!x.|
      #||          |
      #||          a|
      #||          |
      #||          |
      #||          |
      #||            |
      #||          /\ SUC n  ==>dddd|
      #||   |
      #||  |
      #|| |
      #||  |
      #||    dddd|
      #||     x + y|
      #||          bb(|
      #||          ggccc|
      #||          |
      #||           /\hhhhhhhhhhhhhhhh|
      #|||
      #||  ddddcccdddd|
      #||hhhhhhhhhhhhhhhh|
      #||dddd/\ |
      #||  (|
      #|case 289
      #||hhhhhhhhhhhhhhhh|
      #||    hhhhhhhhhhhhhhhh==>|
      #||==>..!x.ccc.|
      #||.hhhhhhhhhhhhhhhh./\feeeeeeee|
      #||    |
      #|| |
      #|case 290
      #||eeeeeeeeccc  ==> a|
      #||f|
      #||  /\|
      #||       .!x.!x.eeeeeeee.bb.a|
      #||  hhhhhhhhhhhhhhhh( hhhhhhhhhhhhhhhh.bbeeeeeeee/\/\dddd.  hhhhhhhhhhhhhhhhSUC n|
      #|| |
      #|case 291
      #||ccc |
      #||  SUC n SUC n|
      #|||
      #||hhhhhhhhhhhhhhhh|
      #||   |
      #|| |
      #||       |
      #||          |
      #||        )gg  ==>|
      #||   ax + y    ggdddd|
      #||  )ddddSUC n |
      #||    a|
      #||  hhhhhhhhhhhhhhhhbb|
      #||==>)   dddd gg|
      #||   hhhhhhhhhhhhhhhh|
      #|case 292
      #||x + y   a|
      #||      dddd   dddd  SUC nf /\( |
      #||          (  |
      #||ccchhhhhhhhhhhhhhhh|
      #||   |
      #|case 293
      #||a/\x + y!x.|
      #||   !x. . gga|
      #||     |
      #||aeeeeeeee|
      #||     ccc .ccc/\SUC nbb!x.|
      #||fx + y!x.|
      #||      |
      #||  |
      #||   hhhhhhhhhhhhhhhh|
      #||     SUC n|
      #|| SUC n|
      #||     gg|
      #||    ==>.SUC n|
      #||     )/\|
      #|case 294
      #||ccc.|
      #||       |
      #||      |
      #||      ccc ..ggx + y==>.|
      #||                         .|
      #||                       )eeeeeeeeccchhhhhhhhhhhhhhhh   SUC n|
      #|| a|
      #|case 295
      #||ddddeeeeeeee .fdddd.f..gg|
      #||  eeeeeeeeeeeeeeee)gg.|
      #||cccdddd(/\.ddddhhhhhhhhhhhhhhhh/\bb|
      #||!x./\ .  )..==>. cccbb.  |
      #||  a. . (  |
      #|case 296
      #||gg eeeeeeeedddd ddddx + yggSUC n( |
      #|||
      #|| hhhhhhhhhhhhhhhh==>==>|
      #||      ) |
      #|case 297
      #|| )|
      #||  /\dddda !x.ccc |
      #||                 eeeeeeee/\|
      #||                              ..hhhhhhhhhhhhhhhheeeeeeee |
      #|| bbccc|
      #||ccc  /\(...SUC n.f==>.  f|
      #|case 298
      #||f!x.SUC n  (      x + y  |
      #||                            )!x. f a f()|
      #||                ggSUC n/\|
      #||                  x + y|
      #|||
      #||   /\SUC nbb|
      #||              ==>bb  ==>  |
      #||             |
      #||                 bbccc|
      #||              |
      #||                 )) ggdddd|
      #||                        |
      #||                           )bbhhhhhhhhhhhhhhhh(hhhhhhhhhhhhhhhh  |
      #||   )|
      #|case 299
      #||!x.) eeeeeeee  bb!x. |
      #||                     /\dddd f (|
      #||   !x.bb/\(|
      #|
    ),
  )
}

///|
test "the queue does not retain consumed entries" {
  let buf = StringBuilder()
  let fmt = @pp.formatter_of_buffer(buf)
  for _ in 0..<10000 {
    fmt.open_vbox(0)
    fmt.print_string(".")
    fmt.print_space()
    fmt.close_box()
  }
  @test.assert_eq(fmt.queue_length() < 4096, true)
  fmt.print_flush()
  @test.assert_eq(buf.to_string().length() > 10000, true)
}

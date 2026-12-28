#import "../nelson_help.typ": *

= Fcn <nflow_blocks:userdefined.Fcn>


#block-icon(image("Fcn.svg"))

Evaluates a restricted math expression of u during simulation and in generated code.

== Syntax

- #raw("Block type: Fcn");

== Input argument

/ input ports: 1 input port (u, scalar double).

== Output argument

/ output ports: 1 output port (scalar double).

== Description

Evaluates the math expression #raw("Expr"); with #raw("u"); (block input), #raw("t"); (current time), #raw("dt"); (step) and the diagram variables. The same expression engine drives the simulation and the C\/Rust code generation, so simulated and generated behaviors match.

  Supported grammar, the one of every block parameter: constants #raw("pi");, #raw("e");, #raw("inf");, #raw("nan");, #raw("eps");, #raw("true");, #raw("false");; element-wise functions #raw("abs, ceil, floor, round, fix, sign, sqrt, exp, log, log10, log2, acos, asin, atan, cos, cosh, sin, sinh, tan, tanh, sinc");; two-argument functions #raw("pow, atan2, min, max, mod, rem, hypot");; #raw("clamp(x, lo, hi)");; operators #raw("+ - * / \\ ^"); and their element-wise forms #raw(".* ./ .\\ .^");, with the precedence of the standard language (#raw("2^3^2"); is 64, #raw("-2^2"); is -4); comparisons #raw("== ~= < <= > >="); and logical operators #raw("~ & | && ||");, which give 1 or 0.

 Array values: matrix literals #raw("[1 2; 3 4]");, ranges #raw("a:b"); and #raw("a:s:b");, transpose #raw("'");, and indexing of the diagram variables #raw("K(i)");, #raw("K(i,j)");, #raw("K(:,j)");, #raw("K(end)"); (linear indexing in column order). A variable used by its bare name keeps its shape. The value of the expression must be a scalar.

 The text is checked strictly: #raw("%"); starts a comment and #raw("..."); continues a line, as in the standard language, and any other character outside the grammar (#raw("#");, #raw("$");, a string, #raw("=");...) is an error that gives its position. Code generation accepts the scalar part of the grammar (no matrix literal, range, indexing or transpose).

 For arbitrary Nelson code (any function, handles), use the #raw("nelsonFunction"); block instead (simulation only).

 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Expr");], [u], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Fcn], 
  [Family], [User-Defined Function blocks], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Signal data type], [double, scalar], 
  [Code generation], [yes (C and Rust)], 
)
 Code generation: supported for C and Rust.

 

#source-ref("modules/nflow_blocks/libraries/userdefined/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/userdefined/Fcn.cpp", title: "Runtime")


== Example

Open the user-defined function demo (Expression + Nelson Function)

``````matlab
open_system([modulepath('nflow_blocks'), '/examples/workspace/Nelson_Function_Demo.nflow']);
``````


== See also

#nlink(<nflow_blocks:userdefined.nelsonFunction>)[nelsonFunction];, #nlink(<nflow_blocks:math.Gain>)[Gain];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version (replaces the former code-generation-only user function block; Fcn also simulates)],
  [2.0.0], [strict expressions (an unknown character is an error); matrix literals, ranges, indexing, transpose, comparisons and logical operators; % starts a comment],
)

// Author: Allan CORNET

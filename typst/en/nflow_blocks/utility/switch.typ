#import "../nelson_help.typ": *

= Switch <nflow_blocks:utility.Switch>


#block-icon(image("Switch.svg"))

Passes the first or the third input, depending on the control input (Criteria, Threshold).

== Syntax

- #raw("Block type: Switch");

== Input argument

/ input ports: 3 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Passes the first or the third input, depending on the control input (Criteria, Threshold).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility blocks], 
  [Type], [#raw("Switch");], 
  [Label], [Switch], 
)
  #strong[Description];

 Passes input 1 to the output when the control input u2 (input 2) satisfies #raw("Criteria");, otherwise passes input 3. #raw("Criteria"); compares u2 with #raw("Threshold");.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [First data input, passed when the criterion holds.], [left], [x\=0, y\=0], 
  [Port\_2], [Control input u2, tested by Criteria.], [left], [x\=0, y\=40], 
  [Port\_3], [Second data input, passed otherwise.], [left], [x\=0, y\=80], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Criteria");], [u2 \>\= Threshold], 
  [#raw("Threshold");], [0], 
)
 #raw("Criteria"); accepts #raw("u2 >= Threshold"); (default), #raw("u2 > Threshold"); and #raw("u2 ~= 0");; #raw("Threshold"); is ignored by #raw("u2 ~= 0");.

 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Criteria");
- #raw("Threshold"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Switch], 
  [Family], [Utility blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- Algebraic block.
- Input 1 is the first data input, input 2 the control input u2, input 3 the second data input.
- #raw("u2 >= Threshold"); passes input 1 when u2 \>\= Threshold; #raw("u2 > Threshold"); passes input 1 when u2 \> Threshold; #raw("u2 ~= 0"); passes input 1 when u2 is not 0. Otherwise input 3 passes.
- Any other value of #raw("Criteria"); is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names). To replace a former inequality criterion with a nonzero Threshold, subtract Threshold from the control input first.
- Zero crossing: the surface u2 - Threshold (u2 for #raw("u2 ~= 0");) stops variable-step solvers at the switching instant.
- C and Rust code generation follow #raw("Criteria"); and #raw("Threshold");. #strong[Equation or Rule];

 #latex("y = \\begin{cases} u_1, & c(u_2) \\\\ u_3, & \\mathrm{otherwise} \\end{cases} \\qquad c(u_2) \\in \\{\\, u_2 \\ge \\mathrm{Threshold},\\; u_2 > \\mathrm{Threshold},\\; u_2 \\neq 0 \\,\\}"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Switch.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];, #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];, #nlink(<nflow_blocks:utility.ManualSwitch>)[ManualSwitch];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [parameter values of the de facto standard: Criteria "u2 \>\= Threshold", "u2 \> Threshold" or "u2 \~\= 0"],
)

// Author: Allan CORNET

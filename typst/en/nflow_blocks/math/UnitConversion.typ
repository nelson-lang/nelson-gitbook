#import "../nelson_help.typ": *

= UnitConversion <nflow_blocks:math.UnitConversion>


#block-icon(image("UnitConversion.svg"))

Converts a signal from one unit to another.

== Syntax

- #raw("Block type: UnitConversion");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Converts a signal from one unit to another.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("UnitConversion");], 
  [Label], [Unit Conversion], 
)
  #strong[Description];

 Gives the input, expressed in #strong[InputUnit];, in #strong[OutputUnit];. Each unit is resolved to a factor and an offset with respect to the SI base units (kg, m, s, A, K, mol, cd) and the radian; the two units must have the same dimensions.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=40], 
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
  [#raw("InputUnit");], [m], 
  [#raw("OutputUnit");], [mm], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("InputUnit");
- #raw("OutputUnit"); #strong[Units];

 A unit is a product of factors separated by #strong[.]; or #strong[\*];; the factors after #strong[\/]; are in the denominator, and an integer exponent follows a factor (#raw("m/s2");, #raw("kg.m2/s2");, #raw("s^-1");, #raw("km/h");). A factor is a symbol, optionally preceded by an SI prefix (Y Z E P T G M k h da d c m u n p f a z y).

 Symbols: #raw("1");, #raw("%");, #raw("g");, #raw("t");, #raw("lb");, #raw("m");, #raw("in");, #raw("ft");, #raw("mi");, #raw("s");, #raw("min");, #raw("h");, #raw("d");, #raw("A");, #raw("K");, #raw("degC");, #raw("degF");, #raw("degR");, #raw("mol");, #raw("cd");, #raw("rad");, #raw("sr");, #raw("deg");, #raw("rev");, #raw("rpm");, #raw("Hz");, #raw("N");, #raw("lbf");, #raw("Pa");, #raw("bar");, #raw("atm");, #raw("psi");, #raw("J");, #raw("Wh");, #raw("eV");, #raw("W");, #raw("C");, #raw("V");, #raw("F");, #raw("Ohm");, #raw("S");, #raw("Wb");, #raw("T");, #raw("H");, #raw("l");, #raw("L");.

 The offsets of #raw("degC"); and #raw("degF"); apply to an absolute temperature written alone; in a compound unit (#raw("degC/s");) the unit is a difference and has no offset. Incompatible or unknown units stop the simulation at initialization.

 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [UnitConversion], 
  [Family], [Math blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [INIT, ALGEBRAIC], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT resolves both units and stops the simulation when a unit is unknown or the units are not compatible.
- Algebraic block, element-wise. Requires the first input port.
- NFlow.ssp.import inserts this block for the unit conversions of SSP connections; NFlow.ssp.export writes it back as a unit conversion of the connection. #strong[Equation or Rule];

 #latex("y = \\frac{f_{in}}{f_{out}} u + \\frac{o_{in} - o_{out}}{f_{out}}"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/UnitConversion.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.Gain>)[Gain];, #nlink(<nflow_blocks:math.Bias>)[Bias];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.1.0], [initial version],
)

// Author: Allan CORNET

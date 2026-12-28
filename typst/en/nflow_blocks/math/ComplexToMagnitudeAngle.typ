#import "../nelson_help.typ": *

= ComplexToMagnitudeAngle <nflow_blocks:math.ComplexToMagnitudeAngle>

Outputs the magnitude and angle of a complex signal.

== Syntax

- #raw("Block type: ComplexToMagnitudeAngle");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 2 output port(s) declared.

== Description

Outputs the magnitude and angle of a complex signal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("ComplexToMagnitudeAngle");], 
  [Label], [Complex to Mag-Angle], 
)
 #strong[Description];

 Output port 1 carries the magnitude #raw("abs(z)"); and output port 2 the four-quadrant angle #raw("atan2(imag(z), real(z))"); of the complex input.

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/complexOps.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.MagnitudeAngleToComplex>)[MagnitudeAngleToComplex];, #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

#import "../nelson_help.typ": *

= RealImagToComplex <nflow_blocks:math.RealImagToComplex>

Builds a complex signal from real and imaginary inputs.

== Syntax

- #raw("Block type: RealImagToComplex");

== Input argument

/ input ports: 2 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Builds a complex signal from real and imaginary inputs.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("RealImagToComplex");], 
  [Label], [Re-Im to Complex], 
)
 #strong[Description];

 Combines input port 1 (real part) and input port 2 (imaginary part) into one complex output signal.

 Complexity is a per-port attribute orthogonal to the numeric type: the complex signal flows through the complex-aware math blocks (Gain, Sum, Product, UnaryMinus, Math with Function "conj") and the routing blocks, and back to real signals through #raw("ComplexToRealImag");, #raw("ComplexToMagnitudeAngle"); or #raw("Abs"); (magnitude).

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/complexOps.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:math.ComplexToRealImag>)[ComplexToRealImag];, #nlink(<nflow_blocks:math.MagnitudeAngleToComplex>)[MagnitudeAngleToComplex];, #nlink(<nflow_blocks:math.Math>)[Math];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

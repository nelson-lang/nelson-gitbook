#import "../nelson_help.typ": *

= ZeroPole <nflow_blocks:continuous.ZeroPole>


#block-icon(image("ZeroPole.svg"))

Continuous transfer function given by its zeros, poles and gain.

== Syntax

- #raw("Block type: ZeroPole");

== Input argument

/ input ports: 1 input port (scalar or vector, element by element).

== Output argument

/ output ports: 1 output port, of the width of the input.

== Description

Continuous transfer function given by its zeros, poles and gain.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Continuous blocks], 
  [Type], [#raw("ZeroPole");], 
  [Label], [Zero-Pole], 
)
  #strong[Description];

 The transfer function is Gain (s - z1)...(s - zm) \/ ((s - p1)...(s - pn)). Zeros and Poles are real or complex values: a number, a vector, or a text such as \[-1+2i, -1-2i\] (i or j, after a number or alone, also with variables: -a + w\*1i). Complex values come in conjugate pairs, so that the polynomials are real. There are at most as many zeros as poles.

 Before a simulation, a linearization or a code generation, the engine expands the block into the TransferFcn of these polynomials (same block id): it then behaves exactly as that TransferFcn, with its continuous states.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("Zeros");], [\[1\]], [Zeros z1, ..., zm (real or complex in conjugate pairs).], 
  [#raw("Poles");], [\[0, -1\]], [Poles p1, ..., pn (real or complex in conjugate pairs), n \>\= m.], 
  [#raw("Gain");], [1], [Gain K, a real scalar.], 
)
 #strong[Algorithms];

 

- The structural pass of the engine replaces the block by a TransferFcn with Numerator \= Gain \* poly(Zeros) and Denominator \= poly(Poles); more zeros than poles, complex values without their conjugate or a non-scalar Gain stops the run with an error naming the block.
- The TransferFcn then runs its usual phases (INIT, OUTPUT, ALGEBRAIC, UPDATE, DERIVATIVE). #strong[Equation or Rule];

 #latex("H(s) = K \\frac{(s - z_1) \\cdots (s - z_m)}{(s - p_1) \\cdots (s - p_n)}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/ZeroPole.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];, #nlink(<nflow_blocks:discrete.DiscreteZeroPole>)[DiscreteZeroPole];, #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

#import "../nelson_help.typ": *

= DiscreteDerivative <nflow_blocks:discrete.DiscreteDerivative>


#block-icon(image("DiscreteDerivative.svg"))

Discrete-time derivative: y(k) \= K u(k)\/Ts - K u(k-1)\/Ts.

== Syntax

- #raw("Block type: DiscreteDerivative");

== Input argument

/ input ports: 1 input port: the signal to filter (scalar or vector, element by element).

== Output argument

/ output ports: 1 output port, of the width of the input.

== Description

Discrete-time derivative: y(k) \= K u(k)\/Ts - K u(k-1)\/Ts.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("DiscreteDerivative");], 
  [Label], [Discrete Derivative], 
)
  #strong[Description];

 The block follows the equation of the de facto standard block: at each sample hit, y(k) \= K u(k)\/Ts - x(k) and x(k+1) \= K u(k)\/Ts, where x is the previous weighted input K u\/Ts and ICPrevScaledInput its initial value. After the first sample, y(k) \= K (u(k) - u(k-1)) \/ Ts.

 The output reads the current input (direct feedthrough) and is held between the sample hits. Self-scheduled: the block keeps its rate inside a subsystem.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("gainval");], [1], [Gain K.], 
  [#raw("ICPrevScaledInput");], [0], [Initial value of the previous weighted input K u\/Ts: a scalar, or one value per element.], 
  [#raw("SampleTime");], [-1], [Sample time Ts in seconds: -1 inherits the model step; it must be a finite period.], 
)
 #strong[Algorithms];

 

- INIT loads ICPrevScaledInput; a length other than 1 or the signal width, or an infinite SampleTime, is an error.
- ALGEBRAIC computes y at a sample hit and holds it in between; UPDATE stores K u\/Ts at the sample hit. #strong[Equation or Rule];

 #latex("y(k) = \\frac{K\\,u(k)}{T_s} - x(k), \\quad x(k+1) = \\frac{K\\,u(k)}{T_s}, \\quad x(0) = ICPrevScaledInput"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteDerivative.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:continuous.Derivative>)[Derivative];, #nlink(<nflow_blocks:discrete.Difference>)[Difference];, #nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

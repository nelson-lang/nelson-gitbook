#import "../nelson_help.typ": *

= DiscreteIntegrator <nflow_blocks:discrete.DiscreteIntegrator>


#block-icon(image("DiscreteIntegrator.svg"))

Integrates or accumulates a signal in discrete time.

== Syntax

- #raw("Block type: DiscreteIntegrator");

== Input argument

/ u: Numeric signal u (scalar or vector).
/ reset: External reset line, when ExternalReset is not none.
/ x0: Initial condition, when InitialConditionSource is external.

== Output argument

/ y: Numeric signal y.
/ sat: Saturation port, when ShowSaturationPort is on: 1 at the upper limit, -1 at the lower limit, 0 otherwise.
/ state: State port, when ShowStatePort is on: the state before a reset.

== Description

Integrates or accumulates a signal in discrete time.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Discrete blocks], 
  [Type], [#raw("DiscreteIntegrator");], 
  [Label], [Discrete-Time Integrator], 
)
  #strong[Description];

 The block integrates (Integration methods, step T \= SampleTime) or accumulates (Accumulation methods, step 1) its input, scaled by gainval, at each sample hit. Between hits the outputs are held.

 The input ports follow the order u, reset, x0 and the output ports y, sat, state; only the ports the parameters ask for are shown.

 A Forward Euler method without reset or external initial condition answers from its state and breaks an algebraic loop; the other configurations read their current inputs.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("IntegratorMethod");], [Integration: Forward Euler], [Integration: or Accumulation: followed by Forward Euler, Backward Euler or Trapezoidal.], 
  [#raw("gainval");], [1], [Gain K applied to the input.], 
  [#raw("InitialCondition");], [0], [Initial state: a scalar, or one value per element.], 
  [#raw("InitialConditionSource");], [internal], [internal: InitialCondition; external: the x0 input, read at the first hit and at each reset.], 
  [#raw("ExternalReset");], [none], [none, rising, falling, either (edges of the reset line), level (while nonzero, output held at the initial condition) or sampled level (while nonzero, the state restarts from the initial condition).], 
  [#raw("LimitOutput");], [off], [on: limits the output and the state to \[LowerSaturationLimit, UpperSaturationLimit\].], 
  [#raw("UpperSaturationLimit");], [inf], [Upper limit.], 
  [#raw("LowerSaturationLimit");], [-inf], [Lower limit (not above the upper limit).], 
  [#raw("ShowSaturationPort");], [off], [on: adds the sat output.], 
  [#raw("ShowStatePort");], [off], [on: adds the state output.], 
  [#raw("SampleTime");], [1], [Sample period in seconds; -1 and 0 take the base step; inf only with an Accumulation method.], 
)
 #strong[Algorithms];

 

- With h \= K\*T (Integration) or h \= K (Accumulation): Forward Euler y(n) \= x(n), x(n+1) \= x(n) + h\*u(n); Backward Euler y(n) \= x(n) + h\*u(n), x(n+1) \= y(n); Trapezoidal y(n) \= x(n) + h\/2\*u(n), x(n+1) \= y(n) + h\/2\*u(n).
- A reset sets x(n) to the initial condition before the output is computed.
- An unknown method, reset mode or boolean value, a lower limit above the upper limit, or an InitialCondition whose length is neither 1 nor the signal width is an error. #strong[Equation or Rule];

 #latex("x(n+1) = x(n) + K\\,T\\,u(n), \\quad y(n) = x(n) \\quad \\text{(Forward Euler)}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/discrete/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/discrete/DiscreteIntegrator.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];, #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];, #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

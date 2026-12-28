#import "../nelson_help.typ": *

= PID1dof <nflow_blocks:continuous.PID1dof>


#block-icon(image("PID1dof.svg"))

The PID controller of the de facto standard, continuous-time or discrete-time, with output limits and anti-windup.

== Syntax

- #raw("Block type: PID1dof");

== Input argument

/ e: Error signal (scalar or vector).

== Output argument

/ u: Control signal.

== Description

The PID controller of the de facto standard, continuous-time or discrete-time, with output limits and anti-windup.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Continuous blocks], 
  [Type], [#raw("PID1dof");], 
  [Label], [PID], 
)
  #strong[Description];

 The PID controller of the de facto standard in one block type: TimeDomain chooses the continuous-time or the discrete-time controller. Controller keeps the terms, Form combines them.

 Continuous-time, the integrator and the derivative filter are continuous states under a solver. With no solver (fixed-step loop) the block takes the discrete form at the base step: Backward Euler integrator, Forward Euler filter.

 The block feeds its input through with a P or a derivative term, and, discrete-time, with a Backward Euler or trapezoidal integrator; a discrete-time integral with Forward Euler answers from its state and breaks an algebraic loop.

 Change of semantics (2.0.0): the earlier block bounded the integral with LowerSaturationLimit and UpperSaturationLimit; they now bound the output, when LimitOutput is on, as in the de facto standard. The earlier block also read a missing P, I or N as 0.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("Controller");], [PID], [Terms of the controller: PID, PI, PD, P or I.], 
  [#raw("Form");], [Parallel], [Parallel: P + I\/s + D N\/(1 + N\/s). Ideal: P (1 + I\/s + D N\/(1 + N\/s)); the integral and derivative paths then read P e.], 
  [#raw("TimeDomain");], [Continuous-time], [Continuous-time or Discrete-time.], 
  [#raw("SampleTime");], [-1], [Discrete-time only: the sample period in seconds (text evaluated), or -1 to inherit the base step of the model. The block runs at its own sample hits, also inside a subsystem, and holds its output between them.], 
  [#raw("IntegratorMethod");], [Forward Euler], [Discrete-time: Forward Euler Ts\/(z-1), Backward Euler Ts z\/(z-1) or Trapezoidal Ts\/2 (z+1)\/(z-1) in place of 1\/s for the integrator.], 
  [#raw("FilterMethod");], [Forward Euler], [Discrete-time: the same choice for the derivative filter.], 
  [#raw("P");], [1], [Proportional gain.], 
  [#raw("I");], [1], [Integral gain.], 
  [#raw("D");], [0], [Derivative gain.], 
  [#raw("N");], [100], [Filter coefficient of the derivative. 0 (or inf): no filter, the derivative term is D (e(k) - e(k-1)) \/ Ts (an extension kept for the models of the earlier versions). Negative: error.], 
  [#raw("InitialConditionForIntegrator");], [0], [Initial value of the integrator output (output units): a scalar or one value per element.], 
  [#raw("InitialConditionForFilter");], [0], [Initial value of the filter state; without filter, the initial value of D e(k-1)\/Ts.], 
  [#raw("LimitOutput");], [off], [on: the output is limited to \[LowerSaturationLimit, UpperSaturationLimit\].], 
  [#raw("UpperSaturationLimit");], [inf], [Upper limit of the output.], 
  [#raw("LowerSaturationLimit");], [-inf], [Lower limit of the output (not above the upper limit).], 
  [#raw("AntiWindupMode");], [none], [With LimitOutput on: none, back-calculation (Kb (ysat - y) is added to the integrator input) or clamping (the integration stops while the output saturates and the integrator input has the sign of the saturation). Without LimitOutput it has no effect.], 
  [#raw("Kb");], [1], [Back-calculation gain.], 
)
 #strong[Algorithms];

 

- e\_in \= P e in the ideal form (with a P term), e otherwise. Derivative: d \= N (D e\_in - x\_F), x\_F' \= d. Integral: x\_I' \= v, v \= I e\_in, plus Kb (ysat - y) with back-calculation, or 0 while clamping holds. y \= P e + x\_I + d, then ysat \= y limited when LimitOutput is on.
- Discrete-time, with c \= 0, Ts or Ts\/2 (Forward Euler, Backward Euler, Trapezoidal): d \= N (D e\_in - x\_F) \/ (1 + N c\_F), x\_F becomes x\_F + Ts d; the integral output is x\_I + c\_I v and x\_I becomes x\_I + Ts v. The back-calculation loop through c\_I v is solved exactly.
- An unknown Controller, Form, TimeDomain, method or AntiWindupMode, a LimitOutput that is not a boolean, a negative N, a lower limit above the upper limit, a discrete-time SampleTime that is neither positive finite nor -1, or an initial condition whose length is neither 1 nor the signal width is an error. #strong[Equation or Rule];

 #latex("C(s) = P + \\frac{I}{s} + D\\,\\frac{N}{1 + N\\frac{1}{s}} \\quad \\text{(Parallel)}"); #latex("C(s) = P\\left(1 + \\frac{I}{s} + D\\,\\frac{N}{1 + N\\frac{1}{s}}\\right) \\quad \\text{(Ideal)}"); #latex("\\frac{1}{s} \\rightarrow \\frac{T_s}{z-1},\\ \\frac{T_s\\,z}{z-1},\\ \\frac{T_s}{2}\\,\\frac{z+1}{z-1} \\quad \\text{(Forward Euler, Backward Euler, Trapezoidal)}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust (scalar signal). A continuous-time PID joins the RK4 \/ Dormand-Prince right-hand side; with an unfiltered derivative (N \= 0), or in discrete time, its state changes once per step and the generated step of the model takes the Euler emission.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/PID1dof.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];, #nlink(<nflow_blocks:discrete.DiscreteIntegrator>)[DiscreteIntegrator];, #nlink(<nflow_blocks:continuous.Derivative>)[Derivative];, #nlink(<nflow_blocks:math.Gain>)[Gain];, #nlink(<nflow_blocks:math.Sum>)[Sum];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [The full PID of the de facto standard: Controller, Form, TimeDomain, SampleTime, IntegratorMethod, FilterMethod, initial conditions, LimitOutput, AntiWindupMode, Kb. The saturation limits bound the output (they bounded the integral). New defaults N \= 100.],
)

// Author: Allan CORNET

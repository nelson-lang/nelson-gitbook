#import "../nelson_help.typ": *

= ss2tf <control_system:2_model_conversion_interconnection.ss2tf>

Convert state-space representation to transfer function.

== Syntax

- #raw("[b, a] = ss2tf(A, B, C, D)");
- #raw("[b, a] = ss2tf(A, B, C, D, ni)");

== Input argument

/ A (n x n): Represents the system's state-transition matrix. It describes how the system's internal state evolves over time.
/ B (n x m): Describes the input-to-state mapping. It shows how control inputs affect the change in the system's state.
/ C (p x n): Represents the state-to-output mapping. It shows how the system's state variables are related to the system's outputs.
/ D (p x m): Describes the direct feedthrough from inputs to outputs. In many systems, this matrix is zero because there is no direct feedthrough.
/ ni: Input index:integer scalar or 1 (default).

== Output argument

/ b: Transfer function numerator coefficients: one row per output, with n + 1 columns (leading zeros are kept).
/ a: Transfer function denominator coefficients: row vector of length n + 1, equal to 1 when there is no state.

== Description

#strong[\[b, a\] \= ss2tf(A, B, C, D)]; transforms a state-space representation of a system into an equivalent transfer function.

 The function #strong[ss2tf]; returns the Laplace-transform transfer function for continuous-time systems and the Z-transform transfer function for discrete-time systems.

 #strong[\[b, a\] \= ss2tf(A, B, C, D, ni)]; computes the transfer function resulting from exciting the nith input of a system with multiple inputs using a unit impulse.

 Each numerator is built from the gain and the zeros of its channel, so coefficients that are structurally zero stay exactly zero.

 When #strong[A]; is empty, the system is a static gain: empty #strong[B]; and #strong[C]; take their sizes from #strong[D];, #strong[b]; is the column #strong[D(:, ni)]; and #strong[a]; is 1.


== Examples

``````matlab
Fs = 16;
dt = 1/Fs;
Ac = [0 1 0 0; -2 0 1 0; 0 0 0 1; 1 0 -2 0];
A = expm(Ac*dt);
Bc = [0 0; 1 0; 0 0; 0 1];
B = Ac\(A-eye(4))*Bc;
C = [-2 0 1 0; 1 0 -2 0];
D = eye(2);
[b, a] = ss2tf(A, B, C, D, 2)

``````

Numerators keep their leading zeros, one row per output.

``````matlab
A = [0 1; -2 -3];
B = [0; 1];
C = [1 0; 0 1];
D = [0; 0];
[b, a] = ss2tf(A, B, C, D)

``````


== See also

#nlink(<control_system:2_model_conversion_interconnection.tf2ss>)[tf2ss];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [exact numerators from channel zeros, leading zeros kept, static gain with empty A.],
)

// Author: Allan CORNET

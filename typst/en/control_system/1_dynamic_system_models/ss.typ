#import "../nelson_help.typ": *

= ss <control_system:1_dynamic_system_models.ss>

State-space model.

== Syntax

- #raw("sys = ss(A, B, C, D)");
- #raw("sys = ss(A, B, C, D, TS)");
- #raw("sys = ss(D)");
- #raw("sys = ss(sysIn)");

== Input argument

/ A: State matrix: Nx-by-Nx matrix.
/ B: Input-to-state matrix: Nx-by-Nu matrix.
/ C: State-to-output matrix: Ny-by-Nx matrix.
/ D: Feedthrough matrix: Ny-by-Nu matrix.
/ TS: Sample time: scalar.
/ sysIn: SISO LTI model.

== Output argument

/ sys: Output state space system model.

== Description

Creates a continuous-time state-space model using matrices A, B, C, and D, allowing for either real or complex-valued matrices.

 This model is represented as #strong[sys \= ss(A, B, C, D)];.

 #strong[sys(:, j) \= \[\]]; removes the inputs #strong[j]; and #strong[sys(i, :) \= \[\]]; removes the outputs #strong[i];. An index is a number, a logical array, or a channel name. The right side must be written #strong[\[\]];: an empty variable raises an error.

 When a model with time delays is used in #strong[feedback];, in a sum, or in a product, the delays that cannot be moved to the inputs or outputs are stored in #strong[sys.InternalDelay];. #strong[sys.IODelay]; reads or sets the delay between each input and each output.

 #strong[step]; and #strong[lsim]; simulate models with internal delays. #strong[impulse]; and #strong[isstable]; do not support them in continuous time.


== Examples

``````matlab
A = [-15,-20; 10, 0];
B = [5; 0];
C = [0, 1];
D = 0;
sys = ss(A, B, C, D)
``````

``````matlab
num = [3 4];
den = [3 1 5];
Ts = 0.2;
sysIn = tf(num, den, Ts)
sys = ss(sysIn)
``````


== See also

#nlink(<control_system:1_dynamic_system_models.tf>)[tf];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

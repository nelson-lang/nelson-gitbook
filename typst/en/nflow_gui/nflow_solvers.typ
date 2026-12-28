#import "nelson_help.typ": *

= nflow\_solvers <nflow_gui:nflow_solvers>

Choosing how a diagram is integrated (solver selection).

== Syntax

- #raw("Concept page: fixed-step vs global ODE solvers, tolerances, code generation");

== Description

A solver decides how nflow advances a model through time. The choice matters only when the model has continuous states, such as integrators, transfer functions, or physical components. A model built from purely discrete or logic blocks produces the same result with any solver.

 nflow offers two integration paths. The default #strong[fixed-step discrete]; engine updates each block once per model sample (the diagram #strong[sampleTime];) and integrates every continuous block on its own with a forward-Euler step. Selecting a #strong[solver]; switches to the #strong[global ODE]; path: nflow collects all continuous states into one vector and integrates them together, with zero-crossing detection and, for the adaptive solvers, automatic step-size control. The global path is more accurate when continuous states are coupled; the discrete engine is simpler and faster for sampled or logic-driven models.

 #strong[Selecting a solver];

 Set the model #strong[solver]; field with #strong[set\_param(model, 'Solver', name)];, or from #strong[Simulation Settings]; in the editor Simulation menu (the settings open in the inspector Model tab). With no solver set, or with #strong['discrete'];, the fixed-step engine runs, so existing models keep their behaviour.

 #strong[How to choose];

 

- Sampled or logic-only model, no continuous states: keep #strong[discrete];. A variable-step solver also runs such a model: it integrates a placeholder state and still stops at the zero crossings and events between samples (for example the clocks of a Model Exchange FMU without continuous states).
- Continuous dynamics, a fixed step is acceptable, and you may generate code: use #strong[ode4];.
- Fast or poorly known dynamics, and you want accuracy without tuning the step: use #strong[ode45];.
- Stiff system, with time constants several orders of magnitude apart, simulation only: use a stiff CVODES backend (#strong[variableStiff]; or #strong[cvodesBdf];).
- Acausal (physical) model: use #strong[dae]; (see #strong[nflow\_build\_model];). #strong[Available solvers];

 

- #strong[discrete]; (default): fixed-step, per-block Euler for continuous states.
- #strong[ode1];: fixed-step forward Euler over the global state.
- #strong[ode4];: fixed-step classic 4th-order Runge-Kutta, far more accurate than ode1 at the same step.
- #strong[ode45];: native adaptive Dormand-Prince 5(4). It takes variable sub-steps within each communication interval, controlled by the tolerances.
- #strong[variableNonstiff];, #strong[variableStiff];, #strong[cvodesBdf];, #strong[cvodesAdams];: adaptive CVODES (SUNDIALS) backends. Use a stiff variant when the dynamics have widely separated time scales.
- #strong[dae];: for acausal (physical) models, which are solved as a system of differential-algebraic equations. Required for electrical, thermal, and mechanical models. #strong[Tolerances];

 The adaptive solvers are controlled by #strong[RelTol]; (relative, default 1e-6), #strong[AbsTol]; (absolute, default 1e-8) and an optional #strong[MaxStep]; ceiling. Set them with #strong[set\_param];, in the diagram fields, or in the editor tolerance fields (shown when a variable-step solver is selected). Tighter tolerances give a more accurate trajectory at the cost of more sub-steps. Tolerances have no effect on the fixed-step solvers, which follow the step you set instead.

 #strong[Code generation];

 The fixed-step #strong[ode1]; and #strong[ode4]; solvers and the adaptive #strong[ode45]; solver are lowered to standalone C and Rust by #strong[nflow\_codegenerate]; and #strong[NFlow.exportfmu];. The generated code reproduces the engine global integration (the generated ode45 stepper mirrors the ode45 backend) and matches the simulation. The CVODES and IDAS backends have no embedded lowering and are rejected by code generation with an actionable message. To export such a model, switch it to ode4 or ode45, or simulate it with the solver instead of generating code.

 #strong[Common mistakes];

 

- Setting #strong[RelTol]; or #strong[AbsTol]; on a fixed-step solver: tolerances act only on the adaptive solvers (ode45 and the CVODES backends).
- Selecting a CVODES or IDAS backend, then generating code: code generation rejects them. Use ode4 or ode45 for export.
- Leaving the default discrete engine on a stiff or tightly coupled continuous model: switch to ode45 or a stiff backend for an accurate trajectory.
- Running an acausal model without #strong['dae'];: physical models need the DAE solver. #strong[Default rationale];

 The default stays fixed-step so that every existing model keeps producing the same trajectory, and so that the generated code matches the default simulation by construction. Opting into a global solver is a one-line change.

 #strong[Stopping and resetting];

 Stop ends the current execution while keeping the results already calculated. Reset also returns simulation time to zero and clears the displayed results. Neither command changes the configured solver.


== See also

#nlink(<nflow_engine:sim>)[sim];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_codegenerate>)[nflow\_codegenerate];, #nlink(<nflow_gui:nflow_multirate>)[nflow\_multirate];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

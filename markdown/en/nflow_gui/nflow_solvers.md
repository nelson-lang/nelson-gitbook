# nflow\_solvers

Choosing how a diagram is integrated (solver selection).

## 📝 Syntax

- Concept page: fixed-step vs global ODE solvers, tolerances, code generation

## 📄 Description


A solver decides how nflow advances a model through time. The choice matters only when the model has continuous states, such as integrators, transfer functions, or physical components. A model built from purely discrete or logic blocks produces the same result with any solver. 

nflow offers two integration paths. The default <b>fixed-step discrete</b> engine updates each block once per model sample (the diagram <b>sampleTime</b>) and integrates every continuous block on its own with a forward-Euler step. Selecting a <b>solver</b> switches to the <b>global ODE</b> path: nflow collects all continuous states into one vector and integrates them together, with zero-crossing detection and, for the adaptive solvers, automatic step-size control. The global path is more accurate when continuous states are coupled; the discrete engine is simpler and faster for sampled or logic-driven models. 

<b>Selecting a solver</b> 

Set the model <b>solver</b> field with <b>set\_param(model, 'Solver', name)</b>, or from <b>Simulation Settings</b> in the editor Simulation menu (the settings open in the inspector Model tab). With no solver set, or with <b>'discrete'</b>, the fixed-step engine runs, so existing models keep their behaviour. 

<b>How to choose</b> 

- Sampled or logic-only model, no continuous states: keep <b>discrete</b>. A variable-step solver also runs such a model: it integrates a placeholder state and still stops at the zero crossings and events between samples (for example the clocks of a Model Exchange FMU without continuous states). 
- Continuous dynamics, a fixed step is acceptable, and you may generate code: use <b>ode4</b>. 
- Fast or poorly known dynamics, and you want accuracy without tuning the step: use <b>ode45</b>. 
- Stiff system, with time constants several orders of magnitude apart, simulation only: use a stiff CVODES backend (<b>variableStiff</b> or <b>cvodesBdf</b>). 
- Acausal (physical) model: use <b>dae</b> (see <b>nflow\_build\_model</b>). 

<b>Available solvers</b> 

- <b>discrete</b> (default): fixed-step, per-block Euler for continuous states. 
- <b>ode1</b>: fixed-step forward Euler over the global state. 
- <b>ode4</b>: fixed-step classic 4th-order Runge-Kutta, far more accurate than ode1 at the same step. 
- <b>ode45</b>: native adaptive Dormand-Prince 5(4). It takes variable sub-steps within each communication interval, controlled by the tolerances. 
- <b>variableNonstiff</b>, <b>variableStiff</b>, <b>cvodesBdf</b>, <b>cvodesAdams</b>: adaptive CVODES (SUNDIALS) backends. Use a stiff variant when the dynamics have widely separated time scales. 
- <b>dae</b>: for acausal (physical) models, which are solved as a system of differential-algebraic equations. Required for electrical, thermal, and mechanical models. 

<b>Tolerances</b> 

The adaptive solvers are controlled by <b>RelTol</b> (relative, default 1e-6), <b>AbsTol</b> (absolute, default 1e-8) and an optional <b>MaxStep</b> ceiling. Set them with <b>set\_param</b>, in the diagram fields, or in the editor tolerance fields (shown when a variable-step solver is selected). Tighter tolerances give a more accurate trajectory at the cost of more sub-steps. Tolerances have no effect on the fixed-step solvers, which follow the step you set instead. 

<b>Code generation</b> 

The fixed-step <b>ode1</b> and <b>ode4</b> solvers and the adaptive <b>ode45</b> solver are lowered to standalone C and Rust by <b>nflow\_codegenerate</b> and <b>NFlow.exportfmu</b>. The generated code reproduces the engine global integration (the generated ode45 stepper mirrors the ode45 backend) and matches the simulation. The CVODES and IDAS backends have no embedded lowering and are rejected by code generation with an actionable message. To export such a model, switch it to ode4 or ode45, or simulate it with the solver instead of generating code. 

<b>Common mistakes</b> 

- Setting <b>RelTol</b> or <b>AbsTol</b> on a fixed-step solver: tolerances act only on the adaptive solvers (ode45 and the CVODES backends). 
- Selecting a CVODES or IDAS backend, then generating code: code generation rejects them. Use ode4 or ode45 for export. 
- Leaving the default discrete engine on a stiff or tightly coupled continuous model: switch to ode45 or a stiff backend for an accurate trajectory. 
- Running an acausal model without <b>'dae'</b>: physical models need the DAE solver. 

<b>Default rationale</b> 

The default stays fixed-step so that every existing model keeps producing the same trajectory, and so that the generated code matches the default simulation by construction. Opting into a global solver is a one-line change. 

<b>Stopping and resetting</b> 

Stop ends the current execution while keeping the results already calculated. Reset also returns simulation time to zero and clears the displayed results. Neither command changes the configured solver.


## 🔗 See also

[sim](../nflow_engine/sim.md), [set_param](../nflow_engine/set_param.md), [nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_codegenerate](../nflow_engine/nflow_codegenerate.md), [nflow_multirate](../nflow_gui/nflow_multirate.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

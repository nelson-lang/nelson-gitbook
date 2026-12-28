# sim

Run an nflow simulation of a model and return its results.

## 📝 Syntax

- out = sim(model)
- out = sim(model, 'StopTime', T)
- out = sim(model, 'StopTime', T, 'SampleTime', dt)
- out = sim(model, 'StartTime', T0, 'StopTime', T)
- out = sim(model, 'EnablePacing', 'off')
- out = sim(model, 'Solver', name, 'RelTol', tol, ...)
- out = sim(model, 'OutputOption', 'RefineOutputTimes', 'Refine', r)

## 📥 Input argument

- model - a loaded system (name or handle) or the path to a .nflow file.
- StartTime - optional finite numeric scalar; overrides the model's start time (0 by default). The run covers [StartTime, StopTime].
- StopTime - optional finite numeric scalar; overrides the model's stop time. It must be greater than the start time.
- SampleTime - optional finite numeric scalar; overrides the model's sample time.
- FixedStep - optional finite numeric scalar; the base step of a fixed-step run, the same value as SampleTime (it wins when both are given).
- Solver - optional string; overrides the model's solver. An NFlow name or a de facto standard name (see [set_param](../nflow_engine/set_param.md)); an unknown name is an error.
- RelTol, AbsTol, MaxStep, MinStep, InitialStep - optional finite numeric scalars; override the tolerances and step bounds of a variable-step solver.
- ZeroCrossControl - optional, 'UseLocalSettings', 'EnableAll' or 'DisableAll'; overrides the zero-crossing detection of the model.
- MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes, Refine - optional; override the solver setting of the same name of the model (values as in [set_param](../nflow_engine/set_param.md)). A wrong value is an error that names the setting.
- EnablePacing - optional, 'on' or 'off' (or a logical): 'on' paces the run on the wall clock, 'off' runs as fast as possible. Without it, a model with dashboard blocks is paced.

## 📤 Output argument

- out - a structure with one field per To Workspace block (its VariableName) plus 'tout' (the time vector).

## 📄 Description


<b>sim</b> runs an nflow simulation of <b>model</b> and returns its results. 

From Workspace blocks read their signal from the base workspace, so define those variables before calling <b>sim</b>. To Workspace blocks write their result to the base workspace (as during an interactive run) and are also exposed as fields of <b>out</b> (for example <b>out.simout</b>). 

This is a convenience wrapper over the headless runner <b>\_\_nflow\_simulate\_\_</b>: it reads the model document, applies the optional <b>StartTime</b> / <b>StopTime</b> / <b>SampleTime</b> overrides, runs the engine and collects the results. 

<b>Start time.</b> The run covers [<b>StartTime</b>, <b>StopTime</b>]: <b>tout</b> starts at <b>StartTime</b> and every block (clock, sources, FMUs, integrators) sees absolute time. The model value is set with <b>set\_param(model, 'StartTime', T0)</b> and stored in the file as <b>startTime</b>. 

<b>Solver.</b> The model's solver configuration (<b>Solver</b>, <b>RelTol</b>, <b>AbsTol</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>InitialStep</b>, <b>ZeroCrossControl</b>, <b>MaxOrder</b>, <b>SolverJacobianMethodControl</b>, <b>MaxConsecutiveZCs</b>, <b>ConsecutiveZCsStepRelTol</b>, <b>MaxConsecutiveZCsMsg</b>, <b>MaxConsecutiveMinStep</b>, <b>EnableFixedStepZeroCrossing</b>, <b>OutputOption</b>, <b>OutputTimes</b>, <b>Refine</b>, set with <b>set\_param</b>) is used, and each option of the same name overrides it for this run. Fixed-step solvers: <b>discrete</b> (default), <b>ode1</b> to <b>ode5</b>, <b>ode8</b>, <b>ode1be</b>; variable-step solvers: <b>ode23</b>, <b>ode45</b>, <b>ode23s</b>, <b>ode23t</b>, <b>ode23tb</b>, <b>VariableStepDiscrete</b>, the CVODES solvers and the DAE solver <b>idas</b>. The other de facto standard names are accepted: <b>ode113</b> runs as <b>cvodesAdams</b>; <b>ode15s</b> as <b>cvodesBdf</b>; <b>daessc</b> as <b>idas</b>; <b>ode14x</b> as <b>ode1be</b>; <b>FixedStepDiscrete</b> is <b>discrete</b>. Such a substitution raises the warning <b>Nelson:nflow\_engine:solverSubstituted</b>, which names both solvers; the run result of <b>\_\_nflow\_simulate\_\_</b> lists it in its <b>warnings</b> field (code <b>solverSubstituted</b>). 

<b>Timing fields.</b> The model stores <b>runtime</b>, <b>sampleTime</b> and <b>startTime</b> as numbers. A text value (for example <b>"runtime": "10"</b>) is an error that names the field. 

<b>Relative paths.</b> A relative path of a model asset (the package of an FMU block) is resolved against the folder of the model file, also for a loaded model, whatever the current folder. Simulating a loaded model changes neither its file name nor its unsaved-changes state. 

<b>StopFcn callback.</b> If the model carries a top-level <b>stopFcn</b> field (a text blob of Nelson commands), it runs in the base workspace once the simulation stops, with the result exposed as <b>out</b>. It fires only from a simulation run (never on model load) and runs even when no output is requested, so a model whose <b>stopFcn</b> is <b>NFlow.plotScopes(out)</b> pops its scopes up automatically. The nflow editor's Run button fires the same <b>stopFcn</b>. A failing callback warns instead of aborting the completed run.

## 💡 Examples

Run a self-contained demo and read back the logged signal

```matlab
model = [modulepath('nflow_blocks'), '/examples/workspace/To_Workspace_Demo.nflow'];
out = sim(model, 'StopTime', 5);
plot(out.simout.time, out.simout.signals.values);
```
Feed a From Workspace block from the base workspace

```matlab
t = (0:0.01:10)';
simin = [t, sin(2*pi*0.5*t)];
out = sim([modulepath('nflow_blocks'), '/examples/workspace/From_Workspace_Demo.nflow']);
```


## 🔗 See also

[nflow_build_model](../nflow_engine/nflow_build_model.md), [load_system](../nflow_engine/load_system.md), [new_system](../nflow_engine/new_system.md), [FromWorkspace](../nflow_blocks/source/FromWorkspace.md), [ToWorkspace](../nflow_blocks/sink/ToWorkspace.md), [NFlow.plotScopes](../nflow_engine/NFlow.plotScopes.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | StartTime option; relative asset paths are resolved against the folder of the model file. |
| 1.2.0   | EnablePacing option; a text runtime, sampleTime or startTime is an error. |
| 1.3.0   | Solver names of the de facto standard (solverSubstituted warning); FixedStep, MinStep, InitialStep and ZeroCrossControl options; a 'discrete' Solver option overrides the model solver. |
| 1.4.0   | ode8, ode1be, ode23s, ode23t, ode23tb and VariableStepDiscrete run as named; MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes and Refine options. |

<!--
## 👤 Author

Allan CORNET
-->

#import "nelson_help.typ": *

= sim <nflow_engine:sim>

Run an nflow simulation of a model and return its results.

== Syntax

- #raw("out = sim(model)");
- #raw("out = sim(model, 'StopTime', T)");
- #raw("out = sim(model, 'StopTime', T, 'SampleTime', dt)");
- #raw("out = sim(model, 'StartTime', T0, 'StopTime', T)");
- #raw("out = sim(model, 'EnablePacing', 'off')");
- #raw("out = sim(model, 'Solver', name, 'RelTol', tol, ...)");
- #raw("out = sim(model, 'OutputOption', 'RefineOutputTimes', 'Refine', r)");

== Input argument

/ model: a loaded system (name or handle) or the path to a .nflow file.
/ StartTime: optional finite numeric scalar; overrides the model's start time (0 by default). The run covers \[StartTime, StopTime\].
/ StopTime: optional finite numeric scalar; overrides the model's stop time. It must be greater than the start time.
/ SampleTime: optional finite numeric scalar; overrides the model's sample time.
/ FixedStep: optional finite numeric scalar; the base step of a fixed-step run, the same value as SampleTime (it wins when both are given).
/ Solver: optional string; overrides the model's solver. An NFlow name or a de facto standard name (see #nlink(<nflow_engine:set_param>)[set\_param];); an unknown name is an error.
/ RelTol, AbsTol, MaxStep, MinStep, InitialStep: optional finite numeric scalars; override the tolerances and step bounds of a variable-step solver.
/ ZeroCrossControl: optional, 'UseLocalSettings', 'EnableAll' or 'DisableAll'; overrides the zero-crossing detection of the model.
/ MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes, Refine: optional; override the solver setting of the same name of the model (values as in #nlink(<nflow_engine:set_param>)[set\_param];). A wrong value is an error that names the setting.
/ EnablePacing: optional, 'on' or 'off' (or a logical): 'on' paces the run on the wall clock, 'off' runs as fast as possible. Without it, a model with dashboard blocks is paced.

== Output argument

/ out: a structure with one field per To Workspace block (its VariableName) plus 'tout' (the time vector).

== Description

#strong[sim]; runs an nflow simulation of #strong[model]; and returns its results.

 From Workspace blocks read their signal from the base workspace, so define those variables before calling #strong[sim];. To Workspace blocks write their result to the base workspace (as during an interactive run) and are also exposed as fields of #strong[out]; (for example #strong[out.simout];).

 This is a convenience wrapper over the headless runner #strong[\_\_nflow\_simulate\_\_];: it reads the model document, applies the optional #strong[StartTime]; \/ #strong[StopTime]; \/ #strong[SampleTime]; overrides, runs the engine and collects the results.

 #strong[Start time.]; The run covers \[#strong[StartTime];, #strong[StopTime];\]: #strong[tout]; starts at #strong[StartTime]; and every block (clock, sources, FMUs, integrators) sees absolute time. The model value is set with #strong[set\_param(model, 'StartTime', T0)]; and stored in the file as #strong[startTime];.

 #strong[Solver.]; The model's solver configuration (#strong[Solver];, #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep];, #strong[InitialStep];, #strong[ZeroCrossControl];, #strong[MaxOrder];, #strong[SolverJacobianMethodControl];, #strong[MaxConsecutiveZCs];, #strong[ConsecutiveZCsStepRelTol];, #strong[MaxConsecutiveZCsMsg];, #strong[MaxConsecutiveMinStep];, #strong[EnableFixedStepZeroCrossing];, #strong[OutputOption];, #strong[OutputTimes];, #strong[Refine];, set with #strong[set\_param];) is used, and each option of the same name overrides it for this run. Fixed-step solvers: #strong[discrete]; (default), #strong[ode1]; to #strong[ode5];, #strong[ode8];, #strong[ode1be];; variable-step solvers: #strong[ode23];, #strong[ode45];, #strong[ode23s];, #strong[ode23t];, #strong[ode23tb];, #strong[VariableStepDiscrete];, the CVODES solvers and the DAE solver #strong[idas];. The other de facto standard names are accepted: #strong[ode113]; runs as #strong[cvodesAdams];; #strong[ode15s]; as #strong[cvodesBdf];; #strong[daessc]; as #strong[idas];; #strong[ode14x]; as #strong[ode1be];; #strong[FixedStepDiscrete]; is #strong[discrete];. Such a substitution raises the warning #strong[Nelson:nflow\_engine:solverSubstituted];, which names both solvers; the run result of #strong[\_\_nflow\_simulate\_\_]; lists it in its #strong[warnings]; field (code #strong[solverSubstituted];).

 #strong[Timing fields.]; The model stores #strong[runtime];, #strong[sampleTime]; and #strong[startTime]; as numbers. A text value (for example #strong["runtime": "10"];) is an error that names the field.

 #strong[Relative paths.]; A relative path of a model asset (the package of an FMU block) is resolved against the folder of the model file, also for a loaded model, whatever the current folder. Simulating a loaded model changes neither its file name nor its unsaved-changes state.

 #strong[StopFcn callback.]; If the model carries a top-level #strong[stopFcn]; field (a text blob of Nelson commands), it runs in the base workspace once the simulation stops, with the result exposed as #strong[out];. It fires only from a simulation run (never on model load) and runs even when no output is requested, so a model whose #strong[stopFcn]; is #strong[NFlow.plotScopes(out)]; pops its scopes up automatically. The nflow editor's Run button fires the same #strong[stopFcn];. A failing callback warns instead of aborting the completed run.


== Examples

Run a self-contained demo and read back the logged signal

``````matlab
model = [modulepath('nflow_blocks'), '/examples/workspace/To_Workspace_Demo.nflow'];
out = sim(model, 'StopTime', 5);
plot(out.simout.time, out.simout.signals.values);
``````

Feed a From Workspace block from the base workspace

``````matlab
t = (0:0.01:10)';
simin = [t, sin(2*pi*0.5*t)];
out = sim([modulepath('nflow_blocks'), '/examples/workspace/From_Workspace_Demo.nflow']);
``````


== See also

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:load_system>)[load\_system];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_blocks:source.FromWorkspace>)[FromWorkspace];, #nlink(<nflow_blocks:sink.ToWorkspace>)[ToWorkspace];, #nlink(<nflow_engine:NFlow.plotScopes>)[NFlow.plotScopes];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [StartTime option; relative asset paths are resolved against the folder of the model file.],
  [1.2.0], [EnablePacing option; a text runtime, sampleTime or startTime is an error.],
  [1.3.0], [Solver names of the de facto standard (solverSubstituted warning); FixedStep, MinStep, InitialStep and ZeroCrossControl options; a 'discrete' Solver option overrides the model solver.],
  [1.4.0], [ode8, ode1be, ode23s, ode23t, ode23tb and VariableStepDiscrete run as named; MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes and Refine options.],
)

// Author: Allan CORNET

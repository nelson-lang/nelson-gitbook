#import "nelson_help.typ": *

= set\_param <nflow_engine:set_param>

Set model or block parameters atomically.

== Syntax

- #raw("set_param(object, name, value, ...)");

== Input argument

/ args: see the syntaxes above.

== Output argument

/ varargout: see the syntaxes above.

== Description

#strong[set\_param]; sets model or block parameters atomically: every name is checked before anything changes.

 #strong[Model parameters.]; #strong[Name];, #strong[StartTime];, #strong[StopTime];, #strong[SampleTime];, #strong[AutoRoute];, #strong[Locked];, #strong[ScreenColor];, #strong[Variables];, and the solver configuration below. #strong[Dirty]; and #strong[FileName]; are read-only.

 #strong[Solver configuration]; (de facto standard names, stored in the model file under the camelCase key in brackets):

 

- #strong[Solver]; \[#strong[solver];\]: the solver name, see the table below. An unknown name is an error that lists the accepted names; #strong['']; removes the field (default solver).
- #strong[SolverType]; (not stored): #strong['Fixed-step']; or #strong['Variable-step'];, derived from #strong[Solver];. Setting the type of the current solver changes nothing; setting the other type selects its default solver (#strong['auto']; for Fixed-step, #strong['ode45']; for Variable-step), which a following #strong[Solver]; pair refines.
- #strong[FixedStep]; \[#strong[sampleTime];\]: the base step of a fixed-step run, the same value as #strong[SampleTime];. It is also the output interval of a variable-step run.
- #strong[RelTol]; \[#strong[relTol];\], #strong[AbsTol]; \[#strong[absTol];\]: the tolerances of a variable-step solver (1e-6 and 1e-8 by default).
- #strong[MaxStep]; \[#strong[maxStep];\]: the largest step of a variable-step solver, 0 for unbounded.
- #strong[MinStep]; \[#strong[minStep];\]: the smallest step of a variable-step solver, 0 for the solver default. When the error control needs a smaller step, the run stops with an error.
- #strong[InitialStep]; \[#strong[initialStep];\]: the first step tried by a variable-step solver, 0 for the solver default.
- #strong[ZeroCrossControl]; \[#strong[zeroCrossControl];\]: #strong['UseLocalSettings']; (default) or #strong['EnableAll']; locate each zero crossing between two steps (NFlow blocks have no local setting, so both behave the same); #strong['DisableAll']; only detects a crossing at the next major step, where the event fires.
- #strong[MaxOrder]; \[#strong[maxOrder];\]: an integer from 1 to 5 (default 5), the highest order of the multistep stiff solvers (#strong[variableStiff]; \/ #strong[cvodesBdf];, #strong[ode15s];) and of the DAE solver.
- #strong[SolverJacobianMethodControl]; \[#strong[solverJacobianMethodControl];\]: #strong['auto']; (default), #strong['SparsePerturbation']; or #strong['FullPerturbation'];, the Jacobian of the implicit solvers (#strong[ode1be];, #strong[ode23s];, #strong[ode23t];, #strong[ode23tb];, #strong[variableStiff];). 'SparsePerturbation' detects the sparsity pattern once and perturbs groups of independent states together (fewer model evaluations on a large sparse model); 'FullPerturbation' perturbs one state at a time. 'auto' is the full perturbation.
- #strong[MaxConsecutiveZCs]; \[#strong[maxConsecutiveZCs];\] (default 1000), #strong[ConsecutiveZCsStepRelTol]; \[#strong[consecutiveZCsStepRelTol];\] (default 128 eps) and #strong[MaxConsecutiveZCsMsg]; \[#strong[maxConsecutiveZCsMsg];\] (#strong['error']; by default, #strong['warning']; or #strong['none'];): crossings located closer than ConsecutiveZCsStepRelTol \* max(1, |t|) to each other count as one sequence (a chattering model). When the sequence reaches MaxConsecutiveZCs, 'error' stops the run; 'warning' reports it once (#strong[consecutiveZeroCrossings];) and 'none' says nothing: in both cases the location is suspended until the next output time and the solver integrates through.
- #strong[MaxConsecutiveMinStep]; \[#strong[maxConsecutiveMinStep];\]: an integer ≥ 1 (default 1), the number of consecutive steps at #strong[MinStep]; that still miss the tolerance before the run stops. With 1, the first one stops the run.
- #strong[EnableFixedStepZeroCrossing]; \[#strong[enableFixedStepZeroCrossing];\]: #strong['on']; (default) or #strong['off'];. 'on' locates the zero crossings inside a fixed step (ode1 to ode8, ode1be); 'off' detects them at the step only, as 'DisableAll'.
- #strong[OutputOption]; \[#strong[outputOption];\]: #strong['SpecifiedOutputTimes']; (default), #strong['RefineOutputTimes']; or #strong['AdditionalOutputTimes'];, with #strong[OutputTimes]; \[#strong[outputTimes];\] (a vector of times, #strong['\[\]']; by default) and #strong[Refine]; \[#strong[refine];\] (an integer, 1 by default). A variable-step run outputs at every FixedStep without OutputTimes; with 'SpecifiedOutputTimes' and OutputTimes, at the start time and at the OutputTimes only; with 'AdditionalOutputTimes', at the FixedStep grid and at the OutputTimes; 'RefineOutputTimes' adds Refine - 1 interpolated points inside each output interval. A fixed-step run keeps its grid. A value out of these ranges or choices is an error that names the parameter; #strong['']; removes the key (default value), which #strong[get\_param]; then returns.

 The environment variable #strong[NFLOW\_STANDARD\_SOLVER\_DEFAULTS\=1]; (a development flag) uses the defaults of the de facto standard: RelTol 1e-3 and MaxStep \= (StopTime - StartTime) \/ 50 for the variable-step solvers, EnableFixedStepZeroCrossing 'off', and the sparse Jacobian above 50 states when SolverJacobianMethodControl is 'auto'. A value stored in the model is kept.

 The fixed-step solvers read #strong[FixedStep]; only; #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep]; and #strong[InitialStep]; apply to the variable-step solvers.

 #strong[Solver names.]; The NFlow names name their own implementation. The names of the de facto standard are accepted: those NFlow implements run as named, the others run the closest NFlow solver. A substitution is never silent: #strong[sim]; raises a #strong[Nelson:nflow\_engine:solverSubstituted]; warning, the editor lists it in its diagnostics, and code generation reports a #strong[solverSubstituted]; warning. The name is stored as written, so a model keeps its de facto standard name.

 

#table(
  columns: 3,
  [Solver name], [Type], [Runs as], 
  [discrete, FixedStepDiscrete, auto (or absent)], [Fixed-step], [the default fixed-step loop], 
  [ode1], [Fixed-step], [forward Euler (order 1)], 
  [ode2], [Fixed-step], [Heun (order 2)], 
  [ode3], [Fixed-step], [Bogacki-Shampine (order 3)], 
  [ode4], [Fixed-step], [classical Runge-Kutta (order 4)], 
  [ode5], [Fixed-step], [Dormand-Prince (order 5)], 
  [ode8], [Fixed-step], [Dormand-Prince RK8(7)13M (order 8)], 
  [ode1be], [Fixed-step], [backward Euler (implicit, order 1), Newton iteration with a finite-difference Jacobian], 
  [ode23], [Variable-step], [Bogacki-Shampine 3(2) with error control], 
  [ode45], [Variable-step], [Dormand-Prince 5(4) with error control], 
  [ode23s], [Variable-step], [Rosenbrock 2(3) (stiff, one-step)], 
  [ode23t], [Variable-step], [trapezoidal rule with its free interpolant (moderately stiff)], 
  [ode23tb], [Variable-step], [TR-BDF2 (stiff, one-step)], 
  [VariableStepDiscrete], [Variable-step], [steps from one sample hit of the discrete blocks to the next (no step where no block runs)], 
  [variableNonstiff, cvodesAdams], [Variable-step], [Adams-Moulton method of CVODES], 
  [variableStiff, cvodesBdf], [Variable-step], [BDF method of CVODES], 
  [dae, idas], [Variable-step], [DAE solver IDAS], 
  [ode113], [Variable-step], [#strong[substituted];: cvodesAdams], 
  [ode15s], [Variable-step], [#strong[substituted];: cvodesBdf], 
  [daessc], [Variable-step], [#strong[substituted];: idas], 
  [ode14x], [Fixed-step], [#strong[substituted];: ode1be], 
)
 #strong[Code generation]; implements the fixed-step loop, #strong[ode1]; to #strong[ode5];, #strong[ode8];, #strong[ode1be]; (embedded Newton iteration), #strong[ode23]; and #strong[ode45];, with the steps of the simulation. It refuses #strong[ode23s];, #strong[ode23t]; and #strong[ode23tb]; (no lowering) and the CVODES \/ IDAS solvers with an explicit error, never another scheme.


== Examples

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
``````

Solver configuration with de facto standard names

``````matlab
new_system('demo');
add_block('nflow/continuous/Integrator', 'demo/I', 'InitialCondition', 1);
add_block('nflow/math/Gain', 'demo/G', 'Gain', -1);
add_block('nflow/sink/ToWorkspace', 'demo/Out', 'VariableName', 'y', 'SaveFormat', 'Array');
add_line('demo', 'I/1', 'G/1');
add_line('demo', 'G/1', 'I/1');
add_line('demo', 'I/1', 'Out/1');
set_param('demo', 'Solver', 'ode23', 'StopTime', 1, 'FixedStep', 0.1, 'RelTol', 1e-8);
get_param('demo', 'SolverType')
out = sim('demo');
out.y(end) - exp(-1)
set_param('demo', 'Solver', 'ode15s'); % runs as cvodesBdf, with a warning
out = sim('demo');
bdclose('demo');
``````


== See also

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:get_param>)[get\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Solver names of the de facto standard (ode2, ode3, ode5 and ode23 implemented, the other names substituted with a warning); SolverType, FixedStep, MinStep, InitialStep and ZeroCrossControl model parameters.],
  [1.2.0], [ode8, ode1be, ode23s, ode23t, ode23tb and VariableStepDiscrete implemented (ode14x runs as ode1be); MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes and Refine model parameters.],
)

// Author: Allan CORNET

# set\_param

Set model or block parameters atomically.

## 📝 Syntax

- set\_param(object, name, value, ...)

## 📥 Input argument

- args - see the syntaxes above.

## 📤 Output argument

- varargout - see the syntaxes above.

## 📄 Description


<b>set\_param</b> sets model or block parameters atomically: every name is checked before anything changes. 

<b>Model parameters.</b> <b>Name</b>, <b>StartTime</b>, <b>StopTime</b>, <b>SampleTime</b>, <b>AutoRoute</b>, <b>Locked</b>, <b>ScreenColor</b>, <b>Variables</b>, and the solver configuration below. <b>Dirty</b> and <b>FileName</b> are read-only. 

<b>Solver configuration</b> (de facto standard names, stored in the model file under the camelCase key in brackets): 

- <b>Solver</b> [<b>solver</b>]: the solver name, see the table below. An unknown name is an error that lists the accepted names; <b>''</b> removes the field (default solver). 
- <b>SolverType</b> (not stored): <b>'Fixed-step'</b> or <b>'Variable-step'</b>, derived from <b>Solver</b>. Setting the type of the current solver changes nothing; setting the other type selects its default solver (<b>'auto'</b> for Fixed-step, <b>'ode45'</b> for Variable-step), which a following <b>Solver</b> pair refines. 
- <b>FixedStep</b> [<b>sampleTime</b>]: the base step of a fixed-step run, the same value as <b>SampleTime</b>. It is also the output interval of a variable-step run. 
- <b>RelTol</b> [<b>relTol</b>], <b>AbsTol</b> [<b>absTol</b>]: the tolerances of a variable-step solver (1e-6 and 1e-8 by default). 
- <b>MaxStep</b> [<b>maxStep</b>]: the largest step of a variable-step solver, 0 for unbounded. 
- <b>MinStep</b> [<b>minStep</b>]: the smallest step of a variable-step solver, 0 for the solver default. When the error control needs a smaller step, the run stops with an error. 
- <b>InitialStep</b> [<b>initialStep</b>]: the first step tried by a variable-step solver, 0 for the solver default. 
- <b>ZeroCrossControl</b> [<b>zeroCrossControl</b>]: <b>'UseLocalSettings'</b> (default) or <b>'EnableAll'</b> locate each zero crossing between two steps (NFlow blocks have no local setting, so both behave the same); <b>'DisableAll'</b> only detects a crossing at the next major step, where the event fires. 
- <b>MaxOrder</b> [<b>maxOrder</b>]: an integer from 1 to 5 (default 5), the highest order of the multistep stiff solvers (<b>variableStiff</b> / <b>cvodesBdf</b>, <b>ode15s</b>) and of the DAE solver. 
- <b>SolverJacobianMethodControl</b> [<b>solverJacobianMethodControl</b>]: <b>'auto'</b> (default), <b>'SparsePerturbation'</b> or <b>'FullPerturbation'</b>, the Jacobian of the implicit solvers (<b>ode1be</b>, <b>ode23s</b>, <b>ode23t</b>, <b>ode23tb</b>, <b>variableStiff</b>). 'SparsePerturbation' detects the sparsity pattern once and perturbs groups of independent states together (fewer model evaluations on a large sparse model); 'FullPerturbation' perturbs one state at a time. 'auto' is the full perturbation. 
- <b>MaxConsecutiveZCs</b> [<b>maxConsecutiveZCs</b>] (default 1000), <b>ConsecutiveZCsStepRelTol</b> [<b>consecutiveZCsStepRelTol</b>] (default 128 eps) and <b>MaxConsecutiveZCsMsg</b> [<b>maxConsecutiveZCsMsg</b>] (<b>'error'</b> by default, <b>'warning'</b> or <b>'none'</b>): crossings located closer than ConsecutiveZCsStepRelTol \* max(1, \|t\|) to each other count as one sequence (a chattering model). When the sequence reaches MaxConsecutiveZCs, 'error' stops the run; 'warning' reports it once (<b>consecutiveZeroCrossings</b>) and 'none' says nothing: in both cases the location is suspended until the next output time and the solver integrates through. 
- <b>MaxConsecutiveMinStep</b> [<b>maxConsecutiveMinStep</b>]: an integer ≥ 1 (default 1), the number of consecutive steps at <b>MinStep</b> that still miss the tolerance before the run stops. With 1, the first one stops the run. 
- <b>EnableFixedStepZeroCrossing</b> [<b>enableFixedStepZeroCrossing</b>]: <b>'on'</b> (default) or <b>'off'</b>. 'on' locates the zero crossings inside a fixed step (ode1 to ode8, ode1be); 'off' detects them at the step only, as 'DisableAll'. 
- <b>OutputOption</b> [<b>outputOption</b>]: <b>'SpecifiedOutputTimes'</b> (default), <b>'RefineOutputTimes'</b> or <b>'AdditionalOutputTimes'</b>, with <b>OutputTimes</b> [<b>outputTimes</b>] (a vector of times, <b>'[]'</b> by default) and <b>Refine</b> [<b>refine</b>] (an integer, 1 by default). A variable-step run outputs at every FixedStep without OutputTimes; with 'SpecifiedOutputTimes' and OutputTimes, at the start time and at the OutputTimes only; with 'AdditionalOutputTimes', at the FixedStep grid and at the OutputTimes; 'RefineOutputTimes' adds Refine - 1 interpolated points inside each output interval. A fixed-step run keeps its grid. 

A value out of these ranges or choices is an error that names the parameter; <b>''</b> removes the key (default value), which <b>get\_param</b> then returns. 

The environment variable <b>NFLOW\_STANDARD\_SOLVER\_DEFAULTS=1</b> (a development flag) uses the defaults of the de facto standard: RelTol 1e-3 and MaxStep = (StopTime - StartTime) / 50 for the variable-step solvers, EnableFixedStepZeroCrossing 'off', and the sparse Jacobian above 50 states when SolverJacobianMethodControl is 'auto'. A value stored in the model is kept. 

The fixed-step solvers read <b>FixedStep</b> only; <b>RelTol</b>, <b>AbsTol</b>, <b>MaxStep</b>, <b>MinStep</b> and <b>InitialStep</b> apply to the variable-step solvers. 

<b>Solver names.</b> The NFlow names name their own implementation. The names of the de facto standard are accepted: those NFlow implements run as named, the others run the closest NFlow solver. A substitution is never silent: <b>sim</b> raises a <b>Nelson:nflow\_engine:solverSubstituted</b> warning, the editor lists it in its diagnostics, and code generation reports a <b>solverSubstituted</b> warning. The name is stored as written, so a model keeps its de facto standard name. 

| Solver name | Type | Runs as | 
| --- | --- | --- | 
| discrete, FixedStepDiscrete, auto (or absent) | Fixed-step | the default fixed-step loop | 
| ode1 | Fixed-step | forward Euler (order 1) | 
| ode2 | Fixed-step | Heun (order 2) | 
| ode3 | Fixed-step | Bogacki-Shampine (order 3) | 
| ode4 | Fixed-step | classical Runge-Kutta (order 4) | 
| ode5 | Fixed-step | Dormand-Prince (order 5) | 
| ode8 | Fixed-step | Dormand-Prince RK8(7)13M (order 8) | 
| ode1be | Fixed-step | backward Euler (implicit, order 1), Newton iteration with a finite-difference Jacobian | 
| ode23 | Variable-step | Bogacki-Shampine 3(2) with error control | 
| ode45 | Variable-step | Dormand-Prince 5(4) with error control | 
| ode23s | Variable-step | Rosenbrock 2(3) (stiff, one-step) | 
| ode23t | Variable-step | trapezoidal rule with its free interpolant (moderately stiff) | 
| ode23tb | Variable-step | TR-BDF2 (stiff, one-step) | 
| VariableStepDiscrete | Variable-step | steps from one sample hit of the discrete blocks to the next (no step where no block runs) | 
| variableNonstiff, cvodesAdams | Variable-step | Adams-Moulton method of CVODES | 
| variableStiff, cvodesBdf | Variable-step | BDF method of CVODES | 
| dae, idas | Variable-step | DAE solver IDAS | 
| ode113 | Variable-step | **substituted**: cvodesAdams | 
| ode15s | Variable-step | **substituted**: cvodesBdf | 
| daessc | Variable-step | **substituted**: idas | 
| ode14x | Fixed-step | **substituted**: ode1be | 

 

<b>Code generation</b> implements the fixed-step loop, <b>ode1</b> to <b>ode5</b>, <b>ode8</b>, <b>ode1be</b> (embedded Newton iteration), <b>ode23</b> and <b>ode45</b>, with the steps of the simulation. It refuses <b>ode23s</b>, <b>ode23t</b> and <b>ode23tb</b> (no lowering) and the CVODES / IDAS solvers with an explicit error, never another scheme.

## 💡 Examples



```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
```
Solver configuration with de facto standard names

```matlab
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
```


## 🔗 See also

[nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_model_format](../nflow_engine/nflow_model_format.md), [new_system](../nflow_engine/new_system.md), [add_block](../nflow_engine/add_block.md), [add_line](../nflow_engine/add_line.md), [get_param](../nflow_engine/get_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Solver names of the de facto standard (ode2, ode3, ode5 and ode23 implemented, the other names substituted with a warning); SolverType, FixedStep, MinStep, InitialStep and ZeroCrossControl model parameters. |
| 1.2.0   | ode8, ode1be, ode23s, ode23t, ode23tb and VariableStepDiscrete implemented (ode14x runs as ode1be); MaxOrder, SolverJacobianMethodControl, MaxConsecutiveZCs, ConsecutiveZCsStepRelTol, MaxConsecutiveZCsMsg, MaxConsecutiveMinStep, EnableFixedStepZeroCrossing, OutputOption, OutputTimes and Refine model parameters. |

<!--
## 👤 Author

Allan CORNET
-->

#import "nelson_help.typ": *

= get\_param <nflow_engine:get_param>

Query a model or block parameter.

== Syntax

- #raw("value = get_param(object, name)");

== Input argument

/ args: see the syntaxes above.

== Output argument

/ varargout: see the syntaxes above.

== Description

#strong[get\_param]; queries a model or block parameter.

 Model parameters: #strong[Name];, #strong[StartTime];, #strong[StopTime];, #strong[SampleTime];, #strong[Solver];, #strong[SolverType];, #strong[FixedStep];, #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep];, #strong[InitialStep];, #strong[ZeroCrossControl];, #strong[AutoRoute];, #strong[Locked];, #strong[ScreenColor];, #strong[Variables];, and the read-only #strong[Dirty]; (#strong['on']; when the model has unsaved changes) and #strong[FileName]; (full path of the file the model was loaded from or saved to, #strong['']; for a model never saved).

 #strong[Solver]; returns the name as stored (a de facto standard name such as #strong['ode15s']; stays as written). #strong[SolverType]; is derived from it: #strong['Fixed-step']; or #strong['Variable-step'];, the type the de facto standard gives that name. #strong[FixedStep]; is the model sample time. #strong[ZeroCrossControl]; is #strong['UseLocalSettings']; when the model does not set it; the other solver parameters are #strong['']; when absent. The accepted names, their substitutions and the meaning of each parameter are listed in #nlink(<nflow_engine:set_param>)[set\_param];.


== Example

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
get_param('demo', 'Solver')
get_param('demo', 'SolverType')
get_param('demo', 'FileName')
bdclose('demo');
``````


== See also

#nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [FileName model parameter.],
  [1.2.0], [SolverType, FixedStep, MinStep, InitialStep and ZeroCrossControl model parameters.],
)

// Author: Allan CORNET

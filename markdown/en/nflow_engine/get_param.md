# get\_param

Query a model or block parameter.

## 📝 Syntax

- value = get\_param(object, name)

## 📥 Input argument

- args - see the syntaxes above.

## 📤 Output argument

- varargout - see the syntaxes above.

## 📄 Description


<b>get\_param</b> queries a model or block parameter. 

Model parameters: <b>Name</b>, <b>StartTime</b>, <b>StopTime</b>, <b>SampleTime</b>, <b>Solver</b>, <b>SolverType</b>, <b>FixedStep</b>, <b>RelTol</b>, <b>AbsTol</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>InitialStep</b>, <b>ZeroCrossControl</b>, <b>AutoRoute</b>, <b>Locked</b>, <b>ScreenColor</b>, <b>Variables</b>, and the read-only <b>Dirty</b> (<b>'on'</b> when the model has unsaved changes) and <b>FileName</b> (full path of the file the model was loaded from or saved to, <b>''</b> for a model never saved). 

<b>Solver</b> returns the name as stored (a de facto standard name such as <b>'ode15s'</b> stays as written). <b>SolverType</b> is derived from it: <b>'Fixed-step'</b> or <b>'Variable-step'</b>, the type the de facto standard gives that name. <b>FixedStep</b> is the model sample time. <b>ZeroCrossControl</b> is <b>'UseLocalSettings'</b> when the model does not set it; the other solver parameters are <b>''</b> when absent. The accepted names, their substitutions and the meaning of each parameter are listed in [set_param](../nflow_engine/set_param.md).

## 💡 Example



```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
get_param('demo', 'Solver')
get_param('demo', 'SolverType')
get_param('demo', 'FileName')
bdclose('demo');
```


## 🔗 See also

[new_system](../nflow_engine/new_system.md), [add_block](../nflow_engine/add_block.md), [add_line](../nflow_engine/add_line.md), [set_param](../nflow_engine/set_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | FileName model parameter. |
| 1.2.0   | SolverType, FixedStep, MinStep, InitialStep and ZeroCrossControl model parameters. |

<!--
## 👤 Author

Allan CORNET
-->

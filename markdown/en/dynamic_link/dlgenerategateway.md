# dlgenerategateway

Generates C++ gateway.

## 📝 Syntax

- dlgenerategateway(destinationdir, module\_name, builtin\_table)

## 📥 Input argument

- destinationdir - a string: destination directory where is generated the gateway file.
- module\_name - a string: module name exposed in Nelson.
- builtin\_table - a cell composed of cell with {name exposed in Nelson, nb output arguments, nb input arguments, builtin type (optional), overload mode (optional)}

## 📄 Description


<b>dlgenerategateway</b> generates a C++ gateway used by<b>addmodule</b>. 

The builtin type tells how the C++ function is called and what it does with the workspace of its caller: 

- <b>'CPP\_BUILTIN'</b> (default): the function receives its inputs only. 
- <b>'CPP\_BUILTIN\_WITH\_EVALUATOR'</b>: the function also receives the evaluator; the variables of the caller are made visible to it before each call. 
- <b>'CPP\_BUILTIN\_WITH\_EVALUATOR\_NO\_CALLER\_WORKSPACE'</b>: the function receives the evaluator but never reads or changes the variables of its caller (no eval, no variable lookup, no nargin or inputname, no user callback), so calls are faster. 
- <b>'CPP\_BUILTIN\_WITH\_EVALUATOR\_CALLER\_WORKSPACE\_ACCESS'</b>: the function receives the evaluator and reads or changes the variables of its caller, as eval, clear or load do; they are made visible before the call and read back after it. 

The overload mode is <b>'NLS\_OVERLOAD\_AUTO\_ON'</b> (default) or <b>'NLS\_OVERLOAD\_AUTO\_OFF'</b>.

## 💡 Example

Generate the gateway of a module named my_module with two builtins

```matlab
dlgenerategateway(tempdir(), 'my_module', {{'cpp_sum', 1, 2}; {'cpp_sub', 2, 3}});
text = fileread([tempdir(), 'Gateway.cpp'])
```


## 🔗 See also

[addmodule](../modules_manager/addmodule.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | 'CPP_BUILTIN_WITH_EVALUATOR_NO_CALLER_WORKSPACE' and 'CPP_BUILTIN_WITH_EVALUATOR_CALLER_WORKSPACE_ACCESS' builtin types. |

<!--
## 👤 Author

Allan CORNET
-->

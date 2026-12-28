# setProperties

Set property values from constructor arguments.

## 📝 Syntax

- setProperties(obj, numArgs, name1, value1, ...)
- setProperties(obj, numArgs, arg1, ..., argN, valueOnlyName1, ...)

## 📥 Input argument

- obj - a handle object whose properties are set.
- numArgs - a non-negative integer: the number of arguments supplied by the constructor (usually nargin).
- name1, value1, ... - name-value pairs, where each name is a property name string.
- valueOnlyName1, ... - names of the properties that may be set by value only, in order, before the name-value pairs.

## 📄 Description


<b>setProperties</b> assigns property values to <b>obj</b> from the arguments passed to a constructor. It is the companion of the construction-time property pattern used by System objects. 

<b>numArgs</b> is the number of arguments that the constructor received. Any argument supplied after the first <b>numArgs</b> ones is interpreted as the name of a property that may be set by value only. 

The first arguments are consumed by position and assigned, in order, to the value-only property names, until an argument is a property name of <b>obj</b>. From that point, the remaining arguments are read as name-value pairs. 

Supplying more value-only arguments than there are value-only property names raises an error; a common cause is a misspelled property name.

## 💡 Example

Set properties from a constructor, by value only and by name-value.

```matlab
clear classes
d = [tempdir(), 'nelson_help_setProperties/'];
mkdir(d);
filewrite([d, '/NelsonHelpColor.m'], ["classdef NelsonHelpColor < handle"; "  properties"; "    R = 0"; "    G = 0"; "    B = 0"; "  end"; "  methods"; "    function obj = NelsonHelpColor(varargin)"; "      setProperties(obj, nargin, varargin{:}, 'R', 'G', 'B');"; "    end"; "  end"; "end"]);
addpath(d);
c1 = NelsonHelpColor(255, 128)
c2 = NelsonHelpColor('B', 64)
delete(c1);
delete(c2)
```


## 🔗 See also

[isprop](../handle/isprop.md), [properties](../handle/properties.md), [classdef](../interpreter/classdef.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

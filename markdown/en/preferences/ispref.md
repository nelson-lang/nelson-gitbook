# ispref

Checks whether a preference group or preferences exist.

## 📝 Syntax

- tf = ispref(group)
- tf = ispref(group, pref)
- tf = ispref(group, {pref1, ..., prefN})

## 📥 Input argument

- group - a character vector or scalar string: the group name. It must be a valid variable name.
- pref - a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.

## 📤 Output argument

- tf - a logical scalar, or a logical array with the same size as pref when several names are given.

## 📄 Description


<b>tf = ispref(group)</b> returns <b>true</b> when the preference group exists, and <b>false</b> otherwise. 

<b>tf = ispref(group, pref)</b> returns <b>true</b> when the preference exists in the group. With several names, the result is a logical array with one element for each name. A missing group gives <b>false</b> for every name and does not raise an error. 

An error is raised when a group or preference name is not a valid variable name.

## 💡 Example

Check for a group and for several preferences, then remove the group.

```matlab
ispref('myToolboxDemo')
setpref('myToolboxDemo', 'precision', 4);
ispref('myToolboxDemo')
ispref('myToolboxDemo', {'precision', 'units'})
rmpref('myToolboxDemo');
```


## 🔗 See also

[getpref](../preferences/getpref.md), [setpref](../preferences/setpref.md), [addpref](../preferences/addpref.md), [rmpref](../preferences/rmpref.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# addpref

Adds new persistent preferences.

## 📝 Syntax

- addpref(group, pref, value)
- addpref(group, {pref1, ..., prefN}, {value1, ..., valueN})

## 📥 Input argument

- group - a character vector or scalar string: the group name. It must be a valid variable name.
- pref - a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.
- value - any value when pref is a single name, or a cell array with one value for each name when pref holds several names.

## 📄 Description


<b>addpref(group, pref, value)</b> creates the preference <b>pref</b> in <b>group</b> and stores <b>value</b> in it. The group is created when it does not exist yet. 

The value can be of any type that Nelson can save (numeric, logical, text, cell, struct, ...). Preferences are written immediately in the file <b>preferences.nh5</b> of the preferences directory (see <b>prefdir</b>), so they are still available in the next Nelson session. 

<b>addpref</b> does not overwrite: an error is raised when one of the preferences already exists in the group. Use <b>setpref</b> to create or replace a preference. 

When several names are given, <b>value</b> must be a cell array with the same number of elements, otherwise an error is raised.

## 💡 Example

Create a group with two preferences, read them back, then remove the group.

```matlab
addpref('myToolboxDemo', 'tolerance', 1e-6);
addpref('myToolboxDemo', {'name', 'verbose'}, {'solver', true});
values = getpref('myToolboxDemo', {'tolerance', 'name', 'verbose'})
try
  addpref('myToolboxDemo', 'tolerance', 1e-3);
catch err
  disp(err.message)
end
rmpref('myToolboxDemo');
```


## 🔗 See also

[setpref](../preferences/setpref.md), [getpref](../preferences/getpref.md), [ispref](../preferences/ispref.md), [rmpref](../preferences/rmpref.md), [prefdir](../core/prefdir.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

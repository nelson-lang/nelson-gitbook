# setpref

Sets the value of persistent preferences.

## 📝 Syntax

- setpref(group, pref, value)
- setpref(group, {pref1, ..., prefN}, {value1, ..., valueN})

## 📥 Input argument

- group - a character vector or scalar string: the group name. It must be a valid variable name.
- pref - a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.
- value - any value when pref is a single name, or a cell array with one value for each name when pref holds several names.

## 📄 Description


<b>setpref(group, pref, value)</b> stores <b>value</b> in the preference <b>pref</b> of <b>group</b>. The group and the preference are created when they do not exist, and an existing value is replaced. 

The value can be of any type that Nelson can save (numeric, logical, text, cell, struct, ...). It is written immediately in the file <b>preferences.nh5</b> of the preferences directory (see <b>prefdir</b>), so it is kept for the next Nelson session. 

When several names are given, <b>value</b> must be a cell array with the same number of elements, otherwise an error is raised.

## 💡 Example

Store, replace and read preferences, then remove the group.

```matlab
setpref('myToolboxDemo', 'lastFolder', tempdir());
setpref('myToolboxDemo', 'lastFolder', pwd());
setpref('myToolboxDemo', ["width", "height"], {640, 480});
getpref('myToolboxDemo', 'lastFolder')
getpref('myToolboxDemo', {'width', 'height'})
rmpref('myToolboxDemo');
```


## 🔗 See also

[addpref](../preferences/addpref.md), [getpref](../preferences/getpref.md), [ispref](../preferences/ispref.md), [rmpref](../preferences/rmpref.md), [prefdir](../core/prefdir.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

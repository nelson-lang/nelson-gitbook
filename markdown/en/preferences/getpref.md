# getpref

Gets the value of persistent preferences.

## 📝 Syntax

- s = getpref()
- g = getpref(group)
- value = getpref(group, pref)
- value = getpref(group, pref, default)
- values = getpref(group, {pref1, ..., prefN})
- values = getpref(group, {pref1, ..., prefN}, {default1, ..., defaultN})

## 📥 Input argument

- group - a character vector or scalar string: the group name. It must be a valid variable name.
- pref - a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.
- default - any value used when the preference does not exist. With several names, a cell array with one default value for each name.

## 📤 Output argument

- s - a struct with one field for each group. Each field is a struct with one field for each preference of that group.
- g - a struct with one field for each preference of <b>group</b>, or an empty double [] when the group does not exist.
- value - the value of the preference.
- values - a cell array with the same size as pref, holding the value of each preference.

## 📄 Description


<b>s = getpref()</b> returns all the stored preferences, organized by group. It returns a struct without fields when no preference is stored. 

<b>g = getpref(group)</b> returns all the preferences of <b>group</b> in a struct, one field for each preference. It returns an empty double [] (no error) when the group does not exist. 

<b>value = getpref(group, pref)</b> returns the value of the preference <b>pref</b> in <b>group</b>. An error is raised when the group or the preference does not exist. When <b>pref</b> holds several names, the values are returned in a cell array with the same size as <b>pref</b>. 

<b>value = getpref(group, pref, default)</b> returns the stored value when the preference exists. Otherwise the preference is created with <b>default</b> as value (the group is created too if needed) and <b>default</b> is returned. With several names, <b>default</b> must be a cell array with one value for each name, and only the missing preferences are created. 

Preferences are read from the file <b>preferences.nh5</b> of the preferences directory (see <b>prefdir</b>).

## 💡 Example

Read preferences, with and without default values, then remove the group.

```matlab
setpref('myToolboxDemo', 'theme', 'dark');
theme = getpref('myToolboxDemo', 'theme')
fontSize = getpref('myToolboxDemo', 'fontSize', 12)
ispref('myToolboxDemo', 'fontSize')
values = getpref('myToolboxDemo', {'theme', 'fontSize', 'margin'}, {'light', 10, 5})
g = getpref('myToolboxDemo')
s = getpref();
s.myToolboxDemo
rmpref('myToolboxDemo');
```


## 🔗 See also

[setpref](../preferences/setpref.md), [addpref](../preferences/addpref.md), [ispref](../preferences/ispref.md), [rmpref](../preferences/rmpref.md), [prefdir](../core/prefdir.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

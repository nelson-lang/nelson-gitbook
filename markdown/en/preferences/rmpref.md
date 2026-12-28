# rmpref

Removes a preference group or preferences.

## 📝 Syntax

- rmpref(group)
- rmpref(group, pref)
- rmpref(group, {pref1, ..., prefN})

## 📥 Input argument

- group - a character vector or scalar string: the group name. It must be a valid variable name.
- pref - a character vector or scalar string: one preference name, or a cell array of character vectors or a string array: several preference names. Each name must be a valid variable name.

## 📄 Description


<b>rmpref(group)</b> removes the group and all its preferences. 

<b>rmpref(group, pref)</b> removes only the given preferences from the group. The group itself is kept, even when it becomes empty. 

An error is raised when the group does not exist, or when one of the preferences does not exist. In that case nothing is removed. The change is written immediately in the file <b>preferences.nh5</b> of the preferences directory (see <b>prefdir</b>).

## 💡 Example

Remove some preferences, then the whole group.

```matlab
setpref('myToolboxDemo', {'a', 'b', 'c'}, {1, 2, 3});
rmpref('myToolboxDemo', {'a', 'b'});
ispref('myToolboxDemo', {'a', 'b', 'c'})
rmpref('myToolboxDemo');
ispref('myToolboxDemo')
```


## 🔗 See also

[ispref](../preferences/ispref.md), [setpref](../preferences/setpref.md), [addpref](../preferences/addpref.md), [getpref](../preferences/getpref.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

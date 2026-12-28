# uisetpref

Resets the answers saved by uigetpref dialogs.

## 📝 Syntax

- uisetpref('clearall')
- s = uisetpref('clearall')

## 📥 Input argument

- 'clearall' - a character vector or scalar string: the only supported command (case insensitive).

## 📤 Output argument

- s - a struct with all the stored preferences after the reset, organized by group as returned by getpref().

## 📄 Description


<b>uisetpref('clearall')</b> sets back to <b>'ask'</b> every preference that has been used by a <b>uigetpref</b> dialog. The next call to <b>uigetpref</b> for these preferences shows the dialog again. 

Preferences created only with <b>setpref</b> or <b>addpref</b> are not changed. Any other command raises an error. 

<b>uisetpref</b> does not open a dialog and also works without the graphical interface.

## 💡 Example

Reset the saved dialog answers so that the questions are asked again.

```matlab
answer = uigetpref('myToolboxDemo', 'saveOnExit', 'Exit', ...
  'Save the workspace before exiting?', {'Yes', 'No'})
uisetpref('clearall');
getpref('myToolboxDemo', 'saveOnExit')
rmpref('myToolboxDemo');
```


## 🔗 See also

[uigetpref](../preferences/uigetpref.md), [getpref](../preferences/getpref.md), [setpref](../preferences/setpref.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

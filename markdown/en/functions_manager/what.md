# what

Get Nelson builtin and macro list.

## 📝 Syntax

- list\_builtin = what()
- [list\_builtin, list\_macro] = what()
- list\_builtin = what(module\_name)
- [list\_builtin, list\_macro] = what(module\_name)

## 📥 Input argument

- module\_name - a string: an existing module name. Restricts the result to the builtin and macro functions of that module.

## 📤 Output argument

- list\_builtin - a cell of strings
- list\_macro - a cell of strings

## 📄 Description


<b>what</b> returns the list of all builtin and macro available in current Nelson's session. 

With a <b>module\_name</b> argument, <b>what</b> returns only the builtin and macro functions that belong to that module. An unknown module name raises an error.

## 💡 Example



```matlab
l = what()
[l, m] = what()
[l, m] = what('functions_manager')
```


## 🔗 See also

[which](../functions_manager/which.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

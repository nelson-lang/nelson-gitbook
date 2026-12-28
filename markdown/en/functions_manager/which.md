# which

Locates functions and built-in.

## 📝 Syntax

- which(function\_name)
- p = which(function\_name)
- p = which('file>local\_function')
- c = which(function\_name, '-all')
- m = which(function\_name, '-module')

## 📥 Input argument

- function\_name - a string: function name.

## 📤 Output argument

- p - a string: path of the function or built-in
- c - a cell of strings: paths of the function or built-in.
- m - a cell of strings: name of the modules where function or built-in is available.

## 📄 Description


<b>which</b> returns the path of a function or a built-in. 

<b>which('file>local\_function')</b> returns the path of the file that defines this local function, or an empty string when the file has no local function of that name. It is the form used by <b>dbstop</b>, <b>dbstatus</b> and the call stack displays.

## 💡 Example



```matlab
which('cos')
p = which('cos')
c = which('cos', '-all')
m = which('cos', '-module')

```


## 🔗 See also

[what](../functions_manager/what.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | file>local_function form. |

<!--
## 👤 Author

Allan CORNET
-->

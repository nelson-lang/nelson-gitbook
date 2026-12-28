# dbstack

call stack.

## 📝 Syntax

- dbstack
- st = dbstack()
- dbstack(omit)
- [st, I] = dbstack(omit)
- dbstack('-completenames')
- st = dbstack('-completenames')
- dbstack('-completenames', omit)
- st = dbstack('-completenames', omit)

## 📥 Input argument

- omit - an integer value: number of innermost frames left out (0 by default).

## 📤 Output argument

- st - a struct
- I - an integer: index in st of the frame of the current workspace (1 unless dbup moved it).

## 📄 Description


<b>dbstack</b> displays the file names and line numbers of the function calls. 

<b>dbstack('-completenames')</b> displays the full file names. 

A local function is displayed as <b>file>local\_function</b>, the form <b>dbstop</b> and <b>which</b> take; the <b>name</b> field of the output holds the function name alone. 

The frame of the current workspace is marked with <b>></b>. Built-in functions have no frame.

## 💡 Example

Creates a myfun.m and calls it.

```matlab
function myfun(x)
dbstack();
end
```


## 🔗 See also

[which](../functions_manager/which.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | Local functions displayed as file>local_function, one line per call: In name (line n); omit counts the frames shown; current frame marked; output I. |

<!--
## 👤 Author

Allan CORNET
-->

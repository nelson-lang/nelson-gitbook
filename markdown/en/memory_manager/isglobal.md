# isglobal

Checks if a variable is global.

## 📝 Syntax

- state = isglobal(variable\_name)

## 📥 Input argument

- variable\_name - a string: variable name.

## 📤 Output argument

- state - a logical: true if variable is global.

## 📄 Description


<b>isglobal</b> returns true if <b>variable\_name</b> has been declared as global variable in the current workspace and false otherwise.

## 💡 Example



```matlab
y = 3;
isglobal y
global b
b = 3
isglobal b
clear global b
isglobal b
```


## 🔗 See also

[clear](../memory_manager/clear.md), [who](../memory_manager/who.md), [global](../memory_manager/global.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

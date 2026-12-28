# rehash

Reinitialize Nelson’s search path directory cache.

## 📝 Syntax

- rehash
- rehash path
- rehash(option)

## 📥 Input argument

- option - a character vector or string scalar: 'path', 'toolbox', 'pathreset', 'toolboxreset' or 'toolboxcache'. Every option rescans the path and reloads the changed files.

## 📄 Description


<b>rehash()</b> reinitializes Nelson’s search path directory cache. 

Function, script, private and class files changed on disk (write time or size) since they were loaded are reloaded on their next call. 

This happens each time a command is run from the prompt, for the files of the folders added with <b>addpath</b>, the current folder and the user path. 

You should use <b>rehash()</b> only when you run a .m file that updates another .m file and calls it before returning to the prompt.

## 💡 Example



```matlab
rehash()
```


## 🔗 See also

[addpath](../functions_manager/addpath.md), [path](../functions_manager/path.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | changed files are reloaded from the prompt and by rehash; option argument added. |

<!--
## 👤 Author

Allan CORNET
-->

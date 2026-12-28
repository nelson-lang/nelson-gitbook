# NFlow.addlibrarypath

Add an nflow block library search path.

## 📝 Syntax

- NFlow.addlibrarypath(folder)
- paths = NFlow.addlibrarypath(folder)

## 📥 Input argument

- folder - a directory that holds one or more library sub-folders, each with a <b>library.json</b> and its native library.

## 📤 Output argument

- paths - the updated list of search paths, a cell array of character vectors.

## 📄 Description


<b>NFlow.addlibrarypath</b> adds <b>folder</b> to the nflow block library search paths and scans it. Every sub-folder that holds a <b>library.json</b> next to its native library is loaded, so its blocks become available to <b>sim</b>, code generation and the editor without restarting Nelson. 

A <b>library.json</b> must declare <code>"format": "nflow-3"</code> (<b>ngen.blocklib</b> writes it) and conform to the nflow-3 library format (see [nflow_library_format](../nflow_engine/nflow_library_format.md)). A library written for another manifest format, a manifest that does not conform, or one that is not JSON is not loaded, and <b>NFlow.addlibrarypath</b> raises a warning (<b>Nelson:nflow\_engine:libraryIgnored</b>) that gives the reason: for a manifest that does not conform, its first problems, each as a JSON pointer and a message. <b>NFlow.validateLibrary</b> lists them all. 

Adding a folder that is already registered has no effect. An error is raised when <b>folder</b> does not exist.

## 💡 Example

Build the cumprod example plugin and register its library folder.

```matlab
run([modulepath('nflow_gui'), '/examples/libraries/cumprod/builder.m']);
NFlow.addlibrarypath([modulepath('nflow_gui'), '/examples/libraries']);
NFlow.librarypaths()
```


## 🔗 See also

[NFlow.librarypaths](../nflow_engine/NFlow.librarypaths.md), [NFlow.validateLibrary](../nflow_engine/NFlow.validateLibrary.md), [nflow_library_format](../nflow_engine/nflow_library_format.md), [NFlow.rmlibrarypath](../nflow_engine/NFlow.rmlibrarypath.md), [sim](../nflow_engine/sim.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

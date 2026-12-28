# NFlow.importers

The registered model importers.

## 📝 Syntax

- list = NFlow.importers()

## 📤 Output argument

- list - a struct array, sorted by extension, with the fields <b>extension</b> (lower case, with its dot), <b>handler</b> (the function name), <b>description</b> and <b>module</b>.

## 📄 Description


<b>NFlow.importers</b> lists the importers declared with <b>NFlow.registerImporter</b>: the formats that <b>open\_system</b>, <b>load\_system</b>, <b>uiopen</b>, the file associations and the editor's Import menu can open.

## 💡 Example

The extensions and their modules.

```matlab
list = NFlow.importers();
[{list.extension}; {list.module}]
```


## 🔗 See also

[NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [NFlow.unregisterImporter](../nflow_engine/NFlow.unregisterImporter.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

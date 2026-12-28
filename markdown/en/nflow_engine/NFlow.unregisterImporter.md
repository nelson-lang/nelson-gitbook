# NFlow.unregisterImporter

Remove the model importer of a file extension.

## 📝 Syntax

- NFlow.unregisterImporter(ext)
- tf = NFlow.unregisterImporter(ext)

## 📥 Input argument

- ext - a file extension, with or without its dot; the case is ignored.

## 📤 Output argument

- tf - true when an importer was removed, false when none was registered for the extension.

## 📄 Description


<b>NFlow.unregisterImporter</b> removes the importer declared with <b>NFlow.registerImporter</b>. A module calls it in its <b>etc/finish.m</b>. Afterwards, the files of that extension are no longer imported by <b>open\_system</b>, <b>load\_system</b> or <b>uiopen</b>.

## 💡 Example

etc/finish.m of a module that registered '.xyz' files.

```matlab
NFlow.unregisterImporter('.xyz');
```


## 🔗 See also

[NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [NFlow.importers](../nflow_engine/NFlow.importers.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

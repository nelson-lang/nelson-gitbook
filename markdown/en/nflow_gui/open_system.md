# open\_system

Open the nflow editor on a model, a model file, or a file that an importer converts to a model.

## 📝 Syntax

- open\_system(name)
- open\_system(handle)
- open\_system(file)

## 📥 Input argument

- name - a character vector: the name of a model already loaded in memory.
- handle - a numeric handle to a model created by the programmatic API.
- file - a character vector: the path to a <b>.nflow</b> model file, or to a file of another format whose extension has a registered importer (see <b>NFlow.registerImporter</b>), for example an <b>.ssp</b> (System Structure and Parameterization) archive or an <b>.ssd</b> system structure description.

## 📄 Description


<b>open\_system</b> opens the nflow editor on a model. A model already loaded in memory (by name or handle) is snapshotted to a file and opened; a <b>.nflow</b> file is opened directly. 

A file with another extension is not a diagram: the importer registered for its extension with <b>NFlow.registerImporter</b> converts it to a <b>.nflow</b> model, written to a folder of <b>tempdir()</b> named after the file, and that model is opened. The <b>nflow\_ssp</b> module registers the importer of <b>.ssp</b> archives and <b>.ssd</b> descriptions: it calls <b>NFlow.ssp.import</b>, which wires the components by connector name into a runnable model. This lets an SSP composition be opened in the editor in one step. 

The editor works on the snapshot it was opened with; script-side mutations made while the window is open are not streamed live to it.

## 💡 Example

Open an SSP composition in the editor

```matlab
ssd = [modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssd'];
open_system(ssd);
```


## 🔗 See also

[NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md), [NFlow.ssp.info](../nflow_ssp/NFlow.ssp.info.md), [sim](../nflow_engine/sim.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | open_system accepts an .ssp archive (imported then opened) |
| 2.1.0   | open_system also accepts an .ssd description (SSP 1.0 or 2.0) |
| 2.0.0   | files of other formats go through the importer registry (NFlow.registerImporter) |

<!--
## 👤 Author

Allan CORNET
-->

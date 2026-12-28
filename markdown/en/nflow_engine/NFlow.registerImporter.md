# NFlow.registerImporter

Register a model importer for a file extension.

## 📝 Syntax

- NFlow.registerImporter(ext, handler)
- NFlow.registerImporter(ext, handler, 'Description', d, 'Module', m)
- ext = NFlow.registerImporter(...)

## 📥 Input argument

- ext - a file extension, with or without its dot ('.xyz' or 'xyz'); the case is ignored. '.nflow' cannot be registered.
- handler - a handle to a named function, or its name (a namespace function such as 'NFlow.ssp.internal.importer' is allowed). Anonymous functions are refused: the registry keeps a function name.
- 'Description' - a text shown to the user, for example in the editor's Import menu.
- 'Module' - the name of the module that provides the importer.

## 📤 Output argument

- ext - the extension as registered: lower case, with its dot.

## 📄 Description


<b>NFlow.registerImporter</b> declares a function that converts the files of another format to an NFlow model. The handler is called as 

<b>[nflowFile, report] = handler(srcFile, options)</b> 

where <b>srcFile</b> is the file to import and <b>options.Destination</b> the folder where the <b>.nflow</b> model is to be written. The handler returns the path of the model it wrote, and optionally a report. A handler with one output is accepted. 

Once an extension is registered, its files open like models: 

- <b>open\_system</b> and <b>load\_system</b> import the file, then open or load the model; 
- <b>uiopen</b> and the file associations (double-click on a file, a file given to Nelson on its command line) send the file to <b>open\_system</b>; 
- the editor's <b>File > Import...</b> menu offers the registered extensions. 

The model is written to a folder of <b>tempdir()</b> named after the file (<b><name>\_<extension></b>). 

A module registers its importers in its <b>etc/startup.m</b> and removes them in its <b>etc/finish.m</b> with <b>NFlow.unregisterImporter</b>. Registering an extension again replaces its importer. The <b>nflow\_ssp</b> module registers the importers of <b>.ssp</b> archives and <b>.ssd</b> descriptions.

## 💡 Examples

An importer of '.xyz' files, saved as xyz_import.m on the path, registered in the startup of its module.

```matlab
% xyz_import.m
% function [nflowFile, report] = xyz_import(srcFile, options)
%   [~, stem] = fileparts(srcFile);
%   nflowFile = fullfile(options.Destination, [stem, '.nflow']);
%   ... write the model to nflowFile ...
%   report = struct('source', srcFile);
% end

% etc/startup.m of the module
NFlow.registerImporter('.xyz', @xyz_import, 'Description', 'XYZ model', 'Module', 'my_module');

% etc/finish.m of the module
NFlow.unregisterImporter('.xyz');
```
The registered importers.

```matlab
list = NFlow.importers();
{list.extension}
```


## 🔗 See also

[NFlow.importers](../nflow_engine/NFlow.importers.md), [NFlow.unregisterImporter](../nflow_engine/NFlow.unregisterImporter.md), [load_system](../nflow_engine/load_system.md), [open_system](../nflow_gui/open_system.md), [NFlow.ssp.import](../nflow_ssp/NFlow.ssp.import.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

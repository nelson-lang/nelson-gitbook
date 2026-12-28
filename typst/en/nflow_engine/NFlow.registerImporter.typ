#import "nelson_help.typ": *

= NFlow.registerImporter <nflow_engine:NFlow.registerImporter>

Register a model importer for a file extension.

== Syntax

- #raw("NFlow.registerImporter(ext, handler)");
- #raw("NFlow.registerImporter(ext, handler, 'Description', d, 'Module', m)");
- #raw("ext = NFlow.registerImporter(...)");

== Input argument

/ ext: a file extension, with or without its dot ('.xyz' or 'xyz'); the case is ignored. '.nflow' cannot be registered.
/ handler: a handle to a named function, or its name (a namespace function such as 'NFlow.ssp.internal.importer' is allowed). Anonymous functions are refused: the registry keeps a function name.
/ 'Description': a text shown to the user, for example in the editor's Import menu.
/ 'Module': the name of the module that provides the importer.

== Output argument

/ ext: the extension as registered: lower case, with its dot.

== Description

#strong[NFlow.registerImporter]; declares a function that converts the files of another format to an NFlow model. The handler is called as

 #strong[\[nflowFile, report\] \= handler(srcFile, options)];

 where #strong[srcFile]; is the file to import and #strong[options.Destination]; the folder where the #strong[.nflow]; model is to be written. The handler returns the path of the model it wrote, and optionally a report. A handler with one output is accepted.

 Once an extension is registered, its files open like models:

 

- #strong[open\_system]; and #strong[load\_system]; import the file, then open or load the model;
- #strong[uiopen]; and the file associations (double-click on a file, a file given to Nelson on its command line) send the file to #strong[open\_system];;
- the editor's #strong[File \> Import...]; menu offers the registered extensions. The model is written to a folder of #strong[tempdir()]; named after the file (#strong[\<name\>\_\<extension\>];).

 A module registers its importers in its #strong[etc\/startup.m]; and removes them in its #strong[etc\/finish.m]; with #strong[NFlow.unregisterImporter];. Registering an extension again replaces its importer. The #strong[nflow\_ssp]; module registers the importers of #strong[.ssp]; archives and #strong[.ssd]; descriptions.


== Examples

An importer of '.xyz' files, saved as xyz\_import.m on the path, registered in the startup of its module.

``````matlab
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
``````

The registered importers.

``````matlab
list = NFlow.importers();
{list.extension}
``````


== See also

#nlink(<nflow_engine:NFlow.importers>)[NFlow.importers];, #nlink(<nflow_engine:NFlow.unregisterImporter>)[NFlow.unregisterImporter];, #nlink(<nflow_engine:load_system>)[load\_system];, #nlink(<nflow_gui:open_system>)[open\_system];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

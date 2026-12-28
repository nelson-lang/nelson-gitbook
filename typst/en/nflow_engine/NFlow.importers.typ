#import "nelson_help.typ": *

= NFlow.importers <nflow_engine:NFlow.importers>

The registered model importers.

== Syntax

- #raw("list = NFlow.importers()");

== Output argument

/ list: a struct array, sorted by extension, with the fields #strong[extension]; (lower case, with its dot), #strong[handler]; (the function name), #strong[description]; and #strong[module];.

== Description

#strong[NFlow.importers]; lists the importers declared with #strong[NFlow.registerImporter];: the formats that #strong[open\_system];, #strong[load\_system];, #strong[uiopen];, the file associations and the editor's Import menu can open.


== Example

The extensions and their modules.

``````matlab
list = NFlow.importers();
[{list.extension}; {list.module}]
``````


== See also

#nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_engine:NFlow.unregisterImporter>)[NFlow.unregisterImporter];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

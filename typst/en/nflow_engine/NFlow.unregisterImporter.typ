#import "nelson_help.typ": *

= NFlow.unregisterImporter <nflow_engine:NFlow.unregisterImporter>

Remove the model importer of a file extension.

== Syntax

- #raw("NFlow.unregisterImporter(ext)");
- #raw("tf = NFlow.unregisterImporter(ext)");

== Input argument

/ ext: a file extension, with or without its dot; the case is ignored.

== Output argument

/ tf: true when an importer was removed, false when none was registered for the extension.

== Description

#strong[NFlow.unregisterImporter]; removes the importer declared with #strong[NFlow.registerImporter];. A module calls it in its #strong[etc\/finish.m];. Afterwards, the files of that extension are no longer imported by #strong[open\_system];, #strong[load\_system]; or #strong[uiopen];.


== Example

etc\/finish.m of a module that registered '.xyz' files.

``````matlab
NFlow.unregisterImporter('.xyz');
``````


== See also

#nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_engine:NFlow.importers>)[NFlow.importers];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

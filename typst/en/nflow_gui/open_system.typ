#import "nelson_help.typ": *

= open\_system <nflow_gui:open_system>

Open the nflow editor on a model, a model file, or a file that an importer converts to a model.

== Syntax

- #raw("open_system(name)");
- #raw("open_system(handle)");
- #raw("open_system(file)");

== Input argument

/ name: a character vector: the name of a model already loaded in memory.
/ handle: a numeric handle to a model created by the programmatic API.
/ file: a character vector: the path to a #strong[.nflow]; model file, or to a file of another format whose extension has a registered importer (see #strong[NFlow.registerImporter];), for example an #strong[.ssp]; (System Structure and Parameterization) archive or an #strong[.ssd]; system structure description.

== Description

#strong[open\_system]; opens the nflow editor on a model. A model already loaded in memory (by name or handle) is snapshotted to a file and opened; a #strong[.nflow]; file is opened directly.

 A file with another extension is not a diagram: the importer registered for its extension with #strong[NFlow.registerImporter]; converts it to a #strong[.nflow]; model, written to a folder of #strong[tempdir()]; named after the file, and that model is opened. The #strong[nflow\_ssp]; module registers the importer of #strong[.ssp]; archives and #strong[.ssd]; descriptions: it calls #strong[NFlow.ssp.import];, which wires the components by connector name into a runnable model. This lets an SSP composition be opened in the editor in one step.

 The editor works on the snapshot it was opened with; script-side mutations made while the window is open are not streamed live to it.


== Example

Open an SSP composition in the editor

``````matlab
ssd = [modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssd'];
open_system(ssd);
``````


== See also

#nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];, #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info];, #nlink(<nflow_engine:sim>)[sim];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [open\_system accepts an .ssp archive (imported then opened)],
  [2.1.0], [open\_system also accepts an .ssd description (SSP 1.0 or 2.0)],
  [2.0.0], [files of other formats go through the importer registry (NFlow.registerImporter)],
)

// Author: Allan CORNET

#import "nelson_help.typ": *

= NFlow.validateLibrary <nflow_engine:NFlow.validateLibrary>

Check a block library manifest against the nflow-3 format.

== Syntax

- #raw("NFlow.validateLibrary(library)");
- #raw("tf = NFlow.validateLibrary(library)");
- #raw("[tf, diagnostics] = NFlow.validateLibrary(library)");

== Input argument

/ library: a #strong[library.json]; file, the folder that holds it, or a structure holding a manifest.

== Output argument

/ tf: true when the manifest is a valid nflow-3 block library.
/ diagnostics: a struct array with the fields #strong[path]; (a JSON pointer to the faulty value, '' for the whole manifest) and #strong[message];. Empty for a valid manifest.

== Description

#strong[NFlow.validateLibrary]; checks a block library manifest in two passes:

 

- the JSON Schema of the format, #strong[resources\/schema\/nflow-3.library.schema.json]; in the #strong[nflow\_engine]; module: known keys only, their types, their allowed values. A parameter kind (#strong[paramSpecs];) and a drawing (#strong[render];) take one of several forms, told apart by their #strong[kind]; or their #strong[type];: the findings are those of the form the value names;
- what a schema cannot express: block types unique in the library, port names and physical pin names unique in their block, physical pins exactly on the acausal blocks, and the default value of each parameter (#strong[defaultParams];) of the kind its #strong[paramSpecs]; declares. Without an output argument, the diagnostics are displayed, one per line, as #strong[path: message];.

 The same check runs when a library is loaded: #strong[NFlow.addlibrarypath]; and the editor do not load a library whose manifest is not valid, and say so with the warning #strong[Nelson:nflow\_engine:libraryIgnored];, which gives its first problems. Run #strong[NFlow.validateLibrary]; on it to list them all.

 A structure is encoded with #strong[jsonencode]; first: an array of one element is encoded as that element, so check a file to validate a manifest exactly as it is written.


== Examples

Check a library shipped with NFlow.

``````matlab
NFlow.validateLibrary([modulepath('nflow_blocks'), '/libraries/math'])
``````

Diagnostics of an invalid manifest.

``````matlab
f = [tempname(), '_library.json'];
fid = fopen(f, 'wt');
fwrite(fid, ['{"id": "user.demo", "format": "nflow-3", "blocks": [', ...
  '{"type": "demo", "label": "Demo", "phases": ["OUTPUT", "LATER"], ', ...
  '"paramSpecs": {"Mode": {"kind": "enum"}}}]}']);
fclose(fid);
NFlow.validateLibrary(f)
``````


== See also

#nlink(<nflow_engine:nflow_library_format>)[nflow\_library\_format];, #nlink(<nflow_engine:NFlow.addlibrarypath>)[NFlow.addlibrarypath];, #nlink(<nflow_engine:NFlow.validate>)[NFlow.validate];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

#import "nelson_help.typ": *

= NFlow.validate <nflow_engine:NFlow.validate>

Check a model against the nflow-3 format.

== Syntax

- #raw("NFlow.validate(model)");
- #raw("tf = NFlow.validate(model)");
- #raw("[tf, diagnostics] = NFlow.validate(model)");

== Input argument

/ model: a .nflow file, a loaded system (name or handle), or a structure holding a model document.

== Output argument

/ tf: true when the model is a valid nflow-3 document.
/ diagnostics: a struct array with the fields #strong[path]; (a JSON pointer to the faulty value, '' for the whole document) and #strong[message];. Empty for a valid model.

== Description

#strong[NFlow.validate]; checks a model in three passes:

 

- the JSON Schema of the format, #strong[resources\/schema\/nflow-3.schema.json]; in the #strong[nflow\_engine]; module: known keys only, their types, their allowed values;
- the structure of every diagram level, which a schema cannot express: block ids unique in their level, wires naming existing blocks and ports, Goto tags used once, From blocks of a subsystem matched by a Goto;
- the parameters of each block against the kinds its library declares (#strong[paramSpecs]; in the #strong[library.json]; manifest): a choice parameter (#strong[enum];) takes one of the listed values, a text parameter (#strong[string];) is text, or also a number when the manifest sets #strong[allowNumber]; (the number of inputs of #strong[Sum]; and #strong[Product];), a checkbox (#strong[boolean];) is true or false, 1 or 0, or the text 'on' or 'off', an #strong[expression]; parameter is a number, an array or an expression text. Only the declared parameters of the known block types are checked. Without an output argument, the diagnostics are displayed, one per line, as #strong[path: message];.

 The schema itself checks only the #strong[name];, #strong[Commented];, #strong[subsystem]; and #strong[Variants]; parameters; the other block parameters are checked by the third pass.


== Examples

Check an example model.

``````matlab
NFlow.validate([modulepath('nflow_blocks'), '/examples/causal/PID_Demo.nflow'])
``````

Diagnostics of an invalid document.

``````matlab
d = struct('format', 'nflow-3', 'runtime', '10', 'blocks', {{}}, 'connections', {{}});
[tf, diagnostics] = NFlow.validate(d)
diagnostics(1)
``````


== See also

#nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:NFlow.validateLibrary>)[NFlow.validateLibrary];, #nlink(<nflow_engine:load_system>)[load\_system];, #nlink(<nflow_engine:sim>)[sim];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

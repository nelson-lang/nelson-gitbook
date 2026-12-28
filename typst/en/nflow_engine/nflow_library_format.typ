#import "nelson_help.typ": *

= nflow\_library\_format <nflow_engine:nflow_library_format>

The library.json block library manifest format, explained (JSON schema reference).

== Syntax

- #raw("Reference: the JSON structure of a library.json manifest.");

== Description

An NFlow block library is a folder that holds a #strong[library.json]; manifest, encoded in UTF-8, and usually a native library with the block handlers and a #strong[blocks.js]; drawing module. The manifest gives the identity of the library and one entry per block type: its geometry, its ports, its default parameters, the kind of each parameter and how the editor draws it. #strong[ngen.blocklib]; and #strong[NFlow.fmi.toBlock]; write it; the libraries shipped with NFlow are in the #strong[libraries]; folder of the #strong[nflow\_blocks]; module.

 #strong[nflow-3, the format of Nelson 2.0.0.]; A manifest declares #raw("\"format\": \"nflow-3\"");, and this format is frozen, like the model format. A manifest that does not conform is not loaded: #strong[NFlow.addlibrarypath]; and the editor report it with the warning #strong[Nelson:nflow\_engine:libraryIgnored];, which names the library, its manifest and its first problems, and #strong[NFlow.validateLibrary]; lists them all.

 #strong[The root keys];

 

- #strong[id]; (required): the library identifier, unique among the loaded libraries. The prefix #raw("builtin."); is reserved for the libraries shipped with NFlow; an external library with such an id is ignored.
- #strong[format]; (required): always #raw("\"nflow-3\"");.
- #strong[blocks]; (required): the block types of the library (see below).
- #strong[title];: the name shown in the palette (the id when absent). #strong[version];: the version of the library, for example #raw("\"1.0.0\"");.
- #strong[comment];, #strong[license]; (an SPDX identifier), #strong[author];: optional strings. #strong[metadata];: an object recording the authoring tool (#raw("\"tool\"");, #raw("\"author\"");, #raw("\"created\"");); other entries are allowed.
- #strong[native];: the base name of the native library that holds the block handlers, next to the manifest; the platform extension is added when absent. Without it, a native library named #raw("blocks"); is looked for.
- #strong[builtin];: true for the libraries shipped with NFlow. #strong[renderModule];: #raw("false"); when the library has no #strong[blocks.js];; the editor then draws the blocks from their #strong[render]; descriptor. The root has no other key.

 #strong[A block type];

 

- #strong[type]; (required): the block type, unique in the library. It is the #strong[type]; of the blocks of a model.
- #strong[label]; (required): the name shown in the palette and on a new block. #strong[icon];: the palette icon file, relative to the library folder. #strong[help];: a one-line description.
- #strong[phases];: the simulation phases of the block handler, among #raw("\"INIT\"");, #raw("\"OUTPUT\"");, #raw("\"ALGEBRAIC\"");, #raw("\"AFTER_STEP\"");, #raw("\"UPDATE\"");, #raw("\"DERIVATIVE\"");, #raw("\"ZERO_CROSSING\""); and #raw("\"EVENT\"");.
- #strong[width];, #strong[height];: the size of a new block in pixels, greater than 0 (80 when absent).
- #strong[inputs];, #strong[outputs];: the ports, in port order. Each port is an object with optional #strong[x];, #strong[y]; (its position on the block), #strong[side]; (#raw("\"left\"");, #raw("\"right\"");, #raw("\"top\""); or #raw("\"bottom\"");), #strong[name]; (unique among the ports of that side) and #strong[wireX];, #strong[wireY]; (the offset of the wire end).
- #strong[acausal];, #strong[domain];, #strong[physicalPins];: a physical component has #raw("\"acausal\": true");, its #strong[domain]; (#raw("\"electrical\"");, #raw("\"thermal\"");, #raw("\"translational\"");, #raw("\"rotational\""); or #raw("\"planar\"");) and its pins, each an object with a #strong[name]; (required, unique in the block, the name a model writes as #raw("\"blockId.pinName\""); in its #strong[physicalWires];), and optionally its #strong[domain];, #strong[side];, #strong[x]; and #strong[y];. Only an acausal block has pins, and an acausal block has at least one.
- #strong[defaultParams];: the parameters of a new block and their default values.
- #strong[paramSpecs];: the kind of each declared parameter (see below).
- #strong[render];: how the editor draws the block when the library has no drawing for it (see below).
- #strong[fmiVersion];, #strong[parameters];, #strong[parameterDefaults];: written by #strong[NFlow.fmi.toBlock]; for a block that runs an FMU: the FMI version, the FMU parameter names and their start values. A block type has no other key.

 #strong[Parameter kinds (paramSpecs)];

 #strong[paramSpecs]; maps a parameter name to its kind, an object told apart by #strong[kind];. #strong[NFlow.validate]; checks the parameters of the blocks of a model against these kinds, and the default value of a parameter in #strong[defaultParams]; must be of its kind too.

 

- #raw("{\"kind\": \"expression\"}");: a number, an array or an expression text.
- #raw("{\"kind\": \"boolean\"}");: a checkbox: true or false, 1 or 0, or the text #raw("'on'"); or #raw("'off'");.
- #raw("{\"kind\": \"string\"}");: a text; with #raw("\"allowNumber\": true");, a number is accepted too (the number of inputs of #strong[Sum]; and #strong[Product];).
- #raw("{\"kind\": \"enum\", \"values\": [...]}");: one of the listed texts (at least one); with #raw("\"caseInsensitive\": true");, compared without case. #strong[Drawing (render)];

 #strong[render]; is an object told apart by #strong[type];. Every form accepts the colors #strong[backgroundColor];, #strong[borderColor]; and #strong[textColor];.

 

- #raw("\"image\"");: an image file, #strong[src]; (required, relative to the library folder), with #strong[svgMode]; (#raw("\"element\""); or #raw("\"inline\"");), #strong[preserveAspectRatio];, #strong[bodyClass];, #strong[x];, #strong[y];, #strong[width];, #strong[height]; and #strong[defaultParams];.
- #raw("\"math\"");: a formula in TeX notation, #strong[formula];, with #strong[textSize]; (a number of pixels or a CSS size), #strong[transferVariable]; (#raw("\"s\""); or #raw("\"z\""); for a transfer function drawn from its num and den), #strong[bodyClass];, #strong[mathGroupClass];, #strong[useRectElement];, #strong[width];, #strong[height]; and #strong[defaultParams];.
- #raw("\"plot\"");: a plot outline, #strong[path]; (required, SVG path data where #raw("{axisX}");, #raw("{axisY}");, #raw("{axisTop}"); and #raw("{axisRight}"); are the plot area bounds).
- #raw("\"toggle\"");: a two-position switch, with #strong[trackWidth];, #strong[trackHeight];, #strong[knobRadius];, #strong[bodyClass];, #strong[trackClass];, #strong[knobClass];, #strong[labelClass]; and #strong[defaultParams];.
- #raw("\"comment\"");: a text annotation of the canvas, with #strong[bodyClass];.
- #raw("\"label\"");: a text, #strong[text]; (required), drawn on the block. #strong[Schema.]; The format is defined by a JSON Schema, #strong[resources\/schema\/nflow-3.library.schema.json]; in the #strong[nflow\_engine]; module. #strong[NFlow.validateLibrary]; checks a manifest against it and against the rules above that a schema cannot express, and reports each problem with a JSON pointer.


== Examples

A library with one block type: a gain with an expression parameter and a choice parameter, drawn as a formula.

``````matlab
{
  "id": "user.demo",
  "title": "Demo",
  "version": "1.0.0",
  "format": "nflow-3",
  "native": "demo",
  "blocks": [
    {
      "type": "demoGain",
      "label": "Demo Gain",
      "phases": ["OUTPUT"],
      "width": 80,
      "height": 60,
      "inputs": [{ "x": 0, "y": 30, "side": "left" }],
      "outputs": [{ "x": 80, "y": 30, "side": "right" }],
      "defaultParams": { "Gain": 1, "Mode": "linear" },
      "paramSpecs": {
        "Gain": { "kind": "expression" },
        "Mode": { "kind": "enum", "values": ["linear", "square"] }
      },
      "render": { "type": "math", "formula": "K" }
    }
  ]
}
``````

Check every library shipped with NFlow.

``````matlab
root = [modulepath('nflow_blocks'), '/libraries'];
d = dir(root);
for k = 1:numel(d)
  if d(k).isdir && isfile([root, '/', d(k).name, '/library.json'])
    NFlow.validateLibrary([root, '/', d(k).name]);
  end
end
``````


== See also

#nlink(<nflow_engine:NFlow.validateLibrary>)[NFlow.validateLibrary];, #nlink(<nflow_engine:NFlow.addlibrarypath>)[NFlow.addlibrarypath];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

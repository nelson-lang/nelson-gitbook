#import "nelson_help.typ": *

= nflow\_model\_format <nflow_engine:nflow_model_format>

The .nflow model file format, explained (JSON schema reference).

== Syntax

- #raw("Reference: the JSON structure of a .nflow model file.");

== Description

An nflow model is saved as a single #strong[JSON]; text file with the #strong[.nflow]; extension, encoded in UTF-8. The file is written by #strong[save\_system]; and read back by #strong[load\_system];. The editor and the scripted API share the same on-disk layout.

 You rarely edit this file by hand, since you build a model with the scripted API (see #strong[nflow\_build\_model];) or the editor. Reading it is still useful: it shows how a diagram is represented, which helps you inspect a model, compare two versions in a diff, or generate models from your own code. This page describes the structure one part at a time, then lists every key.

 #strong[nflow-3, the format of Nelson 2.0.0.]; Every model file of this version is written in the #raw("\"nflow-3\""); format, and this format is frozen: its keys and their meaning will not change. A later version that brings a new format will read nflow-3 files and convert them when it opens them. A file whose #strong[format]; is not #raw("\"nflow-3\""); is refused when it is read (see the #strong[format]; key below).

 #strong[The structure of a model file];

 The root is a JSON object. Its first keys are identity fields: #strong[version]; and #strong[format]; give the schema, #strong[metadata]; records the authoring tool, and #strong[name]; is the model name. Next come the two main arrays: #strong[blocks]; (the boxes) and #strong[connections]; (the wires). Last come the run settings, #strong[runtime]; and #strong[sampleTime];, which give the duration and the base step. Every model file has this shape: a few identity fields, a list of blocks, a list of wires, and the run settings. The first example below shows a full signal model.

 #strong[A block];

 Each entry of #strong[blocks]; is one box on the canvas:

 

- #strong[id];: the block identifier, unique within its (sub)system. This is the name you address in #strong[add\_line]; and #strong[set\_param];, so #raw("\"id\": \"Gain\""); is the block you call #raw("'Gain'");.
- #strong[type];: the block type, resolved from its library path (for example #raw("\"Gain\"");, #raw("\"Resistor\"");).
- #strong[params];: the block parameters. The on-canvas label is stored here as #raw("\"name\"");. Each documented parameter keeps its own name, so a gain of 2 is #raw("\"Gain\": 2");. A numeric parameter is a number, an array (one inner array per row for a matrix: #raw("[[1, 2], [3, 4]]");) or an expression text evaluated on the model variables, which keeps its shape: #raw("\"[1 2 1]\""); is a vector, #raw("\"[1 2; 3 4]\""); a 2-by-2 matrix, #raw("\"K\""); the array variable K. In a masked subsystem, the mask parameters are variables of the subsystem content.
- #strong[x];, #strong[y];: the block position on the canvas. #strong[rotation]; is its orientation in degrees.
- #strong[inputs];, #strong[outputs];: the input and output port counts (whole numbers, 0 or more), for blocks whose port count is explicit. Only #strong[id]; and #strong[type]; are required, and a block has no other key than the eight above. Inside #strong[params];, any block parameter is accepted; the format itself defines these entries:

 

- #strong[name];: the on-canvas label, a string.
- #strong[Commented];: #raw("\"off\""); (the default), #raw("\"on\""); (the block and the connections that touch it are left out of the run) or #raw("\"through\""); (the block is left out and its first input drives what its first output drove).
- #strong[subsystem];: the inner diagram of a subsystem block, an object with its own #strong[blocks]; (required), #strong[connections]; and #strong[physicalWires]; arrays and no other key. The format nests.
- #strong[Variants];: the choices of a variant subsystem (see below).
- #strong[mask];: the mask of the block (see below). #strong[Variant subsystems.]; A block of type #strong[variantSubsystem]; lists its choices in #raw("params.Variants");, each an object with a #strong[name];, a #strong[condition]; and a #strong[subsystem]; (an inner diagram, as above, with the same ports in every choice). Before the run, the active choice replaces the block: the choice named by #raw("params.LabelModeActiveChoice"); when it is set (label mode), else the first whose condition holds, else the choice whose condition is #raw("(default)");; when none applies the run stops with an error naming the block. A condition combines the model variables, the typed model parameters and the mask parameters of the enclosing subsystems with arithmetic, #raw("== ~= != < <= > >=");, #raw("&& || !"); and parentheses, for example #raw("MODE == 2 && GAIN > 0");.

 #strong[Model references.]; A block of type #strong[ModelReference]; runs another model file, named by #raw("params.ModelName"); (the #raw(".nflow"); extension may be omitted; a relative name is taken from the folder of the referencing model). Its ports are the external ports of the referenced model (Inports and Outports, in port-number order). The variables and typed parameters of the referenced model are its own scope; #raw("params.ParameterArguments"); (name to value) gives instance values. References may nest; a model that references itself, directly or not, is an error.

 #strong[Ports and signal labels.]; The ports of a level (the model, a subsystem content) are its #strong[Inport]; and #strong[Outport]; blocks, in the order of their #raw("params.Port"); (1, 2, ...); their #raw("params.name"); names the port. No list of ports is stored. A #strong[Goto]; block sends a signal under its #raw("params.GotoTag"); and the #strong[From]; blocks of the same level with that tag read it; a From without its Goto is an error (#raw("unmatchedFromTag");).

 #strong[Masks.]; A block is masked when it has #raw("params.mask");, an object with #raw("type");, #raw("description");, #raw("parameters");, #raw("initialization"); and #raw("display");. Each entry of #raw("parameters"); has a #raw("name");, a #raw("prompt");, a #raw("type"); (#raw("\"edit\"");, #raw("\"checkbox\"");, #raw("\"popup\"");, ...), #raw("evaluate");, #raw("tunable");, a #raw("value"); and, for a list, its #raw("options");; each parameter is a variable of the block content, which hides the variable of the same name of the parent. This version runs the evaluated #raw("\"edit\""); parameters whose value is a number (or a text that is a number); the other parameter types, a parameter that is not evaluated, the initialization code and the icon drawing keep their place in the file but stop the run with #raw("maskFeatureUnsupported");. In a block file (.nblock), the mask of the block is the root key #raw("mask");. The mask object and its parameters have no other key than those listed here. #raw("params.masked"); and #raw("params.maskParameters"); are not keys of the format: #strong[NFlow.validate]; reports them and the run does not read them.

 #strong[Block sample times.]; The #raw("SampleTime"); parameter of a block is #raw("-1"); (inherited: the block runs at the base step), #raw("0"); (continuous), #raw("inf"); (constant: the block is sampled at the first step, then holds its value) or a positive period, a whole multiple of the base step. A text is evaluated on the model variables (and the mask parameters around the block): #raw("\"2*Ts\"");, #raw("\"inf\"");; a text that does not resolve stops the run with #raw("sampleTimeUnresolved");, never a silent return to the base step. An offset is not supported in this version: #raw("[Ts, offset]"); with an offset other than 0 gives #raw("sampleTimeOffsetUnsupported");, a negative value other than -1 gives #raw("invalidSampleTime");.

 #strong[A signal connection, and port indexing];

 Each entry of #strong[connections]; is a signal wire between two blocks of the same (sub)system:

 

- #strong[from];, #strong[to];: the source and target block ids.
- #strong[fromIndex];, #strong[toIndex];: the output port and the input port, as a #strong[0-based]; index. Port indices differ between the file and the API. In the #strong[file]; they start at #strong[0];; in the #strong[scripted API]; they start at #strong[1];. So #raw("add_line(model, 'Src/1', 'K/1')"); (port 1 to port 1) is written in the file as #raw("\"fromIndex\": 0, \"toIndex\": 0");. The file index is the API number minus one. A connection may also carry an optional #strong[label]; (the signal name, #strong[nflow\_lineName];), its #strong[labelOffset]; (#raw("{\"x\": dx, \"y\": dy}");, where the editor draws the label) and #strong[points]; (the route the editor draws: #raw("[x, y]"); pairs, #raw("[x, y, 1]"); for a point pinned by the user).

 #strong[Physical wires in acausal models];

 A causal model flows one way, output to input, so a wire has a #strong[from]; and a #strong[to];. A physical (acausal) model is different: it joins the #strong[pins]; of real components (a resistor's two ends, a mass's flange) into shared points, with no direction. The file records this with a separate top-level array, #strong[physicalWires];, beside #strong[blocks]; and #strong[connections];.

 Each entry of #strong[physicalWires]; is one #strong[node];: a set of pins that share a single value (electrical voltage, temperature, or position, with the matching through quantity balanced there).

 

- #strong[pins];: an array of strings, each written #raw("\"BlockId.pinName\""); (for example #raw("\"R1.p\"");, #raw("\"L1.n\"");, #raw("\"M1.flange\"");). A node always joins #strong[two or more]; pins. Successive #strong[add\_line]; calls that share a pin merge into the same node, so a #strong[pins]; array can hold three or more entries. In the acausal example below, #raw("[\"L1.n\", \"C1.p\", \"VS.p\"]"); is one such merged junction. Two further marks of a physical model: the solver is #raw("\"solver\": \"dae\"");, and a sensor appears in #strong[both]; arrays, because it has physical pins (in #strong[physicalWires];) and one signal output (in #strong[connections];).

 #strong[The root keys in full];

 

- #strong[version];: a string, the authoring version (for example #raw("\"1.0.0\"");).
- #strong[format];: the format identifier, always #raw("\"nflow-3\"");; #strong[save\_system]; and the editor always write it. A file without #strong[format]; is read as nflow-3. Any other value is refused when the file is read (#strong[load\_system];, #strong[open\_system];, #strong[sim];, the editor): the earlier development formats #raw("\"nflow-1\""); and #raw("\"nflow-2\""); with the error #strong[Nelson:nflow\_engine:unsupportedFormatVersion];, a block file (#raw("\"nblock-2\"");) with #strong[Nelson:nflow\_engine:unsupportedFormatVersion:reusableBlock];, and an unknown value, such as the format of a newer version, with #strong[Nelson:nflow\_engine:unsupportedFormatVersion:newer];.
- #strong[metadata];: an object recording the authoring tool, #raw("\"tool\""); (#raw("\"Nelson nflow\"");), and optional provenance strings: #raw("\"author\"");, #raw("\"createdBy\"");, #raw("\"created\"");, #raw("\"lastSavedBy\""); and #raw("\"lastSavedAt\"");. Other entries (those of another tool) are allowed and kept.
- #strong[license];, #strong[comments];: optional strings kept with the model, its license text and free comments. They do not change the run.
- #strong[name];: the model name. The loaded model identity is owned by the document and kept stable across edits.
- #strong[blocks];, #strong[connections];, #strong[physicalWires];: the arrays described above (the last present only in physical models).
- #strong[variables];: a string of model workspace definitions, empty by default: one #raw("name = expression"); per line, evaluated in order (a line sees the names defined above it, and #raw("pi"); and #raw("e");); a line starting with #raw("#"); is a comment, and a line that does not give a finite scalar is skipped.
- #strong[parameters];: an optional array of typed model parameters. Each one is an object with #raw("\"name\""); and #raw("\"value\"");, and optionally #raw("\"dataType\""); (#raw("\"double\"");, #raw("\"single\"");, #raw("\"int8\""); to #raw("\"uint64\"");, #raw("\"boolean\"");), #raw("\"unit\"");, #raw("\"min\"");, #raw("\"max\""); and #raw("\"description\"");. At simulation, the value joins the model workspace like a variable: it is checked against #strong[min]; and #strong[max]; and must be representable in its data type, otherwise the simulation stops (#strong[parameterOutOfRange];, #strong[parameterType];). An assignment of the same name in #strong[variables]; overrides it. SSP import and export map the parameter connectors of the root system to these parameters.
- #strong[busTypes];: an optional array of the bus types used by the bus blocks. Each one is an object with a #raw("\"name\""); and its #raw("\"members\"");, and optionally #raw("\"nonvirtual\""); (a boolean) and #raw("\"description\"");. Each member has a #raw("\"name\""); and optionally a #raw("\"type\""); (its data type, for example #raw("\"double\"");), a #raw("\"bus\""); (the name of a nested bus type), #raw("\"complex\"");, #raw("\"dims\"");, #raw("\"unit\""); and #raw("\"description\"");.
- #strong[enumTypes];: an optional array of enumeration types, written by SSP import. Each one is an object with a #raw("\"name\"");, its #raw("\"literals\""); (objects with a #raw("\"name\""); and an integer #raw("\"value\"");) and optionally a #raw("\"description\"");.
- #strong[startTime];: a number, the start time in seconds (#strong[set\_param(model, 'StartTime', ...)];), 0 when absent. The run covers \[#strong[startTime];, #strong[runtime];\] and blocks see absolute time. Code generation requires a start time of 0.
- #strong[runtime];: a number, the stop time in seconds (#strong[set\_param(model, 'StopTime', ...)];). It must be greater than #strong[startTime];.
- #strong[sampleTime];: a number, the base sample time in seconds (#strong[set\_param(model, 'SampleTime', ...)];).
- #strong[solver];: a string naming the integration method (#strong[set\_param(model, 'Solver', ...)];). Absent (or #raw("\"discrete\"");) keeps the default fixed-step engine; physical models use #raw("\"dae\"");. The NFlow names are #raw("\"auto\"");, #raw("\"discrete\"");, #raw("\"ode1\""); to #raw("\"ode5\""); (fixed step), #raw("\"ode23\"");, #raw("\"ode45\"");, #raw("\"variableNonstiff\"");, #raw("\"variableStiff\"");, #raw("\"cvodesAdams\"");, #raw("\"cvodesBdf\"");, #raw("\"dae\""); and #raw("\"idas\""); (variable step). A name of the de facto standard is kept as written: #raw("\"FixedStepDiscrete\""); is #raw("\"discrete\"");; #raw("\"ode8\"");, #raw("\"ode1be\""); (fixed step), #raw("\"ode23s\"");, #raw("\"ode23t\"");, #raw("\"ode23tb\""); and #raw("\"VariableStepDiscrete\""); (variable step) run as named; #raw("\"ode113\""); runs as #raw("\"cvodesAdams\"");, #raw("\"ode15s\""); as #raw("\"cvodesBdf\"");, #raw("\"daessc\""); as #raw("\"idas\""); and #raw("\"ode14x\""); as #raw("\"ode1be\"");, each with a #strong[solverSubstituted]; warning. Any other name is an error.
- #strong[realTime];: a boolean, whether the run is paced on the wall clock (#strong[EnablePacing];).
- #strong[stopFcn];: a string of Nelson commands run in the base workspace when a simulation stops (#strong[StopFcn];).
- #strong[autoRoute];, #strong[locked];: booleans, whether wires auto-route and whether the diagram is read-only in the editor.
- #strong[canvasBackground];: a string, the canvas color in the editor (#strong[ScreenColor];). Only #strong[format];, #strong[blocks]; and #strong[connections]; are required. The root has no other key than those described on this page.

 Optional solver settings are stored as numbers when present: the tolerances #strong[relTol]; and #strong[absTol];, and the step bounds #strong[maxStep]; (0 \= unbounded), #strong[minStep]; and #strong[initialStep]; (0 \= solver default) of a variable-step solver, set with #strong[set\_param]; as #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep]; and #strong[InitialStep];. The optional string #strong[zeroCrossControl]; (#strong[ZeroCrossControl];) is #raw("\"UseLocalSettings\""); (the default when absent), #raw("\"EnableAll\""); or #raw("\"DisableAll\"");: the last one detects a zero crossing at the next major step instead of locating it between steps. The other optional solver keys (see #nlink(<nflow_engine:set_param>)[set\_param]; for their meaning and default) are the integers #strong[maxOrder]; (1 to 5), #strong[maxConsecutiveZCs];, #strong[maxConsecutiveMinStep]; and #strong[refine];, the number #strong[consecutiveZCsStepRelTol]; (\> 0), the strings #strong[solverJacobianMethodControl]; (#raw("\"auto\"");, #raw("\"SparsePerturbation\"");, #raw("\"FullPerturbation\"");), #strong[maxConsecutiveZCsMsg]; (#raw("\"none\"");, #raw("\"warning\"");, #raw("\"error\"");), #strong[enableFixedStepZeroCrossing]; (#raw("\"on\"");, #raw("\"off\"");) and #strong[outputOption]; (#raw("\"RefineOutputTimes\"");, #raw("\"AdditionalOutputTimes\"");, #raw("\"SpecifiedOutputTimes\"");), and the array of numbers #strong[outputTimes];. A wrong value of these keys is an error that names the key. #strong[FixedStep]; and #strong[SolverType]; are not keys of the file: #strong[FixedStep]; is #strong[sampleTime]; and #strong[SolverType]; is derived from #strong[solver]; (see #nlink(<nflow_engine:set_param>)[set\_param];). The timing fields #strong[runtime]; and #strong[sampleTime]; are stored as JSON #strong[numbers];: a string such as #raw("\"10\""); is an error that names the field.

 Optional iterative coupling keys solve the algebraic loops formed by co-simulated FMU blocks at each step of the fixed-step engine: #strong[iterativeCoupling]; (a boolean, #raw("false"); by default) turns it on, #strong[couplingMethod]; chooses #raw("\"fixedPoint\""); (the default: successive substitution) or #raw("\"newton\""); (Newton iterations on the loop signals with a finite-difference Jacobian, which falls back to substitution when the Jacobian is singular), #strong[couplingMaxIter]; is the maximum number of iterations per step (10 by default) and #strong[couplingTol]; the convergence tolerance on the loop signals (1e-6 by default). A block whose #strong[SampleTime]; parameter is larger than #strong[sampleTime]; is updated at that rate (top-level blocks only).

 The excerpts below are annotated; the comments are illustrative and are not part of JSON. The last two examples produce real files you can open and read.

 #strong[Schema.]; The format is defined by a JSON Schema, #strong[resources\/schema\/nflow-3.schema.json]; in the #strong[nflow\_engine]; module. #strong[NFlow.validate]; checks a file or a loaded model against it and reports each problem with a JSON pointer.

 #strong[Saving.]; #strong[save\_system]; and the editor write the keys of a loaded model in the order of the file; a key the file does not have takes the order of the format (for a block: #strong[id];, #strong[type];, #strong[x];, #strong[y];, #strong[rotation];, #strong[params];). The editor keeps the keys it does not manage (a #strong[metadata]; entry of another tool, a block parameter it does not know) and writes them back unchanged.


== Examples

Causal (signal) model: identity fields, blocks, 0-based connections, numeric run settings.

``````matlab
{
  "version": "1.0.0",
  "format": "nflow-3",
  "metadata": { "tool": "Nelson nflow" },
  "name": "demo",
  "blocks": [
    { "id": "Sine",  "type": "Sin", "params": { "name": "Sine" },           "x": 60,  "y": 120, "rotation": 0 },
    { "id": "Gain",  "type": "Gain", "params": { "name": "Gain", "Gain": 2 }, "x": 220, "y": 120, "rotation": 0 },
    { "id": "Scope", "type": "Scope","params": { "name": "Scope" },          "x": 380, "y": 120, "rotation": 0 }
  ],
  "connections": [
    { "from": "Sine", "to": "Gain",  "fromIndex": 0, "toIndex": 0 },
    { "from": "Gain", "to": "Scope", "fromIndex": 0, "toIndex": 0 }
  ],
  "startTime": 0,
  "runtime": 10,
  "sampleTime": 0.01,
  "autoRoute": true,
  "locked": false
}
``````

Acausal (physical) series RLC: physicalWires joins named pins; the 3-pin node is a merged junction; solver is "dae".

``````matlab
{
  "version": "1.0.0",
  "format": "nflow-3",
  "metadata": { "tool": "Nelson nflow" },
  "name": "rlc",
  "blocks": [
    { "id": "V1", "type": "ConstantVoltage", "params": { "name": "Vin", "V": 1 }, "x": 50,  "y": 280, "rotation": 90 },
    { "id": "R1", "type": "Resistor",        "params": { "name": "R1", "R": 1 },  "x": 200, "y": 210, "rotation": 0  },
    { "id": "L1", "type": "Inductor",        "params": { "name": "L1", "L": 1, "i0": 0 }, "x": 400, "y": 210, "rotation": 0 },
    { "id": "C1", "type": "Capacitor",       "params": { "name": "C1", "C": 1, "v0": 0 }, "x": 550, "y": 280, "rotation": 90 },
    { "id": "VS", "type": "VoltageSensor",   "params": { "name": "Vc" },          "x": 690, "y": 280, "rotation": 90 },
    { "id": "G",  "type": "Ground",          "params": {},                        "x": 50,  "y": 400, "rotation": 90 },
    { "id": "G2", "type": "Ground",          "params": {},                        "x": 550, "y": 400, "rotation": 90 },
    { "id": "sc", "type": "Scope",           "params": { "name": "Scope" },       "x": 850, "y": 300, "rotation": 0 }
  ],
  "connections": [
    { "from": "VS", "to": "sc", "fromIndex": 0, "toIndex": 0 }
  ],
  "solver": "dae",
  "runtime": 10,
  "sampleTime": 0.05,
  "physicalWires": [
    { "pins": ["V1.p", "R1.p"] },
    { "pins": ["R1.n", "L1.p"] },
    { "pins": ["L1.n", "C1.p", "VS.p"] },
    { "pins": ["G.p", "V1.n"] },
    { "pins": ["G2.p", "C1.n", "VS.n"] }
  ]
}
``````

Produce a causal .nflow file and read it back to see the format for yourself.

``````matlab
new_system('fmt_demo');
add_block('nflow/source/Sin', 'fmt_demo/Sine');
add_block('nflow/math/Gain', 'fmt_demo/Gain', 'Gain', 2);
add_block('nflow/sink/Scope', 'fmt_demo/Scope');
add_line('fmt_demo', 'Sine/1', 'Gain/1');
add_line('fmt_demo', 'Gain/1', 'Scope/1');
set_param('fmt_demo', 'StopTime', 10, 'SampleTime', 0.01);
f = [tempdir(), 'fmt_demo.nflow'];
save_system('fmt_demo', f);
disp(fileread(f));
bdclose('fmt_demo');
``````

Produce an acausal series RLC .nflow file; the physicalWires block shows the merged node L1.n-C1.p-VS.p.

``````matlab
new_system('rlc_fmt');
add_block('nflow/acausal_electrical/ConstantVoltage', 'rlc_fmt/V1', 'V', 1);
add_block('nflow/acausal_electrical/Resistor', 'rlc_fmt/R1', 'R', 1);
add_block('nflow/acausal_electrical/Inductor', 'rlc_fmt/L1', 'L', 1, 'i0', 0);
add_block('nflow/acausal_electrical/Capacitor', 'rlc_fmt/C1', 'C', 1, 'v0', 0);
add_block('nflow/acausal_electrical/VoltageSensor', 'rlc_fmt/VS');
add_block('nflow/acausal_electrical/Ground', 'rlc_fmt/G1');
add_block('nflow/acausal_electrical/Ground', 'rlc_fmt/G2');
add_line('rlc_fmt', 'V1/p', 'R1/p');
add_line('rlc_fmt', 'R1/n', 'L1/p');
add_line('rlc_fmt', 'L1/n', 'C1/p');
add_line('rlc_fmt', 'C1/p', 'VS/p');
add_line('rlc_fmt', 'G1/p', 'V1/n');
add_line('rlc_fmt', 'C1/n', 'VS/n');
add_line('rlc_fmt', 'G2/p', 'C1/n');
set_param('rlc_fmt', 'StopTime', 10, 'SampleTime', 0.05, 'Solver', 'dae');
f = [tempdir(), 'rlc_fmt.nflow'];
save_system('rlc_fmt', f);
disp(fileread(f));
bdclose('rlc_fmt');
``````


== See also

#nlink(<nflow_engine:NFlow.validate>)[NFlow.validate];, #nlink(<nflow_engine:nflow_library_format>)[nflow\_library\_format];, #nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:load_system>)[load\_system];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [nflow-3 format: startTime key.],
  [1.2.0], [nflow-3: the sine Frequency is in rad\/s.],
  [2.0.0], [nflow-3: the ports are the Inport \/ Outport blocks (no port lists), From \/ Goto connect signals by GotoTag; the mask of a block is params.mask.; SampleTime: -1 inherited, 0 continuous, inf constant, a text evaluated on the model variables (an unresolved text is an error).],
  [2.1.0], [nflow-3: solver names of the de facto standard; minStep, initialStep and zeroCrossControl keys; nflow-3 is frozen: every root key and block key is described, a file in another format is refused.],
  [2.2.0], [nflow-3: maxOrder, solverJacobianMethodControl, maxConsecutiveZCs, consecutiveZCsStepRelTol, maxConsecutiveZCsMsg, maxConsecutiveMinStep, enableFixedStepZeroCrossing, outputOption, outputTimes and refine keys (optional); ode8, ode1be, ode23s, ode23t, ode23tb and VariableStepDiscrete run as named.],
)

// Author: Allan CORNET

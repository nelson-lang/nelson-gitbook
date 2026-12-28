#import "../nelson_help.typ": *

= SubSystem <nflow_blocks:utility.SubSystem>


#block-icon(image("SubSystem.svg"))

Runs a nested block diagram as a single block.

== Syntax

- #raw("Block type: SubSystem");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Runs a nested block diagram as a single block.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility blocks], 
  [Type], [#raw("SubSystem");], 
  [Label], [Subsystem], 
)
  #strong[Description];

 A container block that embeds another diagram as a reusable subsystem. Supports external input\/output mapping.

 #strong[For-each];

 The ports of the subsystem are the #nlink(<nflow_blocks:source.Inport>)[Inport]; and #nlink(<nflow_blocks:sink.Outport>)[Outport]; blocks of its content: an Inport for each input, an Outport for each output. Their #raw("Port"); parameter (1, 2, ...) sets the order of the ports, and their #raw("name"); parameter the name of each port; the content stores no port list. A port block without #raw("Port"); comes after the numbered ones. Two port blocks of one side cannot share a #raw("Port");, which is an integer from 1: the simulation stops with #raw("duplicatePortNumber"); or #raw("invalidPortNumber");. Adding an Inport or Outport gives it the next number, deleting one renumbers the others, and creating a subsystem in the editor numbers its ports from top to bottom. #nlink(<nflow_blocks:source.From>)[From]; and #nlink(<nflow_blocks:sink.Goto>)[Goto]; blocks only connect signals inside a level.

 #strong[Mask.]; A subsystem with #raw("params.mask"); is masked: its mask parameters (#raw("params.mask.parameters");, each with a #raw("name"); and a #raw("value");) are variables of its content, so two instances of the same subsystem can run with their own values (a gain #raw("K"); inside reads the #raw("K"); of its instance). This version runs the evaluated #raw("edit"); parameters with a numeric value; the other mask features stop the run with #raw("maskFeatureUnsupported");. See #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];.

 With a #raw("forEach"); parameter #raw("{\"numIterations\": N, \"partition\": [ports]}"); the subsystem runs its body #raw("N"); times per step: a partitioned input of width #raw("N * w"); feeds iteration #raw("i"); its #raw("i");-th width-#raw("w"); slice, an unpartitioned input is broadcast to every iteration, and each inner output of width #raw("w_out"); is concatenated into an outer output of width #raw("N * w_out");. This applies one reusable sub-diagram element-wise across a vector or channel bank. The body may carry per-iteration state, discrete (a unit delay or discrete filter) or continuous (an integrator or transfer function integrated by the solver): each iteration keeps independent history \/ integrates its own channel.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=40], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=120, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("name");], [Subsystem], 
  [#raw("subsystem");], [], 
  [#raw("forEach");], [\[\] (no iteration)], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("name");
- #raw("subsystem"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [SubSystem], 
  [Family], [Utility blocks], 
  [Rendered size], [120 x 80], 
  [Phases], [INIT, OUTPUT, ALGEBRAIC, UPDATE], 
  [Direct feedthrough], [yes], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT builds inner state from the subsystem specification and schedules inner blocks by phase.
- OUTPUT routes external inputs, runs inner output blocks, and copies external outputs.
- ALGEBRAIC evaluates inner algebraic blocks; UPDATE advances inner update blocks. #strong[Equation or Rule];

 nested model execution

 #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 Runtime: family registry, UI path, or codegen path; no dedicated native runtime file found.


== See also

#nlink(<nflow_blocks:utility.Mux>)[Mux];, #nlink(<nflow_blocks:utility.Demux>)[Demux];, #nlink(<nflow_blocks:utility.comment>)[comment];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

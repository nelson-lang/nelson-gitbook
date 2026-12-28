#import "../nelson_help.typ": *

= Inport <nflow_blocks:source.Inport>


#block-icon(image("Inport.svg"))

Input port of a model or of a subsystem.

== Syntax

- #raw("Block type: Inport");

== Description

Input port of a model or of a subsystem.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source blocks], 
  [Type], [#raw("Inport");], 
  [Label], [In], 
)
  #strong[Description];

 The Inport blocks of a diagram level are its inputs. Inside a subsystem, each Inport is one input port of the SubSystem block, in the order of the #raw("Port"); parameter; at the model level, they are the inputs of the model: the input vector u of #nlink(<nflow_engine:linmod>)[linmod];, the inputs of generated code and of an exported FMU.

 Port numbers of one level are integers from 1, each used once: otherwise the run stops with #raw("duplicatePortNumber"); or #raw("invalidPortNumber");, which name the blocks.

 #strong[Ports];

 #strong[Input(s)];

 This block declares no input ports.

 #strong[Output(s)];

 

#table(
  columns: 3,
  table.header([Port], [Role], [Side], ),
  [Port\_1], [Value of the input port of the level.], [right], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("Port");], [1], [Number of the port (1..N): sets the order of the inputs of the level. A new Inport takes the next number; deleting one renumbers the others.], 
  [#raw("name");], [], [Name of the port (in generated code, linmod, the ports of a subsystem); the block id when empty.], 
  [#raw("PortDimensions");], [-1], [Dimensions of the signal; -1 inherits them.], 
  [#raw("OutDataTypeStr");], [Inherit: auto], [Data type of the signal (double, single, int8..uint64, boolean, or Inherit: auto).], 
  [#raw("SampleTime");], [-1], [Sample time; -1 inherits it.], 
  [#raw("Unit");], [inherit], [Physical unit of the signal.], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Inport], 
  [Family], [Source blocks], 
  [Phases], [OUTPUT], 
)
 #strong[Algorithms];

 

- OUTPUT block: its output carries the signal that enters the matching input port of the SubSystem block (0 at the model level unless linmod or the caller sets it). #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/From.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:sink.Outport>)[Outport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];, #nlink(<nflow_blocks:source.From>)[From];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [new block: the input port of a diagram level],
)

// Author: Allan CORNET

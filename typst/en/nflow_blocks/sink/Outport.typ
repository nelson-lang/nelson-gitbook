#import "../nelson_help.typ": *

= Outport <nflow_blocks:sink.Outport>


#block-icon(image("Outport.svg"))

Output port of a model or of a subsystem.

== Syntax

- #raw("Block type: Outport");

== Description

Output port of a model or of a subsystem.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Sink blocks], 
  [Type], [#raw("Outport");], 
  [Label], [Out], 
)
  #strong[Description];

 The Outport blocks of a diagram level are its outputs. Inside a subsystem, each Outport is one output port of the SubSystem block, in the order of the #raw("Port"); parameter; at the model level, they are the outputs of the model: the output vector y of #nlink(<nflow_engine:linmod>)[linmod];, the outputs of generated code and of an exported FMU.

 Port numbers of one level are integers from 1, each used once: otherwise the run stops with #raw("duplicatePortNumber"); or #raw("invalidPortNumber");, which name the blocks.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 3,
  table.header([Port], [Role], [Side], ),
  [Port\_1], [Signal sent out of the level.], [left], 
)
 #strong[Output(s)];

 This block declares no output ports.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("Port");], [1], [Number of the port (1..N): sets the order of the outputs of the level. A new Outport takes the next number; deleting one renumbers the others.], 
  [#raw("name");], [], [Name of the port; the block id when empty.], 
  [#raw("PortDimensions");], [-1], [Dimensions of the signal; -1 inherits them.], 
  [#raw("OutDataTypeStr");], [Inherit: auto], [Data type of the signal.], 
  [#raw("SampleTime");], [-1], [Sample time; -1 inherits it.], 
  [#raw("Unit");], [inherit], [Physical unit of the signal.], 
  [#raw("InitialOutput");], [\[\]], [Output of a conditional subsystem before its first run, and after it is disabled when OutputWhenDisabled is reset (\[\] gives 0).], 
  [#raw("OutputWhenDisabled");], [held], [held: a disabled enabled (or action) subsystem holds its last output; reset: the output goes back to InitialOutput.], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Outport], 
  [Family], [Sink blocks], 
  [Phases], [-], 
)
 #strong[Algorithms];

 

- No phase of its own: the SubSystem block reads the signal that feeds it.
- A disabled enabled or action subsystem holds the output (held), or puts it back to InitialOutput (reset). #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Goto.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:source.Inport>)[Inport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];, #nlink(<nflow_blocks:sink.Goto>)[Goto];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [new block: the output port of a diagram level],
)

// Author: Allan CORNET

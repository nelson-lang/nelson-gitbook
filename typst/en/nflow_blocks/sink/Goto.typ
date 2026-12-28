#import "../nelson_help.typ": *

= Goto <nflow_blocks:sink.Goto>


#block-icon(image("Goto.svg"))

Sends its input signal to the From blocks with the same tag.

== Syntax

- #raw("Block type: Goto");

== Description

Sends its input signal to the From blocks with the same tag.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Sink blocks], 
  [Type], [#raw("Goto");], 
  [Label], [Goto], 
)
  #strong[Description];

 The Goto block sends its input signal to every From block with the same #raw("GotoTag"); in the same diagram level.

 Two Goto blocks of one diagram level cannot share a tag: the simulation (and code generation) stops with the error #raw("duplicateGotoTag");, which names both blocks. A model output is an #nlink(<nflow_blocks:sink.Outport>)[Outport]; block.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 3,
  table.header([Port], [Role], [Side], ),
  [Port\_1], [Signal sent to the From blocks with the same tag.], [left], 
)
 #strong[Output(s)];

 This block declares no output ports.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("GotoTag");], [A], [Tag read by the From blocks of the same diagram level.], 
  [#raw("ShowNode");], [true], [Shows the tag on the block in the editor.], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Goto], 
  [Family], [Sink blocks], 
  [Phases], [-], 
)
 #strong[Algorithms];

 

- No phase of its own: the From blocks read the signal that feeds it. #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Goto.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:source.From>)[From];, #nlink(<nflow_blocks:sink.Outport>)[Outport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [renamed from labelSink (one type of the de facto standard); its tag is GotoTag only],
)

// Author: Allan CORNET

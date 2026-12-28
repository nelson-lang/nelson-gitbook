#import "../nelson_help.typ": *

= From <nflow_blocks:source.From>


#block-icon(image("From.svg"))

Reads the signal of the Goto block with the same tag.

== Syntax

- #raw("Block type: From");

== Description

Reads the signal of the Goto block with the same tag.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source blocks], 
  [Type], [#raw("From");], 
  [Label], [From], 
)
  #strong[Description];

 The From block outputs the signal that enters the Goto block with the same #raw("GotoTag"); in the same diagram level: a Goto\/From pair replaces a wire.

 A From block must find its Goto block: otherwise the run stops with the error #raw("unmatchedFromTag");, which names the block and the tag. A model input is an #nlink(<nflow_blocks:source.Inport>)[Inport]; block, not a From block without its Goto.

 #strong[Ports];

 #strong[Input(s)];

 This block declares no input ports.

 #strong[Output(s)];

 

#table(
  columns: 3,
  table.header([Port], [Role], [Side], ),
  [Port\_1], [Signal written by the Goto block with the same tag.], [right], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Meaning], ),
  [#raw("GotoTag");], [A], [Tag of the Goto block to read, in the same diagram level.], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [From], 
  [Family], [Source blocks], 
  [Phases], [OUTPUT], 
)
 #strong[Algorithms];

 

- OUTPUT block.
- Copies the signal feeding the Goto block with the same GotoTag (shape, type and complexity included). #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/From.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:sink.Goto>)[Goto];, #nlink(<nflow_blocks:source.Inport>)[Inport];, #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [renamed from labelSource (one type of the de facto standard); its tag is GotoTag only],
)

// Author: Allan CORNET

#import "../nelson_help.typ": *

= DataStoreWrite <nflow_blocks:utility.DataStoreWrite>


#block-icon(image("DataStoreWrite.svg"))

Writes its input to the named data store.

== Syntax

- #raw("Block type: DataStoreWrite");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: No output ports (this block has none).

== Description

Writes its input to the named data store.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility], 
  [Type], [#raw("DataStoreWrite");], 
  [Label], [Data Store Write], 
)
  #strong[Description];

 Writes the input value to the memory #raw("DataStoreName");: the nearest #raw("DataStoreMemory"); of that name in the level of the block or in a level above it. No memory found is an error (#raw("dataStoreNotFound");). The input replaces the whole store and must have its width; another width is an error at initialization (#raw("dataStoreWidth");).

 Every write of the store runs before every read of it in the same step, so a #raw("DataStoreRead"); returns the value written in that step. One input, no output.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=30], 
)
 This block has no output ports.

 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("DataStoreName");], [A], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [DataStoreWrite], 
  [Family], [Utility], 
  [Rendered size], [70 x 60], 
  [Phases], [INIT, ALGEBRAIC], 
  [Internal state or history], [yes], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT: checks the input width against the store.
- ALGEBRAIC: store\[memory\] \= u, before every read of that store. #strong[Extended Capabilities];

 Code generation: supported for C and Rust (writes the state field of its memory).

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/dataStore.cpp", title: "Runtime")


== Example

See the DataStoreMemory example, which wires a ramp through a Write.

``````matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
``````


== See also

#nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];, #nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [nearest memory up the hierarchy, no memory found and width mismatch are errors, vector stores],
)

// Author: Allan CORNET

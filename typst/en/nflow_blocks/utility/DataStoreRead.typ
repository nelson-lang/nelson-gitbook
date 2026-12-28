#import "../nelson_help.typ": *

= DataStoreRead <nflow_blocks:utility.DataStoreRead>


#block-icon(image("DataStoreRead.svg"))

Outputs the value of the named data store.

== Syntax

- #raw("Block type: DataStoreRead");

== Input argument

/ input ports: No input ports (this block has none).

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Outputs the value of the named data store.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility], 
  [Type], [#raw("DataStoreRead");], 
  [Label], [Data Store Read], 
)
  #strong[Description];

 Outputs the current value of the memory #raw("DataStoreName");: the nearest #raw("DataStoreMemory"); of that name in the level of the block or in a level above it. No memory found is an error (#raw("dataStoreNotFound");). The output has the width of the memory (scalar or vector).

 Every write of the store runs before every read of it in the same step, so the read returns the value written in that step. No input, one output.

 #strong[Ports];

 This block has no input ports.

 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=70, y\=30], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("DataStoreName");], [A], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [DataStoreRead], 
  [Family], [Utility], 
  [Rendered size], [70 x 60], 
  [Phases], [ALGEBRAIC], 
  [Internal state or history], [no], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- ALGEBRAIC: out \= store\[memory\], after every write of that store. #strong[Extended Capabilities];

 Code generation: supported for C and Rust (reads the state field of its memory).

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/dataStore.cpp", title: "Runtime")


== Example

See the DataStoreMemory example, which reads 'M' back to a scope.

``````matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
``````


== See also

#nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];, #nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [nearest memory up the hierarchy, no memory found is an error, vector stores],
)

// Author: Allan CORNET

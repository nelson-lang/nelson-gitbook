#import "../nelson_help.typ": *

= Assignment <nflow_blocks:utility.Assignment>


#block-icon(image("Assignment.svg"))

Writes elements into a signal: out \= base with out\[Indices\] \= values.

== Syntax

- #raw("Block type: Assignment");

== Input argument

/ input ports: 2 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Writes elements into a signal: out \= base with out\[Indices\] \= values.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility], 
  [Type], [#raw("Assignment");], 
  [Label], [Assignment], 
)
  #strong[Description];

 Writes elements into a signal (Assignment). Port 0 is the base signal; its width sets the output width; port 1 carries the replacement values. #raw("Indices"); (1-based) selects which base elements are overwritten by the successive values: #raw("out = base");, then #raw("out[Indices[k]] = values[k]");. Elements not listed pass through unchanged. Simulation-only (vector-shape routing, like reshape \/ selector): no scalar code-generation path.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=20], 
  [Port\_2], [Numeric signal read by the block.], [left], [x\=0, y\=40], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=90, y\=30], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Indices");], [\[1\]], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Assignment], 
  [Family], [Utility], 
  [Rendered size], [90 x 60], 
  [Phases], [ALGEBRAIC], 
  [Internal state or history], [no], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- ALGEBRAIC: out \= base; for each k, out\[Indices\[k\]-1\] \= values\[k\]. #strong[Extended Capabilities];

 Native runtime only (this block is not code-generated).

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/Assignment.cpp", title: "Runtime")


== Example

base \[1 2 3 4\], values \[90 70\], Indices \[2 4\] -\> \[1 90 3 70\].

``````matlab
d.blocks={ struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[1 2 3 4])), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[90 70])), struct('id','a','type','Assignment','inputs',2,'outputs',1,'params',struct('Indices',[2 4])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','b','to','a','fromIndex',0,'toIndex',0), struct('from','v','to','a','fromIndex',0,'toIndex',1), struct('from','a','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.1; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:utility.Selector>)[Selector];, #nlink(<nflow_blocks:utility.Reshape>)[Reshape];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

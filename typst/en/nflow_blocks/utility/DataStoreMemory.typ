#import "../nelson_help.typ": *

= DataStoreMemory <nflow_blocks:utility.DataStoreMemory>


#block-icon(image("DataStoreMemory.svg"))

Declares a named memory shared without wires in its level and the levels below (initial value).

== Syntax

- #raw("Block type: DataStoreMemory");

== Input argument

/ input ports: No input ports (this block has none).

== Output argument

/ output ports: No output ports (this block has none).

== Description

Declares a named memory shared without wires in its level and the levels below (initial value).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Utility], 
  [Type], [#raw("DataStoreMemory");], 
  [Label], [Data Store Memory], 
)
  #strong[Description];

 Declares a named memory (#raw("DataStoreName");) with an #raw("InitialValue");, without any wire. The memory is written by #raw("DataStoreWrite"); and read by #raw("DataStoreRead"); blocks referencing the same name.

 Scope: a memory is visible in the level (model or subsystem) where it is placed and in all the levels below it. A #raw("DataStoreRead"); or #raw("DataStoreWrite"); uses the nearest memory of its name up its hierarchy, so a memory declared in a subsystem hides a memory of the same name declared above it. Two memories of the same name in the same level are an error (#raw("dataStoreDuplicate");).

 #raw("InitialValue"); is a number or a vector: its number of elements sets the width of the store, and of every read and write of it. A value that is not a number or a list of numbers is an error.

 Every write of a store runs before every read of it in the same step, so a read returns the value written in that step.

 #strong[Ports];

 This block has no input ports.

 This block has no output ports.

 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("DataStoreName");], [A], 
  [#raw("InitialValue");], [0], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [DataStoreMemory], 
  [Family], [Utility], 
  [Rendered size], [70 x 60], 
  [Phases], [INIT], 
  [Internal state or history], [no], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT: store\[memory\] \= InitialValue (scalar or vector). The block has no ports. #strong[Extended Capabilities];

 Code generation: supported for C and Rust. Each memory becomes a state field #raw("ds_<name>");; a memory declared in a subsystem gets the path of its subsystem in the field name (for example #raw("ds_M_sub");), and a vector memory gets one field per element (#raw("ds_V__e0");, #raw("ds_V__e1");, ...).

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/routing/dataStore.cpp", title: "Runtime")


== Example

Declare memory 'M', write a ramp into it and read it back in the same step.

``````matlab
d.blocks={ struct('id','mem','type','DataStoreMemory','inputs',0,'outputs',0,'params',struct('DataStoreName','M','InitialValue',0)), struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','wr','type','DataStoreWrite','inputs',1,'outputs',0,'params',struct('DataStoreName','M')), struct('id','rd','type','DataStoreRead','inputs',0,'outputs',1,'params',struct('DataStoreName','M')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','wr','fromIndex',0,'toIndex',0), struct('from','rd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite];, #nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [scope per level (nearest memory up the hierarchy), duplicate name error, vector stores],
)

// Author: Allan CORNET

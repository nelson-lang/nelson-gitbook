#import "../nelson_help.typ": *

= MinMax <nflow_blocks:math.MinMax>


#block-icon(image("MinMax.svg"))

Minimum or maximum of the inputs, or of the elements of one input.

== Syntax

- #raw("Block type: MinMax");

== Input argument

/ input ports: Inputs input port(s) (1 by default).

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Minimum or maximum of the inputs, or of the elements of one input.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Math blocks], 
  [Type], [#raw("MinMax");], 
  [Label], [MinMax], 
)
  #strong[Description];

 #raw("Function"); selects #raw("min"); or #raw("max");. #raw("Inputs"); gives the number of input ports. With one input, the block outputs the minimum or maximum of the elements of that input (a scalar). With two or more inputs, it works element-wise, with scalar expansion: each output element is the minimum or maximum of the matching input elements.

 Integer signals, int64 and uint64 included, are compared exactly.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1 ... Port\_N], [Numeric signals read by the block (N \= Inputs).], [left], [evenly spaced], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Minimum or maximum.], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Function");], [min], 
  [#raw("Inputs");], [1], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [MinMax], 
  [Family], [Math blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Internal state or history], [no], 
  [Signal data type], [double, single and integer types], 
)
 #strong[Algorithms];

 

- ALGEBRAIC: one input, reduce its elements with min or max; several inputs, fold them element-wise. #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/MinMax.cpp", title: "Runtime")


== Example

Maximum of two constants, and minimum of the elements of a vector.

``````matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',-3)), struct('id','m','type','MinMax','inputs',2,'outputs',1,'params',struct('Function','max','Inputs','2')), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[4 -1 7])), struct('id','r','type','MinMax','inputs',1,'outputs',1,'params',struct('Function','min','Inputs','1')), struct('id','w1','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_max','SaveFormat','Array')), struct('id','w2','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_min','SaveFormat','Array')) };
d.connections={ struct('from','a','to','m','fromIndex',0,'toIndex',0), struct('from','b','to','m','fromIndex',0,'toIndex',1), struct('from','v','to','r','fromIndex',0,'toIndex',0), struct('from','m','to','w1','fromIndex',0,'toIndex',0), struct('from','r','to','w2','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:math.Sum>)[Sum];, #nlink(<nflow_blocks:math.Product>)[Product];, #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [replaces the former minimum and maximum blocks (see block\_names); Function and Inputs parameters, reduction over the elements of one input],
)

// Author: Allan CORNET

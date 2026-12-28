#import "../nelson_help.typ": *

= Logic <nflow_blocks:logic.Logic>


#block-icon(image("Logic.svg"))

Configurable logical AND\/OR\/NAND\/NOR\/XOR\/NXOR\/NOT of the inputs.

== Syntax

- #raw("Block type: Logic");

== Input argument

/ input ports: 2 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Configurable logical AND\/OR\/NAND\/NOR\/XOR\/NXOR\/NOT of the inputs.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Logic \/ Bit Operations], 
  [Type], [#raw("Logic");], 
  [Label], [Logical Operator], 
)
  #strong[Description];

 A single dispatchable logical block: #raw("Operator"); selects AND, OR, NAND, NOR, XOR, NXOR or NOT. It reduces the N inputs element-wise (a nonzero input is true): XOR is true when an odd number of inputs are true, NXOR when an even number of inputs are true; NOT takes a single input and negates it. #raw("Inputs"); gives the number of input ports (NOT has one). A NaN input is false.

 Any other value of #raw("Operator"); is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names).

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal read by the block.], [left], [x\=0, y\=26], 
  [Port\_2], [Numeric signal read by the block.], [left], [x\=0, y\=54], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Operator");], [AND], 
  [#raw("Inputs");], [2], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Logic], 
  [Family], [Logic \/ Bit Operations], 
  [Rendered size], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Internal state or history], [no], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- ALGEBRAIC: reduce the N boolean inputs with the chosen operator; the output is Boolean (0\/1). #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/Logic.cpp", title: "Runtime")


== Example

NAND of two constants: NAND(1, 1) \= 0.

``````matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','g','type','Logic','inputs',2,'outputs',1,'params',struct('Operator','NAND')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','a','to','g','fromIndex',0,'toIndex',0), struct('from','b','to','g','fromIndex',0,'toIndex',1), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator];, #nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];, #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [replaces the former single-operator logic blocks (see block\_names); Inputs parameter; parameter values of the de facto standard (NXOR)],
)

// Author: Allan CORNET

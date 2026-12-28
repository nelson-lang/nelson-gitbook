#import "../nelson_help.typ": *

= Lookup\_n-D <nflow_blocks:lookup.Lookup_n-D>


#block-icon(image("Lookup_n-D.svg"))

n-D lookup table: interpolation of a static table at one coordinate per dimension.

== Syntax

- #raw("Block type: Lookup_n-D");

== Input argument

/ input ports: NumberOfTableDimensions input port(s) (2 by default).

== Output argument

/ output ports: 1 output port(s) declared.

== Description

n-D lookup table: interpolation of a static table at one coordinate per dimension.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Lookup Tables], 
  [Type], [#raw("Lookup_n-D");], 
  [Label], [n-D Lookup Table], 
)
  #strong[Description];

 #raw("NumberOfTableDimensions"); gives the number of table dimensions N and the number of input ports: input k is the coordinate along dimension k, looked up in #raw("BreakpointsForDimension");k. #raw("Table"); holds the column-major table values.

 #raw("InterpMethod"); selects Flat, Nearest, Linear point-slope, Linear Lagrange, Cubic spline or Akima spline; with N greater than 1 the linear methods blend the 2^N corners of the cell (multilinear) and the splines are separable. #raw("ExtrapMethod"); selects Clip, Linear, Cubic spline or Akima spline. With one dimension, #raw("DiagnosticForOutOfRangeInput"); (None, Warning or Error) reports an input outside the breakpoints. The block works element-wise, with scalar expansion.

 #strong[Ports];

 #strong[Input(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1 ... Port\_N], [Coordinate along dimension k (N \= NumberOfTableDimensions).], [left], [evenly spaced], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Interpolated table value.], [right], [x\=90, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("NumberOfTableDimensions");], [2], 
  [#raw("BreakpointsForDimension1");], [\[1 2 3\]], 
  [#raw("BreakpointsForDimension2");], [\[1 2 3\]], 
  [#raw("Table");], [\[4 5 6 5 7 8 6 8 10\]], 
  [#raw("InterpMethod");], [Linear point-slope], 
  [#raw("ExtrapMethod");], [Linear], 
  [#raw("DiagnosticForOutOfRangeInput");], [None], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Lookup\_n-D], 
  [Family], [Lookup Tables], 
  [Rendered size], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [Internal state or history], [no], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- ALGEBRAIC: find the breakpoint cell of each coordinate, then interpolate or extrapolate the table. #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/lookup/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/Lookup_n-D.cpp", title: "Runtime")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupTable1D.cpp", title: "Runtime (1-D)")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupTable2D.cpp", title: "Runtime (2-D)")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/LookupTableND.cpp", title: "Runtime (n-D)")


== Example

One-dimensional table: the value at 1.5 between the breakpoints 1 and 2.

``````matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1.5)), struct('id','l','type','Lookup_n-D','inputs',1,'outputs',1,'params',struct('NumberOfTableDimensions',1,'BreakpointsForDimension1',[0 1 2 3 4],'Table',[0 1 4 9 16],'InterpMethod','Linear point-slope','ExtrapMethod','Linear')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','l','fromIndex',0,'toIndex',0), struct('from','l','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:lookup.LookupNDDirect>)[LookupNDDirect];, #nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup];, #nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D];, #nlink(<nflow_blocks:lookup.LookupTableDynamic>)[LookupTableDynamic];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [replaces the former 1-D, 2-D and n-D lookup table blocks (see block\_names); NumberOfTableDimensions selects the dimension],
)

// Author: Allan CORNET

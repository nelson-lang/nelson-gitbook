# Lookup\_n-D


<p align="center">
<img src="Lookup_n-D.svg" width="72"/>
</p>
n-D lookup table: interpolation of a static table at one coordinate per dimension.

## 📝 Syntax

- Block type: Lookup\_n-D

## 📥 Input argument

- input ports - NumberOfTableDimensions input port(s) (2 by default).

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


n-D lookup table: interpolation of a static table at one coordinate per dimension. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Lookup Tables | 
| Type | <code>Lookup_n-D</code> | 
| Label | n-D Lookup Table | 

  

<b>Description</b> 

<code>NumberOfTableDimensions</code> gives the number of table dimensions N and the number of input ports: input k is the coordinate along dimension k, looked up in <code>BreakpointsForDimension</code>k. <code>Table</code> holds the column-major table values. 

<code>InterpMethod</code> selects Flat, Nearest, Linear point-slope, Linear Lagrange, Cubic spline or Akima spline; with N greater than 1 the linear methods blend the 2^N corners of the cell (multilinear) and the splines are separable. <code>ExtrapMethod</code> selects Clip, Linear, Cubic spline or Akima spline. With one dimension, <code>DiagnosticForOutOfRangeInput</code> (None, Warning or Error) reports an input outside the breakpoints. The block works element-wise, with scalar expansion. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 ... Port\_N | Coordinate along dimension k (N = NumberOfTableDimensions). | left | evenly spaced | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Interpolated table value. | right | x=90, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>NumberOfTableDimensions</code> | 2 | 
| <code>BreakpointsForDimension1</code> | [1 2 3] | 
| <code>BreakpointsForDimension2</code> | [1 2 3] | 
| <code>Table</code> | [4 5 6 5 7 8 6 8 10] | 
| <code>InterpMethod</code> | Linear point-slope | 
| <code>ExtrapMethod</code> | Linear | 
| <code>DiagnosticForOutOfRangeInput</code> | None | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Lookup\_n-D | 
| Family | Lookup Tables | 
| Rendered size | 90 x 80 | 
| Phases | ALGEBRAIC | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- ALGEBRAIC: find the breakpoint cell of each coordinate, then interpolate or extrapolate the table. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/Lookup_n-D.cpp`
 

**Runtime (1-D):** `modules/nflow_blocks/src/cpp/lookup/LookupTable1D.cpp`
 

**Runtime (2-D):** `modules/nflow_blocks/src/cpp/lookup/LookupTable2D.cpp`
 

**Runtime (n-D):** `modules/nflow_blocks/src/cpp/lookup/LookupTableND.cpp`


## 💡 Example

One-dimensional table: the value at 1.5 between the breakpoints 1 and 2.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1.5)), struct('id','l','type','Lookup_n-D','inputs',1,'outputs',1,'params',struct('NumberOfTableDimensions',1,'BreakpointsForDimension1',[0 1 2 3 4],'Table',[0 1 4 9 16],'InterpMethod','Linear point-slope','ExtrapMethod','Linear')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','l','fromIndex',0,'toIndex',0), struct('from','l','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[LookupNDDirect](../../nflow_blocks/lookup/LookupNDDirect.md), [PreLookup](../../nflow_blocks/lookup/PreLookup.md), [Interpolation_n-D](../../nflow_blocks/lookup/Interpolation_n-D.md), [LookupTableDynamic](../../nflow_blocks/lookup/LookupTableDynamic.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | replaces the former 1-D, 2-D and n-D lookup table blocks (see block_names); NumberOfTableDimensions selects the dimension |

<!--
## 👤 Author

Allan CORNET
-->

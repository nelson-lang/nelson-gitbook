# Interpolation\_n-D


<p align="center">
<img src="Interpolation_n-D.svg" width="72"/>
</p>
Interpolates a static Table from a PreLookup [k, f] pair.

## 📝 Syntax

- Block type: Interpolation\_n-D

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Interpolates a static Table from a PreLookup [k, f] pair. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Lookup Tables | 
| Type | <code>Interpolation_n-D</code> | 
| Label | Interpolation Using Prelookup | 

  

<b>Description</b> 

Interpolates the static <code>Table</code> using the index/fraction pair produced by a <code>PreLookup</code> block. Input port 0 is the 2-element vector <code>[k, f]</code>; the output is <code>tbl[k] + f * (tbl[k+1] - tbl[k])</code>, i.e. linear interpolation at the shared interval. k is clamped to a valid table index. Sharing one <code>PreLookup</code> across several of these blocks avoids repeating the interval search per table. 

Native runtime (the 2-vector input is a follow-up for code generation). 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=40 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=90, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Table</code> | [0 1 4 9 16] | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Interpolation\_n-D | 
| Family | Lookup Tables | 
| Rendered size | 90 x 80 | 
| Phases | ALGEBRAIC | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- ALGEBRAIC: out = tbl[k] + f \* (tbl[k+1] - tbl[k]). 

<b>Equation or Rule</b> 
$$y = t_k + f\,(t_{k+1} - t_k)$$
 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/Interpolation_n-D.cpp`


## 💡 Example

See the PreLookup example, which wires PreLookup into this block.

```matlab
% See the PreLookup example for a complete PreLookup -> Interpolation_n-D wiring.
```


## 🔗 See also

[PreLookup](../../nflow_blocks/lookup/PreLookup.md), [Lookup_n-D](../../nflow_blocks/lookup/Lookup_n-D.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

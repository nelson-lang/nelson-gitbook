# Logic


<p align="center">
<img src="Logic.svg" width="72"/>
</p>
Configurable logical AND/OR/NAND/NOR/XOR/NXOR/NOT of the inputs.

## 📝 Syntax

- Block type: Logic

## 📥 Input argument

- input ports - 2 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Configurable logical AND/OR/NAND/NOR/XOR/NXOR/NOT of the inputs. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Logic / Bit Operations | 
| Type | <code>Logic</code> | 
| Label | Logical Operator | 

  

<b>Description</b> 

A single dispatchable logical block: <code>Operator</code> selects AND, OR, NAND, NOR, XOR, NXOR or NOT. It reduces the N inputs element-wise (a nonzero input is true): XOR is true when an odd number of inputs are true, NXOR when an even number of inputs are true; NOT takes a single input and negates it. <code>Inputs</code> gives the number of input ports (NOT has one). A NaN input is false. 

Any other value of <code>Operator</code> is refused before a simulation, before a code generation and by NFlow.validate, with an error that names the expected value (see block\_names). 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=26 | 
| Port\_2 | Numeric signal read by the block. | left | x=0, y=54 | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Operator</code> | AND | 
| <code>Inputs</code> | 2 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | Logic | 
| Family | Logic / Bit Operations | 
| Rendered size | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- ALGEBRAIC: reduce the N boolean inputs with the chosen operator; the output is Boolean (0/1). 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/Logic.cpp`


## 💡 Example

NAND of two constants: NAND(1, 1) = 0.

```matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','g','type','Logic','inputs',2,'outputs',1,'params',struct('Operator','NAND')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','a','to','g','fromIndex',0,'toIndex',0), struct('from','b','to','g','fromIndex',0,'toIndex',1), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[BitwiseOperator](../../nflow_blocks/logic/BitwiseOperator.md), [CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [RelationalOperator](../../nflow_blocks/logic/RelationalOperator.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | replaces the former single-operator logic blocks (see block_names); Inputs parameter; parameter values of the de facto standard (NXOR) |

<!--
## 👤 Author

Allan CORNET
-->

# MinMax


<p align="center">
<img src="MinMax.svg" width="192"/>
</p>
Minimum or maximum of the inputs, or of the elements of one input.

## 📝 Syntax

- Block type: MinMax

## 📥 Input argument

- input ports - Inputs input port(s) (1 by default).

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Minimum or maximum of the inputs, or of the elements of one input. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Math blocks | 
| Type | <code>MinMax</code> | 
| Label | MinMax | 

  

<b>Description</b> 

<code>Function</code> selects <code>min</code> or <code>max</code>. <code>Inputs</code> gives the number of input ports. With one input, the block outputs the minimum or maximum of the elements of that input (a scalar). With two or more inputs, it works element-wise, with scalar expansion: each output element is the minimum or maximum of the matching input elements. 

Integer signals, int64 and uint64 included, are compared exactly. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 ... Port\_N | Numeric signals read by the block (N = Inputs). | left | evenly spaced | 

 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Minimum or maximum. | right | x=80, y=40 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>Function</code> | min | 
| <code>Inputs</code> | 1 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | MinMax | 
| Family | Math blocks | 
| Rendered size | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Internal state or history | no | 
| Signal data type | double, single and integer types | 

 

<b>Algorithms</b> 

- ALGEBRAIC: one input, reduce its elements with min or max; several inputs, fold them element-wise. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/MinMax.cpp`


## 💡 Example

Maximum of two constants, and minimum of the elements of a vector.

```matlab
d.blocks={ struct('id','a','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','b','type','Constant','inputs',0,'outputs',1,'params',struct('Value',-3)), struct('id','m','type','MinMax','inputs',2,'outputs',1,'params',struct('Function','max','Inputs','2')), struct('id','v','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[4 -1 7])), struct('id','r','type','MinMax','inputs',1,'outputs',1,'params',struct('Function','min','Inputs','1')), struct('id','w1','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_max','SaveFormat','Array')), struct('id','w2','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y_min','SaveFormat','Array')) };
d.connections={ struct('from','a','to','m','fromIndex',0,'toIndex',0), struct('from','b','to','m','fromIndex',0,'toIndex',1), struct('from','v','to','r','fromIndex',0,'toIndex',0), struct('from','m','to','w1','fromIndex',0,'toIndex',0), struct('from','r','to','w2','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[Sum](../../nflow_blocks/math/Sum.md), [Product](../../nflow_blocks/math/Product.md), [Saturate](../../nflow_blocks/nonlinear/Saturate.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | replaces the former minimum and maximum blocks (see block_names); Function and Inputs parameters, reduction over the elements of one input |

<!--
## 👤 Author

Allan CORNET
-->

# DataStoreMemory


<p align="center">
<img src="DataStoreMemory.svg" width="72"/>
</p>
Declares a named memory shared without wires in its level and the levels below (initial value).

## 📝 Syntax

- Block type: DataStoreMemory

## 📥 Input argument

- input ports - No input ports (this block has none).

## 📤 Output argument

- output ports - No output ports (this block has none).

## 📄 Description


Declares a named memory shared without wires in its level and the levels below (initial value). 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utility | 
| Type | <code>DataStoreMemory</code> | 
| Label | Data Store Memory | 

  

<b>Description</b> 

Declares a named memory (<code>DataStoreName</code>) with an <code>InitialValue</code>, without any wire. The memory is written by <code>DataStoreWrite</code> and read by <code>DataStoreRead</code> blocks referencing the same name. 

Scope: a memory is visible in the level (model or subsystem) where it is placed and in all the levels below it. A <code>DataStoreRead</code> or <code>DataStoreWrite</code> uses the nearest memory of its name up its hierarchy, so a memory declared in a subsystem hides a memory of the same name declared above it. Two memories of the same name in the same level are an error (<code>dataStoreDuplicate</code>). 

<code>InitialValue</code> is a number or a vector: its number of elements sets the width of the store, and of every read and write of it. A value that is not a number or a list of numbers is an error. 

Every write of a store runs before every read of it in the same step, so a read returns the value written in that step. 

<b>Ports</b> 

This block has no input ports. 

This block has no output ports. 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>DataStoreName</code> | A | 
| <code>InitialValue</code> | 0 | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | DataStoreMemory | 
| Family | Utility | 
| Rendered size | 70 x 60 | 
| Phases | INIT | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT: store[memory] = InitialValue (scalar or vector). The block has no ports. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. Each memory becomes a state field <code>ds_<name></code>; a memory declared in a subsystem gets the path of its subsystem in the field name (for example <code>ds_M_sub</code>), and a vector memory gets one field per element (<code>ds_V__e0</code>, <code>ds_V__e1</code>, ...). 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/dataStore.cpp`


## 💡 Example

Declare memory 'M', write a ramp into it and read it back in the same step.

```matlab
d.blocks={ struct('id','mem','type','DataStoreMemory','inputs',0,'outputs',0,'params',struct('DataStoreName','M','InitialValue',0)), struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','wr','type','DataStoreWrite','inputs',1,'outputs',0,'params',struct('DataStoreName','M')), struct('id','rd','type','DataStoreRead','inputs',0,'outputs',1,'params',struct('DataStoreName','M')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','wr','fromIndex',0,'toIndex',0), struct('from','rd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 See also

[DataStoreWrite](../../nflow_blocks/utility/DataStoreWrite.md), [DataStoreRead](../../nflow_blocks/utility/DataStoreRead.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | scope per level (nearest memory up the hierarchy), duplicate name error, vector stores |

<!--
## 👤 Author

Allan CORNET
-->

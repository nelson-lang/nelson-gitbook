# DataStoreWrite


<p align="center">
<img src="DataStoreWrite.svg" width="72"/>
</p>
Writes its input to the named data store.

## 📝 Syntax

- Block type: DataStoreWrite

## 📥 Input argument

- input ports - 1 input port(s) declared.

## 📤 Output argument

- output ports - No output ports (this block has none).

## 📄 Description


Writes its input to the named data store. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utility | 
| Type | <code>DataStoreWrite</code> | 
| Label | Data Store Write | 

  

<b>Description</b> 

Writes the input value to the memory <code>DataStoreName</code>: the nearest <code>DataStoreMemory</code> of that name in the level of the block or in a level above it. No memory found is an error (<code>dataStoreNotFound</code>). The input replaces the whole store and must have its width; another width is an error at initialization (<code>dataStoreWidth</code>). 

Every write of the store runs before every read of it in the same step, so a <code>DataStoreRead</code> returns the value written in that step. One input, no output. 

<b>Ports</b> 

<b>Input(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal read by the block. | left | x=0, y=30 | 

 

This block has no output ports. 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>DataStoreName</code> | A | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | DataStoreWrite | 
| Family | Utility | 
| Rendered size | 70 x 60 | 
| Phases | INIT, ALGEBRAIC | 
| Internal state or history | yes | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- INIT: checks the input width against the store. 
- ALGEBRAIC: store[memory] = u, before every read of that store. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust (writes the state field of its memory). 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/dataStore.cpp`


## 💡 Example

See the DataStoreMemory example, which wires a ramp through a Write.

```matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
```


## 🔗 See also

[DataStoreMemory](../../nflow_blocks/utility/DataStoreMemory.md), [DataStoreRead](../../nflow_blocks/utility/DataStoreRead.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | nearest memory up the hierarchy, no memory found and width mismatch are errors, vector stores |

<!--
## 👤 Author

Allan CORNET
-->

# DataStoreRead


<p align="center">
<img src="DataStoreRead.svg" width="72"/>
</p>
Outputs the value of the named data store.

## 📝 Syntax

- Block type: DataStoreRead

## 📥 Input argument

- input ports - No input ports (this block has none).

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Outputs the value of the named data store. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utility | 
| Type | <code>DataStoreRead</code> | 
| Label | Data Store Read | 

  

<b>Description</b> 

Outputs the current value of the memory <code>DataStoreName</code>: the nearest <code>DataStoreMemory</code> of that name in the level of the block or in a level above it. No memory found is an error (<code>dataStoreNotFound</code>). The output has the width of the memory (scalar or vector). 

Every write of the store runs before every read of it in the same step, so the read returns the value written in that step. No input, one output. 

<b>Ports</b> 

This block has no input ports. 

<b>Output(s)</b> 

| Port | Role | Side | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Numeric signal produced by the block. | right | x=70, y=30 | 

 

<b>Parameters</b> 

| Parameter | Default value | 
| --- | --- | 
| <code>DataStoreName</code> | A | 

 

<b>Block Characteristics</b> 

| Field | Value |
| --- | --- |
| Block type | DataStoreRead | 
| Family | Utility | 
| Rendered size | 70 x 60 | 
| Phases | ALGEBRAIC | 
| Internal state or history | no | 
| Signal data type | double numeric values | 

 

<b>Algorithms</b> 

- ALGEBRAIC: out = store[memory], after every write of that store. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust (reads the state field of its memory). 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/dataStore.cpp`


## 💡 Example

See the DataStoreMemory example, which reads 'M' back to a scope.

```matlab
% See the DataStoreMemory example for a complete Memory/Write/Read wiring.
```


## 🔗 See also

[DataStoreMemory](../../nflow_blocks/utility/DataStoreMemory.md), [DataStoreWrite](../../nflow_blocks/utility/DataStoreWrite.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | nearest memory up the hierarchy, no memory found is an error, vector stores |

<!--
## 👤 Author

Allan CORNET
-->

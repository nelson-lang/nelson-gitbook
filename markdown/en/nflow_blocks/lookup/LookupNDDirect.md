# LookupNDDirect

Direct (n-D) lookup table without interpolation.

## 📝 Syntax

- Block type: LookupNDDirect

## 📥 Input argument

- input ports - 2 input port(s) declared.

## 📤 Output argument

- output ports - 1 output port(s) declared.

## 📄 Description


Direct (n-D) lookup table without interpolation. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Lookup Tables | 
| Type | <code>LookupNDDirect</code> | 
| Label | Direct Lookup Table (n-D) | 

 

<b>Description</b> 

N integer index inputs select one element of a static column-major Table (Element mode). Per-dimension sizes come from TableDimensions; each index is rounded and clamped (zero-based). 

This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block. 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/LookupNDDirect.cpp`



## 🔗 See also

[Lookup_n-D](../../nflow_blocks/lookup/Lookup_n-D.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

# Assertion


<p align="center">
<img src="Assertion.svg" width="72"/>
</p>
Checks that its input is nonzero at every step.

## 📝 Syntax

- Block type: Assertion

## 📥 Input argument

- u - Signal to check (scalar or vector, numeric or boolean).

## 📤 Output argument

- output ports - No output ports (this block has none).

## 📄 Description


Checks that its input is nonzero at every step. 

| Field | Value |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Sink blocks | 
| Type | <code>Assertion</code> | 
| Label | Assertion | 

  

<b>Description</b> 

After each major step the block checks every element of its input. A zero element is a failed assertion, reported with the block and the time of the step. 

With StopWhenAssertionFail on (default), the run stops at that step and sim raises an error naming the block and the time. With it off, the run goes on and sim issues a warning (one per block, for the first failure). 

The generated code sets the flag nflow\_assertion\_failed of the state, and with StopWhenAssertionFail on also nflow\_stop\_requested, which ends the generated main loop. 

<b>Parameters</b> 

| Parameter | Default value | Description | 
| --- | --- | --- | 
| <code>Enabled</code> | on | off: the block checks nothing. | 
| <code>StopWhenAssertionFail</code> | on | on: a failed assertion stops the run with an error; off: a warning. | 
| <code>AssertionFailFcn</code> | (empty) | Not supported: a nonempty callback is an error. | 
| <code>SampleTime</code> | -1 | Only -1 (inherited) is supported. | 

 

<b>Algorithms</b> 

- AFTER\_STEP: if Enabled and any(u == 0), the assertion fails at time t. 

<b>Extended Capabilities</b> 

Code generation: supported for C and Rust. 

<b>Implementation Sources</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Assertion.cpp`



## 🔗 See also

[Stop](../../nflow_blocks/sink/Stop.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

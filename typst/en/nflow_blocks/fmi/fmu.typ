#import "../nelson_help.typ": *

= fmu <nflow_blocks:fmi.fmu>


#block-icon(image("fmu.svg"))

Runs a co-simulation FMU inside an NFlow diagram.

== Syntax

- #raw("Block type: fmu");

== Description

The WebAssembly browser version supports FMI 3.0 Co-Simulation components packaged under binaries\/wasm32-wasip2, including numeric and Boolean vector ports. Use Browse FMU to upload an archive. The bundled reference demos include both native and Wasm binaries.

 The #strong[FMU (CS)]; block loads the archive selected by #strong[path]; and advances its co-simulation instance with the NFlow simulation.

 After import, the block ports and parameters follow the variables exposed by the FMU model description.

 #strong[SampleTime]; is the communication step of the block: the FMU advances by this step at each of its sample hits and holds its outputs in between. The default, #strong[-1];, inherits the base step of the model. A sample time must be an integer multiple of the base step and is supported on top-level FMU blocks. #strong[parameterValues]; maps parameter names of the FMU to the values set before its initialization.

 #strong[Initialization.]; The FMUs of the model are initialized together: each stays in initialization mode while the values of its connected inputs are exchanged, so that a chain of components starts with consistent values at the start time; then every FMU leaves initialization mode before its first step. The exchange is repeated until the FMU outputs change by at most #strong[couplingTol];, or #strong[couplingMaxIter]; times (model settings).

 #strong[parameterSources]; lists calculated-parameter links, each a struct with the fields #strong[parameter]; (a parameter of this FMU), #strong[block]; (the id of another FMU block of the same model level) and #strong[variable]; (a variable of that FMU, typically a calculated parameter). During initialization the parameter takes the value of the variable, so a value the source computes from its own parameters is passed on. NFlow.ssp.import writes these links for SSP parameter connections between components.

 #strong[outputDataTypes]; gives the signal type of each output port: #strong['int64']; or #strong['uint64']; make the port an exact 64-bit integer signal that carries the Int64 \/ UInt64 value of the FMU without rounding (values beyond 2^53 included); any other value keeps a double port. Int64 and UInt64 inputs receive the exact value of an int64 \/ uint64 signal. NFlow.fmi.toBlock, the FMU inspection of the editor and NFlow.ssp.import fill #strong[outputDataTypes]; from the model description (FMI 3.0).

 String variables (FMI 2.0 and 3.0) and Binary variables (FMI 3.0) that are inputs or outputs become string ports. A string output needs #strong['string']; in #strong[outputDataTypes];; a Binary value travels as lowercase hexadecimal text (two digits per byte). A string input needs a string signal (see the String blocks); an unconnected one receives the empty string.

 #strong[Clocks (FMI 3.0).]; A periodic input clock (interval constant, fixed, calculated, tunable, changing or countdown) has no port: the block ticks it from its interval, starting at the start time plus its shift. When the FMU accepts communication steps of variable size (#strong[canHandleVariableCommunicationStepSize];), a communication step that contains ticks is split at each of them, so every clock ticks at its own time; otherwise a clock ticks at the first communication point at or after its due time, and the communication step should divide the clock interval. A triggered input clock is an input port that ticks on a rising edge of its signal (from zero or less to more than zero; the first sample only sets the reference level). An output clock is an output port that is 1 over the communication step it ticked in and 0 otherwise. The inputs of a clock are written when it ticks and its outputs are read then, and hold their value until the next tick; this holds for String and Binary variables too, which are only exchanged in Event Mode. With Co-Simulation the clocks tick in Event Mode at the communication points.

 #strong[interfaceType]; chooses the FMU interface: #strong['coSimulation']; (default) or #strong['scheduledExecution']; (FMI 3.0). With Scheduled Execution the FMU has no step function: at each communication step the block activates the model partition of each clock that ticks, at the exact tick time and in time order. An FMU that provides only Scheduled Execution uses it; NFlow.fmi.toBlock, the FMU inspection of the editor and NFlow.ssp.import set #strong[interfaceType]; in that case.

 
== See also

#nlink(<nflow_fmi:NFlow.fmi.toBlock>)[NFlow.fmi.toBlock];.

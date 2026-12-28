#import "../nelson_help.typ": *

= fmuMe <nflow_blocks:fmi.fmuMe>


#block-icon(image("fmu.svg"))

Integrates a model-exchange FMU with the NFlow solver.

== Syntax

- #raw("Block type: fmuMe");

== Description

The WebAssembly browser version supports FMI 3.0 Model Exchange components packaged under binaries\/wasm32-wasip2. NFlow integrates their states and handles zero crossings and state reset events. The bundled reference demos include Wasm binaries.

 The #strong[FMU (ME)]; block loads the model-exchange archive selected by #strong[path];. NFlow evaluates its derivatives, zero crossings, and events while the selected NFlow solver integrates the continuous states.

 After import, ports and parameters follow the variables exposed by the FMU model description.

 #strong[Clocks (FMI 3.0).]; A periodic input clock has no port and ticks from its interval, starting at the start time plus its shift; a triggered input clock is an input port that ticks on a rising edge of its signal (from zero or less to more than zero); an output clock is an output port that is 1 over the major step it ticked in. Each input clock adds a zero-crossing surface after the event indicators of the FMU, so the solver stops at each tick and at each rising edge; their number is the #strong[numClockSurfaces]; parameter, which NFlow.fmi.toBlock, the FMU inspection of the editor and NFlow.ssp.import set (a block whose count does not match the FMU is refused). The clocks tick in Event Mode: the clocked inputs are written then, the output clocks and the clocked outputs are read then and hold their value until the next tick, and the discrete states are updated. A clock due at the start time ticks at the initial event: the signals at the start time are computed first, so the clocked inputs are known, then the clock ticks before the first output point is recorded, and the blocks downstream of the FMU see the tick at the start time. An FMU without continuous states runs too: the variable-step solver then integrates a placeholder state and still stops at each tick and at each rising edge.

 
== See also

#nlink(<nflow_fmi:NFlow.fmi.toBlock>)[NFlow.fmi.toBlock];.

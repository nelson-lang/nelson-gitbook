#import "../nelson_help.typ": *

= Assertion <nflow_blocks:sink.Assertion>


#block-icon(image("Assertion.svg"))

Checks that its input is nonzero at every step.

== Syntax

- #raw("Block type: Assertion");

== Input argument

/ u: Signal to check (scalar or vector, numeric or boolean).

== Output argument

/ output ports: No output ports (this block has none).

== Description

Checks that its input is nonzero at every step.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Sink blocks], 
  [Type], [#raw("Assertion");], 
  [Label], [Assertion], 
)
  #strong[Description];

 After each major step the block checks every element of its input. A zero element is a failed assertion, reported with the block and the time of the step.

 With StopWhenAssertionFail on (default), the run stops at that step and sim raises an error naming the block and the time. With it off, the run goes on and sim issues a warning (one per block, for the first failure).

 The generated code sets the flag nflow\_assertion\_failed of the state, and with StopWhenAssertionFail on also nflow\_stop\_requested, which ends the generated main loop.

 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("Enabled");], [on], [off: the block checks nothing.], 
  [#raw("StopWhenAssertionFail");], [on], [on: a failed assertion stops the run with an error; off: a warning.], 
  [#raw("AssertionFailFcn");], [(empty)], [Not supported: a nonempty callback is an error.], 
  [#raw("SampleTime");], [-1], [Only -1 (inherited) is supported.], 
)
 #strong[Algorithms];

 

- AFTER\_STEP: if Enabled and any(u \=\= 0), the assertion fails at time t. #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/sink/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/sink/Assertion.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:sink.Stop>)[Stop];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

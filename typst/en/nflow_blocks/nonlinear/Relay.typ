#import "../nelson_help.typ": *

= Relay <nflow_blocks:nonlinear.Relay>


#block-icon(image("Relay.svg"))

Relay: latching two-threshold switch (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).

== Syntax

- #raw("Block type: Relay");

== Input argument

/ input ports: 1 input port(s) declared.

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Relay: a latching switch with two thresholds (hysteresis).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Nonlinear], 
  [Type], [#raw("Relay");], 
  [Label], [Relay], 
)
  #strong[Description];

 The output latches: it switches to #raw("OnOutputValue"); when the input u is greater than or equal to #raw("OnSwitchValue");, to #raw("OffOutputValue"); when u is less than or equal to #raw("OffSwitchValue");, and holds its previous value in between. It starts off (#raw("OffOutputValue");). This two-threshold behaviour is the classic relay with hysteresis. Stateful (latched output).

 #strong[Ports];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Control input compared against the thresholds.], [left], [x\=0, y\=40], 
)
 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Latched relay output (OnOutputValue or OffOutputValue).], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("OnSwitchValue");], [eps], 
  [#raw("OffSwitchValue");], [eps], 
  [#raw("OnOutputValue");], [1], 
  [#raw("OffOutputValue");], [0], 
)
 The parameters are expressions (#raw("eps"); is resolved). #raw("OnSwitchValue"); must be greater than or equal to #raw("OffSwitchValue");, otherwise the block is refused with an error. The former parameter names are refused with an error that names the new one (see block\_names).

 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Relay], 
  [Family], [Nonlinear], 
  [Rendered size], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Internal state or history], [yes (latched output)], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- INIT: start off, at OffOutputValue.
- OUTPUT: emit the latched value.
- UPDATE: switch to OnOutputValue when u \>\= OnSwitchValue, to OffOutputValue when u \<\= OffSwitchValue, otherwise hold. #strong[Equation or Rule];

 #latex("y \\leftarrow \\begin{cases} \\mathrm{OnOutputValue} & u \\ge \\mathrm{OnSwitchValue} \\\\ \\mathrm{OffOutputValue} & u \\le \\mathrm{OffSwitchValue} \\\\ y & \\text{otherwise} \\end{cases}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/nonlinear/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Relay.cpp", title: "Runtime")


== Example

Relay driven by a sine crossing both thresholds.

``````matlab
d.format='nflow-3';
d.blocks={ struct('id','s','type','Sin','inputs',0,'outputs',1,'params',struct('Amplitude',2,'Frequency',2*pi)), struct('id','r','type','Relay','inputs',1,'outputs',1,'params',struct('OnSwitchValue',1,'OffSwitchValue',-1,'OnOutputValue',1,'OffOutputValue',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','r','fromIndex',0,'toIndex',0), struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.02; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];, #nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [parameters OnSwitchValue, OffSwitchValue, OnOutputValue and OffOutputValue of the de facto standard],
)

// Author: Allan CORNET

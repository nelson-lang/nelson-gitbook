#import "../nelson_help.typ": *

= DiscretePulseGenerator <nflow_blocks:source.DiscretePulseGenerator>


#block-icon(image("DiscretePulseGenerator.svg"))

Pulse Generator: a periodic pulse train (Amplitude, Period, Width, StartTime, Offset).

== Syntax

- #raw("Block type: DiscretePulseGenerator");

== Input argument

/ input ports: No input ports (this block has none).

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Pulse Generator: a periodic pulse train.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source], 
  [Type], [#raw("DiscretePulseGenerator");], 
  [Label], [Pulse Generator], 
)
  #strong[Description];

 A periodic pulse train with no input. Starting at #raw("StartTime");, the output is #raw("Offset + Amplitude"); during the first #raw("Width"); percent of each #raw("Period");, and #raw("Offset"); otherwise. Stateless (a pure function of time).

 As the de facto standard block, #raw("PulseType"); selects the mode. #raw("'Time based'"); (the default): #raw("Period"); and #raw("PhaseDelay"); are in seconds and #raw("Width"); is a percentage of the period; the pulses start at #raw("StartTime + PhaseDelay"); (#raw("StartTime"); is the historical NFlow name of the delay). With a positive #raw("SampleTime");, the train is evaluated at the last sample hit and held between the hits (0 or -1: continuous; inf: sampled once). #raw("'Sample based'");: #raw("Period");, #raw("Width"); and #raw("PhaseDelay"); count samples of the sample clock (one sample every #raw("SampleTime");, or every model step when it is 0 or -1): the output is #raw("Offset + Amplitude"); for the sample indices k \>\= PhaseDelay with mod(k - PhaseDelay, Period) \< Width. #raw("StartTime"); must stay 0 in this mode.

 #strong[Ports];

 This block has no input ports.

 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 2,
  table.header([Parameter], [Default value], ),
  [#raw("Amplitude");], [1], 
  [#raw("Period");], [1], 
  [#raw("Width");], [50], 
  [#raw("StartTime");], [0], 
  [#raw("Offset");], [0], 
  [#raw("PulseType");], ['Time based'], 
  [#raw("PhaseDelay");], [0], 
  [#raw("SampleTime");], [0], 
)
 #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [DiscretePulseGenerator], 
  [Family], [Source], 
  [Rendered size], [80 x 80], 
  [Phases], [OUTPUT], 
  [Internal state or history], [no], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- OUTPUT: evaluates the pulse train at the current time (time based) or at the current sample index (sample based).
- A PulseType other than 'Time based' or 'Sample based', or a nonzero StartTime with 'Sample based', stops the run with an error. #strong[Equation or Rule];

 #latex("y(t) = \\text{Offset} + \\begin{cases} A & \\bmod(t-t_0, T) < \\frac{W}{100} T \\\\ 0 & \\text{otherwise} \\end{cases}"); #latex("y_k = \\text{Offset} + \\begin{cases} A & k \\ge D \\text{ and } \\bmod(k-D, T) < W \\\\ 0 & \\text{otherwise} \\end{cases}"); #strong[Extended Capabilities];

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/periodic.cpp", title: "Runtime")


== Example

Generate a pulse train (amplitude 1, period 1, 50% duty).

``````matlab
d.blocks={ struct('id','p','type','DiscretePulseGenerator','inputs',0,'outputs',1,'params',struct('Amplitude',1,'Period',1,'Width',50,'StartTime',0,'Offset',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','p','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.05; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
``````


== See also

#nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator];, #nlink(<nflow_blocks:source.Step>)[Step];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [PulseType ('Sample based'), PhaseDelay and SampleTime.],
)

// Author: Allan CORNET

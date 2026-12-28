#import "../nelson_help.typ": *

= Sin <nflow_blocks:source.Sin>


#block-icon(image("Sin.svg"))

Generates a sinusoidal signal.

== Syntax

- #raw("Block type: Sin");

== Output argument

/ output ports: 1 output port(s) declared.

== Description

Generates a sinusoidal signal.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Library], [Source blocks], 
  [Type], [#raw("Sin");], 
  [Label], [Sine], 
)
  #strong[Description];

 Sinusoidal source with amplitude, frequency and phase. The Frequency is an angular frequency in rad\/s and the Phase is in rad: a wave of f Hz takes a Frequency of 2\*pi\*f.

 As the de facto standard block, SineType 'Time based' (the default) gives Amplitude\*sin(Frequency\*t + Phase) + Bias; with a positive SampleTime, t is the last sample hit and the output is held between the hits. SineType 'Sample based' gives Amplitude\*sin(2\*pi\*(k + Offset)\/Samples) + Bias, where k is the index of the sample hit (one sample every SampleTime, or every model step when SampleTime is 0 or -1). The block has no state: the sample clock is computed from the time, so a sampled sine keeps its rate inside a subsystem.

 #strong[Ports];

 #strong[Input(s)];

 This block declares no input ports.

 #strong[Output(s)];

 

#table(
  columns: 4,
  table.header([Port], [Role], [Side], [Position], ),
  [Port\_1], [Numeric signal produced by the block.], [right], [x\=80, y\=40], 
)
 #strong[Parameters];

 

#table(
  columns: 3,
  table.header([Parameter], [Default value], [Description], ),
  [#raw("Amplitude");], [1], [Peak amplitude of the wave.], 
  [#raw("Frequency");], [1], [Angular frequency, in rad\/s.], 
  [#raw("Phase");], [0], [Phase at t \= 0, in rad.], 
  [#raw("Bias");], [0], [Value added to the output.], 
  [#raw("SineType");], ['Time based'], ['Time based': the sine of the time; 'Sample based': the sine of the sample index.], 
  [#raw("Samples");], [10], [Sample based: number of samples per period.], 
  [#raw("Offset");], [0], [Sample based: offset of the sample index, in samples.], 
  [#raw("SampleTime");], [0], [Time based: 0 (or -1) continuous, a positive period samples the wave and holds it, inf samples it once. Sample based: the period of the samples (0 or -1: the model step).], 
)
 #strong[Inspector Keys];

 These serialized keys are exposed by the block inspector.

 

- #raw("Amplitude");
- #raw("Frequency");
- #raw("Phase");
- #raw("Bias");
- #raw("SineType");
- #raw("Samples");
- #raw("Offset");
- #raw("SampleTime"); #strong[Block Characteristics];

 

#table(
  columns: 2,
  [Block type], [Sin], 
  [Family], [Source blocks], 
  [Rendered size], [80 x 80], 
  [Phases], [OUTPUT], 
  [Direct feedthrough], [see Algorithms], 
  [Internal state or history], [not observed in the documented runtime], 
  [Signal data type], [double numeric values], 
)
 #strong[Algorithms];

 

- OUTPUT block with no inputs.
- Uses Amplitude, Frequency (rad\/s), Phase (rad), Bias and the simulation time, or the sample index in the sample-based mode.
- A SineType other than 'Time based' or 'Sample based', or a Samples that is not positive, stops the run with an error. #strong[Equation or Rule];

 #latex("y = Amplitude\\,\\sin(Frequency\\,t + Phase) + Bias"); #latex("y_k = Amplitude\\,\\sin\\left(2\\pi\\,\\frac{k + Offset}{Samples}\\right) + Bias"); #strong[Extended Capabilities];

 This page describes the native runtime behavior observed in the module C++ sources. Declared phases indicate when the simulation engine calls the block.

 Code generation: supported for C and Rust.

 #strong[Implementation Sources];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Sin.cpp", title: "Runtime")


== See also

#nlink(<nflow_blocks:source.chirp>)[chirp];, #nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber];, #nlink(<nflow_blocks:source.Clock>)[Clock];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Frequency in rad\/s (nflow-3).],
  [2.0.0], [Bias, SineType ('Sample based': Samples, Offset) and SampleTime.],
)

// Author: Allan CORNET

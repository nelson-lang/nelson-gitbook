#import "nelson_help.typ": *

= block\_names <nflow_blocks:block_names>

Correspondence between the former and the current block type names.

== Description

Block types follow the names of the de facto standard: the #strong[BlockType]; of a built-in block, or the mask type without spaces of a library block. Dashboard blocks take the name of their help page. Blocks specific to NFlow keep their name.

 There is no alias: a former name is an unknown block type. #strong[add\_block];, #strong[sim]; and #strong[NFlow.validate]; report the new name. Models of the repository were converted with the NFlow upgrade tool.

 Several former types that share one block type were merged: the parameter given in the table selects the former behavior.

 The former label blocks were replaced by the From and Goto blocks; the ports of a diagram level are Inport and Outport blocks, numbered by their Port parameter.

 

#table(
  columns: 3,
  table.header([Former name], [Current name], [Parameters], ),
  [#raw("abs");], [#nlink(<nflow_blocks:math.Abs>)[Abs];], [renamed], 
  [#raw("and");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'AND'"); (merged)], 
  [#raw("assignment");], [#nlink(<nflow_blocks:utility.Assignment>)[Assignment];], [renamed], 
  [#raw("atan2");], [#nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];], [#raw("Function = 'atan2'"); (merged)], 
  [#raw("backlash");], [#nlink(<nflow_blocks:nonlinear.Backlash>)[Backlash];], [renamed], 
  [#raw("bias");], [#nlink(<nflow_blocks:math.Bias>)[Bias];], [renamed], 
  [#raw("bitClear");], [#nlink(<nflow_blocks:logic.BitClear>)[BitClear];], [renamed], 
  [#raw("bitSet");], [#nlink(<nflow_blocks:logic.BitSet>)[BitSet];], [renamed], 
  [#raw("bitwiseOperator");], [#nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator];], [renamed], 
  [#raw("busAssignment");], [#nlink(<nflow_blocks:utility.BusAssignment>)[BusAssignment];], [renamed], 
  [#raw("busCreator");], [#nlink(<nflow_blocks:utility.BusCreator>)[BusCreator];], [renamed], 
  [#raw("busSelector");], [#nlink(<nflow_blocks:utility.BusSelector>)[BusSelector];], [renamed], 
  [#raw("clock");], [#nlink(<nflow_blocks:source.Clock>)[Clock];], [renamed], 
  [#raw("combinatorialLogic");], [#nlink(<nflow_blocks:logic.CombinatorialLogic>)[CombinatorialLogic];], [renamed], 
  [#raw("compareToConstant");], [#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];], [renamed], 
  [#raw("compareToZero");], [#nlink(<nflow_blocks:logic.CompareToZero>)[CompareToZero];], [renamed], 
  [#raw("complexToMagnitudeAngle");], [#nlink(<nflow_blocks:math.ComplexToMagnitudeAngle>)[ComplexToMagnitudeAngle];], [renamed], 
  [#raw("complexToRealImag");], [#nlink(<nflow_blocks:math.ComplexToRealImag>)[ComplexToRealImag];], [renamed], 
  [#raw("concatenate");], [#nlink(<nflow_blocks:utility.Concatenate>)[Concatenate];], [renamed], 
  [#raw("conjugate");], [#nlink(<nflow_blocks:math.Math>)[Math];], [#raw("Function = 'conj'"); (merged)], 
  [#raw("constant");], [#nlink(<nflow_blocks:source.Constant>)[Constant];], [renamed], 
  [#raw("convert");], [#nlink(<nflow_blocks:utility.DataTypeConversion>)[DataTypeConversion];], [renamed], 
  [#raw("coulombViscousFriction");], [#nlink(<nflow_blocks:nonlinear.CoulombicandViscousFriction>)[CoulombicandViscousFriction];], [renamed], 
  [#raw("counterFreeRunning");], [#nlink(<nflow_blocks:source.CounterFree-Running>)[CounterFree-Running];], [renamed], 
  [#raw("counterLimited");], [#nlink(<nflow_blocks:source.CounterLimited>)[CounterLimited];], [renamed], 
  [#raw("dashboardCallbackButton");], [#nlink(<nflow_blocks:dashboard.CallbackButton>)[CallbackButton];], [renamed], 
  [#raw("dashboardCheckBox");], [#nlink(<nflow_blocks:dashboard.CheckBox>)[CheckBox];], [renamed], 
  [#raw("dashboardComboBox");], [#nlink(<nflow_blocks:dashboard.ComboBox>)[ComboBox];], [renamed], 
  [#raw("dashboardDisplay");], [#nlink(<nflow_blocks:dashboard.DashboardDisplay>)[DashboardDisplay];], [renamed], 
  [#raw("dashboardEdit");], [#nlink(<nflow_blocks:dashboard.Edit>)[Edit];], [renamed], 
  [#raw("dashboardGauge");], [#nlink(<nflow_blocks:dashboard.Gauge>)[Gauge];], [renamed], 
  [#raw("dashboardHalfGauge");], [#nlink(<nflow_blocks:dashboard.HalfGauge>)[HalfGauge];], [renamed], 
  [#raw("dashboardKnob");], [#nlink(<nflow_blocks:dashboard.Knob>)[Knob];], [renamed], 
  [#raw("dashboardLamp");], [#nlink(<nflow_blocks:dashboard.Lamp>)[Lamp];], [renamed], 
  [#raw("dashboardLinearGauge");], [#nlink(<nflow_blocks:dashboard.LinearGauge>)[LinearGauge];], [renamed], 
  [#raw("dashboardMultiStateImage");], [#nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage];], [renamed], 
  [#raw("dashboardPushButton");], [#nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];], [renamed], 
  [#raw("dashboardQuarterGauge");], [#nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];], [renamed], 
  [#raw("dashboardRadioButton");], [#nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton];], [renamed], 
  [#raw("dashboardRockerSwitch");], [#nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch];], [renamed], 
  [#raw("dashboardRotarySwitch");], [#nlink(<nflow_blocks:dashboard.RotarySwitch>)[RotarySwitch];], [renamed], 
  [#raw("dashboardScope");], [#nlink(<nflow_blocks:dashboard.DashboardScope>)[DashboardScope];], [renamed], 
  [#raw("dashboardSlider");], [#nlink(<nflow_blocks:dashboard.Slider>)[Slider];], [renamed], 
  [#raw("dashboardSliderSwitch");], [#nlink(<nflow_blocks:dashboard.SliderSwitch>)[SliderSwitch];], [renamed], 
  [#raw("dashboardToggleSwitch");], [#nlink(<nflow_blocks:dashboard.ToggleSwitch>)[ToggleSwitch];], [renamed], 
  [#raw("dataStoreMemory");], [#nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];], [renamed], 
  [#raw("dataStoreRead");], [#nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead];], [renamed], 
  [#raw("dataStoreWrite");], [#nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite];], [renamed], 
  [#raw("ddelay");], [#nlink(<nflow_blocks:discrete.Delay>)[Delay];], [renamed], 
  [#raw("deadZone");], [#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];], [renamed], 
  [#raw("delay");], [#nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay];], [renamed], 
  [#raw("demux");], [#nlink(<nflow_blocks:utility.Demux>)[Demux];], [renamed], 
  [#raw("derivative");], [#nlink(<nflow_blocks:continuous.Derivative>)[Derivative];], [renamed], 
  [#raw("detectChange");], [#nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange];], [renamed], 
  [#raw("detectDecrease");], [#nlink(<nflow_blocks:discrete.DetectDecrease>)[DetectDecrease];], [renamed], 
  [#raw("detectIncrease");], [#nlink(<nflow_blocks:discrete.DetectIncrease>)[DetectIncrease];], [renamed], 
  [#raw("difference");], [#nlink(<nflow_blocks:discrete.Difference>)[Difference];], [renamed], 
  [#raw("directLookup");], [#nlink(<nflow_blocks:lookup.LookupNDDirect>)[LookupNDDirect];], [renamed], 
  [#raw("display");], [#nlink(<nflow_blocks:sink.Display>)[Display];], [renamed], 
  [#raw("divide");], [#nlink(<nflow_blocks:math.Product>)[Product];], [#raw("Inputs = '*/'"); (merged)], 
  [#raw("dotProduct");], [#nlink(<nflow_blocks:math.DotProduct>)[DotProduct];], [renamed], 
  [#raw("dstateSpace");], [#nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace];], [renamed], 
  [#raw("dtf");], [#nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];], [renamed], 
  [#raw("enumeratedConstant");], [#nlink(<nflow_blocks:source.EnumeratedConstant>)[EnumeratedConstant];], [renamed], 
  [#raw("expression");], [#nlink(<nflow_blocks:userdefined.Fcn>)[Fcn];], [renamed], 
  [#raw("extractBits");], [#nlink(<nflow_blocks:logic.ExtractBits>)[ExtractBits];], [renamed], 
  [#raw("fallingEdge");], [#nlink(<nflow_blocks:discrete.DetectFallNegative>)[DetectFallNegative];], [renamed], 
  [#raw("fileSink");], [#nlink(<nflow_blocks:sink.ToFile>)[ToFile];], [renamed], 
  [#raw("fileSource");], [#nlink(<nflow_blocks:source.FromFile>)[FromFile];], [renamed], 
  [#raw("fromWorkspace");], [#nlink(<nflow_blocks:source.FromWorkspace>)[FromWorkspace];], [renamed], 
  [#raw("functionCallGenerator");], [#nlink(<nflow_blocks:utility.Function-CallGenerator>)[Function-CallGenerator];], [renamed], 
  [#raw("gain");], [#nlink(<nflow_blocks:math.Gain>)[Gain];], [renamed], 
  [#raw("hitCrossing");], [#nlink(<nflow_blocks:nonlinear.HitCross>)[HitCross];], [renamed], 
  [#raw("hysteresis");], [#nlink(<nflow_blocks:nonlinear.Relay>)[Relay];], [renamed], 
  [#raw("if");], [#nlink(<nflow_blocks:logic.If>)[If];], [renamed], 
  [#raw("initialCondition");], [#nlink(<nflow_blocks:utility.InitialCondition>)[InitialCondition];], [renamed], 
  [#raw("integrator");], [#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];], [renamed], 
  [#raw("interpolationPrelookup");], [#nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D];], [renamed], 
  [#raw("intervalTest");], [#nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest];], [renamed], 
  [#raw("intervalTestDynamic");], [#nlink(<nflow_blocks:logic.IntervalTestDynamic>)[IntervalTestDynamic];], [renamed], 
  [#raw("labelSink");], [#nlink(<nflow_blocks:sink.Goto>)[Goto];], [replaced; a port of its level becomes #nlink(<nflow_blocks:sink.Outport>)[Outport];], 
  [#raw("labelSource");], [#nlink(<nflow_blocks:source.From>)[From];], [replaced; a port of its level becomes #nlink(<nflow_blocks:source.Inport>)[Inport];], 
  [#raw("logicalOperator");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [renamed], 
  [#raw("lookup1D");], [#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];], [#raw("NumberOfTableDimensions = '1'"); (merged)], 
  [#raw("lookup2D");], [#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];], [#raw("NumberOfTableDimensions = '2'"); (merged)], 
  [#raw("lookupDynamic");], [#nlink(<nflow_blocks:lookup.LookupTableDynamic>)[LookupTableDynamic];], [renamed], 
  [#raw("lookupND");], [#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];], [renamed], 
  [#raw("magnitudeAngleToComplex");], [#nlink(<nflow_blocks:math.MagnitudeAngleToComplex>)[MagnitudeAngleToComplex];], [renamed], 
  [#raw("mathFunction");], [#nlink(<nflow_blocks:math.Math>)[Math];], [renamed], 
  [#raw("matmul");], [#nlink(<nflow_blocks:math.Product>)[Product];], [#raw("Inputs = '**'");, #raw("Multiplication = 'Matrix(*)'"); (merged)], 
  [#raw("max");], [#nlink(<nflow_blocks:math.MinMax>)[MinMax];], [#raw("Function = 'max'");, #raw("Inputs = '2'"); (merged)], 
  [#raw("merge");], [#nlink(<nflow_blocks:utility.Merge>)[Merge];], [renamed], 
  [#raw("min");], [#nlink(<nflow_blocks:math.MinMax>)[MinMax];], [#raw("Function = 'min'");, #raw("Inputs = '2'"); (merged)], 
  [#raw("modelReference");], [#raw("ModelReference");], [renamed], 
  [#raw("mult");], [#nlink(<nflow_blocks:math.Product>)[Product];], [renamed], 
  [#raw("multiportSwitch");], [#nlink(<nflow_blocks:utility.MultiPortSwitch>)[MultiPortSwitch];], [renamed], 
  [#raw("mux");], [#nlink(<nflow_blocks:utility.Mux>)[Mux];], [renamed], 
  [#raw("negate");], [#nlink(<nflow_blocks:math.UnaryMinus>)[UnaryMinus];], [renamed], 
  [#raw("noise");], [#nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber];], [renamed], 
  [#raw("not");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'NOT'"); (merged)], 
  [#raw("or");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'OR'"); (merged)], 
  [#raw("pid");], [#nlink(<nflow_blocks:continuous.PID1dof>)[PID1dof];], [renamed], 
  [#raw("polynomial");], [#nlink(<nflow_blocks:math.Polyval>)[Polyval];], [renamed], 
  [#raw("prelookup");], [#nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup];], [renamed], 
  [#raw("productOfElements");], [#nlink(<nflow_blocks:math.Product>)[Product];], [#raw("Inputs = '*'"); (merged)], 
  [#raw("pulse");], [#nlink(<nflow_blocks:source.DiscretePulseGenerator>)[DiscretePulseGenerator];], [renamed], 
  [#raw("quantizer");], [#nlink(<nflow_blocks:nonlinear.Quantizer>)[Quantizer];], [renamed], 
  [#raw("ramp");], [#nlink(<nflow_blocks:source.Ramp>)[Ramp];], [renamed], 
  [#raw("rate");], [#nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter];], [renamed], 
  [#raw("rateTransition");], [#nlink(<nflow_blocks:discrete.RateTransition>)[RateTransition];], [renamed], 
  [#raw("realImagToComplex");], [#nlink(<nflow_blocks:math.RealImagToComplex>)[RealImagToComplex];], [renamed], 
  [#raw("relationalOperator");], [#nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];], [renamed], 
  [#raw("repeatingSequenceInterpolated");], [#nlink(<nflow_blocks:source.RepeatingSequenceInterpolated>)[RepeatingSequenceInterpolated];], [renamed], 
  [#raw("repeatingSequenceStair");], [#nlink(<nflow_blocks:source.RepeatingSequenceStair>)[RepeatingSequenceStair];], [renamed], 
  [#raw("reshape");], [#nlink(<nflow_blocks:utility.Reshape>)[Reshape];], [renamed], 
  [#raw("risingEdge");], [#nlink(<nflow_blocks:discrete.DetectRisePositive>)[DetectRisePositive];], [renamed], 
  [#raw("roundingFunction");], [#nlink(<nflow_blocks:math.Rounding>)[Rounding];], [renamed], 
  [#raw("saturation");], [#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];], [renamed], 
  [#raw("scope");], [#nlink(<nflow_blocks:sink.Scope>)[Scope];], [renamed], 
  [#raw("selector");], [#nlink(<nflow_blocks:utility.Selector>)[Selector];], [renamed], 
  [#raw("shiftArithmetic");], [#nlink(<nflow_blocks:logic.ArithShift>)[ArithShift];], [renamed], 
  [#raw("sign");], [#nlink(<nflow_blocks:math.Signum>)[Signum];], [renamed], 
  [#raw("signalConversion");], [#nlink(<nflow_blocks:utility.SignalConversion>)[SignalConversion];], [renamed], 
  [#raw("signalGenerator");], [#nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator];], [renamed], 
  [#raw("sine");], [#nlink(<nflow_blocks:source.Sin>)[Sin];], [renamed], 
  [#raw("sqrt");], [#nlink(<nflow_blocks:math.Sqrt>)[Sqrt];], [renamed], 
  [#raw("stateSpace");], [#nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];], [renamed], 
  [#raw("step");], [#nlink(<nflow_blocks:source.Step>)[Step];], [renamed], 
  [#raw("stopSimulation");], [#nlink(<nflow_blocks:sink.Stop>)[Stop];], [renamed], 
  [#raw("subsystem");], [#nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];], [renamed], 
  [#raw("sum");], [#nlink(<nflow_blocks:math.Sum>)[Sum];], [renamed], 
  [#raw("sumElements");], [#nlink(<nflow_blocks:math.Sum>)[Sum];], [#raw("Inputs = '+'"); (merged)], 
  [#raw("switch");], [#nlink(<nflow_blocks:utility.Switch>)[Switch];], [renamed], 
  [#raw("switchCase");], [#nlink(<nflow_blocks:logic.SwitchCase>)[SwitchCase];], [renamed], 
  [#raw("terminator");], [#nlink(<nflow_blocks:sink.Terminator>)[Terminator];], [renamed], 
  [#raw("tf");], [#nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];], [renamed], 
  [#raw("toWorkspace");], [#nlink(<nflow_blocks:sink.ToWorkspace>)[ToWorkspace];], [renamed], 
  [#raw("toggleSwitch");], [#nlink(<nflow_blocks:utility.ManualSwitch>)[ManualSwitch];], [renamed], 
  [#raw("trigFunction");], [#nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];], [renamed], 
  [#raw("unitConversion");], [#nlink(<nflow_blocks:math.UnitConversion>)[UnitConversion];], [renamed], 
  [#raw("unitDelay");], [#nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];], [renamed], 
  [#raw("width");], [#nlink(<nflow_blocks:utility.Width>)[Width];], [renamed], 
  [#raw("wrapToZero");], [#nlink(<nflow_blocks:math.WrapToZero>)[WrapToZero];], [renamed], 
  [#raw("xor");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'XOR'"); (merged)], 
  [#raw("zoh");], [#nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];], [renamed], 
)
 #strong[Parameter names and values];

 Parameter names and values also follow the de facto standard, without alias: a former name or value is refused before a simulation, before a code generation and by #strong[NFlow.validate];, with an error that names the expected one. The Function of Trigonometry and Sqrt, the Operator of Rounding, the Function of MinMax and the InterpMethod and ExtrapMethod of Lookup\_n-D accept only the values listed on their pages.

 

#table(
  columns: 3,
  table.header([Block and parameter], [Former values], [Current values], ),
  [Switch #raw("Criteria");], [#raw("'ge'");, #raw("'gt'");, #raw("'ne'");], [#raw("'u2 >= Threshold'");, #raw("'u2 > Threshold'");, #raw("'u2 ~= 0'"); (to replace a former inequality criterion with a nonzero Threshold, subtract Threshold from the control input)], 
  [RelationalOperator #raw("Operator");, CompareToConstant and CompareToZero #raw("relop");], [#raw("'ge'");, #raw("'gt'");, #raw("'le'");, #raw("'lt'");, #raw("'eq'");, #raw("'ne'");, #raw("'!='");], [#raw("'>='");, #raw("'>'");, #raw("'<='");, #raw("'<'");, #raw("'=='");, #raw("'~='");, #raw("'~='");], 
  [Logic #raw("Operator");], [#raw("'XNOR'");], [#raw("'NXOR'");], 
  [Math #raw("Function");], [#raw("'sin'");, #raw("'cos'");, #raw("'tan'");, #raw("'asin'");, #raw("'acos'");, #raw("'atan'");, #raw("'sinh'");, #raw("'cosh'");, #raw("'tanh'");], [Trigonometry block, same #raw("Function");], 
  [Math #raw("Function");], [#raw("'sqrt'");], [Sqrt block], 
  [Math #raw("Function");], [#raw("'sign'");], [Signum block], 
  [Relay], [#raw("uHigh");, #raw("uLow");, #raw("yHigh");, #raw("yLow");], [#raw("OnSwitchValue");, #raw("OffSwitchValue");, #raw("OnOutputValue");, #raw("OffOutputValue"); (the conversion writes OnSwitchValue 1 and OffSwitchValue -1 when the former switch points were not set)], 
)

== See also

#nlink(<nflow_engine:add_block>)[add\_block];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Author: Allan CORNET

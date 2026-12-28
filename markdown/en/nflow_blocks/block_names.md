# block\_names

Correspondence between the former and the current block type names.

## 📄 Description


Block types follow the names of the de facto standard: the <b>BlockType</b> of a built-in block, or the mask type without spaces of a library block. Dashboard blocks take the name of their help page. Blocks specific to NFlow keep their name. 

There is no alias: a former name is an unknown block type. <b>add\_block</b>, <b>sim</b> and <b>NFlow.validate</b> report the new name. Models of the repository were converted with the NFlow upgrade tool. 

Several former types that share one block type were merged: the parameter given in the table selects the former behavior. 

The former label blocks were replaced by the From and Goto blocks; the ports of a diagram level are Inport and Outport blocks, numbered by their Port parameter. 

| Former name | Current name | Parameters | 
| --- | --- | --- | 
| <code>abs</code> | [Abs](../nflow_blocks/math/Abs.md) | renamed | 
| <code>and</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'AND'</code> (merged) | 
| <code>assignment</code> | [Assignment](../nflow_blocks/utility/Assignment.md) | renamed | 
| <code>atan2</code> | [Trigonometry](../nflow_blocks/math/Trigonometry.md) | <code>Function = 'atan2'</code> (merged) | 
| <code>backlash</code> | [Backlash](../nflow_blocks/nonlinear/Backlash.md) | renamed | 
| <code>bias</code> | [Bias](../nflow_blocks/math/Bias.md) | renamed | 
| <code>bitClear</code> | [BitClear](../nflow_blocks/logic/BitClear.md) | renamed | 
| <code>bitSet</code> | [BitSet](../nflow_blocks/logic/BitSet.md) | renamed | 
| <code>bitwiseOperator</code> | [BitwiseOperator](../nflow_blocks/logic/BitwiseOperator.md) | renamed | 
| <code>busAssignment</code> | [BusAssignment](../nflow_blocks/utility/BusAssignment.md) | renamed | 
| <code>busCreator</code> | [BusCreator](../nflow_blocks/utility/BusCreator.md) | renamed | 
| <code>busSelector</code> | [BusSelector](../nflow_blocks/utility/BusSelector.md) | renamed | 
| <code>clock</code> | [Clock](../nflow_blocks/source/Clock.md) | renamed | 
| <code>combinatorialLogic</code> | [CombinatorialLogic](../nflow_blocks/logic/CombinatorialLogic.md) | renamed | 
| <code>compareToConstant</code> | [CompareToConstant](../nflow_blocks/logic/CompareToConstant.md) | renamed | 
| <code>compareToZero</code> | [CompareToZero](../nflow_blocks/logic/CompareToZero.md) | renamed | 
| <code>complexToMagnitudeAngle</code> | [ComplexToMagnitudeAngle](../nflow_blocks/math/ComplexToMagnitudeAngle.md) | renamed | 
| <code>complexToRealImag</code> | [ComplexToRealImag](../nflow_blocks/math/ComplexToRealImag.md) | renamed | 
| <code>concatenate</code> | [Concatenate](../nflow_blocks/utility/Concatenate.md) | renamed | 
| <code>conjugate</code> | [Math](../nflow_blocks/math/Math.md) | <code>Function = 'conj'</code> (merged) | 
| <code>constant</code> | [Constant](../nflow_blocks/source/Constant.md) | renamed | 
| <code>convert</code> | [DataTypeConversion](../nflow_blocks/utility/DataTypeConversion.md) | renamed | 
| <code>coulombViscousFriction</code> | [CoulombicandViscousFriction](../nflow_blocks/nonlinear/CoulombicandViscousFriction.md) | renamed | 
| <code>counterFreeRunning</code> | [CounterFree-Running](../nflow_blocks/source/CounterFree-Running.md) | renamed | 
| <code>counterLimited</code> | [CounterLimited](../nflow_blocks/source/CounterLimited.md) | renamed | 
| <code>dashboardCallbackButton</code> | [CallbackButton](../nflow_blocks/dashboard/CallbackButton.md) | renamed | 
| <code>dashboardCheckBox</code> | [CheckBox](../nflow_blocks/dashboard/CheckBox.md) | renamed | 
| <code>dashboardComboBox</code> | [ComboBox](../nflow_blocks/dashboard/ComboBox.md) | renamed | 
| <code>dashboardDisplay</code> | [DashboardDisplay](../nflow_blocks/dashboard/DashboardDisplay.md) | renamed | 
| <code>dashboardEdit</code> | [Edit](../nflow_blocks/dashboard/Edit.md) | renamed | 
| <code>dashboardGauge</code> | [Gauge](../nflow_blocks/dashboard/Gauge.md) | renamed | 
| <code>dashboardHalfGauge</code> | [HalfGauge](../nflow_blocks/dashboard/HalfGauge.md) | renamed | 
| <code>dashboardKnob</code> | [Knob](../nflow_blocks/dashboard/Knob.md) | renamed | 
| <code>dashboardLamp</code> | [Lamp](../nflow_blocks/dashboard/Lamp.md) | renamed | 
| <code>dashboardLinearGauge</code> | [LinearGauge](../nflow_blocks/dashboard/LinearGauge.md) | renamed | 
| <code>dashboardMultiStateImage</code> | [MultiStateImage](../nflow_blocks/dashboard/MultiStateImage.md) | renamed | 
| <code>dashboardPushButton</code> | [PushButton](../nflow_blocks/dashboard/PushButton.md) | renamed | 
| <code>dashboardQuarterGauge</code> | [QuarterGauge](../nflow_blocks/dashboard/QuarterGauge.md) | renamed | 
| <code>dashboardRadioButton</code> | [RadioButton](../nflow_blocks/dashboard/RadioButton.md) | renamed | 
| <code>dashboardRockerSwitch</code> | [RockerSwitch](../nflow_blocks/dashboard/RockerSwitch.md) | renamed | 
| <code>dashboardRotarySwitch</code> | [RotarySwitch](../nflow_blocks/dashboard/RotarySwitch.md) | renamed | 
| <code>dashboardScope</code> | [DashboardScope](../nflow_blocks/dashboard/DashboardScope.md) | renamed | 
| <code>dashboardSlider</code> | [Slider](../nflow_blocks/dashboard/Slider.md) | renamed | 
| <code>dashboardSliderSwitch</code> | [SliderSwitch](../nflow_blocks/dashboard/SliderSwitch.md) | renamed | 
| <code>dashboardToggleSwitch</code> | [ToggleSwitch](../nflow_blocks/dashboard/ToggleSwitch.md) | renamed | 
| <code>dataStoreMemory</code> | [DataStoreMemory](../nflow_blocks/utility/DataStoreMemory.md) | renamed | 
| <code>dataStoreRead</code> | [DataStoreRead](../nflow_blocks/utility/DataStoreRead.md) | renamed | 
| <code>dataStoreWrite</code> | [DataStoreWrite](../nflow_blocks/utility/DataStoreWrite.md) | renamed | 
| <code>ddelay</code> | [Delay](../nflow_blocks/discrete/Delay.md) | renamed | 
| <code>deadZone</code> | [DeadZone](../nflow_blocks/nonlinear/DeadZone.md) | renamed | 
| <code>delay</code> | [TransportDelay](../nflow_blocks/continuous/TransportDelay.md) | renamed | 
| <code>demux</code> | [Demux](../nflow_blocks/utility/Demux.md) | renamed | 
| <code>derivative</code> | [Derivative](../nflow_blocks/continuous/Derivative.md) | renamed | 
| <code>detectChange</code> | [DetectChange](../nflow_blocks/discrete/DetectChange.md) | renamed | 
| <code>detectDecrease</code> | [DetectDecrease](../nflow_blocks/discrete/DetectDecrease.md) | renamed | 
| <code>detectIncrease</code> | [DetectIncrease](../nflow_blocks/discrete/DetectIncrease.md) | renamed | 
| <code>difference</code> | [Difference](../nflow_blocks/discrete/Difference.md) | renamed | 
| <code>directLookup</code> | [LookupNDDirect](../nflow_blocks/lookup/LookupNDDirect.md) | renamed | 
| <code>display</code> | [Display](../nflow_blocks/sink/Display.md) | renamed | 
| <code>divide</code> | [Product](../nflow_blocks/math/Product.md) | <code>Inputs = '*/'</code> (merged) | 
| <code>dotProduct</code> | [DotProduct](../nflow_blocks/math/DotProduct.md) | renamed | 
| <code>dstateSpace</code> | [DiscreteStateSpace](../nflow_blocks/discrete/DiscreteStateSpace.md) | renamed | 
| <code>dtf</code> | [DiscreteTransferFcn](../nflow_blocks/discrete/DiscreteTransferFcn.md) | renamed | 
| <code>enumeratedConstant</code> | [EnumeratedConstant](../nflow_blocks/source/EnumeratedConstant.md) | renamed | 
| <code>expression</code> | [Fcn](../nflow_blocks/userdefined/Fcn.md) | renamed | 
| <code>extractBits</code> | [ExtractBits](../nflow_blocks/logic/ExtractBits.md) | renamed | 
| <code>fallingEdge</code> | [DetectFallNegative](../nflow_blocks/discrete/DetectFallNegative.md) | renamed | 
| <code>fileSink</code> | [ToFile](../nflow_blocks/sink/ToFile.md) | renamed | 
| <code>fileSource</code> | [FromFile](../nflow_blocks/source/FromFile.md) | renamed | 
| <code>fromWorkspace</code> | [FromWorkspace](../nflow_blocks/source/FromWorkspace.md) | renamed | 
| <code>functionCallGenerator</code> | [Function-CallGenerator](../nflow_blocks/utility/Function-CallGenerator.md) | renamed | 
| <code>gain</code> | [Gain](../nflow_blocks/math/Gain.md) | renamed | 
| <code>hitCrossing</code> | [HitCross](../nflow_blocks/nonlinear/HitCross.md) | renamed | 
| <code>hysteresis</code> | [Relay](../nflow_blocks/nonlinear/Relay.md) | renamed | 
| <code>if</code> | [If](../nflow_blocks/logic/If.md) | renamed | 
| <code>initialCondition</code> | [InitialCondition](../nflow_blocks/utility/InitialCondition.md) | renamed | 
| <code>integrator</code> | [Integrator](../nflow_blocks/continuous/Integrator.md) | renamed | 
| <code>interpolationPrelookup</code> | [Interpolation_n-D](../nflow_blocks/lookup/Interpolation_n-D.md) | renamed | 
| <code>intervalTest</code> | [IntervalTest](../nflow_blocks/logic/IntervalTest.md) | renamed | 
| <code>intervalTestDynamic</code> | [IntervalTestDynamic](../nflow_blocks/logic/IntervalTestDynamic.md) | renamed | 
| <code>labelSink</code> | [Goto](../nflow_blocks/sink/Goto.md) | replaced; a port of its level becomes [Outport](../nflow_blocks/sink/Outport.md) | 
| <code>labelSource</code> | [From](../nflow_blocks/source/From.md) | replaced; a port of its level becomes [Inport](../nflow_blocks/source/Inport.md) | 
| <code>logicalOperator</code> | [Logic](../nflow_blocks/logic/Logic.md) | renamed | 
| <code>lookup1D</code> | [Lookup_n-D](../nflow_blocks/lookup/Lookup_n-D.md) | <code>NumberOfTableDimensions = '1'</code> (merged) | 
| <code>lookup2D</code> | [Lookup_n-D](../nflow_blocks/lookup/Lookup_n-D.md) | <code>NumberOfTableDimensions = '2'</code> (merged) | 
| <code>lookupDynamic</code> | [LookupTableDynamic](../nflow_blocks/lookup/LookupTableDynamic.md) | renamed | 
| <code>lookupND</code> | [Lookup_n-D](../nflow_blocks/lookup/Lookup_n-D.md) | renamed | 
| <code>magnitudeAngleToComplex</code> | [MagnitudeAngleToComplex](../nflow_blocks/math/MagnitudeAngleToComplex.md) | renamed | 
| <code>mathFunction</code> | [Math](../nflow_blocks/math/Math.md) | renamed | 
| <code>matmul</code> | [Product](../nflow_blocks/math/Product.md) | <code>Inputs = '**'</code>, <code>Multiplication = 'Matrix(*)'</code> (merged) | 
| <code>max</code> | [MinMax](../nflow_blocks/math/MinMax.md) | <code>Function = 'max'</code>, <code>Inputs = '2'</code> (merged) | 
| <code>merge</code> | [Merge](../nflow_blocks/utility/Merge.md) | renamed | 
| <code>min</code> | [MinMax](../nflow_blocks/math/MinMax.md) | <code>Function = 'min'</code>, <code>Inputs = '2'</code> (merged) | 
| <code>modelReference</code> | <code>ModelReference</code> | renamed | 
| <code>mult</code> | [Product](../nflow_blocks/math/Product.md) | renamed | 
| <code>multiportSwitch</code> | [MultiPortSwitch](../nflow_blocks/utility/MultiPortSwitch.md) | renamed | 
| <code>mux</code> | [Mux](../nflow_blocks/utility/Mux.md) | renamed | 
| <code>negate</code> | [UnaryMinus](../nflow_blocks/math/UnaryMinus.md) | renamed | 
| <code>noise</code> | [UniformRandomNumber](../nflow_blocks/source/UniformRandomNumber.md) | renamed | 
| <code>not</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'NOT'</code> (merged) | 
| <code>or</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'OR'</code> (merged) | 
| <code>pid</code> | [PID1dof](../nflow_blocks/continuous/PID1dof.md) | renamed | 
| <code>polynomial</code> | [Polyval](../nflow_blocks/math/Polyval.md) | renamed | 
| <code>prelookup</code> | [PreLookup](../nflow_blocks/lookup/PreLookup.md) | renamed | 
| <code>productOfElements</code> | [Product](../nflow_blocks/math/Product.md) | <code>Inputs = '*'</code> (merged) | 
| <code>pulse</code> | [DiscretePulseGenerator](../nflow_blocks/source/DiscretePulseGenerator.md) | renamed | 
| <code>quantizer</code> | [Quantizer](../nflow_blocks/nonlinear/Quantizer.md) | renamed | 
| <code>ramp</code> | [Ramp](../nflow_blocks/source/Ramp.md) | renamed | 
| <code>rate</code> | [RateLimiter](../nflow_blocks/nonlinear/RateLimiter.md) | renamed | 
| <code>rateTransition</code> | [RateTransition](../nflow_blocks/discrete/RateTransition.md) | renamed | 
| <code>realImagToComplex</code> | [RealImagToComplex](../nflow_blocks/math/RealImagToComplex.md) | renamed | 
| <code>relationalOperator</code> | [RelationalOperator](../nflow_blocks/logic/RelationalOperator.md) | renamed | 
| <code>repeatingSequenceInterpolated</code> | [RepeatingSequenceInterpolated](../nflow_blocks/source/RepeatingSequenceInterpolated.md) | renamed | 
| <code>repeatingSequenceStair</code> | [RepeatingSequenceStair](../nflow_blocks/source/RepeatingSequenceStair.md) | renamed | 
| <code>reshape</code> | [Reshape](../nflow_blocks/utility/Reshape.md) | renamed | 
| <code>risingEdge</code> | [DetectRisePositive](../nflow_blocks/discrete/DetectRisePositive.md) | renamed | 
| <code>roundingFunction</code> | [Rounding](../nflow_blocks/math/Rounding.md) | renamed | 
| <code>saturation</code> | [Saturate](../nflow_blocks/nonlinear/Saturate.md) | renamed | 
| <code>scope</code> | [Scope](../nflow_blocks/sink/Scope.md) | renamed | 
| <code>selector</code> | [Selector](../nflow_blocks/utility/Selector.md) | renamed | 
| <code>shiftArithmetic</code> | [ArithShift](../nflow_blocks/logic/ArithShift.md) | renamed | 
| <code>sign</code> | [Signum](../nflow_blocks/math/Signum.md) | renamed | 
| <code>signalConversion</code> | [SignalConversion](../nflow_blocks/utility/SignalConversion.md) | renamed | 
| <code>signalGenerator</code> | [SignalGenerator](../nflow_blocks/source/SignalGenerator.md) | renamed | 
| <code>sine</code> | [Sin](../nflow_blocks/source/Sin.md) | renamed | 
| <code>sqrt</code> | [Sqrt](../nflow_blocks/math/Sqrt.md) | renamed | 
| <code>stateSpace</code> | [StateSpace](../nflow_blocks/continuous/StateSpace.md) | renamed | 
| <code>step</code> | [Step](../nflow_blocks/source/Step.md) | renamed | 
| <code>stopSimulation</code> | [Stop](../nflow_blocks/sink/Stop.md) | renamed | 
| <code>subsystem</code> | [SubSystem](../nflow_blocks/utility/SubSystem.md) | renamed | 
| <code>sum</code> | [Sum](../nflow_blocks/math/Sum.md) | renamed | 
| <code>sumElements</code> | [Sum](../nflow_blocks/math/Sum.md) | <code>Inputs = '+'</code> (merged) | 
| <code>switch</code> | [Switch](../nflow_blocks/utility/Switch.md) | renamed | 
| <code>switchCase</code> | [SwitchCase](../nflow_blocks/logic/SwitchCase.md) | renamed | 
| <code>terminator</code> | [Terminator](../nflow_blocks/sink/Terminator.md) | renamed | 
| <code>tf</code> | [TransferFcn](../nflow_blocks/continuous/TransferFcn.md) | renamed | 
| <code>toWorkspace</code> | [ToWorkspace](../nflow_blocks/sink/ToWorkspace.md) | renamed | 
| <code>toggleSwitch</code> | [ManualSwitch](../nflow_blocks/utility/ManualSwitch.md) | renamed | 
| <code>trigFunction</code> | [Trigonometry](../nflow_blocks/math/Trigonometry.md) | renamed | 
| <code>unitConversion</code> | [UnitConversion](../nflow_blocks/math/UnitConversion.md) | renamed | 
| <code>unitDelay</code> | [UnitDelay](../nflow_blocks/discrete/UnitDelay.md) | renamed | 
| <code>width</code> | [Width](../nflow_blocks/utility/Width.md) | renamed | 
| <code>wrapToZero</code> | [WrapToZero](../nflow_blocks/math/WrapToZero.md) | renamed | 
| <code>xor</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'XOR'</code> (merged) | 
| <code>zoh</code> | [ZeroOrderHold](../nflow_blocks/discrete/ZeroOrderHold.md) | renamed | 

 

<b>Parameter names and values</b> 

Parameter names and values also follow the de facto standard, without alias: a former name or value is refused before a simulation, before a code generation and by <b>NFlow.validate</b>, with an error that names the expected one. The Function of Trigonometry and Sqrt, the Operator of Rounding, the Function of MinMax and the InterpMethod and ExtrapMethod of Lookup\_n-D accept only the values listed on their pages. 

| Block and parameter | Former values | Current values | 
| --- | --- | --- | 
| Switch <code>Criteria</code> | <code>'ge'</code>, <code>'gt'</code>, <code>'ne'</code> | <code>'u2 >= Threshold'</code>, <code>'u2 > Threshold'</code>, <code>'u2 ~= 0'</code> (to replace a former inequality criterion with a nonzero Threshold, subtract Threshold from the control input) | 
| RelationalOperator <code>Operator</code>, CompareToConstant and CompareToZero <code>relop</code> | <code>'ge'</code>, <code>'gt'</code>, <code>'le'</code>, <code>'lt'</code>, <code>'eq'</code>, <code>'ne'</code>, <code>'!='</code> | <code>'>='</code>, <code>'>'</code>, <code>'<='</code>, <code>'<'</code>, <code>'=='</code>, <code>'~='</code>, <code>'~='</code> | 
| Logic <code>Operator</code> | <code>'XNOR'</code> | <code>'NXOR'</code> | 
| Math <code>Function</code> | <code>'sin'</code>, <code>'cos'</code>, <code>'tan'</code>, <code>'asin'</code>, <code>'acos'</code>, <code>'atan'</code>, <code>'sinh'</code>, <code>'cosh'</code>, <code>'tanh'</code> | Trigonometry block, same <code>Function</code> | 
| Math <code>Function</code> | <code>'sqrt'</code> | Sqrt block | 
| Math <code>Function</code> | <code>'sign'</code> | Signum block | 
| Relay | <code>uHigh</code>, <code>uLow</code>, <code>yHigh</code>, <code>yLow</code> | <code>OnSwitchValue</code>, <code>OffSwitchValue</code>, <code>OnOutputValue</code>, <code>OffOutputValue</code> (the conversion writes OnSwitchValue 1 and OffSwitchValue -1 when the former switch points were not set) | 




## 🔗 See also

[add_block](../nflow_engine/add_block.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

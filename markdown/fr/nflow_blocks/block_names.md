# block\_names

Correspondance entre les anciens et les nouveaux noms de types de blocs.

## 📄 Description


Les types de blocs suivent les noms du standard de fait : le <b>BlockType</b> d'un bloc intégré, ou le type de masque sans espaces d'un bloc de bibliothèque. Les blocs du tableau de bord prennent le nom de leur page d'aide. Les blocs propres à NFlow gardent leur nom. 

Il n'y a pas d'alias : un ancien nom est un type de bloc inconnu. <b>add\_block</b>, <b>sim</b> et <b>NFlow.validate</b> donnent le nouveau nom. Les modèles du dépôt ont été convertis par l'outil de mise à niveau NFlow. 

Plusieurs anciens types partageant un même type de bloc ont été fusionnés : le paramètre donné dans le tableau sélectionne l'ancien comportement. 

Les anciens blocs d'étiquette ont été remplacés par les blocs From et Goto ; les ports d'un niveau de diagramme sont des blocs Inport et Outport, numérotés par leur paramètre Port. 

| Ancien nom | Nom actuel | Paramètres | 
| --- | --- | --- | 
| <code>abs</code> | [Abs](../nflow_blocks/math/Abs.md) | renommé | 
| <code>and</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'AND'</code> (fusionné) | 
| <code>assignment</code> | [Assignment](../nflow_blocks/utility/Assignment.md) | renommé | 
| <code>atan2</code> | [Trigonometry](../nflow_blocks/math/Trigonometry.md) | <code>Function = 'atan2'</code> (fusionné) | 
| <code>backlash</code> | [Backlash](../nflow_blocks/nonlinear/Backlash.md) | renommé | 
| <code>bias</code> | [Bias](../nflow_blocks/math/Bias.md) | renommé | 
| <code>bitClear</code> | [BitClear](../nflow_blocks/logic/BitClear.md) | renommé | 
| <code>bitSet</code> | [BitSet](../nflow_blocks/logic/BitSet.md) | renommé | 
| <code>bitwiseOperator</code> | [BitwiseOperator](../nflow_blocks/logic/BitwiseOperator.md) | renommé | 
| <code>busAssignment</code> | [BusAssignment](../nflow_blocks/utility/BusAssignment.md) | renommé | 
| <code>busCreator</code> | [BusCreator](../nflow_blocks/utility/BusCreator.md) | renommé | 
| <code>busSelector</code> | [BusSelector](../nflow_blocks/utility/BusSelector.md) | renommé | 
| <code>clock</code> | [Clock](../nflow_blocks/source/Clock.md) | renommé | 
| <code>combinatorialLogic</code> | [CombinatorialLogic](../nflow_blocks/logic/CombinatorialLogic.md) | renommé | 
| <code>compareToConstant</code> | [CompareToConstant](../nflow_blocks/logic/CompareToConstant.md) | renommé | 
| <code>compareToZero</code> | [CompareToZero](../nflow_blocks/logic/CompareToZero.md) | renommé | 
| <code>complexToMagnitudeAngle</code> | [ComplexToMagnitudeAngle](../nflow_blocks/math/ComplexToMagnitudeAngle.md) | renommé | 
| <code>complexToRealImag</code> | [ComplexToRealImag](../nflow_blocks/math/ComplexToRealImag.md) | renommé | 
| <code>concatenate</code> | [Concatenate](../nflow_blocks/utility/Concatenate.md) | renommé | 
| <code>conjugate</code> | [Math](../nflow_blocks/math/Math.md) | <code>Function = 'conj'</code> (fusionné) | 
| <code>constant</code> | [Constant](../nflow_blocks/source/Constant.md) | renommé | 
| <code>convert</code> | [DataTypeConversion](../nflow_blocks/utility/DataTypeConversion.md) | renommé | 
| <code>coulombViscousFriction</code> | [CoulombicandViscousFriction](../nflow_blocks/nonlinear/CoulombicandViscousFriction.md) | renommé | 
| <code>counterFreeRunning</code> | [CounterFree-Running](../nflow_blocks/source/CounterFree-Running.md) | renommé | 
| <code>counterLimited</code> | [CounterLimited](../nflow_blocks/source/CounterLimited.md) | renommé | 
| <code>dashboardCallbackButton</code> | [CallbackButton](../nflow_blocks/dashboard/CallbackButton.md) | renommé | 
| <code>dashboardCheckBox</code> | [CheckBox](../nflow_blocks/dashboard/CheckBox.md) | renommé | 
| <code>dashboardComboBox</code> | [ComboBox](../nflow_blocks/dashboard/ComboBox.md) | renommé | 
| <code>dashboardDisplay</code> | [DashboardDisplay](../nflow_blocks/dashboard/DashboardDisplay.md) | renommé | 
| <code>dashboardEdit</code> | [Edit](../nflow_blocks/dashboard/Edit.md) | renommé | 
| <code>dashboardGauge</code> | [Gauge](../nflow_blocks/dashboard/Gauge.md) | renommé | 
| <code>dashboardHalfGauge</code> | [HalfGauge](../nflow_blocks/dashboard/HalfGauge.md) | renommé | 
| <code>dashboardKnob</code> | [Knob](../nflow_blocks/dashboard/Knob.md) | renommé | 
| <code>dashboardLamp</code> | [Lamp](../nflow_blocks/dashboard/Lamp.md) | renommé | 
| <code>dashboardLinearGauge</code> | [LinearGauge](../nflow_blocks/dashboard/LinearGauge.md) | renommé | 
| <code>dashboardMultiStateImage</code> | [MultiStateImage](../nflow_blocks/dashboard/MultiStateImage.md) | renommé | 
| <code>dashboardPushButton</code> | [PushButton](../nflow_blocks/dashboard/PushButton.md) | renommé | 
| <code>dashboardQuarterGauge</code> | [QuarterGauge](../nflow_blocks/dashboard/QuarterGauge.md) | renommé | 
| <code>dashboardRadioButton</code> | [RadioButton](../nflow_blocks/dashboard/RadioButton.md) | renommé | 
| <code>dashboardRockerSwitch</code> | [RockerSwitch](../nflow_blocks/dashboard/RockerSwitch.md) | renommé | 
| <code>dashboardRotarySwitch</code> | [RotarySwitch](../nflow_blocks/dashboard/RotarySwitch.md) | renommé | 
| <code>dashboardScope</code> | [DashboardScope](../nflow_blocks/dashboard/DashboardScope.md) | renommé | 
| <code>dashboardSlider</code> | [Slider](../nflow_blocks/dashboard/Slider.md) | renommé | 
| <code>dashboardSliderSwitch</code> | [SliderSwitch](../nflow_blocks/dashboard/SliderSwitch.md) | renommé | 
| <code>dashboardToggleSwitch</code> | [ToggleSwitch](../nflow_blocks/dashboard/ToggleSwitch.md) | renommé | 
| <code>dataStoreMemory</code> | [DataStoreMemory](../nflow_blocks/utility/DataStoreMemory.md) | renommé | 
| <code>dataStoreRead</code> | [DataStoreRead](../nflow_blocks/utility/DataStoreRead.md) | renommé | 
| <code>dataStoreWrite</code> | [DataStoreWrite](../nflow_blocks/utility/DataStoreWrite.md) | renommé | 
| <code>ddelay</code> | [Delay](../nflow_blocks/discrete/Delay.md) | renommé | 
| <code>deadZone</code> | [DeadZone](../nflow_blocks/nonlinear/DeadZone.md) | renommé | 
| <code>delay</code> | [TransportDelay](../nflow_blocks/continuous/TransportDelay.md) | renommé | 
| <code>demux</code> | [Demux](../nflow_blocks/utility/Demux.md) | renommé | 
| <code>derivative</code> | [Derivative](../nflow_blocks/continuous/Derivative.md) | renommé | 
| <code>detectChange</code> | [DetectChange](../nflow_blocks/discrete/DetectChange.md) | renommé | 
| <code>detectDecrease</code> | [DetectDecrease](../nflow_blocks/discrete/DetectDecrease.md) | renommé | 
| <code>detectIncrease</code> | [DetectIncrease](../nflow_blocks/discrete/DetectIncrease.md) | renommé | 
| <code>difference</code> | [Difference](../nflow_blocks/discrete/Difference.md) | renommé | 
| <code>directLookup</code> | [LookupNDDirect](../nflow_blocks/lookup/LookupNDDirect.md) | renommé | 
| <code>display</code> | [Display](../nflow_blocks/sink/Display.md) | renommé | 
| <code>divide</code> | [Product](../nflow_blocks/math/Product.md) | <code>Inputs = '*/'</code> (fusionné) | 
| <code>dotProduct</code> | [DotProduct](../nflow_blocks/math/DotProduct.md) | renommé | 
| <code>dstateSpace</code> | [DiscreteStateSpace](../nflow_blocks/discrete/DiscreteStateSpace.md) | renommé | 
| <code>dtf</code> | [DiscreteTransferFcn](../nflow_blocks/discrete/DiscreteTransferFcn.md) | renommé | 
| <code>enumeratedConstant</code> | [EnumeratedConstant](../nflow_blocks/source/EnumeratedConstant.md) | renommé | 
| <code>expression</code> | [Fcn](../nflow_blocks/userdefined/Fcn.md) | renommé | 
| <code>extractBits</code> | [ExtractBits](../nflow_blocks/logic/ExtractBits.md) | renommé | 
| <code>fallingEdge</code> | [DetectFallNegative](../nflow_blocks/discrete/DetectFallNegative.md) | renommé | 
| <code>fileSink</code> | [ToFile](../nflow_blocks/sink/ToFile.md) | renommé | 
| <code>fileSource</code> | [FromFile](../nflow_blocks/source/FromFile.md) | renommé | 
| <code>fromWorkspace</code> | [FromWorkspace](../nflow_blocks/source/FromWorkspace.md) | renommé | 
| <code>functionCallGenerator</code> | [Function-CallGenerator](../nflow_blocks/utility/Function-CallGenerator.md) | renommé | 
| <code>gain</code> | [Gain](../nflow_blocks/math/Gain.md) | renommé | 
| <code>hitCrossing</code> | [HitCross](../nflow_blocks/nonlinear/HitCross.md) | renommé | 
| <code>hysteresis</code> | [Relay](../nflow_blocks/nonlinear/Relay.md) | renommé | 
| <code>if</code> | [If](../nflow_blocks/logic/If.md) | renommé | 
| <code>initialCondition</code> | [InitialCondition](../nflow_blocks/utility/InitialCondition.md) | renommé | 
| <code>integrator</code> | [Integrator](../nflow_blocks/continuous/Integrator.md) | renommé | 
| <code>interpolationPrelookup</code> | [Interpolation_n-D](../nflow_blocks/lookup/Interpolation_n-D.md) | renommé | 
| <code>intervalTest</code> | [IntervalTest](../nflow_blocks/logic/IntervalTest.md) | renommé | 
| <code>intervalTestDynamic</code> | [IntervalTestDynamic](../nflow_blocks/logic/IntervalTestDynamic.md) | renommé | 
| <code>labelSink</code> | [Goto](../nflow_blocks/sink/Goto.md) | remplacé ; un port de son niveau devient [Outport](../nflow_blocks/sink/Outport.md) | 
| <code>labelSource</code> | [From](../nflow_blocks/source/From.md) | remplacé ; un port de son niveau devient [Inport](../nflow_blocks/source/Inport.md) | 
| <code>logicalOperator</code> | [Logic](../nflow_blocks/logic/Logic.md) | renommé | 
| <code>lookup1D</code> | [Lookup_n-D](../nflow_blocks/lookup/Lookup_n-D.md) | <code>NumberOfTableDimensions = '1'</code> (fusionné) | 
| <code>lookup2D</code> | [Lookup_n-D](../nflow_blocks/lookup/Lookup_n-D.md) | <code>NumberOfTableDimensions = '2'</code> (fusionné) | 
| <code>lookupDynamic</code> | [LookupTableDynamic](../nflow_blocks/lookup/LookupTableDynamic.md) | renommé | 
| <code>lookupND</code> | [Lookup_n-D](../nflow_blocks/lookup/Lookup_n-D.md) | renommé | 
| <code>magnitudeAngleToComplex</code> | [MagnitudeAngleToComplex](../nflow_blocks/math/MagnitudeAngleToComplex.md) | renommé | 
| <code>mathFunction</code> | [Math](../nflow_blocks/math/Math.md) | renommé | 
| <code>matmul</code> | [Product](../nflow_blocks/math/Product.md) | <code>Inputs = '**'</code>, <code>Multiplication = 'Matrix(*)'</code> (fusionné) | 
| <code>max</code> | [MinMax](../nflow_blocks/math/MinMax.md) | <code>Function = 'max'</code>, <code>Inputs = '2'</code> (fusionné) | 
| <code>merge</code> | [Merge](../nflow_blocks/utility/Merge.md) | renommé | 
| <code>min</code> | [MinMax](../nflow_blocks/math/MinMax.md) | <code>Function = 'min'</code>, <code>Inputs = '2'</code> (fusionné) | 
| <code>modelReference</code> | <code>ModelReference</code> | renommé | 
| <code>mult</code> | [Product](../nflow_blocks/math/Product.md) | renommé | 
| <code>multiportSwitch</code> | [MultiPortSwitch](../nflow_blocks/utility/MultiPortSwitch.md) | renommé | 
| <code>mux</code> | [Mux](../nflow_blocks/utility/Mux.md) | renommé | 
| <code>negate</code> | [UnaryMinus](../nflow_blocks/math/UnaryMinus.md) | renommé | 
| <code>noise</code> | [UniformRandomNumber](../nflow_blocks/source/UniformRandomNumber.md) | renommé | 
| <code>not</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'NOT'</code> (fusionné) | 
| <code>or</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'OR'</code> (fusionné) | 
| <code>pid</code> | [PID1dof](../nflow_blocks/continuous/PID1dof.md) | renommé | 
| <code>polynomial</code> | [Polyval](../nflow_blocks/math/Polyval.md) | renommé | 
| <code>prelookup</code> | [PreLookup](../nflow_blocks/lookup/PreLookup.md) | renommé | 
| <code>productOfElements</code> | [Product](../nflow_blocks/math/Product.md) | <code>Inputs = '*'</code> (fusionné) | 
| <code>pulse</code> | [DiscretePulseGenerator](../nflow_blocks/source/DiscretePulseGenerator.md) | renommé | 
| <code>quantizer</code> | [Quantizer](../nflow_blocks/nonlinear/Quantizer.md) | renommé | 
| <code>ramp</code> | [Ramp](../nflow_blocks/source/Ramp.md) | renommé | 
| <code>rate</code> | [RateLimiter](../nflow_blocks/nonlinear/RateLimiter.md) | renommé | 
| <code>rateTransition</code> | [RateTransition](../nflow_blocks/discrete/RateTransition.md) | renommé | 
| <code>realImagToComplex</code> | [RealImagToComplex](../nflow_blocks/math/RealImagToComplex.md) | renommé | 
| <code>relationalOperator</code> | [RelationalOperator](../nflow_blocks/logic/RelationalOperator.md) | renommé | 
| <code>repeatingSequenceInterpolated</code> | [RepeatingSequenceInterpolated](../nflow_blocks/source/RepeatingSequenceInterpolated.md) | renommé | 
| <code>repeatingSequenceStair</code> | [RepeatingSequenceStair](../nflow_blocks/source/RepeatingSequenceStair.md) | renommé | 
| <code>reshape</code> | [Reshape](../nflow_blocks/utility/Reshape.md) | renommé | 
| <code>risingEdge</code> | [DetectRisePositive](../nflow_blocks/discrete/DetectRisePositive.md) | renommé | 
| <code>roundingFunction</code> | [Rounding](../nflow_blocks/math/Rounding.md) | renommé | 
| <code>saturation</code> | [Saturate](../nflow_blocks/nonlinear/Saturate.md) | renommé | 
| <code>scope</code> | [Scope](../nflow_blocks/sink/Scope.md) | renommé | 
| <code>selector</code> | [Selector](../nflow_blocks/utility/Selector.md) | renommé | 
| <code>shiftArithmetic</code> | [ArithShift](../nflow_blocks/logic/ArithShift.md) | renommé | 
| <code>sign</code> | [Signum](../nflow_blocks/math/Signum.md) | renommé | 
| <code>signalConversion</code> | [SignalConversion](../nflow_blocks/utility/SignalConversion.md) | renommé | 
| <code>signalGenerator</code> | [SignalGenerator](../nflow_blocks/source/SignalGenerator.md) | renommé | 
| <code>sine</code> | [Sin](../nflow_blocks/source/Sin.md) | renommé | 
| <code>sqrt</code> | [Sqrt](../nflow_blocks/math/Sqrt.md) | renommé | 
| <code>stateSpace</code> | [StateSpace](../nflow_blocks/continuous/StateSpace.md) | renommé | 
| <code>step</code> | [Step](../nflow_blocks/source/Step.md) | renommé | 
| <code>stopSimulation</code> | [Stop](../nflow_blocks/sink/Stop.md) | renommé | 
| <code>subsystem</code> | [SubSystem](../nflow_blocks/utility/SubSystem.md) | renommé | 
| <code>sum</code> | [Sum](../nflow_blocks/math/Sum.md) | renommé | 
| <code>sumElements</code> | [Sum](../nflow_blocks/math/Sum.md) | <code>Inputs = '+'</code> (fusionné) | 
| <code>switch</code> | [Switch](../nflow_blocks/utility/Switch.md) | renommé | 
| <code>switchCase</code> | [SwitchCase](../nflow_blocks/logic/SwitchCase.md) | renommé | 
| <code>terminator</code> | [Terminator](../nflow_blocks/sink/Terminator.md) | renommé | 
| <code>tf</code> | [TransferFcn](../nflow_blocks/continuous/TransferFcn.md) | renommé | 
| <code>toWorkspace</code> | [ToWorkspace](../nflow_blocks/sink/ToWorkspace.md) | renommé | 
| <code>toggleSwitch</code> | [ManualSwitch](../nflow_blocks/utility/ManualSwitch.md) | renommé | 
| <code>trigFunction</code> | [Trigonometry](../nflow_blocks/math/Trigonometry.md) | renommé | 
| <code>unitConversion</code> | [UnitConversion](../nflow_blocks/math/UnitConversion.md) | renommé | 
| <code>unitDelay</code> | [UnitDelay](../nflow_blocks/discrete/UnitDelay.md) | renommé | 
| <code>width</code> | [Width](../nflow_blocks/utility/Width.md) | renommé | 
| <code>wrapToZero</code> | [WrapToZero](../nflow_blocks/math/WrapToZero.md) | renommé | 
| <code>xor</code> | [Logic](../nflow_blocks/logic/Logic.md) | <code>Operator = 'XOR'</code> (fusionné) | 
| <code>zoh</code> | [ZeroOrderHold](../nflow_blocks/discrete/ZeroOrderHold.md) | renommé | 

 

<b>Noms et valeurs de paramètres</b> 

Les noms et valeurs de paramètres suivent aussi le standard de fait, sans alias : un ancien nom ou une ancienne valeur est refusé avant une simulation, avant une génération de code et par <b>NFlow.validate</b>, avec une erreur qui nomme celui ou celle attendu. Le Function de Trigonometry et de Sqrt, l'Operator de Rounding, le Function de MinMax ainsi que l'InterpMethod et l'ExtrapMethod de Lookup\_n-D n'acceptent que les valeurs listées sur leurs pages. 

| Bloc et paramètre | Anciennes valeurs | Valeurs actuelles | 
| --- | --- | --- | 
| Switch <code>Criteria</code> | <code>'ge'</code>, <code>'gt'</code>, <code>'ne'</code> | <code>'u2 >= Threshold'</code>, <code>'u2 > Threshold'</code>, <code>'u2 ~= 0'</code> (pour remplacer un ancien critère d'inégalité avec un Threshold non nul, soustrayez Threshold de l'entrée de commande) | 
| RelationalOperator <code>Operator</code>, CompareToConstant et CompareToZero <code>relop</code> | <code>'ge'</code>, <code>'gt'</code>, <code>'le'</code>, <code>'lt'</code>, <code>'eq'</code>, <code>'ne'</code>, <code>'!='</code> | <code>'>='</code>, <code>'>'</code>, <code>'<='</code>, <code>'<'</code>, <code>'=='</code>, <code>'~='</code>, <code>'~='</code> | 
| Logic <code>Operator</code> | <code>'XNOR'</code> | <code>'NXOR'</code> | 
| Math <code>Function</code> | <code>'sin'</code>, <code>'cos'</code>, <code>'tan'</code>, <code>'asin'</code>, <code>'acos'</code>, <code>'atan'</code>, <code>'sinh'</code>, <code>'cosh'</code>, <code>'tanh'</code> | bloc Trigonometry, même <code>Function</code> | 
| Math <code>Function</code> | <code>'sqrt'</code> | bloc Sqrt | 
| Math <code>Function</code> | <code>'sign'</code> | bloc Signum | 
| Relay | <code>uHigh</code>, <code>uLow</code>, <code>yHigh</code>, <code>yLow</code> | <code>OnSwitchValue</code>, <code>OffSwitchValue</code>, <code>OnOutputValue</code>, <code>OffOutputValue</code> (la conversion écrit OnSwitchValue 1 et OffSwitchValue -1 quand les anciens seuils n'étaient pas renseignés) | 




## 🔗 Voir aussi

[add_block](../nflow_engine/add_block.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

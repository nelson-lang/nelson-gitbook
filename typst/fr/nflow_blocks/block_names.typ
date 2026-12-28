#import "nelson_help.typ": *

= block\_names <nflow_blocks:block_names>

Correspondance entre les anciens et les nouveaux noms de types de blocs.

== Description

Les types de blocs suivent les noms du standard de fait : le #strong[BlockType]; d'un bloc intégré, ou le type de masque sans espaces d'un bloc de bibliothèque. Les blocs du tableau de bord prennent le nom de leur page d'aide. Les blocs propres à NFlow gardent leur nom.

 Il n'y a pas d'alias : un ancien nom est un type de bloc inconnu. #strong[add\_block];, #strong[sim]; et #strong[NFlow.validate]; donnent le nouveau nom. Les modèles du dépôt ont été convertis par l'outil de mise à niveau NFlow.

 Plusieurs anciens types partageant un même type de bloc ont été fusionnés : le paramètre donné dans le tableau sélectionne l'ancien comportement.

 Les anciens blocs d'étiquette ont été remplacés par les blocs From et Goto ; les ports d'un niveau de diagramme sont des blocs Inport et Outport, numérotés par leur paramètre Port.

 

#table(
  columns: 3,
  table.header([Ancien nom], [Nom actuel], [Paramètres], ),
  [#raw("abs");], [#nlink(<nflow_blocks:math.Abs>)[Abs];], [renommé], 
  [#raw("and");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'AND'"); (fusionné)], 
  [#raw("assignment");], [#nlink(<nflow_blocks:utility.Assignment>)[Assignment];], [renommé], 
  [#raw("atan2");], [#nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];], [#raw("Function = 'atan2'"); (fusionné)], 
  [#raw("backlash");], [#nlink(<nflow_blocks:nonlinear.Backlash>)[Backlash];], [renommé], 
  [#raw("bias");], [#nlink(<nflow_blocks:math.Bias>)[Bias];], [renommé], 
  [#raw("bitClear");], [#nlink(<nflow_blocks:logic.BitClear>)[BitClear];], [renommé], 
  [#raw("bitSet");], [#nlink(<nflow_blocks:logic.BitSet>)[BitSet];], [renommé], 
  [#raw("bitwiseOperator");], [#nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator];], [renommé], 
  [#raw("busAssignment");], [#nlink(<nflow_blocks:utility.BusAssignment>)[BusAssignment];], [renommé], 
  [#raw("busCreator");], [#nlink(<nflow_blocks:utility.BusCreator>)[BusCreator];], [renommé], 
  [#raw("busSelector");], [#nlink(<nflow_blocks:utility.BusSelector>)[BusSelector];], [renommé], 
  [#raw("clock");], [#nlink(<nflow_blocks:source.Clock>)[Clock];], [renommé], 
  [#raw("combinatorialLogic");], [#nlink(<nflow_blocks:logic.CombinatorialLogic>)[CombinatorialLogic];], [renommé], 
  [#raw("compareToConstant");], [#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];], [renommé], 
  [#raw("compareToZero");], [#nlink(<nflow_blocks:logic.CompareToZero>)[CompareToZero];], [renommé], 
  [#raw("complexToMagnitudeAngle");], [#nlink(<nflow_blocks:math.ComplexToMagnitudeAngle>)[ComplexToMagnitudeAngle];], [renommé], 
  [#raw("complexToRealImag");], [#nlink(<nflow_blocks:math.ComplexToRealImag>)[ComplexToRealImag];], [renommé], 
  [#raw("concatenate");], [#nlink(<nflow_blocks:utility.Concatenate>)[Concatenate];], [renommé], 
  [#raw("conjugate");], [#nlink(<nflow_blocks:math.Math>)[Math];], [#raw("Function = 'conj'"); (fusionné)], 
  [#raw("constant");], [#nlink(<nflow_blocks:source.Constant>)[Constant];], [renommé], 
  [#raw("convert");], [#nlink(<nflow_blocks:utility.DataTypeConversion>)[DataTypeConversion];], [renommé], 
  [#raw("coulombViscousFriction");], [#nlink(<nflow_blocks:nonlinear.CoulombicandViscousFriction>)[CoulombicandViscousFriction];], [renommé], 
  [#raw("counterFreeRunning");], [#nlink(<nflow_blocks:source.CounterFree-Running>)[CounterFree-Running];], [renommé], 
  [#raw("counterLimited");], [#nlink(<nflow_blocks:source.CounterLimited>)[CounterLimited];], [renommé], 
  [#raw("dashboardCallbackButton");], [#nlink(<nflow_blocks:dashboard.CallbackButton>)[CallbackButton];], [renommé], 
  [#raw("dashboardCheckBox");], [#nlink(<nflow_blocks:dashboard.CheckBox>)[CheckBox];], [renommé], 
  [#raw("dashboardComboBox");], [#nlink(<nflow_blocks:dashboard.ComboBox>)[ComboBox];], [renommé], 
  [#raw("dashboardDisplay");], [#nlink(<nflow_blocks:dashboard.DashboardDisplay>)[DashboardDisplay];], [renommé], 
  [#raw("dashboardEdit");], [#nlink(<nflow_blocks:dashboard.Edit>)[Edit];], [renommé], 
  [#raw("dashboardGauge");], [#nlink(<nflow_blocks:dashboard.Gauge>)[Gauge];], [renommé], 
  [#raw("dashboardHalfGauge");], [#nlink(<nflow_blocks:dashboard.HalfGauge>)[HalfGauge];], [renommé], 
  [#raw("dashboardKnob");], [#nlink(<nflow_blocks:dashboard.Knob>)[Knob];], [renommé], 
  [#raw("dashboardLamp");], [#nlink(<nflow_blocks:dashboard.Lamp>)[Lamp];], [renommé], 
  [#raw("dashboardLinearGauge");], [#nlink(<nflow_blocks:dashboard.LinearGauge>)[LinearGauge];], [renommé], 
  [#raw("dashboardMultiStateImage");], [#nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage];], [renommé], 
  [#raw("dashboardPushButton");], [#nlink(<nflow_blocks:dashboard.PushButton>)[PushButton];], [renommé], 
  [#raw("dashboardQuarterGauge");], [#nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge];], [renommé], 
  [#raw("dashboardRadioButton");], [#nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton];], [renommé], 
  [#raw("dashboardRockerSwitch");], [#nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch];], [renommé], 
  [#raw("dashboardRotarySwitch");], [#nlink(<nflow_blocks:dashboard.RotarySwitch>)[RotarySwitch];], [renommé], 
  [#raw("dashboardScope");], [#nlink(<nflow_blocks:dashboard.DashboardScope>)[DashboardScope];], [renommé], 
  [#raw("dashboardSlider");], [#nlink(<nflow_blocks:dashboard.Slider>)[Slider];], [renommé], 
  [#raw("dashboardSliderSwitch");], [#nlink(<nflow_blocks:dashboard.SliderSwitch>)[SliderSwitch];], [renommé], 
  [#raw("dashboardToggleSwitch");], [#nlink(<nflow_blocks:dashboard.ToggleSwitch>)[ToggleSwitch];], [renommé], 
  [#raw("dataStoreMemory");], [#nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory];], [renommé], 
  [#raw("dataStoreRead");], [#nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead];], [renommé], 
  [#raw("dataStoreWrite");], [#nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite];], [renommé], 
  [#raw("ddelay");], [#nlink(<nflow_blocks:discrete.Delay>)[Delay];], [renommé], 
  [#raw("deadZone");], [#nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone];], [renommé], 
  [#raw("delay");], [#nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay];], [renommé], 
  [#raw("demux");], [#nlink(<nflow_blocks:utility.Demux>)[Demux];], [renommé], 
  [#raw("derivative");], [#nlink(<nflow_blocks:continuous.Derivative>)[Derivative];], [renommé], 
  [#raw("detectChange");], [#nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange];], [renommé], 
  [#raw("detectDecrease");], [#nlink(<nflow_blocks:discrete.DetectDecrease>)[DetectDecrease];], [renommé], 
  [#raw("detectIncrease");], [#nlink(<nflow_blocks:discrete.DetectIncrease>)[DetectIncrease];], [renommé], 
  [#raw("difference");], [#nlink(<nflow_blocks:discrete.Difference>)[Difference];], [renommé], 
  [#raw("directLookup");], [#nlink(<nflow_blocks:lookup.LookupNDDirect>)[LookupNDDirect];], [renommé], 
  [#raw("display");], [#nlink(<nflow_blocks:sink.Display>)[Display];], [renommé], 
  [#raw("divide");], [#nlink(<nflow_blocks:math.Product>)[Product];], [#raw("Inputs = '*/'"); (fusionné)], 
  [#raw("dotProduct");], [#nlink(<nflow_blocks:math.DotProduct>)[DotProduct];], [renommé], 
  [#raw("dstateSpace");], [#nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace];], [renommé], 
  [#raw("dtf");], [#nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn];], [renommé], 
  [#raw("enumeratedConstant");], [#nlink(<nflow_blocks:source.EnumeratedConstant>)[EnumeratedConstant];], [renommé], 
  [#raw("expression");], [#nlink(<nflow_blocks:userdefined.Fcn>)[Fcn];], [renommé], 
  [#raw("extractBits");], [#nlink(<nflow_blocks:logic.ExtractBits>)[ExtractBits];], [renommé], 
  [#raw("fallingEdge");], [#nlink(<nflow_blocks:discrete.DetectFallNegative>)[DetectFallNegative];], [renommé], 
  [#raw("fileSink");], [#nlink(<nflow_blocks:sink.ToFile>)[ToFile];], [renommé], 
  [#raw("fileSource");], [#nlink(<nflow_blocks:source.FromFile>)[FromFile];], [renommé], 
  [#raw("fromWorkspace");], [#nlink(<nflow_blocks:source.FromWorkspace>)[FromWorkspace];], [renommé], 
  [#raw("functionCallGenerator");], [#nlink(<nflow_blocks:utility.Function-CallGenerator>)[Function-CallGenerator];], [renommé], 
  [#raw("gain");], [#nlink(<nflow_blocks:math.Gain>)[Gain];], [renommé], 
  [#raw("hitCrossing");], [#nlink(<nflow_blocks:nonlinear.HitCross>)[HitCross];], [renommé], 
  [#raw("hysteresis");], [#nlink(<nflow_blocks:nonlinear.Relay>)[Relay];], [renommé], 
  [#raw("if");], [#nlink(<nflow_blocks:logic.If>)[If];], [renommé], 
  [#raw("initialCondition");], [#nlink(<nflow_blocks:utility.InitialCondition>)[InitialCondition];], [renommé], 
  [#raw("integrator");], [#nlink(<nflow_blocks:continuous.Integrator>)[Integrator];], [renommé], 
  [#raw("interpolationPrelookup");], [#nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D];], [renommé], 
  [#raw("intervalTest");], [#nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest];], [renommé], 
  [#raw("intervalTestDynamic");], [#nlink(<nflow_blocks:logic.IntervalTestDynamic>)[IntervalTestDynamic];], [renommé], 
  [#raw("labelSink");], [#nlink(<nflow_blocks:sink.Goto>)[Goto];], [remplacé ; un port de son niveau devient #nlink(<nflow_blocks:sink.Outport>)[Outport];], 
  [#raw("labelSource");], [#nlink(<nflow_blocks:source.From>)[From];], [remplacé ; un port de son niveau devient #nlink(<nflow_blocks:source.Inport>)[Inport];], 
  [#raw("logicalOperator");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [renommé], 
  [#raw("lookup1D");], [#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];], [#raw("NumberOfTableDimensions = '1'"); (fusionné)], 
  [#raw("lookup2D");], [#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];], [#raw("NumberOfTableDimensions = '2'"); (fusionné)], 
  [#raw("lookupDynamic");], [#nlink(<nflow_blocks:lookup.LookupTableDynamic>)[LookupTableDynamic];], [renommé], 
  [#raw("lookupND");], [#nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];], [renommé], 
  [#raw("magnitudeAngleToComplex");], [#nlink(<nflow_blocks:math.MagnitudeAngleToComplex>)[MagnitudeAngleToComplex];], [renommé], 
  [#raw("mathFunction");], [#nlink(<nflow_blocks:math.Math>)[Math];], [renommé], 
  [#raw("matmul");], [#nlink(<nflow_blocks:math.Product>)[Product];], [#raw("Inputs = '**'");, #raw("Multiplication = 'Matrix(*)'"); (fusionné)], 
  [#raw("max");], [#nlink(<nflow_blocks:math.MinMax>)[MinMax];], [#raw("Function = 'max'");, #raw("Inputs = '2'"); (fusionné)], 
  [#raw("merge");], [#nlink(<nflow_blocks:utility.Merge>)[Merge];], [renommé], 
  [#raw("min");], [#nlink(<nflow_blocks:math.MinMax>)[MinMax];], [#raw("Function = 'min'");, #raw("Inputs = '2'"); (fusionné)], 
  [#raw("modelReference");], [#raw("ModelReference");], [renommé], 
  [#raw("mult");], [#nlink(<nflow_blocks:math.Product>)[Product];], [renommé], 
  [#raw("multiportSwitch");], [#nlink(<nflow_blocks:utility.MultiPortSwitch>)[MultiPortSwitch];], [renommé], 
  [#raw("mux");], [#nlink(<nflow_blocks:utility.Mux>)[Mux];], [renommé], 
  [#raw("negate");], [#nlink(<nflow_blocks:math.UnaryMinus>)[UnaryMinus];], [renommé], 
  [#raw("noise");], [#nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber];], [renommé], 
  [#raw("not");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'NOT'"); (fusionné)], 
  [#raw("or");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'OR'"); (fusionné)], 
  [#raw("pid");], [#nlink(<nflow_blocks:continuous.PID1dof>)[PID1dof];], [renommé], 
  [#raw("polynomial");], [#nlink(<nflow_blocks:math.Polyval>)[Polyval];], [renommé], 
  [#raw("prelookup");], [#nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup];], [renommé], 
  [#raw("productOfElements");], [#nlink(<nflow_blocks:math.Product>)[Product];], [#raw("Inputs = '*'"); (fusionné)], 
  [#raw("pulse");], [#nlink(<nflow_blocks:source.DiscretePulseGenerator>)[DiscretePulseGenerator];], [renommé], 
  [#raw("quantizer");], [#nlink(<nflow_blocks:nonlinear.Quantizer>)[Quantizer];], [renommé], 
  [#raw("ramp");], [#nlink(<nflow_blocks:source.Ramp>)[Ramp];], [renommé], 
  [#raw("rate");], [#nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter];], [renommé], 
  [#raw("rateTransition");], [#nlink(<nflow_blocks:discrete.RateTransition>)[RateTransition];], [renommé], 
  [#raw("realImagToComplex");], [#nlink(<nflow_blocks:math.RealImagToComplex>)[RealImagToComplex];], [renommé], 
  [#raw("relationalOperator");], [#nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];], [renommé], 
  [#raw("repeatingSequenceInterpolated");], [#nlink(<nflow_blocks:source.RepeatingSequenceInterpolated>)[RepeatingSequenceInterpolated];], [renommé], 
  [#raw("repeatingSequenceStair");], [#nlink(<nflow_blocks:source.RepeatingSequenceStair>)[RepeatingSequenceStair];], [renommé], 
  [#raw("reshape");], [#nlink(<nflow_blocks:utility.Reshape>)[Reshape];], [renommé], 
  [#raw("risingEdge");], [#nlink(<nflow_blocks:discrete.DetectRisePositive>)[DetectRisePositive];], [renommé], 
  [#raw("roundingFunction");], [#nlink(<nflow_blocks:math.Rounding>)[Rounding];], [renommé], 
  [#raw("saturation");], [#nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate];], [renommé], 
  [#raw("scope");], [#nlink(<nflow_blocks:sink.Scope>)[Scope];], [renommé], 
  [#raw("selector");], [#nlink(<nflow_blocks:utility.Selector>)[Selector];], [renommé], 
  [#raw("shiftArithmetic");], [#nlink(<nflow_blocks:logic.ArithShift>)[ArithShift];], [renommé], 
  [#raw("sign");], [#nlink(<nflow_blocks:math.Signum>)[Signum];], [renommé], 
  [#raw("signalConversion");], [#nlink(<nflow_blocks:utility.SignalConversion>)[SignalConversion];], [renommé], 
  [#raw("signalGenerator");], [#nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator];], [renommé], 
  [#raw("sine");], [#nlink(<nflow_blocks:source.Sin>)[Sin];], [renommé], 
  [#raw("sqrt");], [#nlink(<nflow_blocks:math.Sqrt>)[Sqrt];], [renommé], 
  [#raw("stateSpace");], [#nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace];], [renommé], 
  [#raw("step");], [#nlink(<nflow_blocks:source.Step>)[Step];], [renommé], 
  [#raw("stopSimulation");], [#nlink(<nflow_blocks:sink.Stop>)[Stop];], [renommé], 
  [#raw("subsystem");], [#nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];], [renommé], 
  [#raw("sum");], [#nlink(<nflow_blocks:math.Sum>)[Sum];], [renommé], 
  [#raw("sumElements");], [#nlink(<nflow_blocks:math.Sum>)[Sum];], [#raw("Inputs = '+'"); (fusionné)], 
  [#raw("switch");], [#nlink(<nflow_blocks:utility.Switch>)[Switch];], [renommé], 
  [#raw("switchCase");], [#nlink(<nflow_blocks:logic.SwitchCase>)[SwitchCase];], [renommé], 
  [#raw("terminator");], [#nlink(<nflow_blocks:sink.Terminator>)[Terminator];], [renommé], 
  [#raw("tf");], [#nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn];], [renommé], 
  [#raw("toWorkspace");], [#nlink(<nflow_blocks:sink.ToWorkspace>)[ToWorkspace];], [renommé], 
  [#raw("toggleSwitch");], [#nlink(<nflow_blocks:utility.ManualSwitch>)[ManualSwitch];], [renommé], 
  [#raw("trigFunction");], [#nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry];], [renommé], 
  [#raw("unitConversion");], [#nlink(<nflow_blocks:math.UnitConversion>)[UnitConversion];], [renommé], 
  [#raw("unitDelay");], [#nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay];], [renommé], 
  [#raw("width");], [#nlink(<nflow_blocks:utility.Width>)[Width];], [renommé], 
  [#raw("wrapToZero");], [#nlink(<nflow_blocks:math.WrapToZero>)[WrapToZero];], [renommé], 
  [#raw("xor");], [#nlink(<nflow_blocks:logic.Logic>)[Logic];], [#raw("Operator = 'XOR'"); (fusionné)], 
  [#raw("zoh");], [#nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold];], [renommé], 
)
 #strong[Noms et valeurs de paramètres];

 Les noms et valeurs de paramètres suivent aussi le standard de fait, sans alias : un ancien nom ou une ancienne valeur est refusé avant une simulation, avant une génération de code et par #strong[NFlow.validate];, avec une erreur qui nomme celui ou celle attendu. Le Function de Trigonometry et de Sqrt, l'Operator de Rounding, le Function de MinMax ainsi que l'InterpMethod et l'ExtrapMethod de Lookup\_n-D n'acceptent que les valeurs listées sur leurs pages.

 

#table(
  columns: 3,
  table.header([Bloc et paramètre], [Anciennes valeurs], [Valeurs actuelles], ),
  [Switch #raw("Criteria");], [#raw("'ge'");, #raw("'gt'");, #raw("'ne'");], [#raw("'u2 >= Threshold'");, #raw("'u2 > Threshold'");, #raw("'u2 ~= 0'"); (pour remplacer un ancien critère d'inégalité avec un Threshold non nul, soustrayez Threshold de l'entrée de commande)], 
  [RelationalOperator #raw("Operator");, CompareToConstant et CompareToZero #raw("relop");], [#raw("'ge'");, #raw("'gt'");, #raw("'le'");, #raw("'lt'");, #raw("'eq'");, #raw("'ne'");, #raw("'!='");], [#raw("'>='");, #raw("'>'");, #raw("'<='");, #raw("'<'");, #raw("'=='");, #raw("'~='");, #raw("'~='");], 
  [Logic #raw("Operator");], [#raw("'XNOR'");], [#raw("'NXOR'");], 
  [Math #raw("Function");], [#raw("'sin'");, #raw("'cos'");, #raw("'tan'");, #raw("'asin'");, #raw("'acos'");, #raw("'atan'");, #raw("'sinh'");, #raw("'cosh'");, #raw("'tanh'");], [bloc Trigonometry, même #raw("Function");], 
  [Math #raw("Function");], [#raw("'sqrt'");], [bloc Sqrt], 
  [Math #raw("Function");], [#raw("'sign'");], [bloc Signum], 
  [Relay], [#raw("uHigh");, #raw("uLow");, #raw("yHigh");, #raw("yLow");], [#raw("OnSwitchValue");, #raw("OffSwitchValue");, #raw("OnOutputValue");, #raw("OffOutputValue"); (la conversion écrit OnSwitchValue 1 et OffSwitchValue -1 quand les anciens seuils n'étaient pas renseignés)], 
)

== Voir aussi

#nlink(<nflow_engine:add_block>)[add\_block];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

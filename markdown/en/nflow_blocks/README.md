# NFlow blocks


    
The nflow_blocks module provides the simulation blocks used by NFlow, including their ports, parameters, phases, and runtime behavior.

    
NFlow is currently released as **1.0.0-beta.1**: it is functional and tested, but details of its interfaces and file format may still evolve based on feedback.

  

## Electrical (acausal)


    
Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

  

### Functions

- [CCC](acausal_electrical/CCC.md) - Current-controlled current source: i_pn = gain i_cp (the sense branch cp-cn is a short).
- [CCV](acausal_electrical/CCV.md) - Current-controlled voltage source: v_pn = gain i_cp (the sense branch cp-cn is a short).
- [Capacitor](acausal_electrical/Capacitor.md) - Ideal linear capacitor: i = C dv/dt.
- [Conductor](acausal_electrical/Conductor.md) - Ideal linear conductor: i = G (v_p - v_n).
- [ConstantCurrent](acausal_electrical/ConstantCurrent.md) - Constant current source: current I flows p -> n.
- [ConstantVoltage](acausal_electrical/ConstantVoltage.md) - Constant voltage source: v_p - v_n = V.
- [CurrentSensor](acausal_electrical/CurrentSensor.md) - Measures the branch current p -> n (ideal ammeter).
- [Diode](acausal_electrical/Diode.md) - Exponential (Shockley) diode: i = Is (exp(vd/Vt) - 1).
- [ExpSineCurrent](acausal_electrical/ExpSineCurrent.md) - Exponentially damped sine current source.
- [ExpSineVoltage](acausal_electrical/ExpSineVoltage.md) - Exponentially damped sine voltage source.
- [Ground](acausal_electrical/Ground.md) - Reference node (0 V) for an electrical island.
- [Gyrator](acausal_electrical/Gyrator.md) - Gyrator: i1 = G2 v2, i2 = -G1 v1 (across<->through transducer).
- [HeatingResistor](acausal_electrical/HeatingResistor.md) - Resistor that dissipates its power P = v^2 / R as heat into a thermal port.
- [IdealDiode](acausal_electrical/IdealDiode.md) - Ideal diode switching at the knee voltage Vknee: off below it (leak conductance Goff), on above it (on-resistance Ron in series with Vknee); the mode flip is an event.
- [IdealOpAmp](acausal_electrical/IdealOpAmp.md) - Ideal op-amp (nullor): virtual short e_+ = e_-, output current free.
- [IdealSwitch](acausal_electrical/IdealSwitch.md) - Ideal switch: control > 0.5 -> closed short, else open (i = 0).
- [IdealTransformer](acausal_electrical/IdealTransformer.md) - Ideal transformer: v1 = n v2, i2 = -n i1 (structural, no state storage).
- [Idle](acausal_electrical/Idle.md) - Ideal open branch: i = 0 (branch voltage free).
- [Inductor](acausal_electrical/Inductor.md) - Ideal linear inductor: v = L di/dt.
- [NMOS](acausal_electrical/NMOS.md) - N-channel MOSFET (square law): drain, gate and source pins.
- [NPN](acausal_electrical/NPN.md) - NPN bipolar transistor (Ebers-Moll): collector, base and emitter pins.
- [PMOS](acausal_electrical/PMOS.md) - P-channel MOSFET (square law): drain, gate and source pins.
- [PNP](acausal_electrical/PNP.md) - PNP bipolar transistor (Ebers-Moll): collector, base and emitter pins.
- [PotentialSensor](acausal_electrical/PotentialSensor.md) - Measures the absolute node potential.
- [RampCurrent](acausal_electrical/RampCurrent.md) - Ramp current source: i = Slope (t - StartTime) for t >= StartTime, else 0.
- [RampVoltage](acausal_electrical/RampVoltage.md) - Ramp voltage source: v = Slope (t - StartTime) for t >= StartTime, else 0.
- [Resistor](acausal_electrical/Resistor.md) - Ideal linear resistor: i = (v_p - v_n) / R.
- [Short](acausal_electrical/Short.md) - Ideal short circuit: e_p = e_n (branch current free).
- [SignalCurrent](acausal_electrical/SignalCurrent.md) - Current source driven by the input signal.
- [SignalVoltage](acausal_electrical/SignalVoltage.md) - Voltage source driven by the input signal.
- [SineCurrent](acausal_electrical/SineCurrent.md) - Sine current source: i = Amplitude sin(2 pi Frequency t + Phase).
- [SineVoltage](acausal_electrical/SineVoltage.md) - Sine voltage source: v = Amplitude sin(2 pi Frequency t + Phase).
- [TrapezoidCurrent](acausal_electrical/TrapezoidCurrent.md) - Trapezoidal current source (continuous ramp-up / hold / ramp-down).
- [TrapezoidVoltage](acausal_electrical/TrapezoidVoltage.md) - Trapezoidal voltage source (continuous ramp-up / hold / ramp-down).
- [VCC](acausal_electrical/VCC.md) - Voltage-controlled current source: i = gain (v_cp - v_cn).
- [VCV](acausal_electrical/VCV.md) - Voltage-controlled voltage source: v_pn = gain (v_cp - v_cn).
- [VariableCapacitor](acausal_electrical/VariableCapacitor.md) - Capacitor whose capacitance C is set by a signal (exact charge Q formulation).
- [VariableConductor](acausal_electrical/VariableConductor.md) - Conductor whose conductance G is set by the input signal.
- [VariableInductor](acausal_electrical/VariableInductor.md) - Inductor whose inductance L is set by a signal (exact flux phi formulation).
- [VariableResistor](acausal_electrical/VariableResistor.md) - Resistor whose resistance R is set by the input signal.
- [VoltageSensor](acausal_electrical/VoltageSensor.md) - Measures the voltage v_p - v_n (ideal, no loading).
- [ZDiode](acausal_electrical/ZDiode.md) - Zener diode: forward Shockley conduction plus reverse breakdown at -Vz.

## Planar (acausal)


    
Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

  

### Functions

- [PlanarAccelerationSensor](acausal_planar/PlanarAccelerationSensor.md) - Absolute acceleration of the body at frame a along the chosen axis (x, y) or the angular acceleration (alpha).
- [PlanarBody](acausal_planar/PlanarBody.md) - Rigid body: mass m, central inertia I; six states (xc, yc, phi, vx, vy, w). Named frames are body-fixed offsets from the COM.
- [PlanarDamper](acausal_planar/PlanarDamper.md) - Linear 2D damper between the points at frames a and b: F = -d dv.
- [PlanarDistance](acausal_planar/PlanarDistance.md) - Rigid rod: holds a fixed distance L between the points at frames a and b.
- [PlanarDistanceSensor](acausal_planar/PlanarDistanceSensor.md) - Distance between the points at frames a and b.
- [PlanarFixed](acausal_planar/PlanarFixed.md) - Frame rigidly fixed at the world point (x, y).
- [PlanarForce](acausal_planar/PlanarForce.md) - External world force (fx, fy) applied at the frame-a point (adds a torque when offset from the COM).
- [PlanarPointMass](acausal_planar/PlanarPointMass.md) - Point mass (no orientation): four states (xc, yc, vx, vy); attach joints at its point.
- [PlanarPositionSensor](acausal_planar/PlanarPositionSensor.md) - Absolute position of the frame-a point along the chosen axis (x, y) or the body angle (phi).
- [PlanarPrismatic](acausal_planar/PlanarPrismatic.md) - Prismatic joint: frame b slides along the world axis (dx, dy) through frame a, relative rotation locked.
- [PlanarRelPositionSensor](acausal_planar/PlanarRelPositionSensor.md) - Relative position of the frame-a point minus the frame-b point along the chosen axis (x, y).
- [PlanarRelativeTorque](acausal_planar/PlanarRelativeTorque.md) - Actuator torque: +tau on the body at frame a, -tau on the body at frame b (drives a joint).
- [PlanarRevolute](acausal_planar/PlanarRevolute.md) - Revolute (pin) joint: frames a and b share position, free relative rotation.
- [PlanarRollingWheel](acausal_planar/PlanarRollingWheel.md) - Wheel at frame a rolls without slipping on the fixed surface line (px,py)+(dx,dy), staying at height radius.
- [PlanarSpring](acausal_planar/PlanarSpring.md) - Linear 2D spring between the points at frames a and b: F = -c dr.
- [PlanarSpringDamper](acausal_planar/PlanarSpringDamper.md) - Linear 2D spring-damper between the points at frames a and b: F = -(c dr + d dv).
- [PlanarTorque](acausal_planar/PlanarTorque.md) - External torque tau applied to the body at frame a.
- [PlanarVelocitySensor](acausal_planar/PlanarVelocitySensor.md) - Absolute velocity of the frame-a point along the chosen axis (x, y) or the angular velocity (omega).
- [PlanarWorld](acausal_planar/PlanarWorld.md) - Inertial world with uniform gravity (down = -y); provides a fixed frame at the origin.

## Rotational (acausal)


    
Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

  

### Functions

- [AngleSensor](acausal_rotational/AngleSensor.md) - Measures the absolute angle of a flange.
- [BearingFriction](acausal_rotational/BearingFriction.md) - Regularised bearing friction (event-free): tau = -tau_c tanh(w / w_eps).
- [Clutch](acausal_rotational/Clutch.md) - Rotational clutch (event-free stick-slip): tau = tau_max tanh((w_a - w_b) / w_eps) reduces the slip toward a common speed.
- [ConstantRotSpeed](acausal_rotational/ConstantRotSpeed.md) - Prescribed motion: the flange rotates at a constant angular velocity w.
- [ConstantTorque](acausal_rotational/ConstantTorque.md) - Constant torque on a flange.
- [EMF](acausal_rotational/EMF.md) - Electro-mechanical converter (motor/generator): back-emf v = k w, torque tau = k i.
- [ElastoBacklash](acausal_rotational/ElastoBacklash.md) - Rotational backlash: elastic torque with a dead zone of total play b.
- [ExpSineTorque](acausal_rotational/ExpSineTorque.md) - Exponentially damped sine torque on a flange.
- [Freewheel](acausal_rotational/Freewheel.md) - One-way clutch: couples flange a to b only while a overruns b (freewheels otherwise).
- [IdealGear](acausal_rotational/IdealGear.md) - Ideal gear phi_a = ratio phi_b (structural node merge, inertia folded).
- [Inertia](acausal_rotational/Inertia.md) - Rotational inertia: J dw/dt = tau_net.
- [LinearSpeedDependentTorque](acausal_rotational/LinearSpeedDependentTorque.md) - Speed-proportional resistance to ground: tau = -d w.
- [QuadraticSpeedDependentTorque](acausal_rotational/QuadraticSpeedDependentTorque.md) - Quadratic (drag) resistance to ground: tau = -d w |w|.
- [RampTorque](acausal_rotational/RampTorque.md) - Ramp torque on a flange: tau = Slope (t - StartTime) for t >= StartTime, else 0.
- [RelAngleSensor](acausal_rotational/RelAngleSensor.md) - Measures the relative angle phi_a - phi_b between two flanges.
- [RelRotSpeedSensor](acausal_rotational/RelRotSpeedSensor.md) - Measures the relative angular velocity w_a - w_b between two flanges.
- [RotAccelerate](acausal_rotational/RotAccelerate.md) - Prescribed motion: the flange angular acceleration follows the input signal.
- [RotBrake](acausal_rotational/RotBrake.md) - Signal-actuated rotational brake to ground: the input sets the peak braking torque.
- [RotDamper](acausal_rotational/RotDamper.md) - Rotational damper: tau = d (w_a - w_b).
- [RotFixed](acausal_rotational/RotFixed.md) - Flange fixed at a prescribed angle phi0.
- [RotSpeed](acausal_rotational/RotSpeed.md) - Prescribed motion: the flange angular velocity follows the input signal.
- [RotSpeedSensor](acausal_rotational/RotSpeedSensor.md) - Measures the absolute angular velocity of a flange.
- [RotSpring](acausal_rotational/RotSpring.md) - Rotational spring: tau = c (phi_a - phi_b).
- [RotSpringDamper](acausal_rotational/RotSpringDamper.md) - Parallel rotational spring and damper: tau = c (phi_a - phi_b) + d (w_a - w_b).
- [SineTorque](acausal_rotational/SineTorque.md) - Sine torque on a flange: tau = Amplitude sin(2 pi Frequency t + Phase).
- [Torque](acausal_rotational/Torque.md) - External torque on a flange, driven by the input signal.
- [Torque2](acausal_rotational/Torque2.md) - Equal and opposite torque between two flanges: +tau on a, -tau on b (signal-driven).
- [TrapezoidTorque](acausal_rotational/TrapezoidTorque.md) - Trapezoidal torque on a flange (continuous ramp-up / hold / ramp-down).

## Thermal (acausal)


    
Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

  

### Functions

- [BodyRadiation](acausal_thermal/BodyRadiation.md) - Radiation (Stefan-Boltzmann): Q_flow = Gr (T_a^4 - T_b^4).
- [Convection](acausal_thermal/Convection.md) - Convection: Q_flow = Gc (T_a - T_b) with a signal-driven coefficient Gc.
- [ConvectiveResistor](acausal_thermal/ConvectiveResistor.md) - Convective resistor: Q_flow = (T_a - T_b) / Rc with a signal-driven Rc.
- [FixedHeatFlow](acausal_thermal/FixedHeatFlow.md) - Constant heat flow Q into the connected port.
- [FixedTemperature](acausal_thermal/FixedTemperature.md) - Boundary at a fixed temperature T.
- [HeatCapacitor](acausal_thermal/HeatCapacitor.md) - Lumped heat capacity: C dT/dt = Q_flow (port referenced to 0).
- [HeatFlowSensor](acausal_thermal/HeatFlowSensor.md) - Measures the heat flow through the connection.
- [PrescribedHeatFlow](acausal_thermal/PrescribedHeatFlow.md) - Heat flow into the port driven by the input signal.
- [PrescribedTemperature](acausal_thermal/PrescribedTemperature.md) - Temperature boundary driven by the input signal.
- [RelTemperatureSensor](acausal_thermal/RelTemperatureSensor.md) - Measures the temperature difference T_a - T_b.
- [TemperatureSensor](acausal_thermal/TemperatureSensor.md) - Measures the absolute temperature of a port.
- [ThermalConductor](acausal_thermal/ThermalConductor.md) - Thermal conductor: Q_flow = G (T_a - T_b).
- [ThermalResistor](acausal_thermal/ThermalResistor.md) - Thermal resistor: Q_flow = (T_a - T_b) / R.

## Translational (acausal)


    
Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

  

### Functions

- [Accelerate](acausal_translational/Accelerate.md) - Prescribed motion: the flange acceleration follows the input signal.
- [Brake](acausal_translational/Brake.md) - Signal-actuated friction brake to ground: the input sets the peak braking force.
- [ConstantForce](acausal_translational/ConstantForce.md) - Constant force on a flange.
- [ConstantSpeed](acausal_translational/ConstantSpeed.md) - Prescribed motion: the flange moves at a constant velocity v.
- [Damper](acausal_translational/Damper.md) - Linear translational damper: F = d (v_a - v_b).
- [ElastoGap](acausal_translational/ElastoGap.md) - One-sided contact spring-damper: acts only while the gap is closed (s_rel < s_rel0).
- [ExpSineForce](acausal_translational/ExpSineForce.md) - Exponentially damped sine force on a flange.
- [Fixed](acausal_translational/Fixed.md) - Flange fixed at a prescribed position s0.
- [Force](acausal_translational/Force.md) - External force on a flange, driven by the input signal.
- [Force2](acausal_translational/Force2.md) - Equal and opposite force between two flanges: +F on a, -F on b (signal-driven).
- [Friction](acausal_translational/Friction.md) - Regularised Coulomb friction (event-free): F = -Fc tanh(v / vEps).
- [Lever](acausal_translational/Lever.md) - Lever (small-angle): s_a = ratio s_b, the arm ratio (structural merge).
- [LinearSpeedDependentForce](acausal_translational/LinearSpeedDependentForce.md) - Speed-proportional resistance to ground: F = -d v.
- [Mass](acausal_translational/Mass.md) - Sliding mass with inertia: m dv/dt = F_net.
- [MassWithWeight](acausal_translational/MassWithWeight.md) - Sliding mass under gravity: m dv/dt = F_net - m g (expands to Mass + ConstantForce).
- [PositionSensor](acausal_translational/PositionSensor.md) - Measures the absolute position of a flange.
- [Pulley](acausal_translational/Pulley.md) - Ideal pulley: s_a = ratio s_b (structural merge; ratio = radius ratio).
- [QuadraticSpeedDependentForce](acausal_translational/QuadraticSpeedDependentForce.md) - Quadratic (drag) resistance to ground: F = -d v |v|.
- [RampForce](acausal_translational/RampForce.md) - Ramp force on a flange: F = Slope (t - StartTime) for t >= StartTime, else 0.
- [RelPositionSensor](acausal_translational/RelPositionSensor.md) - Measures the relative position s_a - s_b between two flanges.
- [RelSpeedSensor](acausal_translational/RelSpeedSensor.md) - Measures the relative velocity v_a - v_b between two flanges.
- [Rod](acausal_translational/Rod.md) - Rigid massless rod: s_a = s_b (structural merge; ratio defaults to 1).
- [SineForce](acausal_translational/SineForce.md) - Sine force on a flange: F = Amplitude sin(2 pi Frequency t + Phase).
- [SlidingMass](acausal_translational/SlidingMass.md) - Sliding mass of length L: m dv/dt = F_net (L is geometric, does not affect the dynamics).
- [Speed](acausal_translational/Speed.md) - Prescribed motion: the flange velocity follows the input signal.
- [SpeedSensor](acausal_translational/SpeedSensor.md) - Measures the absolute velocity of a flange.
- [Spring](acausal_translational/Spring.md) - Linear translational spring: F = k (s_a - s_b).
- [SpringDamper](acausal_translational/SpringDamper.md) - Parallel spring and damper: F = k (s_a - s_b) + d (v_a - v_b).
- [TranslationalEMF](acausal_translational/TranslationalEMF.md) - Linear electro-mechanical converter: back-emf v = k v_flange, force F = k i.
- [TrapezoidForce](acausal_translational/TrapezoidForce.md) - Trapezoidal force on a flange (continuous ramp-up / hold / ramp-down).

## Continuous blocks


    
Stateful continuous-time blocks updated with the simulation step.

  

### Functions

- [Derivative](continuous/Derivative.md) - Estimates the time derivative of an input.
- [Integrator](continuous/Integrator.md) - Integrates the input over time with optional clamps.
- [PID1dof](continuous/PID1dof.md) - The PID controller of the de facto standard, continuous-time or discrete-time, with output limits and anti-windup.
- [StateSpace](continuous/StateSpace.md) - Implements a scalar continuous state-space model.
- [TransferFcn](continuous/TransferFcn.md) - Implements a continuous transfer function approximation.
- [TransportDelay](continuous/TransportDelay.md) - Delays a signal with a circular buffer.
- [ZeroPole](continuous/ZeroPole.md) - Continuous transfer function given by its zeros, poles and gain.
- [constraint](continuous/constraint.md) - Algebraic (differential-algebraic) constraint state solved by the DAE solver.
- [hpf](continuous/hpf.md) - Applies a first-order high-pass filter.
- [lpf](continuous/lpf.md) - Applies a first-order low-pass filter.

## Dashboard blocks


    
Interactive dashboard widgets that bind to signals and parameters to observe or drive a running model.

  

### Functions

- [CallbackButton](dashboard/CallbackButton.md) - Runs a callback and writes a value when clicked.
- [CheckBox](dashboard/CheckBox.md) - Toggles a bound parameter between two values with a check box.
- [ComboBox](dashboard/ComboBox.md) - Selects one of several values from a drop-down list.
- [DashboardDisplay](dashboard/DashboardDisplay.md) - Shows the current value of a bound signal as formatted text.
- [DashboardScope](dashboard/DashboardScope.md) - Plots bound signals against simulation time on a multi-channel scope.
- [Edit](dashboard/Edit.md) - Lets you type a value that is written to a bound parameter.
- [Gauge](dashboard/Gauge.md) - Displays a bound signal as a needle on a circular scale.
- [HalfGauge](dashboard/HalfGauge.md) - Displays a bound signal on a 180-degree semicircular scale.
- [Knob](dashboard/Knob.md) - Sets a bound parameter by turning a rotary knob.
- [Lamp](dashboard/Lamp.md) - Shows a colored indicator that changes with a bound signal.
- [LinearGauge](dashboard/LinearGauge.md) - Displays a bound signal on a straight linear scale.
- [MultiStateImage](dashboard/MultiStateImage.md) - Shows one of several images selected by a bound signal.
- [PushButton](dashboard/PushButton.md) - Writes a value to a bound parameter while pressed or toggled.
- [QuarterGauge](dashboard/QuarterGauge.md) - Displays a bound signal on a 90-degree quarter scale.
- [RadioButton](dashboard/RadioButton.md) - Selects one of several values with a group of radio buttons.
- [RockerSwitch](dashboard/RockerSwitch.md) - Toggles a bound parameter between two states with a rocker.
- [RotarySwitch](dashboard/RotarySwitch.md) - Selects one of several states with a rotary selector.
- [Slider](dashboard/Slider.md) - Sets a bound parameter by dragging a linear slider.
- [SliderSwitch](dashboard/SliderSwitch.md) - Toggles a bound parameter between two states with a sliding switch.
- [ToggleSwitch](dashboard/ToggleSwitch.md) - Toggles a bound parameter between two states with a toggle switch.

## Discrete blocks


    
Sampled blocks that store values, histories, or discrete states.

  

### Functions

- [Delay](discrete/Delay.md) - Delays a sampled signal by an integer number of samples.
- [DetectChange](discrete/DetectChange.md) - Outputs 1 on any step where the input differs from the previous step.
- [DetectDecrease](discrete/DetectDecrease.md) - Outputs 1 when the input strictly decreases from the previous step.
- [DetectFallNegative](discrete/DetectFallNegative.md) - Outputs 1 on the step where the input crosses from >= 0 to < 0.
- [DetectIncrease](discrete/DetectIncrease.md) - Outputs 1 when the input strictly increases from the previous step.
- [DetectRisePositive](discrete/DetectRisePositive.md) - Outputs 1 on the step where the input crosses from <= 0 to > 0.
- [Difference](discrete/Difference.md) - Outputs the difference from the previous input.
- [DiscreteDerivative](discrete/DiscreteDerivative.md) - Discrete-time derivative: y(k) = K u(k)/Ts - K u(k-1)/Ts.
- [DiscreteFilter](discrete/DiscreteFilter.md) - Discrete filter with numerator and denominator in ascending powers of z^-1.
- [DiscreteFir](discrete/DiscreteFir.md) - Finite impulse response filter: y(k) = h0 u(k) + h1 u(k-1) + ... + hn u(k-n).
- [DiscreteIntegrator](discrete/DiscreteIntegrator.md) - Integrates or accumulates a signal in discrete time.
- [DiscreteStateSpace](discrete/DiscreteStateSpace.md) - Implements a scalar discrete state-space model.
- [DiscreteTransferFcn](discrete/DiscreteTransferFcn.md) - Implements a discrete transfer function.
- [DiscreteZeroPole](discrete/DiscreteZeroPole.md) - Discrete transfer function given by its zeros, poles and gain.
- [Memory](discrete/Memory.md) - Outputs its input from the previous major step.
- [RateTransition](discrete/RateTransition.md) - Resamples a signal at its own sample time (zero-order hold).
- [TappedDelayLine](discrete/TappedDelayLine.md) - Outputs the last N samples of a scalar signal as a vector.
- [UnitDelay](discrete/UnitDelay.md) - Delays the input by one update.
- [ZeroOrderHold](discrete/ZeroOrderHold.md) - Samples an input and holds the last sampled value.
- [foh](discrete/foh.md) - First-order hold for sampled input values.

## FMI and Modelica blocks


    
Blocks that import, execute, or compile Functional Mock-up Units and models.

  

### Functions

- [fmu](fmi/fmu.md) - Runs a co-simulation FMU inside an NFlow diagram.
- [fmuMe](fmi/fmuMe.md) - Integrates a model-exchange FMU with the NFlow solver.
- [modelica](fmi/modelica.md) - Compiles a Modelica model and uses it as an NFlow block.

## Logic blocks


    
Boolean and comparison blocks for numeric signals.

  

### Functions

- [ArithShift](logic/ArithShift.md) - Arithmetic bit shift left/right by ShiftNumber (signed 64-bit).
- [BitClear](logic/BitClear.md) - Clears the bit at position BitIndex of the integer input to 0.
- [BitSet](logic/BitSet.md) - Sets the bit at position BitIndex of the integer input to 1.
- [BitwiseOperator](logic/BitwiseOperator.md) - Bit-wise AND/OR/XOR/NAND/NOR/NOT of the input against a constant BitMask.
- [CombinatorialLogic](logic/CombinatorialLogic.md) - Truth-table lookup: an N-bit input vector indexes a 2^N-entry TruthTable.
- [CompareToConstant](logic/CompareToConstant.md) - Compares one input to a constant.
- [CompareToZero](logic/CompareToZero.md) - Compares one input to zero.
- [ExtractBits](logic/ExtractBits.md) - Extracts NumBitsToExtract bits starting at StartBit, right-aligned.
- [If](logic/If.md) - Selects an action output from a boolean expression over the inputs.
- [IntervalTest](logic/IntervalTest.md) - Outputs 1 when the input lies within [LowerLimit, UpperLimit], else 0.
- [IntervalTestDynamic](logic/IntervalTestDynamic.md) - Like IntervalTest but the bounds come from input ports (lo, u, up).
- [Logic](logic/Logic.md) - Configurable logical AND/OR/NAND/NOR/XOR/NXOR/NOT of the inputs.
- [RelationalOperator](logic/RelationalOperator.md) - Compares two input signals.
- [SwitchCase](logic/SwitchCase.md) - Routes an integer control to one of several action outputs.

## Lookup Tables


    
Interpolated and direct lookup-table blocks (1-D, 2-D, n-D and direct).

  

### Functions

- [Interpolation_n-D](lookup/Interpolation_n-D.md) - Interpolates a static Table from a PreLookup [k, f] pair.
- [LookupNDDirect](lookup/LookupNDDirect.md) - Direct (n-D) lookup table without interpolation.
- [LookupTableDynamic](lookup/LookupTableDynamic.md) - 1-D interpolated lookup with breakpoints and table taken from input ports.
- [Lookup_n-D](lookup/Lookup_n-D.md) - n-D lookup table: interpolation of a static table at one coordinate per dimension.
- [PreLookup](lookup/PreLookup.md) - Computes the interval index k and fraction f for a shared breakpoint search.

## Math blocks


    
Algebraic scalar math operations.

  

### Functions

- [Abs](math/Abs.md) - Outputs the absolute value of its input.
- [Bias](math/Bias.md) - Adds a constant bias to the input.
- [Cart2Polar](math/Cart2Polar.md) - Converts Cartesian coordinates to polar coordinates.
- [ComplexToMagnitudeAngle](math/ComplexToMagnitudeAngle.md) - Outputs the magnitude and angle of a complex signal.
- [ComplexToRealImag](math/ComplexToRealImag.md) - Splits a complex signal into real and imaginary outputs.
- [DotProduct](math/DotProduct.md) - Dot product of two vector inputs.
- [Gain](math/Gain.md) - Multiplies the input by a scalar or vector gain, element by element.
- [MagnitudeAngleToComplex](math/MagnitudeAngleToComplex.md) - Builds a complex signal from magnitude and angle inputs.
- [Math](math/Math.md) - Mathematical function of the input.
- [MinMax](math/MinMax.md) - Minimum or maximum of the inputs, or of the elements of one input.
- [Polar2Cart](math/Polar2Cart.md) - Converts polar coordinates to Cartesian coordinates.
- [Polyval](math/Polyval.md) - Evaluates a polynomial with constant Coefficients (highest power first).
- [Product](math/Product.md) - Multiplies connected inputs.
- [RealImagToComplex](math/RealImagToComplex.md) - Builds a complex signal from real and imaginary inputs.
- [Rounding](math/Rounding.md) - Rounds the input to an integer value.
- [Signum](math/Signum.md) - Signum of the input (-1, 0 or +1).
- [Sqrt](math/Sqrt.md) - Square-root family of the input.
- [Sum](math/Sum.md) - Adds connected inputs with configurable signs.
- [Trigonometry](math/Trigonometry.md) - Trigonometric function of the input.
- [UnaryMinus](math/UnaryMinus.md) - Negates the input signal.
- [UnitConversion](math/UnitConversion.md) - Converts a signal from one unit to another.
- [WrapToZero](math/WrapToZero.md) - Outputs 0 when the input reaches Threshold, else passes it through.
- [crossProduct](math/crossProduct.md) - Cross product of two 3-element vectors.

## Nonlinear blocks


    
Blocks with saturation, thresholds, hysteresis, or rate limits.

  

### Functions

- [Backlash](nonlinear/Backlash.md) - Models backlash with a dead band around the previous output.
- [CoulombicandViscousFriction](nonlinear/CoulombicandViscousFriction.md) - Static friction: viscous term Gain*u plus signed Coulomb term Offset*sign(u).
- [DeadZone](nonlinear/DeadZone.md) - Suppresses values inside a dead zone.
- [DeadZoneDynamic](nonlinear/DeadZoneDynamic.md) - Zero output inside a zone given by two input signals.
- [HitCross](nonlinear/HitCross.md) - Outputs 1 on the step where the input crosses HitCrossingOffset.
- [Quantizer](nonlinear/Quantizer.md) - Rounds the input to the nearest interval.
- [RateLimiter](nonlinear/RateLimiter.md) - Limits rising and falling signal rates.
- [RateLimiterDynamic](nonlinear/RateLimiterDynamic.md) - Limits the rising and falling rates of a signal to slopes given by two input signals.
- [Relay](nonlinear/Relay.md) - Relay: latching two-threshold switch (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).
- [Saturate](nonlinear/Saturate.md) - Clamps the input between LowerLimit and UpperLimit.
- [SaturationDynamic](nonlinear/SaturationDynamic.md) - Bounds a signal to limits given by two input signals.

## Native plugin development


    
Functions used to build native (C++) block plugins for NFlow.

  

### Functions

- [dlgetnflowincludes](plugin_development/dlgetnflowincludes.md) - Returns the include directories required to build a native nflow block plugin.
- [dlgetnflowlibraries](plugin_development/dlgetnflowlibraries.md) - Returns the libraries a native nflow block plugin must link against.

## Sink blocks


    
Blocks that consume, display, or name signals.

  

### Functions

- [Assertion](sink/Assertion.md) - Checks that its input is nonzero at every step.
- [Display](sink/Display.md) - Stores the latest input value for display.
- [Goto](sink/Goto.md) - Sends its input signal to the From blocks with the same tag.
- [Outport](sink/Outport.md) - Output port of a model or of a subsystem.
- [Scope](sink/Scope.md) - Stores time-series samples for display.
- [Stop](sink/Stop.md) - Ends the run at the end of the step where its input first becomes nonzero.
- [Terminator](sink/Terminator.md) - Consumes an intentionally unused signal.
- [ToFile](sink/ToFile.md) - Represents a file output sink.
- [ToWorkspace](sink/ToWorkspace.md) - Writes the input signal to a Nelson workspace variable.
- [xyScope](sink/xyScope.md) - Stores paired X/Y samples for display.
- [xyzScope](sink/xyzScope.md) - Stores X/Y/Z samples for 3D display.

## Source blocks


    
Blocks that generate signals from parameters, time, labels, or files.

  

### Functions

- [Clock](source/Clock.md) - Outputs the current simulation time.
- [Constant](source/Constant.md) - Outputs a constant numeric value.
- [CounterFree-Running](source/CounterFree-Running.md) - Free-running up-counter, wraps modulo 2^NumBits.
- [CounterLimited](source/CounterLimited.md) - Up-counter that wraps back to 0 once it reaches UpperLimit.
- [DiscretePulseGenerator](source/DiscretePulseGenerator.md) - Pulse Generator: a periodic pulse train (Amplitude, Period, Width, StartTime, Offset).
- [EnumeratedConstant](source/EnumeratedConstant.md) - Outputs a fixed enumeration value (EnumClass documents it, Value is the number).
- [From](source/From.md) - Reads the signal of the Goto block with the same tag.
- [FromFile](source/FromFile.md) - Outputs values from preloaded times and values arrays.
- [FromWorkspace](source/FromWorkspace.md) - Reads a signal from a Nelson workspace variable.
- [Inport](source/Inport.md) - Input port of a model or of a subsystem.
- [Ramp](source/Ramp.md) - Generates a ramp beginning at start.
- [RepeatingSequenceInterpolated](source/RepeatingSequenceInterpolated.md) - Periodic piecewise-linear source interpolating a (TimeValues, OutValues) table.
- [RepeatingSequenceStair](source/RepeatingSequenceStair.md) - Periodic staircase: one OutValues entry per sample, repeating.
- [SignalGenerator](source/SignalGenerator.md) - Configurable periodic source: sine, square or sawtooth (Amplitude, Frequency).
- [Sin](source/Sin.md) - Generates a sinusoidal signal.
- [Step](source/Step.md) - Steps from an initial value to a final value at a given time.
- [UniformRandomNumber](source/UniformRandomNumber.md) - Generates deterministic pseudo-random noise.
- [chirp](source/chirp.md) - Generates a sine chirp from f1 to f2.
- [impulse](source/impulse.md) - Outputs an impulse at a configured time.

## String blocks


    
Blocks producing, combining, comparing and converting string signals.

  

### Functions

- [stringCompare](string/stringCompare.md) - Compares two string signals.
- [stringConcatenate](string/stringConcatenate.md) - Concatenates string signals.
- [stringConstant](string/stringConstant.md) - Outputs a constant string signal.
- [stringLength](string/stringLength.md) - Outputs the length of a string signal.
- [stringToDouble](string/stringToDouble.md) - Converts a string signal to a double.
- [toString](string/toString.md) - Converts a number to a string signal.

## User-Defined Function blocks


    
Blocks that evaluate user-provided expressions or Nelson functions.

  

### Functions

- [Fcn](userdefined/Fcn.md) - Evaluates a restricted math expression of u during simulation and in generated code.
- [nelsonFunction](userdefined/nelsonFunction.md) - Evaluates a Nelson function at every simulation step.

## Utility blocks


    
Blocks for routing, grouping, annotation, and interactive switching.

  

### Functions

- [Assignment](utility/Assignment.md) - Writes elements into a signal: out = base with out[Indices] = values.
- [BusAssignment](utility/BusAssignment.md) - Replaces selected members of a bus, passing the rest through unchanged.
- [BusCreator](utility/BusCreator.md) - Groups heterogeneous signals (or nested buses) into one bus.
- [BusSelector](utility/BusSelector.md) - Extracts members from a bus by path.
- [Concatenate](utility/Concatenate.md) - Concatenates input signals along a selected dimension.
- [DataStoreMemory](utility/DataStoreMemory.md) - Declares a named memory shared without wires in its level and the levels below (initial value).
- [DataStoreRead](utility/DataStoreRead.md) - Outputs the value of the named data store.
- [DataStoreWrite](utility/DataStoreWrite.md) - Writes its input to the named data store.
- [DataTypeConversion](utility/DataTypeConversion.md) - Converts a signal to a selected data type.
- [Demux](utility/Demux.md) - Routes one input to multiple output ports.
- [Function-CallGenerator](utility/Function-CallGenerator.md) - Drives a function-call subsystem a fixed number of times per step.
- [InitialCondition](utility/InitialCondition.md) - Forces the output to InitialValue at the first step, then passes the input.
- [ManualSwitch](utility/ManualSwitch.md) - Outputs one of two configured values from state.
- [Merge](utility/Merge.md) - Recombines the outputs of mutually-exclusive conditional subsystems.
- [MultiPortSwitch](utility/MultiPortSwitch.md) - Routes one of several data inputs to the output, selected by a control input.
- [Mux](utility/Mux.md) - Groups multiple input routes into one output route.
- [Reshape](utility/Reshape.md) - Changes signal dimensions without changing element values.
- [Selector](utility/Selector.md) - Selects elements from an input signal by one-based indices.
- [SignalConversion](utility/SignalConversion.md) - Pass-through that copies its input to its output unchanged (conversion point).
- [SubSystem](utility/SubSystem.md) - Runs a nested block diagram as a single block.
- [Switch](utility/Switch.md) - Passes the first or the third input, depending on the control input (Criteria, Threshold).
- [Width](utility/Width.md) - Outputs the number of elements (width) of its input signal, as a scalar.
- [comment](utility/comment.md) - Adds non-executed annotation text to a diagram.
- [functionCallSplit](utility/functionCallSplit.md) - Fans one function-call out to several callees in order.
- [iteratorCondition](utility/iteratorCondition.md) - carries the continue predicate of a While Iterator subsystem
- [iteratorNumber](utility/iteratorNumber.md) - outputs the current iteration index inside a For/While iterator subsystem

## Functions

- [block_names](block_names.md) - Correspondence between the former and the current block type names.


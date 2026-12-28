#import "nelson_help.typ": *

= NFlow blocks

The nflow\_blocks module provides the simulation blocks used by NFlow, including their ports, parameters, phases, and runtime behavior.

 NFlow is currently released as #strong[1.0.0-beta.1];: it is functional and tested, but details of its interfaces and file format may still evolve based on feedback.

== Functions

- #nlink(<nflow_blocks:block_names>)[block\_names]: Correspondence between the former and the current block type names.

== Electrical (acausal)

Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

=== Functions

- #nlink(<nflow_blocks:acausal_electrical.CCC>)[CCC]: Current-controlled current source: i\_pn \= gain i\_cp (the sense branch cp-cn is a short).
- #nlink(<nflow_blocks:acausal_electrical.CCV>)[CCV]: Current-controlled voltage source: v\_pn \= gain i\_cp (the sense branch cp-cn is a short).
- #nlink(<nflow_blocks:acausal_electrical.Capacitor>)[Capacitor]: Ideal linear capacitor: i \= C dv\/dt.
- #nlink(<nflow_blocks:acausal_electrical.Conductor>)[Conductor]: Ideal linear conductor: i \= G (v\_p - v\_n).
- #nlink(<nflow_blocks:acausal_electrical.ConstantCurrent>)[ConstantCurrent]: Constant current source: current I flows p -\> n.
- #nlink(<nflow_blocks:acausal_electrical.ConstantVoltage>)[ConstantVoltage]: Constant voltage source: v\_p - v\_n \= V.
- #nlink(<nflow_blocks:acausal_electrical.CurrentSensor>)[CurrentSensor]: Measures the branch current p -\> n (ideal ammeter).
- #nlink(<nflow_blocks:acausal_electrical.Diode>)[Diode]: Exponential (Shockley) diode: i \= Is (exp(vd\/Vt) - 1).
- #nlink(<nflow_blocks:acausal_electrical.ExpSineCurrent>)[ExpSineCurrent]: Exponentially damped sine current source.
- #nlink(<nflow_blocks:acausal_electrical.ExpSineVoltage>)[ExpSineVoltage]: Exponentially damped sine voltage source.
- #nlink(<nflow_blocks:acausal_electrical.Ground>)[Ground]: Reference node (0 V) for an electrical island.
- #nlink(<nflow_blocks:acausal_electrical.Gyrator>)[Gyrator]: Gyrator: i1 \= G2 v2, i2 \= -G1 v1 (across\<-\>through transducer).
- #nlink(<nflow_blocks:acausal_electrical.HeatingResistor>)[HeatingResistor]: Resistor that dissipates its power P \= v^2 \/ R as heat into a thermal port.
- #nlink(<nflow_blocks:acausal_electrical.IdealDiode>)[IdealDiode]: Ideal diode switching at the knee voltage Vknee: off below it (leak conductance Goff), on above it (on-resistance Ron in series with Vknee); the mode flip is an event.
- #nlink(<nflow_blocks:acausal_electrical.IdealOpAmp>)[IdealOpAmp]: Ideal op-amp (nullor): virtual short e\_+ \= e\_-, output current free.
- #nlink(<nflow_blocks:acausal_electrical.IdealSwitch>)[IdealSwitch]: Ideal switch: control \> 0.5 -\> closed short, else open (i \= 0).
- #nlink(<nflow_blocks:acausal_electrical.IdealTransformer>)[IdealTransformer]: Ideal transformer: v1 \= n v2, i2 \= -n i1 (structural, no state storage).
- #nlink(<nflow_blocks:acausal_electrical.Idle>)[Idle]: Ideal open branch: i \= 0 (branch voltage free).
- #nlink(<nflow_blocks:acausal_electrical.Inductor>)[Inductor]: Ideal linear inductor: v \= L di\/dt.
- #nlink(<nflow_blocks:acausal_electrical.NMOS>)[NMOS]: N-channel MOSFET (square law): drain, gate and source pins.
- #nlink(<nflow_blocks:acausal_electrical.NPN>)[NPN]: NPN bipolar transistor (Ebers-Moll): collector, base and emitter pins.
- #nlink(<nflow_blocks:acausal_electrical.PMOS>)[PMOS]: P-channel MOSFET (square law): drain, gate and source pins.
- #nlink(<nflow_blocks:acausal_electrical.PNP>)[PNP]: PNP bipolar transistor (Ebers-Moll): collector, base and emitter pins.
- #nlink(<nflow_blocks:acausal_electrical.PotentialSensor>)[PotentialSensor]: Measures the absolute node potential.
- #nlink(<nflow_blocks:acausal_electrical.RampCurrent>)[RampCurrent]: Ramp current source: i \= Slope (t - StartTime) for t \>\= StartTime, else 0.
- #nlink(<nflow_blocks:acausal_electrical.RampVoltage>)[RampVoltage]: Ramp voltage source: v \= Slope (t - StartTime) for t \>\= StartTime, else 0.
- #nlink(<nflow_blocks:acausal_electrical.Resistor>)[Resistor]: Ideal linear resistor: i \= (v\_p - v\_n) \/ R.
- #nlink(<nflow_blocks:acausal_electrical.Short>)[Short]: Ideal short circuit: e\_p \= e\_n (branch current free).
- #nlink(<nflow_blocks:acausal_electrical.SignalCurrent>)[SignalCurrent]: Current source driven by the input signal.
- #nlink(<nflow_blocks:acausal_electrical.SignalVoltage>)[SignalVoltage]: Voltage source driven by the input signal.
- #nlink(<nflow_blocks:acausal_electrical.SineCurrent>)[SineCurrent]: Sine current source: i \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_electrical.SineVoltage>)[SineVoltage]: Sine voltage source: v \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_electrical.TrapezoidCurrent>)[TrapezoidCurrent]: Trapezoidal current source (continuous ramp-up \/ hold \/ ramp-down).
- #nlink(<nflow_blocks:acausal_electrical.TrapezoidVoltage>)[TrapezoidVoltage]: Trapezoidal voltage source (continuous ramp-up \/ hold \/ ramp-down).
- #nlink(<nflow_blocks:acausal_electrical.VCC>)[VCC]: Voltage-controlled current source: i \= gain (v\_cp - v\_cn).
- #nlink(<nflow_blocks:acausal_electrical.VCV>)[VCV]: Voltage-controlled voltage source: v\_pn \= gain (v\_cp - v\_cn).
- #nlink(<nflow_blocks:acausal_electrical.VariableCapacitor>)[VariableCapacitor]: Capacitor whose capacitance C is set by a signal (exact charge Q formulation).
- #nlink(<nflow_blocks:acausal_electrical.VariableConductor>)[VariableConductor]: Conductor whose conductance G is set by the input signal.
- #nlink(<nflow_blocks:acausal_electrical.VariableInductor>)[VariableInductor]: Inductor whose inductance L is set by a signal (exact flux phi formulation).
- #nlink(<nflow_blocks:acausal_electrical.VariableResistor>)[VariableResistor]: Resistor whose resistance R is set by the input signal.
- #nlink(<nflow_blocks:acausal_electrical.VoltageSensor>)[VoltageSensor]: Measures the voltage v\_p - v\_n (ideal, no loading).
- #nlink(<nflow_blocks:acausal_electrical.ZDiode>)[ZDiode]: Zener diode: forward Shockley conduction plus reverse breakdown at -Vz.

== Planar (acausal)

Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

=== Functions

- #nlink(<nflow_blocks:acausal_planar.PlanarAccelerationSensor>)[PlanarAccelerationSensor]: Absolute acceleration of the body at frame a along the chosen axis (x, y) or the angular acceleration (alpha).
- #nlink(<nflow_blocks:acausal_planar.PlanarBody>)[PlanarBody]: Rigid body: mass m, central inertia I; six states (xc, yc, phi, vx, vy, w). Named frames are body-fixed offsets from the COM.
- #nlink(<nflow_blocks:acausal_planar.PlanarDamper>)[PlanarDamper]: Linear 2D damper between the points at frames a and b: F \= -d dv.
- #nlink(<nflow_blocks:acausal_planar.PlanarDistance>)[PlanarDistance]: Rigid rod: holds a fixed distance L between the points at frames a and b.
- #nlink(<nflow_blocks:acausal_planar.PlanarDistanceSensor>)[PlanarDistanceSensor]: Distance between the points at frames a and b.
- #nlink(<nflow_blocks:acausal_planar.PlanarFixed>)[PlanarFixed]: Frame rigidly fixed at the world point (x, y).
- #nlink(<nflow_blocks:acausal_planar.PlanarForce>)[PlanarForce]: External world force (fx, fy) applied at the frame-a point (adds a torque when offset from the COM).
- #nlink(<nflow_blocks:acausal_planar.PlanarPointMass>)[PlanarPointMass]: Point mass (no orientation): four states (xc, yc, vx, vy); attach joints at its point.
- #nlink(<nflow_blocks:acausal_planar.PlanarPositionSensor>)[PlanarPositionSensor]: Absolute position of the frame-a point along the chosen axis (x, y) or the body angle (phi).
- #nlink(<nflow_blocks:acausal_planar.PlanarPrismatic>)[PlanarPrismatic]: Prismatic joint: frame b slides along the world axis (dx, dy) through frame a, relative rotation locked.
- #nlink(<nflow_blocks:acausal_planar.PlanarRelPositionSensor>)[PlanarRelPositionSensor]: Relative position of the frame-a point minus the frame-b point along the chosen axis (x, y).
- #nlink(<nflow_blocks:acausal_planar.PlanarRelativeTorque>)[PlanarRelativeTorque]: Actuator torque: +tau on the body at frame a, -tau on the body at frame b (drives a joint).
- #nlink(<nflow_blocks:acausal_planar.PlanarRevolute>)[PlanarRevolute]: Revolute (pin) joint: frames a and b share position, free relative rotation.
- #nlink(<nflow_blocks:acausal_planar.PlanarRollingWheel>)[PlanarRollingWheel]: Wheel at frame a rolls without slipping on the fixed surface line (px,py)+(dx,dy), staying at height radius.
- #nlink(<nflow_blocks:acausal_planar.PlanarSpring>)[PlanarSpring]: Linear 2D spring between the points at frames a and b: F \= -c dr.
- #nlink(<nflow_blocks:acausal_planar.PlanarSpringDamper>)[PlanarSpringDamper]: Linear 2D spring-damper between the points at frames a and b: F \= -(c dr + d dv).
- #nlink(<nflow_blocks:acausal_planar.PlanarTorque>)[PlanarTorque]: External torque tau applied to the body at frame a.
- #nlink(<nflow_blocks:acausal_planar.PlanarVelocitySensor>)[PlanarVelocitySensor]: Absolute velocity of the frame-a point along the chosen axis (x, y) or the angular velocity (omega).
- #nlink(<nflow_blocks:acausal_planar.PlanarWorld>)[PlanarWorld]: Inertial world with uniform gravity (down \= -y); provides a fixed frame at the origin.

== Rotational (acausal)

Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

=== Functions

- #nlink(<nflow_blocks:acausal_rotational.AngleSensor>)[AngleSensor]: Measures the absolute angle of a flange.
- #nlink(<nflow_blocks:acausal_rotational.BearingFriction>)[BearingFriction]: Regularised bearing friction (event-free): tau \= -tau\_c tanh(w \/ w\_eps).
- #nlink(<nflow_blocks:acausal_rotational.Clutch>)[Clutch]: Rotational clutch (event-free stick-slip): tau \= tau\_max tanh((w\_a - w\_b) \/ w\_eps) reduces the slip toward a common speed.
- #nlink(<nflow_blocks:acausal_rotational.ConstantRotSpeed>)[ConstantRotSpeed]: Prescribed motion: the flange rotates at a constant angular velocity w.
- #nlink(<nflow_blocks:acausal_rotational.ConstantTorque>)[ConstantTorque]: Constant torque on a flange.
- #nlink(<nflow_blocks:acausal_rotational.EMF>)[EMF]: Electro-mechanical converter (motor\/generator): back-emf v \= k w, torque tau \= k i.
- #nlink(<nflow_blocks:acausal_rotational.ElastoBacklash>)[ElastoBacklash]: Rotational backlash: elastic torque with a dead zone of total play b.
- #nlink(<nflow_blocks:acausal_rotational.ExpSineTorque>)[ExpSineTorque]: Exponentially damped sine torque on a flange.
- #nlink(<nflow_blocks:acausal_rotational.Freewheel>)[Freewheel]: One-way clutch: couples flange a to b only while a overruns b (freewheels otherwise).
- #nlink(<nflow_blocks:acausal_rotational.IdealGear>)[IdealGear]: Ideal gear phi\_a \= ratio phi\_b (structural node merge, inertia folded).
- #nlink(<nflow_blocks:acausal_rotational.Inertia>)[Inertia]: Rotational inertia: J dw\/dt \= tau\_net.
- #nlink(<nflow_blocks:acausal_rotational.LinearSpeedDependentTorque>)[LinearSpeedDependentTorque]: Speed-proportional resistance to ground: tau \= -d w.
- #nlink(<nflow_blocks:acausal_rotational.QuadraticSpeedDependentTorque>)[QuadraticSpeedDependentTorque]: Quadratic (drag) resistance to ground: tau \= -d w |w|.
- #nlink(<nflow_blocks:acausal_rotational.RampTorque>)[RampTorque]: Ramp torque on a flange: tau \= Slope (t - StartTime) for t \>\= StartTime, else 0.
- #nlink(<nflow_blocks:acausal_rotational.RelAngleSensor>)[RelAngleSensor]: Measures the relative angle phi\_a - phi\_b between two flanges.
- #nlink(<nflow_blocks:acausal_rotational.RelRotSpeedSensor>)[RelRotSpeedSensor]: Measures the relative angular velocity w\_a - w\_b between two flanges.
- #nlink(<nflow_blocks:acausal_rotational.RotAccelerate>)[RotAccelerate]: Prescribed motion: the flange angular acceleration follows the input signal.
- #nlink(<nflow_blocks:acausal_rotational.RotBrake>)[RotBrake]: Signal-actuated rotational brake to ground: the input sets the peak braking torque.
- #nlink(<nflow_blocks:acausal_rotational.RotDamper>)[RotDamper]: Rotational damper: tau \= d (w\_a - w\_b).
- #nlink(<nflow_blocks:acausal_rotational.RotFixed>)[RotFixed]: Flange fixed at a prescribed angle phi0.
- #nlink(<nflow_blocks:acausal_rotational.RotSpeed>)[RotSpeed]: Prescribed motion: the flange angular velocity follows the input signal.
- #nlink(<nflow_blocks:acausal_rotational.RotSpeedSensor>)[RotSpeedSensor]: Measures the absolute angular velocity of a flange.
- #nlink(<nflow_blocks:acausal_rotational.RotSpring>)[RotSpring]: Rotational spring: tau \= c (phi\_a - phi\_b).
- #nlink(<nflow_blocks:acausal_rotational.RotSpringDamper>)[RotSpringDamper]: Parallel rotational spring and damper: tau \= c (phi\_a - phi\_b) + d (w\_a - w\_b).
- #nlink(<nflow_blocks:acausal_rotational.SineTorque>)[SineTorque]: Sine torque on a flange: tau \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_rotational.Torque>)[Torque]: External torque on a flange, driven by the input signal.
- #nlink(<nflow_blocks:acausal_rotational.Torque2>)[Torque2]: Equal and opposite torque between two flanges: +tau on a, -tau on b (signal-driven).
- #nlink(<nflow_blocks:acausal_rotational.TrapezoidTorque>)[TrapezoidTorque]: Trapezoidal torque on a flange (continuous ramp-up \/ hold \/ ramp-down).

== Thermal (acausal)

Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

=== Functions

- #nlink(<nflow_blocks:acausal_thermal.BodyRadiation>)[BodyRadiation]: Radiation (Stefan-Boltzmann): Q\_flow \= Gr (T\_a^4 - T\_b^4).
- #nlink(<nflow_blocks:acausal_thermal.Convection>)[Convection]: Convection: Q\_flow \= Gc (T\_a - T\_b) with a signal-driven coefficient Gc.
- #nlink(<nflow_blocks:acausal_thermal.ConvectiveResistor>)[ConvectiveResistor]: Convective resistor: Q\_flow \= (T\_a - T\_b) \/ Rc with a signal-driven Rc.
- #nlink(<nflow_blocks:acausal_thermal.FixedHeatFlow>)[FixedHeatFlow]: Constant heat flow Q into the connected port.
- #nlink(<nflow_blocks:acausal_thermal.FixedTemperature>)[FixedTemperature]: Boundary at a fixed temperature T.
- #nlink(<nflow_blocks:acausal_thermal.HeatCapacitor>)[HeatCapacitor]: Lumped heat capacity: C dT\/dt \= Q\_flow (port referenced to 0).
- #nlink(<nflow_blocks:acausal_thermal.HeatFlowSensor>)[HeatFlowSensor]: Measures the heat flow through the connection.
- #nlink(<nflow_blocks:acausal_thermal.PrescribedHeatFlow>)[PrescribedHeatFlow]: Heat flow into the port driven by the input signal.
- #nlink(<nflow_blocks:acausal_thermal.PrescribedTemperature>)[PrescribedTemperature]: Temperature boundary driven by the input signal.
- #nlink(<nflow_blocks:acausal_thermal.RelTemperatureSensor>)[RelTemperatureSensor]: Measures the temperature difference T\_a - T\_b.
- #nlink(<nflow_blocks:acausal_thermal.TemperatureSensor>)[TemperatureSensor]: Measures the absolute temperature of a port.
- #nlink(<nflow_blocks:acausal_thermal.ThermalConductor>)[ThermalConductor]: Thermal conductor: Q\_flow \= G (T\_a - T\_b).
- #nlink(<nflow_blocks:acausal_thermal.ThermalResistor>)[ThermalResistor]: Thermal resistor: Q\_flow \= (T\_a - T\_b) \/ R.

== Translational (acausal)

Acausal (physical) blocks with undirected pins, simulated natively through the differential-algebraic engine.

=== Functions

- #nlink(<nflow_blocks:acausal_translational.Accelerate>)[Accelerate]: Prescribed motion: the flange acceleration follows the input signal.
- #nlink(<nflow_blocks:acausal_translational.Brake>)[Brake]: Signal-actuated friction brake to ground: the input sets the peak braking force.
- #nlink(<nflow_blocks:acausal_translational.ConstantForce>)[ConstantForce]: Constant force on a flange.
- #nlink(<nflow_blocks:acausal_translational.ConstantSpeed>)[ConstantSpeed]: Prescribed motion: the flange moves at a constant velocity v.
- #nlink(<nflow_blocks:acausal_translational.Damper>)[Damper]: Linear translational damper: F \= d (v\_a - v\_b).
- #nlink(<nflow_blocks:acausal_translational.ElastoGap>)[ElastoGap]: One-sided contact spring-damper: acts only while the gap is closed (s\_rel \< s\_rel0).
- #nlink(<nflow_blocks:acausal_translational.ExpSineForce>)[ExpSineForce]: Exponentially damped sine force on a flange.
- #nlink(<nflow_blocks:acausal_translational.Fixed>)[Fixed]: Flange fixed at a prescribed position s0.
- #nlink(<nflow_blocks:acausal_translational.Force>)[Force]: External force on a flange, driven by the input signal.
- #nlink(<nflow_blocks:acausal_translational.Force2>)[Force2]: Equal and opposite force between two flanges: +F on a, -F on b (signal-driven).
- #nlink(<nflow_blocks:acausal_translational.Friction>)[Friction]: Regularised Coulomb friction (event-free): F \= -Fc tanh(v \/ vEps).
- #nlink(<nflow_blocks:acausal_translational.Lever>)[Lever]: Lever (small-angle): s\_a \= ratio s\_b, the arm ratio (structural merge).
- #nlink(<nflow_blocks:acausal_translational.LinearSpeedDependentForce>)[LinearSpeedDependentForce]: Speed-proportional resistance to ground: F \= -d v.
- #nlink(<nflow_blocks:acausal_translational.Mass>)[Mass]: Sliding mass with inertia: m dv\/dt \= F\_net.
- #nlink(<nflow_blocks:acausal_translational.MassWithWeight>)[MassWithWeight]: Sliding mass under gravity: m dv\/dt \= F\_net - m g (expands to Mass + ConstantForce).
- #nlink(<nflow_blocks:acausal_translational.PositionSensor>)[PositionSensor]: Measures the absolute position of a flange.
- #nlink(<nflow_blocks:acausal_translational.Pulley>)[Pulley]: Ideal pulley: s\_a \= ratio s\_b (structural merge; ratio \= radius ratio).
- #nlink(<nflow_blocks:acausal_translational.QuadraticSpeedDependentForce>)[QuadraticSpeedDependentForce]: Quadratic (drag) resistance to ground: F \= -d v |v|.
- #nlink(<nflow_blocks:acausal_translational.RampForce>)[RampForce]: Ramp force on a flange: F \= Slope (t - StartTime) for t \>\= StartTime, else 0.
- #nlink(<nflow_blocks:acausal_translational.RelPositionSensor>)[RelPositionSensor]: Measures the relative position s\_a - s\_b between two flanges.
- #nlink(<nflow_blocks:acausal_translational.RelSpeedSensor>)[RelSpeedSensor]: Measures the relative velocity v\_a - v\_b between two flanges.
- #nlink(<nflow_blocks:acausal_translational.Rod>)[Rod]: Rigid massless rod: s\_a \= s\_b (structural merge; ratio defaults to 1).
- #nlink(<nflow_blocks:acausal_translational.SineForce>)[SineForce]: Sine force on a flange: F \= Amplitude sin(2 pi Frequency t + Phase).
- #nlink(<nflow_blocks:acausal_translational.SlidingMass>)[SlidingMass]: Sliding mass of length L: m dv\/dt \= F\_net (L is geometric, does not affect the dynamics).
- #nlink(<nflow_blocks:acausal_translational.Speed>)[Speed]: Prescribed motion: the flange velocity follows the input signal.
- #nlink(<nflow_blocks:acausal_translational.SpeedSensor>)[SpeedSensor]: Measures the absolute velocity of a flange.
- #nlink(<nflow_blocks:acausal_translational.Spring>)[Spring]: Linear translational spring: F \= k (s\_a - s\_b).
- #nlink(<nflow_blocks:acausal_translational.SpringDamper>)[SpringDamper]: Parallel spring and damper: F \= k (s\_a - s\_b) + d (v\_a - v\_b).
- #nlink(<nflow_blocks:acausal_translational.TranslationalEMF>)[TranslationalEMF]: Linear electro-mechanical converter: back-emf v \= k v\_flange, force F \= k i.
- #nlink(<nflow_blocks:acausal_translational.TrapezoidForce>)[TrapezoidForce]: Trapezoidal force on a flange (continuous ramp-up \/ hold \/ ramp-down).

== Continuous blocks

Stateful continuous-time blocks updated with the simulation step.

=== Functions

- #nlink(<nflow_blocks:continuous.Derivative>)[Derivative]: Estimates the time derivative of an input.
- #nlink(<nflow_blocks:continuous.Integrator>)[Integrator]: Integrates the input over time with optional clamps.
- #nlink(<nflow_blocks:continuous.PID1dof>)[PID1dof]: The PID controller of the de facto standard, continuous-time or discrete-time, with output limits and anti-windup.
- #nlink(<nflow_blocks:continuous.StateSpace>)[StateSpace]: Implements a scalar continuous state-space model.
- #nlink(<nflow_blocks:continuous.TransferFcn>)[TransferFcn]: Implements a continuous transfer function approximation.
- #nlink(<nflow_blocks:continuous.TransportDelay>)[TransportDelay]: Delays a signal with a circular buffer.
- #nlink(<nflow_blocks:continuous.ZeroPole>)[ZeroPole]: Continuous transfer function given by its zeros, poles and gain.
- #nlink(<nflow_blocks:continuous.constraint>)[constraint]: Algebraic (differential-algebraic) constraint state solved by the DAE solver.
- #nlink(<nflow_blocks:continuous.hpf>)[hpf]: Applies a first-order high-pass filter.
- #nlink(<nflow_blocks:continuous.lpf>)[lpf]: Applies a first-order low-pass filter.

== Dashboard blocks

Interactive dashboard widgets that bind to signals and parameters to observe or drive a running model.

=== Functions

- #nlink(<nflow_blocks:dashboard.CallbackButton>)[CallbackButton]: Runs a callback and writes a value when clicked.
- #nlink(<nflow_blocks:dashboard.CheckBox>)[CheckBox]: Toggles a bound parameter between two values with a check box.
- #nlink(<nflow_blocks:dashboard.ComboBox>)[ComboBox]: Selects one of several values from a drop-down list.
- #nlink(<nflow_blocks:dashboard.DashboardDisplay>)[DashboardDisplay]: Shows the current value of a bound signal as formatted text.
- #nlink(<nflow_blocks:dashboard.DashboardScope>)[DashboardScope]: Plots bound signals against simulation time on a multi-channel scope.
- #nlink(<nflow_blocks:dashboard.Edit>)[Edit]: Lets you type a value that is written to a bound parameter.
- #nlink(<nflow_blocks:dashboard.Gauge>)[Gauge]: Displays a bound signal as a needle on a circular scale.
- #nlink(<nflow_blocks:dashboard.HalfGauge>)[HalfGauge]: Displays a bound signal on a 180-degree semicircular scale.
- #nlink(<nflow_blocks:dashboard.Knob>)[Knob]: Sets a bound parameter by turning a rotary knob.
- #nlink(<nflow_blocks:dashboard.Lamp>)[Lamp]: Shows a colored indicator that changes with a bound signal.
- #nlink(<nflow_blocks:dashboard.LinearGauge>)[LinearGauge]: Displays a bound signal on a straight linear scale.
- #nlink(<nflow_blocks:dashboard.MultiStateImage>)[MultiStateImage]: Shows one of several images selected by a bound signal.
- #nlink(<nflow_blocks:dashboard.PushButton>)[PushButton]: Writes a value to a bound parameter while pressed or toggled.
- #nlink(<nflow_blocks:dashboard.QuarterGauge>)[QuarterGauge]: Displays a bound signal on a 90-degree quarter scale.
- #nlink(<nflow_blocks:dashboard.RadioButton>)[RadioButton]: Selects one of several values with a group of radio buttons.
- #nlink(<nflow_blocks:dashboard.RockerSwitch>)[RockerSwitch]: Toggles a bound parameter between two states with a rocker.
- #nlink(<nflow_blocks:dashboard.RotarySwitch>)[RotarySwitch]: Selects one of several states with a rotary selector.
- #nlink(<nflow_blocks:dashboard.Slider>)[Slider]: Sets a bound parameter by dragging a linear slider.
- #nlink(<nflow_blocks:dashboard.SliderSwitch>)[SliderSwitch]: Toggles a bound parameter between two states with a sliding switch.
- #nlink(<nflow_blocks:dashboard.ToggleSwitch>)[ToggleSwitch]: Toggles a bound parameter between two states with a toggle switch.

== Discrete blocks

Sampled blocks that store values, histories, or discrete states.

=== Functions

- #nlink(<nflow_blocks:discrete.Delay>)[Delay]: Delays a sampled signal by an integer number of samples.
- #nlink(<nflow_blocks:discrete.DetectChange>)[DetectChange]: Outputs 1 on any step where the input differs from the previous step.
- #nlink(<nflow_blocks:discrete.DetectDecrease>)[DetectDecrease]: Outputs 1 when the input strictly decreases from the previous step.
- #nlink(<nflow_blocks:discrete.DetectFallNegative>)[DetectFallNegative]: Outputs 1 on the step where the input crosses from \>\= 0 to \< 0.
- #nlink(<nflow_blocks:discrete.DetectIncrease>)[DetectIncrease]: Outputs 1 when the input strictly increases from the previous step.
- #nlink(<nflow_blocks:discrete.DetectRisePositive>)[DetectRisePositive]: Outputs 1 on the step where the input crosses from \<\= 0 to \> 0.
- #nlink(<nflow_blocks:discrete.Difference>)[Difference]: Outputs the difference from the previous input.
- #nlink(<nflow_blocks:discrete.DiscreteDerivative>)[DiscreteDerivative]: Discrete-time derivative: y(k) \= K u(k)\/Ts - K u(k-1)\/Ts.
- #nlink(<nflow_blocks:discrete.DiscreteFilter>)[DiscreteFilter]: Discrete filter with numerator and denominator in ascending powers of z^-1.
- #nlink(<nflow_blocks:discrete.DiscreteFir>)[DiscreteFir]: Finite impulse response filter: y(k) \= h0 u(k) + h1 u(k-1) + ... + hn u(k-n).
- #nlink(<nflow_blocks:discrete.DiscreteIntegrator>)[DiscreteIntegrator]: Integrates or accumulates a signal in discrete time.
- #nlink(<nflow_blocks:discrete.DiscreteStateSpace>)[DiscreteStateSpace]: Implements a scalar discrete state-space model.
- #nlink(<nflow_blocks:discrete.DiscreteTransferFcn>)[DiscreteTransferFcn]: Implements a discrete transfer function.
- #nlink(<nflow_blocks:discrete.DiscreteZeroPole>)[DiscreteZeroPole]: Discrete transfer function given by its zeros, poles and gain.
- #nlink(<nflow_blocks:discrete.Memory>)[Memory]: Outputs its input from the previous major step.
- #nlink(<nflow_blocks:discrete.RateTransition>)[RateTransition]: Resamples a signal at its own sample time (zero-order hold).
- #nlink(<nflow_blocks:discrete.TappedDelayLine>)[TappedDelayLine]: Outputs the last N samples of a scalar signal as a vector.
- #nlink(<nflow_blocks:discrete.UnitDelay>)[UnitDelay]: Delays the input by one update.
- #nlink(<nflow_blocks:discrete.ZeroOrderHold>)[ZeroOrderHold]: Samples an input and holds the last sampled value.
- #nlink(<nflow_blocks:discrete.foh>)[foh]: First-order hold for sampled input values.

== FMI and Modelica blocks

Blocks that import, execute, or compile Functional Mock-up Units and models.

=== Functions

- #nlink(<nflow_blocks:fmi.fmu>)[fmu]: Runs a co-simulation FMU inside an NFlow diagram.
- #nlink(<nflow_blocks:fmi.fmuMe>)[fmuMe]: Integrates a model-exchange FMU with the NFlow solver.
- #nlink(<nflow_blocks:fmi.modelica>)[modelica]: Compiles a Modelica model and uses it as an NFlow block.

== Logic blocks

Boolean and comparison blocks for numeric signals.

=== Functions

- #nlink(<nflow_blocks:logic.ArithShift>)[ArithShift]: Arithmetic bit shift left\/right by ShiftNumber (signed 64-bit).
- #nlink(<nflow_blocks:logic.BitClear>)[BitClear]: Clears the bit at position BitIndex of the integer input to 0.
- #nlink(<nflow_blocks:logic.BitSet>)[BitSet]: Sets the bit at position BitIndex of the integer input to 1.
- #nlink(<nflow_blocks:logic.BitwiseOperator>)[BitwiseOperator]: Bit-wise AND\/OR\/XOR\/NAND\/NOR\/NOT of the input against a constant BitMask.
- #nlink(<nflow_blocks:logic.CombinatorialLogic>)[CombinatorialLogic]: Truth-table lookup: an N-bit input vector indexes a 2^N-entry TruthTable.
- #nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant]: Compares one input to a constant.
- #nlink(<nflow_blocks:logic.CompareToZero>)[CompareToZero]: Compares one input to zero.
- #nlink(<nflow_blocks:logic.ExtractBits>)[ExtractBits]: Extracts NumBitsToExtract bits starting at StartBit, right-aligned.
- #nlink(<nflow_blocks:logic.If>)[If]: Selects an action output from a boolean expression over the inputs.
- #nlink(<nflow_blocks:logic.IntervalTest>)[IntervalTest]: Outputs 1 when the input lies within \[LowerLimit, UpperLimit\], else 0.
- #nlink(<nflow_blocks:logic.IntervalTestDynamic>)[IntervalTestDynamic]: Like IntervalTest but the bounds come from input ports (lo, u, up).
- #nlink(<nflow_blocks:logic.Logic>)[Logic]: Configurable logical AND\/OR\/NAND\/NOR\/XOR\/NXOR\/NOT of the inputs.
- #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator]: Compares two input signals.
- #nlink(<nflow_blocks:logic.SwitchCase>)[SwitchCase]: Routes an integer control to one of several action outputs.

== Lookup Tables

Interpolated and direct lookup-table blocks (1-D, 2-D, n-D and direct).

=== Functions

- #nlink(<nflow_blocks:lookup.Interpolation_n-D>)[Interpolation\_n-D]: Interpolates a static Table from a PreLookup \[k, f\] pair.
- #nlink(<nflow_blocks:lookup.LookupNDDirect>)[LookupNDDirect]: Direct (n-D) lookup table without interpolation.
- #nlink(<nflow_blocks:lookup.LookupTableDynamic>)[LookupTableDynamic]: 1-D interpolated lookup with breakpoints and table taken from input ports.
- #nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D]: n-D lookup table: interpolation of a static table at one coordinate per dimension.
- #nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup]: Computes the interval index k and fraction f for a shared breakpoint search.

== Math blocks

Algebraic scalar math operations.

=== Functions

- #nlink(<nflow_blocks:math.Abs>)[Abs]: Outputs the absolute value of its input.
- #nlink(<nflow_blocks:math.Bias>)[Bias]: Adds a constant bias to the input.
- #nlink(<nflow_blocks:math.Cart2Polar>)[Cart2Polar]: Converts Cartesian coordinates to polar coordinates.
- #nlink(<nflow_blocks:math.ComplexToMagnitudeAngle>)[ComplexToMagnitudeAngle]: Outputs the magnitude and angle of a complex signal.
- #nlink(<nflow_blocks:math.ComplexToRealImag>)[ComplexToRealImag]: Splits a complex signal into real and imaginary outputs.
- #nlink(<nflow_blocks:math.DotProduct>)[DotProduct]: Dot product of two vector inputs.
- #nlink(<nflow_blocks:math.Gain>)[Gain]: Multiplies the input by a scalar or vector gain, element by element.
- #nlink(<nflow_blocks:math.MagnitudeAngleToComplex>)[MagnitudeAngleToComplex]: Builds a complex signal from magnitude and angle inputs.
- #nlink(<nflow_blocks:math.Math>)[Math]: Mathematical function of the input.
- #nlink(<nflow_blocks:math.MinMax>)[MinMax]: Minimum or maximum of the inputs, or of the elements of one input.
- #nlink(<nflow_blocks:math.Polar2Cart>)[Polar2Cart]: Converts polar coordinates to Cartesian coordinates.
- #nlink(<nflow_blocks:math.Polyval>)[Polyval]: Evaluates a polynomial with constant Coefficients (highest power first).
- #nlink(<nflow_blocks:math.Product>)[Product]: Multiplies connected inputs.
- #nlink(<nflow_blocks:math.RealImagToComplex>)[RealImagToComplex]: Builds a complex signal from real and imaginary inputs.
- #nlink(<nflow_blocks:math.Rounding>)[Rounding]: Rounds the input to an integer value.
- #nlink(<nflow_blocks:math.Signum>)[Signum]: Signum of the input (-1, 0 or +1).
- #nlink(<nflow_blocks:math.Sqrt>)[Sqrt]: Square-root family of the input.
- #nlink(<nflow_blocks:math.Sum>)[Sum]: Adds connected inputs with configurable signs.
- #nlink(<nflow_blocks:math.Trigonometry>)[Trigonometry]: Trigonometric function of the input.
- #nlink(<nflow_blocks:math.UnaryMinus>)[UnaryMinus]: Negates the input signal.
- #nlink(<nflow_blocks:math.UnitConversion>)[UnitConversion]: Converts a signal from one unit to another.
- #nlink(<nflow_blocks:math.WrapToZero>)[WrapToZero]: Outputs 0 when the input reaches Threshold, else passes it through.
- #nlink(<nflow_blocks:math.crossProduct>)[crossProduct]: Cross product of two 3-element vectors.

== Nonlinear blocks

Blocks with saturation, thresholds, hysteresis, or rate limits.

=== Functions

- #nlink(<nflow_blocks:nonlinear.Backlash>)[Backlash]: Models backlash with a dead band around the previous output.
- #nlink(<nflow_blocks:nonlinear.CoulombicandViscousFriction>)[CoulombicandViscousFriction]: Static friction: viscous term Gain\*u plus signed Coulomb term Offset\*sign(u).
- #nlink(<nflow_blocks:nonlinear.DeadZone>)[DeadZone]: Suppresses values inside a dead zone.
- #nlink(<nflow_blocks:nonlinear.DeadZoneDynamic>)[DeadZoneDynamic]: Zero output inside a zone given by two input signals.
- #nlink(<nflow_blocks:nonlinear.HitCross>)[HitCross]: Outputs 1 on the step where the input crosses HitCrossingOffset.
- #nlink(<nflow_blocks:nonlinear.Quantizer>)[Quantizer]: Rounds the input to the nearest interval.
- #nlink(<nflow_blocks:nonlinear.RateLimiter>)[RateLimiter]: Limits rising and falling signal rates.
- #nlink(<nflow_blocks:nonlinear.RateLimiterDynamic>)[RateLimiterDynamic]: Limits the rising and falling rates of a signal to slopes given by two input signals.
- #nlink(<nflow_blocks:nonlinear.Relay>)[Relay]: Relay: latching two-threshold switch (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).
- #nlink(<nflow_blocks:nonlinear.Saturate>)[Saturate]: Clamps the input between LowerLimit and UpperLimit.
- #nlink(<nflow_blocks:nonlinear.SaturationDynamic>)[SaturationDynamic]: Bounds a signal to limits given by two input signals.

== Native plugin development

Functions used to build native (C++) block plugins for NFlow.

=== Functions

- #nlink(<nflow_blocks:plugin_development.dlgetnflowincludes>)[dlgetnflowincludes]: Returns the include directories required to build a native nflow block plugin.
- #nlink(<nflow_blocks:plugin_development.dlgetnflowlibraries>)[dlgetnflowlibraries]: Returns the libraries a native nflow block plugin must link against.

== Sink blocks

Blocks that consume, display, or name signals.

=== Functions

- #nlink(<nflow_blocks:sink.Assertion>)[Assertion]: Checks that its input is nonzero at every step.
- #nlink(<nflow_blocks:sink.Display>)[Display]: Stores the latest input value for display.
- #nlink(<nflow_blocks:sink.Goto>)[Goto]: Sends its input signal to the From blocks with the same tag.
- #nlink(<nflow_blocks:sink.Outport>)[Outport]: Output port of a model or of a subsystem.
- #nlink(<nflow_blocks:sink.Scope>)[Scope]: Stores time-series samples for display.
- #nlink(<nflow_blocks:sink.Stop>)[Stop]: Ends the run at the end of the step where its input first becomes nonzero.
- #nlink(<nflow_blocks:sink.Terminator>)[Terminator]: Consumes an intentionally unused signal.
- #nlink(<nflow_blocks:sink.ToFile>)[ToFile]: Represents a file output sink.
- #nlink(<nflow_blocks:sink.ToWorkspace>)[ToWorkspace]: Writes the input signal to a Nelson workspace variable.
- #nlink(<nflow_blocks:sink.xyScope>)[xyScope]: Stores paired X\/Y samples for display.
- #nlink(<nflow_blocks:sink.xyzScope>)[xyzScope]: Stores X\/Y\/Z samples for 3D display.

== Source blocks

Blocks that generate signals from parameters, time, labels, or files.

=== Functions

- #nlink(<nflow_blocks:source.Clock>)[Clock]: Outputs the current simulation time.
- #nlink(<nflow_blocks:source.Constant>)[Constant]: Outputs a constant numeric value.
- #nlink(<nflow_blocks:source.CounterFree-Running>)[CounterFree-Running]: Free-running up-counter, wraps modulo 2^NumBits.
- #nlink(<nflow_blocks:source.CounterLimited>)[CounterLimited]: Up-counter that wraps back to 0 once it reaches UpperLimit.
- #nlink(<nflow_blocks:source.DiscretePulseGenerator>)[DiscretePulseGenerator]: Pulse Generator: a periodic pulse train (Amplitude, Period, Width, StartTime, Offset).
- #nlink(<nflow_blocks:source.EnumeratedConstant>)[EnumeratedConstant]: Outputs a fixed enumeration value (EnumClass documents it, Value is the number).
- #nlink(<nflow_blocks:source.From>)[From]: Reads the signal of the Goto block with the same tag.
- #nlink(<nflow_blocks:source.FromFile>)[FromFile]: Outputs values from preloaded times and values arrays.
- #nlink(<nflow_blocks:source.FromWorkspace>)[FromWorkspace]: Reads a signal from a Nelson workspace variable.
- #nlink(<nflow_blocks:source.Inport>)[Inport]: Input port of a model or of a subsystem.
- #nlink(<nflow_blocks:source.Ramp>)[Ramp]: Generates a ramp beginning at start.
- #nlink(<nflow_blocks:source.RepeatingSequenceInterpolated>)[RepeatingSequenceInterpolated]: Periodic piecewise-linear source interpolating a (TimeValues, OutValues) table.
- #nlink(<nflow_blocks:source.RepeatingSequenceStair>)[RepeatingSequenceStair]: Periodic staircase: one OutValues entry per sample, repeating.
- #nlink(<nflow_blocks:source.SignalGenerator>)[SignalGenerator]: Configurable periodic source: sine, square or sawtooth (Amplitude, Frequency).
- #nlink(<nflow_blocks:source.Sin>)[Sin]: Generates a sinusoidal signal.
- #nlink(<nflow_blocks:source.Step>)[Step]: Steps from an initial value to a final value at a given time.
- #nlink(<nflow_blocks:source.UniformRandomNumber>)[UniformRandomNumber]: Generates deterministic pseudo-random noise.
- #nlink(<nflow_blocks:source.chirp>)[chirp]: Generates a sine chirp from f1 to f2.
- #nlink(<nflow_blocks:source.impulse>)[impulse]: Outputs an impulse at a configured time.

== String blocks

Blocks producing, combining, comparing and converting string signals.

=== Functions

- #nlink(<nflow_blocks:string.stringCompare>)[stringCompare]: Compares two string signals.
- #nlink(<nflow_blocks:string.stringConcatenate>)[stringConcatenate]: Concatenates string signals.
- #nlink(<nflow_blocks:string.stringConstant>)[stringConstant]: Outputs a constant string signal.
- #nlink(<nflow_blocks:string.stringLength>)[stringLength]: Outputs the length of a string signal.
- #nlink(<nflow_blocks:string.stringToDouble>)[stringToDouble]: Converts a string signal to a double.
- #nlink(<nflow_blocks:string.toString>)[toString]: Converts a number to a string signal.

== User-Defined Function blocks

Blocks that evaluate user-provided expressions or Nelson functions.

=== Functions

- #nlink(<nflow_blocks:userdefined.Fcn>)[Fcn]: Evaluates a restricted math expression of u during simulation and in generated code.
- #nlink(<nflow_blocks:userdefined.nelsonFunction>)[nelsonFunction]: Evaluates a Nelson function at every simulation step.

== Utility blocks

Blocks for routing, grouping, annotation, and interactive switching.

=== Functions

- #nlink(<nflow_blocks:utility.Assignment>)[Assignment]: Writes elements into a signal: out \= base with out\[Indices\] \= values.
- #nlink(<nflow_blocks:utility.BusAssignment>)[BusAssignment]: Replaces selected members of a bus, passing the rest through unchanged.
- #nlink(<nflow_blocks:utility.BusCreator>)[BusCreator]: Groups heterogeneous signals (or nested buses) into one bus.
- #nlink(<nflow_blocks:utility.BusSelector>)[BusSelector]: Extracts members from a bus by path.
- #nlink(<nflow_blocks:utility.Concatenate>)[Concatenate]: Concatenates input signals along a selected dimension.
- #nlink(<nflow_blocks:utility.DataStoreMemory>)[DataStoreMemory]: Declares a named memory shared without wires in its level and the levels below (initial value).
- #nlink(<nflow_blocks:utility.DataStoreRead>)[DataStoreRead]: Outputs the value of the named data store.
- #nlink(<nflow_blocks:utility.DataStoreWrite>)[DataStoreWrite]: Writes its input to the named data store.
- #nlink(<nflow_blocks:utility.DataTypeConversion>)[DataTypeConversion]: Converts a signal to a selected data type.
- #nlink(<nflow_blocks:utility.Demux>)[Demux]: Routes one input to multiple output ports.
- #nlink(<nflow_blocks:utility.Function-CallGenerator>)[Function-CallGenerator]: Drives a function-call subsystem a fixed number of times per step.
- #nlink(<nflow_blocks:utility.InitialCondition>)[InitialCondition]: Forces the output to InitialValue at the first step, then passes the input.
- #nlink(<nflow_blocks:utility.ManualSwitch>)[ManualSwitch]: Outputs one of two configured values from state.
- #nlink(<nflow_blocks:utility.Merge>)[Merge]: Recombines the outputs of mutually-exclusive conditional subsystems.
- #nlink(<nflow_blocks:utility.MultiPortSwitch>)[MultiPortSwitch]: Routes one of several data inputs to the output, selected by a control input.
- #nlink(<nflow_blocks:utility.Mux>)[Mux]: Groups multiple input routes into one output route.
- #nlink(<nflow_blocks:utility.Reshape>)[Reshape]: Changes signal dimensions without changing element values.
- #nlink(<nflow_blocks:utility.Selector>)[Selector]: Selects elements from an input signal by one-based indices.
- #nlink(<nflow_blocks:utility.SignalConversion>)[SignalConversion]: Pass-through that copies its input to its output unchanged (conversion point).
- #nlink(<nflow_blocks:utility.SubSystem>)[SubSystem]: Runs a nested block diagram as a single block.
- #nlink(<nflow_blocks:utility.Switch>)[Switch]: Passes the first or the third input, depending on the control input (Criteria, Threshold).
- #nlink(<nflow_blocks:utility.Width>)[Width]: Outputs the number of elements (width) of its input signal, as a scalar.
- #nlink(<nflow_blocks:utility.comment>)[comment]: Adds non-executed annotation text to a diagram.
- #nlink(<nflow_blocks:utility.functionCallSplit>)[functionCallSplit]: Fans one function-call out to several callees in order.
- #nlink(<nflow_blocks:utility.iteratorCondition>)[iteratorCondition]: carries the continue predicate of a While Iterator subsystem
- #nlink(<nflow_blocks:utility.iteratorNumber>)[iteratorNumber]: outputs the current iteration index inside a For\/While iterator subsystem


#nested[
#pagebreak(weak: true)
#include "block_names.typ"
#pagebreak(weak: true)
#include "acausal_electrical/CCC.typ"
#pagebreak(weak: true)
#include "acausal_electrical/CCV.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Capacitor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Conductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ConstantCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ConstantVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/CurrentSensor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Diode.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ExpSineCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ExpSineVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Ground.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Gyrator.typ"
#pagebreak(weak: true)
#include "acausal_electrical/HeatingResistor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealDiode.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealOpAmp.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealSwitch.typ"
#pagebreak(weak: true)
#include "acausal_electrical/IdealTransformer.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Idle.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Inductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/NMOS.typ"
#pagebreak(weak: true)
#include "acausal_electrical/NPN.typ"
#pagebreak(weak: true)
#include "acausal_electrical/PMOS.typ"
#pagebreak(weak: true)
#include "acausal_electrical/PNP.typ"
#pagebreak(weak: true)
#include "acausal_electrical/PotentialSensor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/RampCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/RampVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Resistor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/Short.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SignalCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SignalVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SineCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/SineVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/TrapezoidCurrent.typ"
#pagebreak(weak: true)
#include "acausal_electrical/TrapezoidVoltage.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VCC.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VCV.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableCapacitor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableConductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableInductor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VariableResistor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/VoltageSensor.typ"
#pagebreak(weak: true)
#include "acausal_electrical/ZDiode.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarAccelerationSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarBody.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarDamper.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarDistance.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarDistanceSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarFixed.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarForce.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarPointMass.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarPositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarPrismatic.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRelPositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRelativeTorque.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRevolute.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarRollingWheel.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarSpring.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarSpringDamper.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarTorque.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarVelocitySensor.typ"
#pagebreak(weak: true)
#include "acausal_planar/PlanarWorld.typ"
#pagebreak(weak: true)
#include "acausal_rotational/AngleSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/BearingFriction.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Clutch.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ConstantRotSpeed.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ConstantTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/EMF.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ElastoBacklash.typ"
#pagebreak(weak: true)
#include "acausal_rotational/ExpSineTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Freewheel.typ"
#pagebreak(weak: true)
#include "acausal_rotational/IdealGear.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Inertia.typ"
#pagebreak(weak: true)
#include "acausal_rotational/LinearSpeedDependentTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/QuadraticSpeedDependentTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RampTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RelAngleSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RelRotSpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotAccelerate.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotBrake.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotDamper.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotFixed.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpeed.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpring.typ"
#pagebreak(weak: true)
#include "acausal_rotational/RotSpringDamper.typ"
#pagebreak(weak: true)
#include "acausal_rotational/SineTorque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Torque.typ"
#pagebreak(weak: true)
#include "acausal_rotational/Torque2.typ"
#pagebreak(weak: true)
#include "acausal_rotational/TrapezoidTorque.typ"
#pagebreak(weak: true)
#include "acausal_thermal/BodyRadiation.typ"
#pagebreak(weak: true)
#include "acausal_thermal/Convection.typ"
#pagebreak(weak: true)
#include "acausal_thermal/ConvectiveResistor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/FixedHeatFlow.typ"
#pagebreak(weak: true)
#include "acausal_thermal/FixedTemperature.typ"
#pagebreak(weak: true)
#include "acausal_thermal/HeatCapacitor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/HeatFlowSensor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/PrescribedHeatFlow.typ"
#pagebreak(weak: true)
#include "acausal_thermal/PrescribedTemperature.typ"
#pagebreak(weak: true)
#include "acausal_thermal/RelTemperatureSensor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/TemperatureSensor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/ThermalConductor.typ"
#pagebreak(weak: true)
#include "acausal_thermal/ThermalResistor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Accelerate.typ"
#pagebreak(weak: true)
#include "acausal_translational/Brake.typ"
#pagebreak(weak: true)
#include "acausal_translational/ConstantForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/ConstantSpeed.typ"
#pagebreak(weak: true)
#include "acausal_translational/Damper.typ"
#pagebreak(weak: true)
#include "acausal_translational/ElastoGap.typ"
#pagebreak(weak: true)
#include "acausal_translational/ExpSineForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/Fixed.typ"
#pagebreak(weak: true)
#include "acausal_translational/Force.typ"
#pagebreak(weak: true)
#include "acausal_translational/Force2.typ"
#pagebreak(weak: true)
#include "acausal_translational/Friction.typ"
#pagebreak(weak: true)
#include "acausal_translational/Lever.typ"
#pagebreak(weak: true)
#include "acausal_translational/LinearSpeedDependentForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/Mass.typ"
#pagebreak(weak: true)
#include "acausal_translational/MassWithWeight.typ"
#pagebreak(weak: true)
#include "acausal_translational/PositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Pulley.typ"
#pagebreak(weak: true)
#include "acausal_translational/QuadraticSpeedDependentForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/RampForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/RelPositionSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/RelSpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Rod.typ"
#pagebreak(weak: true)
#include "acausal_translational/SineForce.typ"
#pagebreak(weak: true)
#include "acausal_translational/SlidingMass.typ"
#pagebreak(weak: true)
#include "acausal_translational/Speed.typ"
#pagebreak(weak: true)
#include "acausal_translational/SpeedSensor.typ"
#pagebreak(weak: true)
#include "acausal_translational/Spring.typ"
#pagebreak(weak: true)
#include "acausal_translational/SpringDamper.typ"
#pagebreak(weak: true)
#include "acausal_translational/TranslationalEMF.typ"
#pagebreak(weak: true)
#include "acausal_translational/TrapezoidForce.typ"
#pagebreak(weak: true)
#include "continuous/Derivative.typ"
#pagebreak(weak: true)
#include "continuous/Integrator.typ"
#pagebreak(weak: true)
#include "continuous/PID1dof.typ"
#pagebreak(weak: true)
#include "continuous/StateSpace.typ"
#pagebreak(weak: true)
#include "continuous/TransferFcn.typ"
#pagebreak(weak: true)
#include "continuous/TransportDelay.typ"
#pagebreak(weak: true)
#include "continuous/ZeroPole.typ"
#pagebreak(weak: true)
#include "continuous/constraint.typ"
#pagebreak(weak: true)
#include "continuous/hpf.typ"
#pagebreak(weak: true)
#include "continuous/lpf.typ"
#pagebreak(weak: true)
#include "dashboard/CallbackButton.typ"
#pagebreak(weak: true)
#include "dashboard/CheckBox.typ"
#pagebreak(weak: true)
#include "dashboard/ComboBox.typ"
#pagebreak(weak: true)
#include "dashboard/DashboardDisplay.typ"
#pagebreak(weak: true)
#include "dashboard/DashboardScope.typ"
#pagebreak(weak: true)
#include "dashboard/Edit.typ"
#pagebreak(weak: true)
#include "dashboard/Gauge.typ"
#pagebreak(weak: true)
#include "dashboard/HalfGauge.typ"
#pagebreak(weak: true)
#include "dashboard/Knob.typ"
#pagebreak(weak: true)
#include "dashboard/Lamp.typ"
#pagebreak(weak: true)
#include "dashboard/LinearGauge.typ"
#pagebreak(weak: true)
#include "dashboard/MultiStateImage.typ"
#pagebreak(weak: true)
#include "dashboard/PushButton.typ"
#pagebreak(weak: true)
#include "dashboard/QuarterGauge.typ"
#pagebreak(weak: true)
#include "dashboard/RadioButton.typ"
#pagebreak(weak: true)
#include "dashboard/RockerSwitch.typ"
#pagebreak(weak: true)
#include "dashboard/RotarySwitch.typ"
#pagebreak(weak: true)
#include "dashboard/Slider.typ"
#pagebreak(weak: true)
#include "dashboard/SliderSwitch.typ"
#pagebreak(weak: true)
#include "dashboard/ToggleSwitch.typ"
#pagebreak(weak: true)
#include "discrete/Delay.typ"
#pagebreak(weak: true)
#include "discrete/DetectChange.typ"
#pagebreak(weak: true)
#include "discrete/DetectDecrease.typ"
#pagebreak(weak: true)
#include "discrete/DetectFallNegative.typ"
#pagebreak(weak: true)
#include "discrete/DetectIncrease.typ"
#pagebreak(weak: true)
#include "discrete/DetectRisePositive.typ"
#pagebreak(weak: true)
#include "discrete/Difference.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteDerivative.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteFilter.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteFir.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteIntegrator.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteStateSpace.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteTransferFcn.typ"
#pagebreak(weak: true)
#include "discrete/DiscreteZeroPole.typ"
#pagebreak(weak: true)
#include "discrete/Memory.typ"
#pagebreak(weak: true)
#include "discrete/RateTransition.typ"
#pagebreak(weak: true)
#include "discrete/TappedDelayLine.typ"
#pagebreak(weak: true)
#include "discrete/UnitDelay.typ"
#pagebreak(weak: true)
#include "discrete/ZeroOrderHold.typ"
#pagebreak(weak: true)
#include "discrete/foh.typ"
#pagebreak(weak: true)
#include "fmi/fmu.typ"
#pagebreak(weak: true)
#include "fmi/fmuMe.typ"
#pagebreak(weak: true)
#include "fmi/modelica.typ"
#pagebreak(weak: true)
#include "logic/ArithShift.typ"
#pagebreak(weak: true)
#include "logic/BitClear.typ"
#pagebreak(weak: true)
#include "logic/BitSet.typ"
#pagebreak(weak: true)
#include "logic/BitwiseOperator.typ"
#pagebreak(weak: true)
#include "logic/CombinatorialLogic.typ"
#pagebreak(weak: true)
#include "logic/CompareToConstant.typ"
#pagebreak(weak: true)
#include "logic/CompareToZero.typ"
#pagebreak(weak: true)
#include "logic/ExtractBits.typ"
#pagebreak(weak: true)
#include "logic/If.typ"
#pagebreak(weak: true)
#include "logic/IntervalTest.typ"
#pagebreak(weak: true)
#include "logic/IntervalTestDynamic.typ"
#pagebreak(weak: true)
#include "logic/Logic.typ"
#pagebreak(weak: true)
#include "logic/RelationalOperator.typ"
#pagebreak(weak: true)
#include "logic/SwitchCase.typ"
#pagebreak(weak: true)
#include "lookup/Interpolation_n-D.typ"
#pagebreak(weak: true)
#include "lookup/LookupNDDirect.typ"
#pagebreak(weak: true)
#include "lookup/LookupTableDynamic.typ"
#pagebreak(weak: true)
#include "lookup/Lookup_n-D.typ"
#pagebreak(weak: true)
#include "lookup/PreLookup.typ"
#pagebreak(weak: true)
#include "math/Abs.typ"
#pagebreak(weak: true)
#include "math/Bias.typ"
#pagebreak(weak: true)
#include "math/Cart2Polar.typ"
#pagebreak(weak: true)
#include "math/ComplexToMagnitudeAngle.typ"
#pagebreak(weak: true)
#include "math/ComplexToRealImag.typ"
#pagebreak(weak: true)
#include "math/DotProduct.typ"
#pagebreak(weak: true)
#include "math/Gain.typ"
#pagebreak(weak: true)
#include "math/MagnitudeAngleToComplex.typ"
#pagebreak(weak: true)
#include "math/Math.typ"
#pagebreak(weak: true)
#include "math/MinMax.typ"
#pagebreak(weak: true)
#include "math/Polar2Cart.typ"
#pagebreak(weak: true)
#include "math/Polyval.typ"
#pagebreak(weak: true)
#include "math/Product.typ"
#pagebreak(weak: true)
#include "math/RealImagToComplex.typ"
#pagebreak(weak: true)
#include "math/Rounding.typ"
#pagebreak(weak: true)
#include "math/Signum.typ"
#pagebreak(weak: true)
#include "math/Sqrt.typ"
#pagebreak(weak: true)
#include "math/Sum.typ"
#pagebreak(weak: true)
#include "math/Trigonometry.typ"
#pagebreak(weak: true)
#include "math/UnaryMinus.typ"
#pagebreak(weak: true)
#include "math/UnitConversion.typ"
#pagebreak(weak: true)
#include "math/WrapToZero.typ"
#pagebreak(weak: true)
#include "math/crossProduct.typ"
#pagebreak(weak: true)
#include "nonlinear/Backlash.typ"
#pagebreak(weak: true)
#include "nonlinear/CoulombicandViscousFriction.typ"
#pagebreak(weak: true)
#include "nonlinear/DeadZone.typ"
#pagebreak(weak: true)
#include "nonlinear/DeadZoneDynamic.typ"
#pagebreak(weak: true)
#include "nonlinear/HitCross.typ"
#pagebreak(weak: true)
#include "nonlinear/Quantizer.typ"
#pagebreak(weak: true)
#include "nonlinear/RateLimiter.typ"
#pagebreak(weak: true)
#include "nonlinear/RateLimiterDynamic.typ"
#pagebreak(weak: true)
#include "nonlinear/Relay.typ"
#pagebreak(weak: true)
#include "nonlinear/Saturate.typ"
#pagebreak(weak: true)
#include "nonlinear/SaturationDynamic.typ"
#pagebreak(weak: true)
#include "plugin_development/dlgetnflowincludes.typ"
#pagebreak(weak: true)
#include "plugin_development/dlgetnflowlibraries.typ"
#pagebreak(weak: true)
#include "sink/Assertion.typ"
#pagebreak(weak: true)
#include "sink/Display.typ"
#pagebreak(weak: true)
#include "sink/Goto.typ"
#pagebreak(weak: true)
#include "sink/Outport.typ"
#pagebreak(weak: true)
#include "sink/Scope.typ"
#pagebreak(weak: true)
#include "sink/Stop.typ"
#pagebreak(weak: true)
#include "sink/Terminator.typ"
#pagebreak(weak: true)
#include "sink/ToFile.typ"
#pagebreak(weak: true)
#include "sink/ToWorkspace.typ"
#pagebreak(weak: true)
#include "sink/xyScope.typ"
#pagebreak(weak: true)
#include "sink/xyzScope.typ"
#pagebreak(weak: true)
#include "source/Clock.typ"
#pagebreak(weak: true)
#include "source/Constant.typ"
#pagebreak(weak: true)
#include "source/CounterFree-Running.typ"
#pagebreak(weak: true)
#include "source/CounterLimited.typ"
#pagebreak(weak: true)
#include "source/DiscretePulseGenerator.typ"
#pagebreak(weak: true)
#include "source/EnumeratedConstant.typ"
#pagebreak(weak: true)
#include "source/From.typ"
#pagebreak(weak: true)
#include "source/FromFile.typ"
#pagebreak(weak: true)
#include "source/FromWorkspace.typ"
#pagebreak(weak: true)
#include "source/Inport.typ"
#pagebreak(weak: true)
#include "source/Ramp.typ"
#pagebreak(weak: true)
#include "source/RepeatingSequenceInterpolated.typ"
#pagebreak(weak: true)
#include "source/RepeatingSequenceStair.typ"
#pagebreak(weak: true)
#include "source/SignalGenerator.typ"
#pagebreak(weak: true)
#include "source/Sin.typ"
#pagebreak(weak: true)
#include "source/Step.typ"
#pagebreak(weak: true)
#include "source/UniformRandomNumber.typ"
#pagebreak(weak: true)
#include "source/chirp.typ"
#pagebreak(weak: true)
#include "source/impulse.typ"
#pagebreak(weak: true)
#include "string/stringCompare.typ"
#pagebreak(weak: true)
#include "string/stringConcatenate.typ"
#pagebreak(weak: true)
#include "string/stringConstant.typ"
#pagebreak(weak: true)
#include "string/stringLength.typ"
#pagebreak(weak: true)
#include "string/stringToDouble.typ"
#pagebreak(weak: true)
#include "string/toString.typ"
#pagebreak(weak: true)
#include "userdefined/Fcn.typ"
#pagebreak(weak: true)
#include "userdefined/nelsonFunction.typ"
#pagebreak(weak: true)
#include "utility/Assignment.typ"
#pagebreak(weak: true)
#include "utility/BusAssignment.typ"
#pagebreak(weak: true)
#include "utility/BusCreator.typ"
#pagebreak(weak: true)
#include "utility/BusSelector.typ"
#pagebreak(weak: true)
#include "utility/Concatenate.typ"
#pagebreak(weak: true)
#include "utility/DataStoreMemory.typ"
#pagebreak(weak: true)
#include "utility/DataStoreRead.typ"
#pagebreak(weak: true)
#include "utility/DataStoreWrite.typ"
#pagebreak(weak: true)
#include "utility/DataTypeConversion.typ"
#pagebreak(weak: true)
#include "utility/Demux.typ"
#pagebreak(weak: true)
#include "utility/Function-CallGenerator.typ"
#pagebreak(weak: true)
#include "utility/InitialCondition.typ"
#pagebreak(weak: true)
#include "utility/ManualSwitch.typ"
#pagebreak(weak: true)
#include "utility/Merge.typ"
#pagebreak(weak: true)
#include "utility/MultiPortSwitch.typ"
#pagebreak(weak: true)
#include "utility/Mux.typ"
#pagebreak(weak: true)
#include "utility/Reshape.typ"
#pagebreak(weak: true)
#include "utility/Selector.typ"
#pagebreak(weak: true)
#include "utility/SignalConversion.typ"
#pagebreak(weak: true)
#include "utility/SubSystem.typ"
#pagebreak(weak: true)
#include "utility/Switch.typ"
#pagebreak(weak: true)
#include "utility/Width.typ"
#pagebreak(weak: true)
#include "utility/comment.typ"
#pagebreak(weak: true)
#include "utility/functionCallSplit.typ"
#pagebreak(weak: true)
#include "utility/iteratorCondition.typ"
#pagebreak(weak: true)
#include "utility/iteratorNumber.typ"
]

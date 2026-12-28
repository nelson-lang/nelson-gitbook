#import "nelson_help.typ": *

= nflow\_build\_model <nflow_engine:nflow_build_model>

Build an nflow model with the scripted API, step by step.

== Syntax

- #raw("Guide: new_system, add_block, add_line, set_param, sim, save_system.");

== Description

This guide teaches how to build a complete nflow model from the Nelson command line, without the editor. We start from the smallest model that runs, explain every line, then grow it into a realistic signal model and a physical (acausal) circuit. If you have not seen nflow before, read it top to bottom; if you only need a reminder, jump to the examples.

 #strong[The mental model];

 An nflow model is a set of #strong[blocks]; (boxes that produce or transform values) joined by #strong[wires];. You build one in the same five moves every time:

 

+ #strong[Create]; the model with #strong[new\_system];.
+ #strong[Add]; each block with #strong[add\_block];.
+ #strong[Wire]; the blocks together with #strong[add\_line];.
+ #strong[Configure]; the run (duration, step, solver) with #strong[set\_param];.
+ #strong[Run or save]; with #strong[sim];, #strong[save\_system];, and tidy the picture with #strong[nflow\_layout];. There are two families of model. A #strong[causal]; (signal) model flows in one direction: a value leaves an output port, travels along a wire, and arrives at an input port, like the blocks of a flowchart. A #strong[physical]; (acausal) model instead describes real components (resistors, masses, thermal bodies) whose #strong[pins]; are tied together into nodes, with no fixed direction of flow. We build a causal model first, then a physical one.

 #strong[Step 1: the smallest model that runs];

 Before anything realistic, here is the whole workflow in four blocks of code: a constant value shown on a scope. Read the comments, then run it.

 Line by line: #strong[new\_system]; opens an empty model named #raw("'first'");. Each #strong[add\_block]; takes a #strong[library path]; (#raw("'nflow/<library>/<type>'");, telling nflow which kind of block to create) and a #strong[destination]; (#raw("'first/Name'");, where #strong[Name]; is how you will refer to that block). Optional name\/value pairs set parameters, so #raw("'Value', 1"); makes the constant equal to 1. #strong[add\_line]; draws the wire: #raw("'C/1'"); is output port 1 of block #strong[C];, #raw("'Scope/1'"); is input port 1 of block #strong[Scope];. #strong[set\_param]; says how long to run. #strong[bdclose]; discards the in-memory model at the end so the example leaves nothing behind.

 #strong[Step 2: a realistic signal model];

 Now the same recipe with three blocks that actually compute something: a sine source, a gain that multiplies by 2, and a scope. The new ideas are that a block can transform its input (the gain), and that you can chain several wires. We also lay the diagram out and save it to a file, then run it from that file.

 Two practices are worth keeping. We call #strong[nflow\_layout]; so the auto-placed blocks are spread into a readable left-to-right diagram instead of stacked. And we write the file under #strong[tempdir]; (a scratch folder), never into your project, so the example is self-contained.

 #strong[Wiring: numbered ports vs named pins];

 An #strong[add\_line]; endpoint is written #raw("'Block/port'");. The text after the slash decides what kind of connection you are making, and this is the single most important rule to understand:

 

- A #strong[number];, such as #raw("'Src/1'");, means a #strong[signal port];: output port 1 on the source side, input port 1 on the target side. Numbering is #strong[1-based]; (the first port is 1, not 0). Signal wires have a direction: value flows from the output to the input.
- A #strong[name];, such as #raw("'R1/p'"); or #raw("'M1/flange'");, means a #strong[physical pin]; of an acausal block. Physical joints have no direction; they tie two pins into one node. Both ends of one #strong[add\_line]; must be the #strong[same kind];. Joining #raw("'A/1'"); (a number) to #raw("'B/p'"); (a name) is an error, because a signal wire and a physical joint are different things.

 #strong[Step 3: a physical (acausal) model: series RLC];

 Physical models look different because you wire real components, not signals. A few points explain how they work:

 

- A pin carries two quantities at once: an #strong[across]; variable (voltage, temperature, position) and a #strong[through]; variable (current, heat flow, force). When you join pins, nflow balances both at that point. That is what #strong[acausal]; means: you state what is connected, and the solver works out the directions.
- Joining two pins makes one #strong[node];. To tie three or more pins to the same node (a single electrical junction, mechanical joint, or thermal point), make successive #strong[add\_line]; calls that #strong[share a pin];: they merge into one node. In the example, the two calls on #raw("'C1/p'"); put #strong[L1.n];, #strong[C1.p]; and #strong[VS.p]; on one node.
- An electrical circuit needs a #strong[Ground]; on every reference node, or the equations have no unique solution. We add two grounds and wire their #raw("'p'"); pins.
- A #strong[sensor]; is a bridge between the two worlds: it has physical pins (wired with named #strong[add\_line];) #strong[and]; one numbered signal output (wired with a numbered #strong[add\_line]; to the scope). So #raw("'VS/p'"); and #raw("'VS/n'"); join the circuit, while #raw("'VS/1'"); carries the measured voltage out as a signal.
- Every physical model uses the #strong['dae']; solver: #raw("set_param(model, 'Solver', 'dae')");. The example below builds a series RLC circuit: a constant voltage source drives a resistor, inductor and capacitor in series back to ground, and a voltage sensor reads the capacitor voltage onto a scope.

 #strong[Choosing the solver and the step];

 Set the run with #strong[set\_param];: #strong[StopTime]; (how many seconds), #strong[SampleTime]; (the base step), and #strong[Solver];. Causal models use #strong['discrete']; (the default fixed-step engine), #strong['ode4']; (fixed-step Runge-Kutta, more accurate) or #strong['ode45']; (adaptive step). Physical models require #strong['dae'];. See #strong[nflow\_solvers]; for the full list and the tolerances.

 #strong[Common mistakes];

 

- Mixing a numbered port and a named pin in one #strong[add\_line];: pick one kind for both ends.
- Forgetting a #strong[Ground]; on a physical reference node: the solver reports a singular system.
- Leaving the solver on the default for a physical model: set #strong['dae'];.
- Expecting a signal input to stay unconnected: every input port a block needs must be wired.
- Confusing the API and the file: #strong[add\_line]; uses #strong[1-based]; port numbers, while the saved #strong[.nflow]; stores #strong[0-based]; indices (see #strong[nflow\_model\_format];).
== Examples

Step 1: the smallest model that runs, a constant shown on a scope.

``````matlab
new_system('first');                              % create an empty model
add_block('nflow/source/Constant', 'first/C', 'Value', 1);  % a block named C
add_block('nflow/sink/Scope', 'first/Scope');     % a scope named Scope
add_line('first', 'C/1', 'Scope/1');              % wire C output 1 -> Scope input 1
set_param('first', 'StopTime', 5);                % run for 5 seconds
bdclose('first');                                 % discard the in-memory model
``````

Step 2: a signal model (sine -\> gain -\> scope); lay it out, save to tempdir, then simulate from the file.

``````matlab
new_system('sig');
add_block('nflow/source/Sin', 'sig/Src');
add_block('nflow/math/Gain', 'sig/K', 'Gain', 2);
add_block('nflow/sink/Scope', 'sig/Scope');
add_line('sig', 'Src/1', 'K/1');      % numbered: signal port 1 -> 1
add_line('sig', 'K/1', 'Scope/1');
set_param('sig', 'StopTime', 10, 'SampleTime', 0.01, 'Solver', 'discrete');
nflow_layout('sig');
f = [tempdir(), 'sig.nflow'];
save_system('sig', f);
bdclose('sig');
out = sim(f, 'StopTime', 10);
``````

Step 3: a physical series RLC; named pins joined with add\_line, shared pins merge into one node, solver 'dae'.

``````matlab
new_system('rlc');
add_block('nflow/acausal_electrical/ConstantVoltage', 'rlc/V1', 'V', 1);
add_block('nflow/acausal_electrical/Resistor', 'rlc/R1', 'R', 1);
add_block('nflow/acausal_electrical/Inductor', 'rlc/L1', 'L', 1, 'i0', 0);
add_block('nflow/acausal_electrical/Capacitor', 'rlc/C1', 'C', 1, 'v0', 0);
add_block('nflow/acausal_electrical/VoltageSensor', 'rlc/VS');
add_block('nflow/acausal_electrical/Ground', 'rlc/G1');
add_block('nflow/acausal_electrical/Ground', 'rlc/G2');
add_block('nflow/sink/Scope', 'rlc/Scope');
add_line('rlc', 'V1/p', 'R1/p');      % named pins: physical joints
add_line('rlc', 'R1/n', 'L1/p');
add_line('rlc', 'L1/n', 'C1/p');      % node L1.n-C1.p ...
add_line('rlc', 'C1/p', 'VS/p');      % ... VS.p merges into it
add_line('rlc', 'G1/p', 'V1/n');
add_line('rlc', 'C1/n', 'VS/n');      % node C1.n-VS.n ...
add_line('rlc', 'G2/p', 'C1/n');      % ... G2.p merges into it
add_line('rlc', 'VS/1', 'Scope/1');   % numbered: sensor signal output
set_param('rlc', 'StopTime', 10, 'SampleTime', 0.05, 'Solver', 'dae');
nflow_layout('rlc');
f = [tempdir(), 'rlc.nflow'];
save_system('rlc', f);
bdclose('rlc');
out = sim(f, 'StopTime', 10);
``````


== See also

#nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:sim>)[sim];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:nflow_layout>)[nflow\_layout];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

#import "nelson_help.typ": *

= add\_line <nflow_engine:add_line>

Connect two block ports or physical pins in an nflow model.

== Syntax

- #raw("h = add_line(system, outPort, inPort)");
- #raw("h = add_line(system, outPort, inPort, 'autorouting', 'on')");
- #raw("h = add_line(system, pinA, pinB)");

== Input argument

/ system: a string: the name of the loaded nflow model.
/ outPort: a string #strong['Block\/port'];: the source endpoint. A numbered port (for example #strong['Src\/1'];) is a 1-based signal output port.
/ inPort: a string #strong['Block\/port'];: the target endpoint, a 1-based signal input port.
/ pinA, pinB: a string #strong['Block\/pin']; with a named pin (for example #strong['R1\/p'];, #strong['M1\/flange'];): a physical pin of an acausal block. Both endpoints must be named pins.

== Output argument

/ h: a handle to the created line.

== Description

#strong[add\_line]; connects two block ports in an nflow model.

 The kind of connection is chosen from the endpoints. A #strong[numbered]; endpoint such as #strong['Src\/1']; is a 1-based #strong[signal]; port; a #strong[named]; endpoint such as #strong['R1\/p']; or #strong['M1\/flange']; is a #strong[physical pin]; of an acausal block (electrical, thermal or mechanical). Both endpoints must be of the same kind; mixing a numbered port with a named pin raises an error.

 Joining two physical pins makes them share one node (the acausal across\/through variables are balanced there), so a physical connection has no fixed direction. To join three or more pins at a single node, make successive #strong[add\_line]; calls that share a pin: they merge into the same node. Physical models require the #strong['dae']; solver.


== Examples

Signal ports (numbered endpoints).

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
``````

Physical pins (named endpoints). The last two calls share pin 'L1\/n', so L1.n, C1.p and VS.p merge into one electrical node.

``````matlab
new_system('rlc');
add_block('nflow/acausal_electrical/Resistor', 'rlc/R1', 'R', 1);
add_block('nflow/acausal_electrical/Inductor', 'rlc/L1', 'L', 1);
add_block('nflow/acausal_electrical/Capacitor', 'rlc/C1', 'C', 1);
add_block('nflow/acausal_electrical/VoltageSensor', 'rlc/VS');
add_line('rlc', 'R1/n', 'L1/p');
add_line('rlc', 'L1/n', 'C1/p');
add_line('rlc', 'L1/n', 'VS/p');
bdclose('rlc');
``````


== See also

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:get_param>)[get\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== History

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Author: Allan CORNET

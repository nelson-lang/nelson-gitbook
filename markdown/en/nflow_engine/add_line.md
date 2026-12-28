# add\_line

Connect two block ports or physical pins in an nflow model.

## 📝 Syntax

- h = add\_line(system, outPort, inPort)
- h = add\_line(system, outPort, inPort, 'autorouting', 'on')
- h = add\_line(system, pinA, pinB)

## 📥 Input argument

- system - a string: the name of the loaded nflow model.
- outPort - a string <b>'Block/port'</b>: the source endpoint. A numbered port (for example <b>'Src/1'</b>) is a 1-based signal output port.
- inPort - a string <b>'Block/port'</b>: the target endpoint, a 1-based signal input port.
- pinA, pinB - a string <b>'Block/pin'</b> with a named pin (for example <b>'R1/p'</b>, <b>'M1/flange'</b>): a physical pin of an acausal block. Both endpoints must be named pins.

## 📤 Output argument

- h - a handle to the created line.

## 📄 Description


<b>add\_line</b> connects two block ports in an nflow model. 

The kind of connection is chosen from the endpoints. A <b>numbered</b> endpoint such as <b>'Src/1'</b> is a 1-based <b>signal</b> port; a <b>named</b> endpoint such as <b>'R1/p'</b> or <b>'M1/flange'</b> is a <b>physical pin</b> of an acausal block (electrical, thermal or mechanical). Both endpoints must be of the same kind; mixing a numbered port with a named pin raises an error. 

Joining two physical pins makes them share one node (the acausal across/through variables are balanced there), so a physical connection has no fixed direction. To join three or more pins at a single node, make successive <b>add\_line</b> calls that share a pin: they merge into the same node. Physical models require the <b>'dae'</b> solver.

## 💡 Examples

Signal ports (numbered endpoints).

```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
```
Physical pins (named endpoints). The last two calls share pin 'L1/n', so L1.n, C1.p and VS.p merge into one electrical node.

```matlab
new_system('rlc');
add_block('nflow/acausal_electrical/Resistor', 'rlc/R1', 'R', 1);
add_block('nflow/acausal_electrical/Inductor', 'rlc/L1', 'L', 1);
add_block('nflow/acausal_electrical/Capacitor', 'rlc/C1', 'C', 1);
add_block('nflow/acausal_electrical/VoltageSensor', 'rlc/VS');
add_line('rlc', 'R1/n', 'L1/p');
add_line('rlc', 'L1/n', 'C1/p');
add_line('rlc', 'L1/n', 'VS/p');
bdclose('rlc');
```


## 🔗 See also

[nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_model_format](../nflow_engine/nflow_model_format.md), [new_system](../nflow_engine/new_system.md), [add_block](../nflow_engine/add_block.md), [set_param](../nflow_engine/set_param.md), [get_param](../nflow_engine/get_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->

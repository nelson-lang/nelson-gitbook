# add\_line

Connecte deux ports de blocs ou deux broches physiques dans un modèle nflow.

## 📝 Syntaxe

- h = add\_line(system, outPort, inPort)
- h = add\_line(system, outPort, inPort, 'autorouting', 'on')
- h = add\_line(system, pinA, pinB)

## 📥 Argument d'entrée

- system - une chaîne : le nom du modèle nflow chargé.
- outPort - une chaîne <b>'Block/port'</b> : l'extrémité source. Un port numéroté (par exemple <b>'Src/1'</b>) est un port de sortie de signal indexé à partir de 1.
- inPort - une chaîne <b>'Block/port'</b> : l'extrémité cible, un port d'entrée de signal indexé à partir de 1.
- pinA, pinB - une chaîne <b>'Block/pin'</b> avec une broche nommée (par exemple <b>'R1/p'</b>, <b>'M1/flange'</b>) : une broche physique d'un bloc acausal. Les deux extrémités doivent être des broches nommées.

## 📤 Argument de sortie

- h - un identifiant de la ligne créée.

## 📄 Description


<b>add\_line</b> connecte deux ports de blocs dans un modèle nflow. 

Le type de connexion est déduit des extrémités. Une extrémité <b>numérotée</b> telle que <b>'Src/1'</b> est un port de <b>signal</b> indexé à partir de 1 ; une extrémité <b>nommée</b> telle que <b>'R1/p'</b> ou <b>'M1/flange'</b> est une <b>broche physique</b> d'un bloc acausal (électrique, thermique ou mécanique). Les deux extrémités doivent être de même type ; mélanger un port numéroté et une broche nommée provoque une erreur. 

Joindre deux broches physiques les fait partager un même nœud (les variables acausales d'effort et de flux y sont équilibrées), de sorte qu'une connexion physique n'a pas de direction fixe. Pour réunir trois broches ou plus sur un même nœud, enchaînez des appels à <b>add\_line</b> qui partagent une broche : ils fusionnent dans le même nœud. Les modèles physiques nécessitent le solveur <b>'dae'</b>.

## 💡 Exemples

Ports de signaux (extrémités numérotées).

```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
```
Broches physiques (extrémités nommées). Les deux derniers appels partagent la broche 'L1/n', donc L1.n, C1.p et VS.p fusionnent en un seul nœud électrique.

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


## 🔗 Voir aussi

[nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_model_format](../nflow_engine/nflow_model_format.md), [new_system](../nflow_engine/new_system.md), [add_block](../nflow_engine/add_block.md), [set_param](../nflow_engine/set_param.md), [get_param](../nflow_engine/get_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

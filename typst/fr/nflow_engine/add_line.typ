#import "nelson_help.typ": *

= add\_line <nflow_engine:add_line>

Connecte deux ports de blocs ou deux broches physiques dans un modèle nflow.

== Syntaxe

- #raw("h = add_line(system, outPort, inPort)");
- #raw("h = add_line(system, outPort, inPort, 'autorouting', 'on')");
- #raw("h = add_line(system, pinA, pinB)");

== Argument d'entrée

/ system: une chaîne : le nom du modèle nflow chargé.
/ outPort: une chaîne #strong['Block\/port']; : l'extrémité source. Un port numéroté (par exemple #strong['Src\/1'];) est un port de sortie de signal indexé à partir de 1.
/ inPort: une chaîne #strong['Block\/port']; : l'extrémité cible, un port d'entrée de signal indexé à partir de 1.
/ pinA, pinB: une chaîne #strong['Block\/pin']; avec une broche nommée (par exemple #strong['R1\/p'];, #strong['M1\/flange'];) : une broche physique d'un bloc acausal. Les deux extrémités doivent être des broches nommées.

== Argument de sortie

/ h: un identifiant de la ligne créée.

== Description

#strong[add\_line]; connecte deux ports de blocs dans un modèle nflow.

 Le type de connexion est déduit des extrémités. Une extrémité #strong[numérotée]; telle que #strong['Src\/1']; est un port de #strong[signal]; indexé à partir de 1 ; une extrémité #strong[nommée]; telle que #strong['R1\/p']; ou #strong['M1\/flange']; est une #strong[broche physique]; d'un bloc acausal (électrique, thermique ou mécanique). Les deux extrémités doivent être de même type ; mélanger un port numéroté et une broche nommée provoque une erreur.

 Joindre deux broches physiques les fait partager un même nœud (les variables acausales d'effort et de flux y sont équilibrées), de sorte qu'une connexion physique n'a pas de direction fixe. Pour réunir trois broches ou plus sur un même nœud, enchaînez des appels à #strong[add\_line]; qui partagent une broche : ils fusionnent dans le même nœud. Les modèles physiques nécessitent le solveur #strong['dae'];.


== Exemples

Ports de signaux (extrémités numérotées).

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
``````

Broches physiques (extrémités nommées). Les deux derniers appels partagent la broche 'L1\/n', donc L1.n, C1.p et VS.p fusionnent en un seul nœud électrique.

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


== Voir aussi

#nlink(<nflow_engine:nflow_build_model>)[nflow\_build\_model];, #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:get_param>)[get\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

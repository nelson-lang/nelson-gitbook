#import "nelson_help.typ": *

= get\_param <nflow_engine:get_param>

Interroge un paramètre de modèle ou de bloc.

== Syntaxe

- #raw("value = get_param(object, name)");

== Argument d'entrée

/ args: see the syntaxes above.

== Argument de sortie

/ varargout: see the syntaxes above.

== Description

#strong[get\_param]; interroge un paramètre de modèle ou de bloc.

 Paramètres de modèle : #strong[Name];, #strong[StartTime];, #strong[StopTime];, #strong[SampleTime];, #strong[Solver];, #strong[SolverType];, #strong[FixedStep];, #strong[RelTol];, #strong[AbsTol];, #strong[MaxStep];, #strong[MinStep];, #strong[InitialStep];, #strong[ZeroCrossControl];, #strong[AutoRoute];, #strong[Locked];, #strong[ScreenColor];, #strong[Variables];, ainsi que #strong[Dirty]; en lecture seule (#strong['on']; lorsque le modèle a des modifications non enregistrées) et #strong[FileName]; en lecture seule (chemin complet du fichier depuis lequel le modèle a été chargé ou dans lequel il a été enregistré, #strong['']; pour un modèle jamais enregistré).

 #strong[Solver]; renvoie le nom tel qu'il est enregistré (un nom du standard de fait comme #strong['ode15s']; reste tel qu'il est écrit). #strong[SolverType]; en est déduit : #strong['Fixed-step']; ou #strong['Variable-step'];, le type que le standard de fait donne à ce nom. #strong[FixedStep]; est le pas d'échantillonnage du modèle. #strong[ZeroCrossControl]; vaut #strong['UseLocalSettings']; quand le modèle ne le définit pas ; les autres paramètres du solveur valent #strong['']; quand ils sont absents. Les noms acceptés, leurs substitutions et le sens de chaque paramètre sont décrits dans #nlink(<nflow_engine:set_param>)[set\_param];.


== Exemple

``````matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
get_param('demo', 'Solver')
get_param('demo', 'SolverType')
get_param('demo', 'FileName')
bdclose('demo');
``````


== Voir aussi

#nlink(<nflow_engine:new_system>)[new\_system];, #nlink(<nflow_engine:add_block>)[add\_block];, #nlink(<nflow_engine:add_line>)[add\_line];, #nlink(<nflow_engine:set_param>)[set\_param];, #nlink(<nflow_engine:save_system>)[save\_system];, #nlink(<nflow_engine:close_system>)[close\_system];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [1.1.0], [Paramètre de modèle FileName.],
  [1.2.0], [Paramètres de modèle SolverType, FixedStep, MinStep, InitialStep et ZeroCrossControl.],
)

// Auteur: Allan CORNET

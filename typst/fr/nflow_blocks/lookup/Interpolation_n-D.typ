#import "../nelson_help.typ": *

= Interpolation\_n-D <nflow_blocks:lookup.Interpolation_n-D>


#block-icon(image("Interpolation_n-D.svg"))

Interpole une Table statique à partir du couple \[k, f\] issu d'un PreLookup.

== Syntaxe

- #raw("Type de bloc : Interpolation_n-D");

== Argument d'entrée

/ ports d'entrée: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ ports de sortie: 1 port(s) de sortie déclare(s).

== Description

Interpole une Table statique à partir du couple \[k, f\] issu d'un PreLookup.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Tables de correspondance], 
  [Type], [#raw("Interpolation_n-D");], 
  [Libellé], [Interpolation Using Prelookup], 
)
  #strong[Description];

 Interpole la #raw("Table"); statique à l'aide du couple indice\/fraction produit par un bloc #raw("PreLookup");. Le port d'entrée 0 est le vecteur a 2 éléments #raw("[k, f]"); ; la sortie est #raw("tbl[k] + f * (tbl[k+1] - tbl[k])");, soit une interpolation linéaire a l'intervalle partagé. k est borné a un indice de table valide. Partager un seul #raw("PreLookup"); entre plusieurs de ces blocs évite de refaire la recherche d'intervalle par table.

 Exécution native (l'entrée a 2 éléments sera générée en code ultérieurement).

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [gauche], [x\=0, y\=40], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [droite], [x\=90, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Table");], [\[0 1 4 9 16\]], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Interpolation\_n-D], 
  [Famille], [Tables de correspondance], 
  [Taille rendue], [90 x 80], 
  [Phases], [ALGEBRAIC], 
  [État interne ou historique], [non], 
  [Type de données du signal], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- ALGEBRAIC : out \= tbl\[k\] + f \* (tbl\[k+1\] - tbl\[k\]). #strong[Équation ou règle];

 #latex("y = t_k + f\\,(t_{k+1} - t_k)"); #strong[Capacités étendues];

 #strong[Sources d implémentation];

 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/lookup/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/lookup/Interpolation_n-D.cpp", title: "Runtime")


== Exemple

Voir l'exemple PreLookup, qui câble PreLookup vers ce bloc.

``````matlab
% See the PreLookup example for a complete PreLookup -> Interpolation_n-D wiring.
``````


== Voir aussi

#nlink(<nflow_blocks:lookup.PreLookup>)[PreLookup];, #nlink(<nflow_blocks:lookup.Lookup_n-D>)[Lookup\_n-D];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

#import "../nelson_help.typ": *

= Ramp <nflow_blocks:source.Ramp>


#block-icon(image("Ramp.svg"))

Génère une rampe commençant a start.

== Syntaxe

- #raw("Block type: Ramp");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Génère une rampe commençant a start.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("Ramp");], 
  [Libellé], [Ramp], 
)
  #strong[Description];

 Génère une rampe commençant a start.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=80, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("slope");], [1], 
  [#raw("start");], [0], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("slope");
- #raw("start"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Ramp], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- Avant start, la sortie vaut 0; à partir de start, elle vaut slope \* (t - start). #strong[Équation ou règle];

 #latex("y = \\begin{cases} slope\\,(t - start), & t \\ge start \\\\ 0, & t < start \\end{cases}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Ramp.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Step>)[Step];, #nlink(<nflow_blocks:source.Sin>)[Sin];, #nlink(<nflow_blocks:source.Clock>)[Clock];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

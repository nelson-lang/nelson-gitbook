#import "../nelson_help.typ": *

= hpf <nflow_blocks:continuous.hpf>


#block-icon(image("hpf.svg"))

Applique un filtre passe-haut du premier ordre.

== Syntaxe

- #raw("Block type: hpf");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Applique un filtre passe-haut du premier ordre.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs continus], 
  [Type], [#raw("hpf");], 
  [Libellé], [HPF], 
)
  #strong[Description];

 Applique un filtre passe-haut du premier ordre.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=40], 
)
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
  [#raw("Cutoff");], [1], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Cutoff"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [hpf], 
  [Famille], [Blocs continus], 
  [Taille graphique], [80 x 80], 
  [Phases], [INIT, OUTPUT, UPDATE], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [oui], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT efface la sortie mémorisée et l entrée brute précédente.
- OUTPUT émet la sortie mémorisée. UPDATE applique la mise à jour passe-haut discrète.
- Si Cutoff n est pas positif, la sortie est forcée a 0. #strong[Équation ou règle];

 #latex("y_k = \\alpha\\,(y_{k-1} + u_k - u_{k-1})"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/continuous/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/continuous/hpf.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:continuous.lpf>)[lpf];, #nlink(<nflow_blocks:continuous.Derivative>)[Derivative];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

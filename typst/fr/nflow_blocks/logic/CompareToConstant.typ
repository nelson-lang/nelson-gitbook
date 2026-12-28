#import "../nelson_help.typ": *

= CompareToConstant <nflow_blocks:logic.CompareToConstant>


#block-icon(image("CompareToConstant.svg"))

Compare une entrée à une constante.

== Syntaxe

- #raw("Block type: CompareToConstant");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Compare une entrée à une constante.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs logiques], 
  [Type], [#raw("CompareToConstant");], 
  [Libellé], [Compare Const], 
)
  #strong[Description];

 Compare le signal d'entrée à la constante #raw("const"); et produit 1 quand #raw("u relop const"); est vrai, sinon 0.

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
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=100, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("relop");], [\>\=], 
  [#raw("const");], [0], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("relop");
- #raw("const"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [CompareToConstant], 
  [Famille], [Blocs logiques], 
  [Taille graphique], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. Le premier port d entrée est requis.
- #raw("relop"); vaut #raw("==");, #raw("~=");, #raw("<");, #raw("<=");, #raw(">="); et #raw(">"); ; #raw("~="); est l'inégalité.
- Toute autre valeur est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names).
- #raw("const"); est résolu numériquement. #strong[Équation ou règle];

 #latex("y = \\begin{cases} 1, & u \\;\\mathrm{relop}\\; \\mathrm{const} \\\\ 0, & \\mathrm{sinon} \\end{cases} \\qquad \\mathrm{relop} \\in \\{=\\!=,\\; \\neq,\\; <,\\; \\le,\\; \\ge,\\; >\\}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/CompareToConstant.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:logic.CompareToZero>)[CompareToZero];, #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [valeurs de paramètres du standard de fait : \=\=, \~\=, \<, \<\=, \>\=, \>],
)

// Auteur: Allan CORNET

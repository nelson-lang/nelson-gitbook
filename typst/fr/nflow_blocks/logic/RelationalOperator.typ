#import "../nelson_help.typ": *

= RelationalOperator <nflow_blocks:logic.RelationalOperator>


#block-icon(image("RelationalOperator.svg"))

Compare deux signaux d entrée.

== Syntaxe

- #raw("Block type: RelationalOperator");

== Argument d'entrée

/ input ports: 2 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Compare deux signaux d entrée.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs logiques], 
  [Type], [#raw("RelationalOperator");], 
  [Libellé], [Relational], 
)
  #strong[Description];

 Compare deux signaux d'entrée et produit 1 quand #raw("u1 Operator u2"); est vrai, sinon 0.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=0, y\=30], 
  [Port\_2], [Signal numérique lu par le bloc.], [left], [x\=0, y\=50], 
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
  [#raw("Operator");], [\>\=], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Operator"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [RelationalOperator], 
  [Famille], [Blocs logiques], 
  [Taille graphique], [100 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique. L entrée 1 est requise.
- #raw("Operator"); vaut #raw("==");, #raw("~=");, #raw("<");, #raw("<=");, #raw(">="); et #raw(">"); ; #raw("~="); est l'inégalité.
- Toute autre valeur est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names).
- L entrée 2 vaut 0 par défaut si elle est déconnectée. #strong[Équation ou règle];

 #latex("y = \\begin{cases} 1, & u_1 \\;\\mathrm{Operator}\\; u_2 \\\\ 0, & \\mathrm{sinon} \\end{cases} \\qquad \\mathrm{Operator} \\in \\{=\\!=,\\; \\neq,\\; <,\\; \\le,\\; \\ge,\\; >\\}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/logic/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/logic/RelationalOperator.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];, #nlink(<nflow_blocks:logic.CompareToZero>)[CompareToZero];, #nlink(<nflow_blocks:utility.Switch>)[Switch];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [valeurs de paramètres du standard de fait : \=\=, \~\=, \<, \<\=, \>\=, \>],
)

// Auteur: Allan CORNET

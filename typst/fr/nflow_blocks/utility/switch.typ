#import "../nelson_help.typ": *

= Switch <nflow_blocks:utility.Switch>


#block-icon(image("Switch.svg"))

Transmet la première ou la troisième entrée selon l'entrée de commande (Criteria, Threshold).

== Syntaxe

- #raw("Block type: Switch");

== Argument d'entrée

/ input ports: 3 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Transmet la première ou la troisième entrée selon l'entrée de commande (Criteria, Threshold).

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs utilitaires], 
  [Type], [#raw("Switch");], 
  [Libellé], [Switch], 
)
  #strong[Description];

 Transmet l'entrée 1 vers la sortie quand l'entrée de commande u2 (entrée 2) satisfait #raw("Criteria");, sinon transmet l'entrée 3. #raw("Criteria"); compare u2 à #raw("Threshold");.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Première entrée de données, transmise quand le critère est vérifié.], [left], [x\=0, y\=0], 
  [Port\_2], [Entrée de commande u2, testée par Criteria.], [left], [x\=0, y\=40], 
  [Port\_3], [Seconde entrée de données, transmise sinon.], [left], [x\=0, y\=80], 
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
  [#raw("Criteria");], [u2 \>\= Threshold], 
  [#raw("Threshold");], [0], 
)
 #raw("Criteria"); accepte #raw("u2 >= Threshold"); (par défaut), #raw("u2 > Threshold"); et #raw("u2 ~= 0"); ; #raw("Threshold"); est ignoré par #raw("u2 ~= 0");.

 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Criteria");
- #raw("Threshold"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Switch], 
  [Famille], [Blocs utilitaires], 
  [Taille graphique], [80 x 80], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique.
- L'entrée 1 est la première entrée de données, l'entrée 2 l'entrée de commande u2, l'entrée 3 la seconde entrée de données.
- #raw("u2 >= Threshold"); transmet l'entrée 1 quand u2 \>\= Threshold ; #raw("u2 > Threshold"); transmet l'entrée 1 quand u2 \> Threshold ; #raw("u2 ~= 0"); transmet l'entrée 1 quand u2 n'est pas nul. Sinon l'entrée 3 est transmise.
- Toute autre valeur de #raw("Criteria"); est refusée avant une simulation, avant une génération de code et par NFlow.validate, avec une erreur qui nomme la valeur attendue (voir block\_names). Pour remplacer un ancien critère d'inégalité avec un Threshold non nul, soustrayez d'abord Threshold de l'entrée de commande.
- Passage par zéro : la surface u2 - Threshold (u2 pour #raw("u2 ~= 0");) arrête les solveurs à pas variable à l'instant de commutation.
- Les générations de code C et Rust suivent #raw("Criteria"); et #raw("Threshold");. #strong[Équation ou règle];

 #latex("y = \\begin{cases} u_1, & c(u_2) \\\\ u_3, & \\mathrm{sinon} \\end{cases} \\qquad c(u_2) \\in \\{\\, u_2 \\ge \\mathrm{Threshold},\\; u_2 > \\mathrm{Threshold},\\; u_2 \\neq 0 \\,\\}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/nonlinear/Switch.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:logic.CompareToConstant>)[CompareToConstant];, #nlink(<nflow_blocks:logic.RelationalOperator>)[RelationalOperator];, #nlink(<nflow_blocks:utility.ManualSwitch>)[ManualSwitch];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [valeurs de paramètres du standard de fait : Criteria "u2 \>\= Threshold", "u2 \> Threshold" ou "u2 \~\= 0"],
)

// Auteur: Allan CORNET

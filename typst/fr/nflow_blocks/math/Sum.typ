#import "../nelson_help.typ": *

= Sum <nflow_blocks:math.Sum>


#block-icon(image("Sum.svg"))

Additionne les entrées connectées avec des signes configurables.

== Syntaxe

- #raw("Block type: Sum");

== Argument d'entrée

/ input ports: 3 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Additionne les entrées connectées avec des signes configurables. Le séparateur #raw("|"); ne fait que placer les ports sur l'icône : #raw("\"|+-\""); équivaut à #raw("\"+-\"");.

 Avec une seule entrée (#raw("Inputs"); #raw("\"+\""); ou 1), le bloc additionne les éléments de cette entrée : la sortie est un scalaire.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("Sum");], 
  [Libellé], [Sum], 
)
  #strong[Description];

 Additionne les entrées connectées avec des signes configurables. Le séparateur #raw("|"); ne fait que placer les ports sur l'icône : #raw("\"|+-\""); équivaut à #raw("\"+-\"");.

 #strong[Ports];

 #strong[Entrée(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique lu par le bloc.], [left], [x\=-30, y\=10], 
  [Port\_2], [Signal numérique lu par le bloc.], [top], [x\=10, y\=-30], 
  [Port\_3], [Signal numérique lu par le bloc.], [bottom], [x\=10, y\=50], 
)
 #strong[Sortie(s)];

 

#table(
  columns: 4,
  table.header([Port], [Rôle], [Cote], [Position], ),
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=50, y\=10], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Inputs");], [+++], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Inputs"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Sum], 
  [Famille], [Blocs mathématiques], 
  [Taille graphique], [20 x 20], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc algébrique.
- Inputs fournit un signe par entrée; les signes manquants valent +1 et les ports déconnectés sont ignorés. #strong[Équation ou règle];

 #latex("y = \\sum_i sign_i\\,u_i"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Sum.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Gain>)[Gain];, #nlink(<nflow_blocks:math.Bias>)[Bias];, #nlink(<nflow_blocks:math.UnaryMinus>)[UnaryMinus];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [remplace l'ancien bloc de somme des éléments (voir block\_names) : une entrée avec Inputs "+"],
)

// Auteur: Allan CORNET

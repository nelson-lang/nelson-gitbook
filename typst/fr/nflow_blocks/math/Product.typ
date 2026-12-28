#import "../nelson_help.typ": *

= Product <nflow_blocks:math.Product>


#block-icon(image("Product.svg"))

Multiplie les entrées connectées.

== Syntaxe

- #raw("Block type: Product");

== Argument d'entrée

/ input ports: Le nombre de ports d'entrée est configurable.

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Multiplie les entrées connectées.

 Le paramètre Inputs choisit la multiplication ou la division pour chaque entrée, en mode élément par élément ou matriciel. Le séparateur #raw("|"); ne fait que placer les ports sur l'icône : #raw("\"*|/\""); équivaut à #raw("\"*/\"");.

 En mode matriciel, un diviseur non scalaire doit être carré et de type single ou double. Convertissez les entrées entières avant la division matricielle.

 Avec une seule entrée en mode élément par élément (#raw("Inputs"); #raw("\"*\""); ou 1), le bloc multiplie les éléments de cette entrée : la sortie est un scalaire. #raw("Multiplication"); #raw("\"Matrix(*)\""); avec #raw("Inputs"); #raw("\"**\""); donne le produit matriciel de deux entrées ; #raw("\"*/\""); divise l'entrée 1 par l'entrée 2.

 Un diviseur matriciel singulier arrête la simulation avec un diagnostic. Les modèles générés en C et Rust signalent ce cas par des sorties NaN ; leur fonction de calcul ne renvoie pas de code d'erreur.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs mathématiques], 
  [Type], [#raw("Product");], 
  [Libellé], [Mult], 
)
  #strong[Description];

 Multiplie les entrées connectées.

 #strong[Ports];

 Les ports d'entrée sont disposés selon les opérations configurées.

 #strong[Sortie(s)];

 Une sortie transmet le résultat.

 #strong[Paramètres];

 Inputs choisit les opérations et Multiplication sélectionne le mode élément par élément ou matriciel.

 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Product], 
  [Famille], [Blocs mathématiques], 
  [Taille graphique], [Dépend de la configuration et peut être redimensionnée.], 
  [Phases], [ALGEBRAIC], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [Signaux numériques ; les types pris en charge dépendent de l'opération.], 
)
 #strong[Algorithmes];

 

- Bloc algébrique.
- Applique dans l'ordre la multiplication ou la division configurée à chaque entrée connectée ; les ports déconnectés sont ignorés. #strong[Équation ou règle];

 Chaque entrée est multipliée ou divisée dans l'ordre des ports.

 #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/math/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/math/Product.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:math.Sum>)[Sum];, #nlink(<nflow_blocks:math.Gain>)[Gain];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
  [2.0.0], [remplace les anciens blocs de division, de produit des éléments et de produit matriciel (voir block\_names) : Inputs "\*\/", une entrée avec Inputs "\*", Multiplication "Matrix(\*)"],
)

// Auteur: Allan CORNET

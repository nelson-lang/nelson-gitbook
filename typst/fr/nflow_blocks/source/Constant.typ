#import "../nelson_help.typ": *

= Constant <nflow_blocks:source.Constant>


#block-icon(image("Constant.svg"))

Produit une valeur numérique constante.

== Syntaxe

- #raw("Block type: Constant");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit une valeur numérique constante.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("Constant");], 
  [Libellé], [Constant], 
)
  #strong[Description];

 Produit une valeur numérique constante.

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
  [#raw("Value");], [1], 
  [#raw("OutDataType");], [double], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("Value");
- #raw("OutDataType"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Constant], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Bloc OUTPUT sans entrée.
- Value est résolu numériquement et écrit à chaque phase de sortie. #strong[Équation ou règle];

 #latex("y = Value"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/Constant.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:source.Step>)[Step];, #nlink(<nflow_blocks:source.Ramp>)[Ramp];, #nlink(<nflow_blocks:source.Sin>)[Sin];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

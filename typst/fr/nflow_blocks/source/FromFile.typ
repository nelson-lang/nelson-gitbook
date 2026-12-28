#import "../nelson_help.typ": *

= FromFile <nflow_blocks:source.FromFile>


#block-icon(image("FromFile.svg"))

Produit des valeurs depuis les tableaux préchargés times et values.

== Syntaxe

- #raw("Block type: FromFile");

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Produit des valeurs depuis les tableaux préchargés times et values.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs sources], 
  [Type], [#raw("FromFile");], 
  [Libellé], [File], 
)
  #strong[Description];

 Produit des valeurs depuis les tableaux préchargés times et values.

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
  [#raw("FileName");], [], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("FileName"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [FromFile], 
  [Famille], [Blocs sources], 
  [Taille graphique], [80 x 80], 
  [Phases], [OUTPUT], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT copie params.times et params.values numériques dans l état et remet l index a zéro.
- OUTPUT retourne 0 si les données sont vides; sinon il avance jusqu au dernier temps non supérieur à t.
- FileName est une métadonnée de configuration pour le chargement; le handler natif consomme les tableaux préchargés. #strong[Équation ou règle];

 #latex("y = values_{index(t)}"); #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/source/library.json", title: "Manifest")

 

#source-ref("modules/nflow_blocks/src/cpp/source/FromFile.cpp", title: "Runtime")


== Voir aussi

#nlink(<nflow_blocks:sink.ToFile>)[ToFile];, #nlink(<nflow_blocks:source.Constant>)[Constant];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

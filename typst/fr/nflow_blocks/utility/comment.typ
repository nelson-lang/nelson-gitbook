#import "../nelson_help.typ": *

= comment <nflow_blocks:utility.comment>


#block-icon(image("comment.svg"))

Ajoute un texte d annotation non exécute au diagramme.

== Syntaxe

- #raw("Block type: comment");

== Description

Ajoute un texte d annotation non exécute au diagramme.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs utilitaires], 
  [Type], [#raw("comment");], 
  [Libellé], [Comment], 
)
  #strong[Description];

 Ajoute un texte d annotation non exécute au diagramme.

 #strong[Ports];

 #strong[Entrée(s)];

 Ce bloc ne déclare aucune entrée.

 #strong[Sortie(s)];

 Ce bloc ne déclare aucune sortie.

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("CommentText");], [], 
  [#raw("ShowBorder");], [true], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("CommentText");
- #raw("ShowBorder"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [comment], 
  [Famille], [Blocs utilitaires], 
  [Taille graphique], [220 x 120], 
  [Phases], [none], 
  [Traversée directe], [voir Algorithmes], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- Aucun handler numérique natif et aucun port de signal.
- Utilisé par l éditeur et le rendu pour le texte de commentaire et l affichage de bordure. #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


== Voir aussi

#nlink(<nflow_blocks:utility.SubSystem>)[SubSystem];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

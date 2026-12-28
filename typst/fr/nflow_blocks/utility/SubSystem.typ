#import "../nelson_help.typ": *

= SubSystem <nflow_blocks:utility.SubSystem>


#block-icon(image("SubSystem.svg"))

Exécute un diagramme imbriqué comme un seul bloc.

== Syntaxe

- #raw("Block type: SubSystem");

== Argument d'entrée

/ input ports: 1 port(s) d entrée déclare(s).

== Argument de sortie

/ output ports: 1 port(s) de sortie déclare(s).

== Description

Exécute un diagramme imbriqué comme un seul bloc.

 

#table(
  columns: 2,
  [Module], [#raw("nflow_blocks");], 
  [Bibliothèque], [Blocs utilitaires], 
  [Type], [#raw("SubSystem");], 
  [Libellé], [Subsystem], 
)
  #strong[Description];

 Exécute un diagramme imbriqué comme un seul bloc.

 #strong[For-each];

 Les ports du sous-système sont les blocs #nlink(<nflow_blocks:source.Inport>)[Inport]; et #nlink(<nflow_blocks:sink.Outport>)[Outport]; de son contenu : un Inport par entrée, un Outport par sortie. Leur paramètre #raw("Port"); (1, 2, ...) fixe l'ordre des ports, et leur paramètre #raw("name"); le nom de chaque port ; le contenu ne stocke aucune liste de ports. Un bloc de port sans #raw("Port"); vient après les blocs numérotés. Deux blocs de port d'un même côté ne peuvent pas partager un #raw("Port");, qui est un entier à partir de 1 : la simulation s'arrête avec #raw("duplicatePortNumber"); ou #raw("invalidPortNumber");. Ajouter un Inport ou un Outport lui donne le numéro suivant, en supprimer un renumérote les autres, et la création d'un sous-système dans l'éditeur numérote ses ports de haut en bas. Les blocs #nlink(<nflow_blocks:source.From>)[From]; et #nlink(<nflow_blocks:sink.Goto>)[Goto]; ne relient des signaux qu'à l'intérieur d'un niveau.

 #strong[Masque.]; Un sous-système qui a #raw("params.mask"); est masqué : ses paramètres de masque (#raw("params.mask.parameters");, chacun avec un #raw("name"); et une #raw("value");) sont des variables de son contenu, de sorte que deux instances du même sous-système s'exécutent avec leurs propres valeurs (un gain #raw("K"); à l'intérieur lit le #raw("K"); de son instance). Cette version exécute les paramètres #raw("edit"); évalués de valeur numérique ; les autres fonctions du masque arrêtent l'exécution avec #raw("maskFeatureUnsupported");. Voir #nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];.

 Avec un paramètre #raw("forEach"); #raw("{\"numIterations\": N, \"partition\": [ports]}"); le sous-système exécute son corps #raw("N"); fois par pas : une entrée partitionnée de largeur #raw("N * w"); fournit a l'itération #raw("i"); sa tranche de largeur #raw("w"); d'indice #raw("i");, une entrée non partitionnée est diffusée à chaque itération, et chaque sortie interne de largeur #raw("w_out"); est concaténée en une sortie externe de largeur #raw("N * w_out");. Cela applique un même sous-diagramme reutilisable élément par élément sur un vecteur ou un banc de canaux. Le corps peut porter un état par itération, discret (un retard unitaire ou un filtre discret) ou continu (un intégrateur ou une fonction de transfert intégré par le solveur) : chaque itération garde un historique independant \/ intègre son propre canal.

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
  [Port\_1], [Signal numérique produit par le bloc.], [right], [x\=120, y\=40], 
)
 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("name");], [Subsystem], 
  [#raw("subsystem");], [], 
  [#raw("forEach");], [\[\] (pas d itération)], 
)
 #strong[Clés de l inspecteur];

 Ces clés sérialisées sont exposées par l inspecteur du bloc.

 

- #raw("name");
- #raw("subsystem"); #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [SubSystem], 
  [Famille], [Blocs utilitaires], 
  [Taille graphique], [120 x 80], 
  [Phases], [INIT, OUTPUT, ALGEBRAIC, UPDATE], 
  [Traversée directe], [oui], 
  [État ou historique interne], [non observé dans le code documente], 
  [Type de données signaux], [valeurs numériques double], 
)
 #strong[Algorithmes];

 

- INIT construit l état interne depuis la spécification subsystem et ordonnance les blocs internes par phase.
- OUTPUT route les entrées externes, exécute les sorties internes et recopie les sorties externes.
- ALGEBRAIC évalue les blocs algébriques internes; UPDATE avance les blocs internes de mise à jour. #strong[Équation ou règle];

 nested model exécution

 #strong[Capacités et limites];

 La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc.

 Génération de code : prise en charge pour C et Rust.

 #strong[Sources d implémentation];

 

#source-ref("modules/nflow_blocks/libraries/utility/library.json", title: "Manifest")

 Runtime: registre de famille, chemin UI ou codegen; aucun fichier runtime natif dédie trouvé.


== Voir aussi

#nlink(<nflow_blocks:utility.Mux>)[Mux];, #nlink(<nflow_blocks:utility.Demux>)[Demux];, #nlink(<nflow_blocks:utility.comment>)[comment];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [initial version],
)

// Auteur: Allan CORNET

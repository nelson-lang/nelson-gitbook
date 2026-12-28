#import "nelson_help.typ": *

= open\_system <nflow_gui:open_system>

Ouvre l'éditeur nflow sur un modèle, un fichier modèle ou un fichier qu'un importeur convertit en modèle.

== Syntaxe

- #raw("open_system(name)");
- #raw("open_system(handle)");
- #raw("open_system(file)");

== Argument d'entrée

/ name: un vecteur de caractères : le nom d'un modèle déjà chargé en mémoire.
/ handle: un handle numérique vers un modèle créé par l'API programmatique.
/ file: un vecteur de caractères : le chemin d'un fichier modèle #strong[.nflow];, ou d'un fichier d'un autre format dont l'extension a un importeur enregistré (voir #strong[NFlow.registerImporter];), par exemple une archive #strong[.ssp]; (System Structure and Parameterization) ou une description #strong[.ssd];.

== Description

#strong[open\_system]; ouvre l'éditeur nflow sur un modèle. Un modèle déjà chargé en mémoire (par nom ou par handle) est capturé dans un fichier puis ouvert ; un fichier #strong[.nflow]; est ouvert directement.

 Un fichier d'une autre extension n'est pas un diagramme : l'importeur enregistré pour son extension avec #strong[NFlow.registerImporter]; le convertit en modèle #strong[.nflow];, écrit dans un dossier de #strong[tempdir()]; qui porte le nom du fichier, et ce modèle est ouvert. Le module #strong[nflow\_ssp]; enregistre l'importeur des archives #strong[.ssp]; et des descriptions #strong[.ssd]; : il appelle #strong[NFlow.ssp.import];, qui câble les composants par nom de connecteur dans un modèle exécutable. Une composition SSP peut ainsi être ouverte dans l'éditeur en une seule étape.

 L'éditeur travaille sur la capture avec laquelle il a été ouvert ; les modifications faites côté script pendant que la fenêtre est ouverte ne lui sont pas transmises en direct.


== Exemple

Ouvrir une composition SSP dans l'éditeur

``````matlab
ssd = [modulepath('nflow_fmi', 'root'), '/examples/ReferenceFmus.ssd'];
open_system(ssd);
``````


== Voir aussi

#nlink(<nflow_engine:NFlow.registerImporter>)[NFlow.registerImporter];, #nlink(<nflow_ssp:NFlow.ssp.import>)[NFlow.ssp.import];, #nlink(<nflow_ssp:NFlow.ssp.info>)[NFlow.ssp.info];, #nlink(<nflow_engine:sim>)[sim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [open\_system accepte une archive .ssp (importée puis ouverte)],
  [2.1.0], [open\_system accepte aussi une description .ssd (SSP 1.0 ou 2.0)],
  [2.0.0], [les fichiers d'autres formats passent par le registre d'importeurs (NFlow.registerImporter)],
)

// Auteur: Allan CORNET

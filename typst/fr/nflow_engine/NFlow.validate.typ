#import "nelson_help.typ": *

= NFlow.validate <nflow_engine:NFlow.validate>

Vérifie un modèle par rapport au format nflow-3.

== Syntaxe

- #raw("NFlow.validate(model)");
- #raw("tf = NFlow.validate(model)");
- #raw("[tf, diagnostics] = NFlow.validate(model)");

== Argument d'entrée

/ model: un fichier .nflow, un système chargé (nom ou handle), ou une structure qui contient un document de modèle.

== Argument de sortie

/ tf: vrai quand le modèle est un document nflow-3 valide.
/ diagnostics: un tableau de structures aux champs #strong[path]; (un pointeur JSON vers la valeur fautive, '' pour le document entier) et #strong[message];. Vide pour un modèle valide.

== Description

#strong[NFlow.validate]; vérifie un modèle en trois passes :

 

- le JSON Schema du format, #strong[resources\/schema\/nflow-3.schema.json]; dans le module #strong[nflow\_engine]; : seulement des clés connues, leurs types, leurs valeurs permises ;
- la structure de chaque niveau de diagramme, qu'un schéma ne sait pas exprimer : identifiants de blocs uniques dans leur niveau, fils qui nomment des blocs et des ports existants, étiquettes Goto utilisées une seule fois, blocs From d'un sous-système associés à un Goto ;
- les paramètres de chaque bloc selon les genres que déclare sa bibliothèque (#strong[paramSpecs]; du manifeste #strong[library.json];) : un paramètre de choix (#strong[enum];) prend l'une des valeurs listées, un paramètre texte (#strong[string];) est un texte, ou aussi un nombre quand le manifeste indique #strong[allowNumber]; (le nombre d'entrées de #strong[Sum]; et #strong[Product];), une case à cocher (#strong[boolean];) vaut true ou false, 1 ou 0, ou le texte 'on' ou 'off', un paramètre #strong[expression]; est un nombre, un tableau ou un texte d'expression. Seuls les paramètres déclarés des types de blocs connus sont vérifiés. Sans argument de sortie, les diagnostics sont affichés, un par ligne, sous la forme #strong[chemin: message];.

 Le schéma lui-même ne vérifie que les paramètres #strong[name];, #strong[Commented];, #strong[subsystem]; et #strong[Variants]; ; les autres paramètres des blocs sont vérifiés par la troisième passe.


== Exemples

Vérifier un modèle d'exemple.

``````matlab
NFlow.validate([modulepath('nflow_blocks'), '/examples/causal/PID_Demo.nflow'])
``````

Diagnostics d'un document invalide.

``````matlab
d = struct('format', 'nflow-3', 'runtime', '10', 'blocks', {{}}, 'connections', {{}});
[tf, diagnostics] = NFlow.validate(d)
diagnostics(1)
``````


== Voir aussi

#nlink(<nflow_engine:nflow_model_format>)[nflow\_model\_format];, #nlink(<nflow_engine:NFlow.validateLibrary>)[NFlow.validateLibrary];, #nlink(<nflow_engine:load_system>)[load\_system];, #nlink(<nflow_engine:sim>)[sim];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

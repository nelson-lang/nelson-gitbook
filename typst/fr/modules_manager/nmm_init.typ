#import "nelson_help.typ": *

= nmm init <modules_manager:nmm_init>

Génère un manifeste module.json valide.

== Syntaxe

- #raw("module_json_path = nmm('init', destination_dir, champ1, valeur1, ...)");
- #raw("data = nmm('init', destination_dir, ..., 'DryRun', true)");
- #raw("module_json_path = nmm('init', destination_dir, ..., 'Force', true)");
- #raw("module_json_path = nmm('init', destination_dir, ..., 'Skeleton', true)");
- #raw("module_json_path = nmm('init', destination_dir, 'Interactive', true)");

== Argument d'entrée

/ destination\_dir: une chaîne de caractères : répertoire ou #strong[module.json]; est écrit (crée s'il n'existe pas).
/ champ1, valeur1, ...: des paires nom\/valeur décrivant le manifeste et les options de la commande (voir la description).

== Argument de sortie

/ module\_json\_path: une chaîne de caractères : chemin complet du fichier #strong[module.json]; écrit.
/ data: une structure : le manifeste assemble, retourne lorsque #strong['DryRun']; vaut #strong[true]; (rien n'est écrit).

== Description

#strong[nmm('init', destination\_dir, ...)]; assemble un manifeste #strong[module.json]; à partir des champs fournis et de valeurs par défaut raisonnables, le valide avec le même validateur de schéma que #strong[nmm('validate')];, puis écrit un #strong[module.json]; formate dans #strong[destination\_dir];. Comme il réutilise le validateur de nmm, un manifeste génère est toujours validé pour nmm.

 Champs du manifeste acceptés comme paires nom\/valeur :

 #strong[module]; un nom de module respectant #strong[^\[A-Za-z\]\[A-Za-z0-9\_\]\*\$]; ; par défaut le nom du répertoire de destination (ou le titre) s'il est omis.

 #strong[title];, #strong[summary]; des chaînes non vides ; #strong[title]; vaut par défaut le nom du module et #strong[summary]; vaut par défaut le titre.

 #strong[version]; une version sémantique ; par défaut #strong[1.0.0];.

 #strong[license]; une expression de licence SPDX (par exemple #strong[MIT]; ou #strong[LGPL-3.0-or-later];) ; obligatoire.

 #strong[platforms]; une chaîne ou un tableau de chaînes ; par défaut #strong[{'all'}];.

 #strong[nelson]; une plage de versions Nelson ; par défaut #strong[\>\=2.0.0];.

 #strong[builtin]; un booléen ; par défaut #strong[false];.

 #strong[dependencies]; une structure associant des noms de modules a des contraintes de version ; par défaut une structure vide.

 #strong[keywords];, #strong[authors];, #strong[description];, #strong[repository];, #strong[homepage];, #strong[issues];, #strong[documentation]; métadonnées optionnelles.

 Options de la commande :

 #strong['Force', true]; écrase un #strong[module.json]; existant (sinon la commande échoue).

 #strong['DryRun', true]; retourne la structure du manifeste assemble sans écrire de fichier.

 #strong['Skeleton', true]; depose aussi une arborescence source minimale, chargeable et empaquetable à cote du manifeste (#strong[loader.m];, #strong[builder.m];, #strong[etc\/startup.m];, #strong[etc\/finish.m];, #strong[help]; et #strong[tests];). Elle est volontairement minimale ; utilisez un générateur dédie pour un module plus complet.

 #strong['Interactive', true]; demande via #strong[input()]; chaque champ requis non fourni, en affichant la valeur par défaut entre crochets et en validant chaque réponse. L'option est désactivée par défaut afin que les scripts lancés via #strong[--file]; ne bloquent jamais sur l'entrée standard.

 Après l'écriture (ou le calcul, avec #strong[DryRun];) du manifeste, #strong[init]; exécute le linter de bonnes pratiques de nmm (le même que #strong[nmm('validate', ..., '-warnings')];) et affiche des suggestions non bloquantes pour les métadonnées recommandées manquantes, telles que #strong[repository];, #strong[authors];, #strong[keywords]; ou #strong[description];. Les avertissements n'empêchent jamais l'écriture du manifeste. Avec #strong[DryRun];, la structure retournée contient également un champ #strong[warnings];.

 Le manifeste génère est directement utilisable par #strong[nmm('validate')]; et, pour un module source, par #strong[nmm('pack')];.


== Exemple

Générer un manifeste et le valider

``````matlab
module_dir = [tempdir(), 'my_module/'];
mkdir(module_dir);
nmm('init', module_dir, 'module', 'my_module', 'title', 'My Module', ...
    'summary', 'a demo module', 'license', 'MIT', 'Skeleton', true);
nmm('validate', module_dir)

``````


== Voir aussi

#nlink(<modules_manager:nmm>)[nmm];, #nlink(<modules_manager:module-json>)[module.json];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

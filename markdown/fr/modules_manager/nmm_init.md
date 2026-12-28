# nmm init

Génère un manifeste module.json valide.

## 📝 Syntaxe

- module\_json\_path = nmm('init', destination\_dir, champ1, valeur1, ...)
- data = nmm('init', destination\_dir, ..., 'DryRun', true)
- module\_json\_path = nmm('init', destination\_dir, ..., 'Force', true)
- module\_json\_path = nmm('init', destination\_dir, ..., 'Skeleton', true)
- module\_json\_path = nmm('init', destination\_dir, 'Interactive', true)

## 📥 Argument d'entrée

- destination\_dir - une chaîne de caractères : répertoire ou <b>module.json</b> est écrit (crée s'il n'existe pas).
- champ1, valeur1, ... - des paires nom/valeur décrivant le manifeste et les options de la commande (voir la description).

## 📤 Argument de sortie

- module\_json\_path - une chaîne de caractères : chemin complet du fichier <b>module.json</b> écrit.
- data - une structure : le manifeste assemble, retourne lorsque <b>'DryRun'</b> vaut <b>true</b> (rien n'est écrit).

## 📄 Description


<b>nmm('init', destination\_dir, ...)</b> assemble un manifeste <b>module.json</b> à partir des champs fournis et de valeurs par défaut raisonnables, le valide avec le même validateur de schéma que <b>nmm('validate')</b>, puis écrit un <b>module.json</b> formate dans <b>destination\_dir</b>. Comme il réutilise le validateur de nmm, un manifeste génère est toujours validé pour nmm. 

Champs du manifeste acceptés comme paires nom/valeur : 

<b>module</b> un nom de module respectant <b>^[A-Za-z][A-Za-z0-9\_]\*$</b> ; par défaut le nom du répertoire de destination (ou le titre) s'il est omis. 

<b>title</b>, <b>summary</b> des chaînes non vides ; <b>title</b> vaut par défaut le nom du module et <b>summary</b> vaut par défaut le titre. 

<b>version</b> une version sémantique ; par défaut <b>1.0.0</b>. 

<b>license</b> une expression de licence SPDX (par exemple <b>MIT</b> ou <b>LGPL-3.0-or-later</b>) ; obligatoire. 

<b>platforms</b> une chaîne ou un tableau de chaînes ; par défaut <b>{'all'}</b>. 

<b>nelson</b> une plage de versions Nelson ; par défaut <b>>=2.0.0</b>. 

<b>builtin</b> un booléen ; par défaut <b>false</b>. 

<b>dependencies</b> une structure associant des noms de modules a des contraintes de version ; par défaut une structure vide. 

<b>keywords</b>, <b>authors</b>, <b>description</b>, <b>repository</b>, <b>homepage</b>, <b>issues</b>, <b>documentation</b> métadonnées optionnelles. 

Options de la commande : 

<b>'Force', true</b> écrase un <b>module.json</b> existant (sinon la commande échoue). 

<b>'DryRun', true</b> retourne la structure du manifeste assemble sans écrire de fichier. 

<b>'Skeleton', true</b> depose aussi une arborescence source minimale, chargeable et empaquetable à cote du manifeste (<b>loader.m</b>, <b>builder.m</b>, <b>etc/startup.m</b>, <b>etc/finish.m</b>, <b>help</b> et <b>tests</b>). Elle est volontairement minimale ; utilisez un générateur dédie pour un module plus complet. 

<b>'Interactive', true</b> demande via <b>input()</b> chaque champ requis non fourni, en affichant la valeur par défaut entre crochets et en validant chaque réponse. L'option est désactivée par défaut afin que les scripts lancés via <b>--file</b> ne bloquent jamais sur l'entrée standard. 

Après l'écriture (ou le calcul, avec <b>DryRun</b>) du manifeste, <b>init</b> exécute le linter de bonnes pratiques de nmm (le même que <b>nmm('validate', ..., '-warnings')</b>) et affiche des suggestions non bloquantes pour les métadonnées recommandées manquantes, telles que <b>repository</b>, <b>authors</b>, <b>keywords</b> ou <b>description</b>. Les avertissements n'empêchent jamais l'écriture du manifeste. Avec <b>DryRun</b>, la structure retournée contient également un champ <b>warnings</b>. 

Le manifeste génère est directement utilisable par <b>nmm('validate')</b> et, pour un module source, par <b>nmm('pack')</b>.

## 💡 Exemple

Générer un manifeste et le valider

```matlab
module_dir = [tempdir(), 'my_module/'];
mkdir(module_dir);
nmm('init', module_dir, 'module', 'my_module', 'title', 'My Module', ...
    'summary', 'a demo module', 'license', 'MIT', 'Skeleton', true);
nmm('validate', module_dir)

```


## 🔗 Voir aussi

[nmm](../modules_manager/nmm.md), [module.json](../modules_manager/module-json.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

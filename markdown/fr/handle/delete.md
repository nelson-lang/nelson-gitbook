# delete

Supprime des objets handle ou des fichiers.

## 📝 Syntaxe

- delete(h)
- delete filename
- delete(filename)
- delete(filename1, ..., filenameN)
- delete(filenames)

## 📥 Argument d'entrée

- h - un objet handle : scalaire ou matrice.
- filename - un vecteur de caractères ou une chaîne scalaire : nom du fichier à supprimer. Le caractère générique \* est accepté.
- filenames - un tableau de chaînes ou un tableau de cellules de vecteurs de caractères : noms des fichiers à supprimer. Chaque élément peut contenir le caractère générique \*.

## 📄 Description


<b>delete(h)</b> invalide les objets handle références par h et libère leurs ressources natives. 

Une fois supprimés, tous les alias vers les mêmes objets deviennent invalides. 

Pour les objets handle classdef, <b>delete</b> appelle la méthode destructeur de la classe quand elle existe et notifie <b>ObjectBeingDestroyed</b> avant que l'objet devienne invalide. 

Pour les tableaux de handles, chaque élément valide est invalide. 

Pour supprimer seulement une variable, utilisez la fonction [clear](../memory_manager/clear.md). Les autres alias restent valides jusqu'a l'appel a delete. 

<b>delete(filename)</b> supprime définitivement le fichier <b>filename</b> du disque. Les dossiers ne sont pas supprimés (voir <b>rmdir</b>). 

<b>delete(filenames)</b> supprime plusieurs fichiers donnés sous forme de tableau de chaînes ou de tableau de cellules de vecteurs de caractères. Plusieurs noms de fichiers peuvent aussi être passés en arguments séparés. 

Chaque nom de fichier peut contenir le caractère générique <b>\*</b>. Quand aucun fichier ne correspond à un nom, un avertissement (identifiant <b>Nelson:FileNotFound</b>) est affiché et les autres fichiers sont tout de même supprimés.

## 💡 Exemples

Supprimer plusieurs fichiers avec un vecteur de noms de fichiers.

```matlab
d = tempname();
mkdir(d);
filewrite(fullfile(d, 'a.txt'), 'a');
filewrite(fullfile(d, 'b.txt'), 'b');
filewrite(fullfile(d, 'c.dat'), 'c');
delete({fullfile(d, 'a.txt'), fullfile(d, 'b.txt')});
delete(string(fullfile(d, "*.dat")));
dir(d)
rmdir(d);
```
Supprimer un tableau de handles classdef.

```matlab
clear classes
d = [tempdir(), 'nelson_help_delete/'];
mkdir(d);
filewrite([d, '/NelsonHelpDeleteCounter.m'], ["classdef NelsonHelpDeleteCounter < handle"; "  properties"; "    Count = 0"; "  end"; "end"]);
addpath(d);
a = NelsonHelpDeleteCounter();
b = NelsonHelpDeleteCounter();
h = [a, b];
delete(h);
isvalid(a)
isvalid(b)
```


## 🔗 Voir aussi

[clear](../memory_manager/clear.md), [classdef](../interpreter/classdef.md), [addlistener](../handle/addlistener.md), [rmfile](../files_folders_functions/rmfile.md), [rmdir](../files_folders_functions/rmdir.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | comportement des destructeurs handle classdef et des tableaux de handles documente |
| 2.0.0   | les fichiers peuvent être supprimés avec un tableau de chaînes ou un tableau de cellules de noms de fichiers |

<!--
## 👤 Auteur

Allan CORNET
-->

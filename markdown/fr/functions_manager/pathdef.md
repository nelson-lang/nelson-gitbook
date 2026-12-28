# pathdef

Chemin de recherche enregistré par savepath.

## 📝 Syntaxe

- p = pathdef()
- p = pathdef(first, last)

## 📥 Argument d'entrée

- first - un tableau de cellules de chaînes : répertoires à placer avant les répertoires des modules.
- last - un tableau de cellules de chaînes : répertoires à placer après les répertoires des modules.

## 📤 Argument de sortie

- p - un vecteur de caractères : répertoires séparés par <b>pathsep</b>.

## 📄 Description


<b>pathdef</b> renvoie le chemin de recherche composé du répertoire <b>userpath</b>, des répertoires enregistrés par <b>savepath</b> et des répertoires des modules de la session courante. 

Si aucun chemin de recherche n'a été enregistré, le résultat contient seulement le répertoire <b>userpath</b> et les répertoires des modules. 

<b>pathdef</b> ne modifie pas le chemin de recherche. Utilisez <b>path(pathdef())</b> pour revenir au chemin de recherche enregistré. 

<b>pathdef(first, last)</b> utilise les deux listes données à la place des répertoires enregistrés. Les fichiers écrits par <b>savepath(filename)</b> utilisent cette syntaxe.

## 💡 Exemple

Nombre de répertoires du chemin de recherche enregistré

```matlab
p = pathdef();
folders = strsplit(p, pathsep());
numel(folders)

```


## 🔗 Voir aussi

[savepath](../functions_manager/savepath.md), [path](../functions_manager/path.md), [addpath](../functions_manager/addpath.md), [restoredefaultpath](../functions_manager/restoredefaultpath.md), [userpath](../functions_manager/userpath.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

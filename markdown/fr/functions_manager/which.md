# which

Localise les fonctions et intégrées.

## 📝 Syntaxe

- which(function\_name)
- p = which(function\_name)
- p = which('file>local\_function')
- c = which(function\_name, '-all')
- m = which(function\_name, '-module')

## 📥 Argument d'entrée

- function\_name - une chaîne : nom de fonction.

## 📤 Argument de sortie

- p - une chaîne : chemin de la fonction ou intégrée
- c - une cellule de chaînes : chemins de la fonction ou intégrée.
- m - une cellule de chaînes : nom des modules où la fonction ou intégrée est disponible.

## 📄 Description


<b>which</b> retourne le chemin d'une fonction ou d'une intégrée. 

<b>which('file>local\_function')</b> retourne le chemin du fichier qui définit cette fonction locale, ou une chaîne vide si le fichier n'a pas de fonction locale de ce nom. C'est la forme utilisée par <b>dbstop</b>, <b>dbstatus</b> et l'affichage de la pile d'appels.

## 💡 Exemple



```matlab
which('cos')
p = which('cos')
c = which('cos', '-all')
m = which('cos', '-module')

```


## 🔗 Voir aussi

[what](../functions_manager/what.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | forme file>local_function. |

<!--
## 👤 Auteur

Allan CORNET
-->

# strcmp

Comparaison de chaînes.

## 📝 Syntaxe

- res = strcmp(s1, s2)

## 📥 Argument d'entrée

- s1 - une chaîne, un tableau de chaînes ou une cellule de chaînes.
- s2 - une chaîne, un tableau de chaînes ou une cellule de chaînes.

## 📤 Argument de sortie

- res - un booléen : vrai si les deux sont identiques, faux sinon.

## 📄 Description


<b>strcmp</b> compare deux chaînes. 

Deux tableaux de caractères sont égaux quand ils ont la même taille et les mêmes caractères, tableaux vides compris : <b>strcmp('', char(zeros(1, 0)))</b> est faux. Une chaîne (string) ou un élément de cellule est comparé par son texte seul.

## 💡 Exemple



```matlab
strcmp('Nelson', 'nelSon')
strcmp('Nelson', 'Nelson')

A = {'Nel', 'son'; 'Toolboxes', 'Modules'}
B = {'Handle', 'Struct'; 'Toolboxes', 'Modules'}
C = {'C', 'Contents'; 'Nel', 'son'}
strcmp(A, B)
strcmp(A, C)
strcmp(C, 'C')

```


## 🔗 Voir aussi

[char](../../string/1_create_convert_text/char.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | Tableaux de caractères comparés avec leur taille, chaque caractère compris. |

<!--
## 👤 Auteur

Allan CORNET
-->

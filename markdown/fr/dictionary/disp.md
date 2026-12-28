# disp

Affiche un dictionnaire.

## 📝 Syntaxe

- disp(d)

## 📥 Argument d'entrée

- d - scalaire : objet dictionnaire.

## 📄 Description


<b>disp(d)</b> affiche un résume du dictionnaire <b>d</b>, avec les types des clés et des valeurs, le nombre d'entrées et les paires clé-valeur visibles. 

Les dictionnaires non configurés et les dictionnaires configurés sans entrée sont affichés avec des messages de résume dédiés.

## 💡 Exemple



```matlab
d = dictionary(["one", "two"], [1, 2]);
disp(d)
```


## 🔗 Voir aussi

[dictionary](../dictionary/dictionary.md), [disp](../display_format/disp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | affichage classdef de dictionary |

<!--
## 👤 Auteur

Allan CORNET
-->

# isvalid

Retourne vrai pour les handles valides.

## 📝 Syntaxe

- res = isvalid(h)

## 📥 Argument d'entrée

- h - un objet handle ou un tableau de handles

## 📤 Argument de sortie

- res - un scalaire logique ou un tableau logique de même taille que h

## 📄 Description


<b>isvalid</b> renvoie vrai pour les handles valides et faux pour les handles invalides par delete. 

Supprimer une variable avec clear n'invalide pas les autres alias vers le même objet handle. 

Pour les tableaux de handles, le résultat a la même taille que le tableau d'entrée.

## 💡 Exemple

Vérifier un tableau de handles classdef.

```matlab
d = [tempdir(), 'nelson_help_isvalid/'];
mkdir(d);
filewrite([d, '/NelsonHelpIsValidCounter.m'], ["classdef NelsonHelpIsValidCounter < handle"; "  properties"; "    Count = 0"; "  end"; "end"]);
addpath(d);
h(3) = NelsonHelpIsValidCounter();
isvalid(h)
delete(h(2));
isvalid(h)
```


## 🔗 Voir aussi

[isa](../types/isa.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | résultat pour les tableaux de handles documente |

<!--
## 👤 Auteur

Allan CORNET
-->

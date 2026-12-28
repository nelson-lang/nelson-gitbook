# getpref

Lit la valeur de préférences persistantes.

## 📝 Syntaxe

- s = getpref()
- g = getpref(group)
- value = getpref(group, pref)
- value = getpref(group, pref, default)
- values = getpref(group, {pref1, ..., prefN})
- values = getpref(group, {pref1, ..., prefN}, {default1, ..., defaultN})

## 📥 Argument d'entrée

- group - un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
- pref - un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.
- default - n'importe quelle valeur utilisée lorsque la préférence n'existe pas. Avec plusieurs noms, un tableau de cellules contenant une valeur par défaut par nom.

## 📤 Argument de sortie

- s - une structure avec un champ par groupe. Chaque champ est une structure avec un champ par préférence de ce groupe.
- g - une structure avec un champ par préférence du groupe <b>group</b>, ou un double vide [] si le groupe n'existe pas.
- value - la valeur de la préférence.
- values - un tableau de cellules de même taille que pref, contenant la valeur de chaque préférence.

## 📄 Description


<b>s = getpref()</b> retourne toutes les préférences enregistrées, rangées par groupe. Elle retourne une structure sans champ lorsqu'aucune préférence n'est enregistrée. 

<b>g = getpref(group)</b> retourne toutes les préférences du groupe <b>group</b> dans une structure, avec un champ par préférence. Elle retourne un double vide [] (sans erreur) si le groupe n'existe pas. 

<b>value = getpref(group, pref)</b> retourne la valeur de la préférence <b>pref</b> du groupe <b>group</b>. Une erreur est levée si le groupe ou la préférence n'existe pas. Lorsque <b>pref</b> contient plusieurs noms, les valeurs sont retournées dans un tableau de cellules de même taille que <b>pref</b>. 

<b>value = getpref(group, pref, default)</b> retourne la valeur enregistrée si la préférence existe. Sinon, la préférence est créée avec <b>default</b> comme valeur (le groupe est aussi créé si besoin) et <b>default</b> est retourné. Avec plusieurs noms, <b>default</b> doit être un tableau de cellules contenant une valeur par nom, et seules les préférences manquantes sont créées. 

Les préférences sont lues dans le fichier <b>preferences.nh5</b> du répertoire des préférences (voir <b>prefdir</b>).

## 💡 Exemple

Lit des préférences, avec et sans valeur par défaut, puis supprime le groupe.

```matlab
setpref('myToolboxDemo', 'theme', 'dark');
theme = getpref('myToolboxDemo', 'theme')
fontSize = getpref('myToolboxDemo', 'fontSize', 12)
ispref('myToolboxDemo', 'fontSize')
values = getpref('myToolboxDemo', {'theme', 'fontSize', 'margin'}, {'light', 10, 5})
g = getpref('myToolboxDemo')
s = getpref();
s.myToolboxDemo
rmpref('myToolboxDemo');
```


## 🔗 Voir aussi

[setpref](../preferences/setpref.md), [addpref](../preferences/addpref.md), [ispref](../preferences/ispref.md), [rmpref](../preferences/rmpref.md), [prefdir](../core/prefdir.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

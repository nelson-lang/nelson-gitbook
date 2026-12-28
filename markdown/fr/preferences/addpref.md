# addpref

Ajoute de nouvelles préférences persistantes.

## 📝 Syntaxe

- addpref(group, pref, value)
- addpref(group, {pref1, ..., prefN}, {value1, ..., valueN})

## 📥 Argument d'entrée

- group - un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
- pref - un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.
- value - n'importe quelle valeur lorsque pref est un seul nom, ou un tableau de cellules contenant une valeur par nom lorsque pref contient plusieurs noms.

## 📄 Description


<b>addpref(group, pref, value)</b> crée la préférence <b>pref</b> dans <b>group</b> et y enregistre <b>value</b>. Le groupe est créé s'il n'existe pas encore. 

La valeur peut être de tout type que Nelson sait sauvegarder (numérique, logique, texte, cellule, structure, ...). Les préférences sont écrites immédiatement dans le fichier <b>preferences.nh5</b> du répertoire des préférences (voir <b>prefdir</b>) : elles restent donc disponibles lors de la session Nelson suivante. 

<b>addpref</b> n'écrase rien : une erreur est levée si l'une des préférences existe déjà dans le groupe. Utilisez <b>setpref</b> pour créer ou remplacer une préférence. 

Lorsque plusieurs noms sont donnés, <b>value</b> doit être un tableau de cellules ayant le même nombre d'éléments, sinon une erreur est levée.

## 💡 Exemple

Crée un groupe avec deux préférences, les relit, puis supprime le groupe.

```matlab
addpref('myToolboxDemo', 'tolerance', 1e-6);
addpref('myToolboxDemo', {'name', 'verbose'}, {'solver', true});
values = getpref('myToolboxDemo', {'tolerance', 'name', 'verbose'})
try
  addpref('myToolboxDemo', 'tolerance', 1e-3);
catch err
  disp(err.message)
end
rmpref('myToolboxDemo');
```


## 🔗 Voir aussi

[setpref](../preferences/setpref.md), [getpref](../preferences/getpref.md), [ispref](../preferences/ispref.md), [rmpref](../preferences/rmpref.md), [prefdir](../core/prefdir.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

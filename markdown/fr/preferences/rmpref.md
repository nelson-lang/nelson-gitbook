# rmpref

Supprime un groupe de préférences ou des préférences.

## 📝 Syntaxe

- rmpref(group)
- rmpref(group, pref)
- rmpref(group, {pref1, ..., prefN})

## 📥 Argument d'entrée

- group - un vecteur de caractères ou une chaîne scalaire : le nom du groupe. Ce doit être un nom de variable valide.
- pref - un vecteur de caractères ou une chaîne scalaire : un nom de préférence, ou un tableau de cellules de vecteurs de caractères ou un tableau de chaînes : plusieurs noms de préférences. Chaque nom doit être un nom de variable valide.

## 📄 Description


<b>rmpref(group)</b> supprime le groupe et toutes ses préférences. 

<b>rmpref(group, pref)</b> supprime seulement les préférences indiquées. Le groupe lui-même est conservé, même s'il devient vide. 

Une erreur est levée si le groupe n'existe pas, ou si l'une des préférences n'existe pas. Dans ce cas, rien n'est supprimé. La modification est écrite immédiatement dans le fichier <b>preferences.nh5</b> du répertoire des préférences (voir <b>prefdir</b>).

## 💡 Exemple

Supprime quelques préférences, puis le groupe entier.

```matlab
setpref('myToolboxDemo', {'a', 'b', 'c'}, {1, 2, 3});
rmpref('myToolboxDemo', {'a', 'b'});
ispref('myToolboxDemo', {'a', 'b', 'c'})
rmpref('myToolboxDemo');
ispref('myToolboxDemo')
```


## 🔗 Voir aussi

[ispref](../preferences/ispref.md), [setpref](../preferences/setpref.md), [addpref](../preferences/addpref.md), [getpref](../preferences/getpref.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

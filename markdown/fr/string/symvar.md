# symvar

Détermine les variables d'une expression.

## 📝 Syntaxe

- v = symvar(expr)

## 📥 Argument d'entrée

- expr - Expression sous forme de texte (vecteur de caractères, chaîne scalaire) ou handle de fonction.

## 📤 Argument de sortie

- v - Tableau cellule colonne des noms de variables.

## 📄 Description


<b>symvar</b> renvoie les noms des variables utilisées dans <b>expr</b>, triés par ordre alphabétique et sans doublon.

Les identifiants correspondant a une fonction ou a une primitive (y compris les valeurs spéciales <b>pi</b>, <b>i</b>, <b>j</b>, <b>eps</b>, <b>Inf</b> et <b>NaN</b>), les mots clés du langage et les noms d'accès à un champ ne sont pas considérés comme des variables.

## 💡 Exemple



```matlab
v = symvar('sin(x) + a*y')
```


## 🔗 Voir aussi

[vectorize](vectorize.md), [func2str](../function_handle/func2str.md), [iskeyword](../interpreter/iskeyword.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

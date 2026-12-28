# readvars

Créer des variables en lisant les colonnes d'un fichier.

## 📝 Syntaxe

- [Var1, Var2, ..., VarN] = readvars(filename)
- [Var1, Var2, ..., VarN] = readvars(filename, opts)

## 📥 Argument d'entrée

- filename - une chaîne de caractères : un nom de fichier source existant.
- opts - objet nelson.io.text.DelimitedTextImportOptions

## 📤 Argument de sortie

- Var1, Var2, ..., VarN - les colonnes du fichier, chacune retournée comme une variable distincte.

## 📄 Description


<b>[Var1, Var2, ..., VarN] = readvars(filename)</b> crée des variables en important les données orientées colonnes d'un fichier texte ou tableur. 

Chaque colonne du fichier est retournée comme une variable de sortie distincte. Les colonnes de texte sont retournées sous forme de tableau de cellules de vecteurs de caractères, et les colonnes numériques sous forme de vecteur colonne de type <b>double</b>, selon les mêmes conventions que <b>readtable</b>. Utilisez l'option nom-valeur <b>'TextType'</b> avec la valeur <b>'string'</b> pour retourner les colonnes de texte sous forme de tableau <b>string</b>. 

Les options nom-valeur acceptées par <b>readtable</b>, comme <b>'Range'</b>, sont transmises. L'utilisation de <b>'Range'</b> restreint les colonnes et les lignes retournées comme variables. 

Si moins de variables de sortie sont demandées que le nombre de colonnes du fichier, seules les premières colonnes sont retournées. Demander plus de variables de sortie qu'il n'y a de colonnes provoque une erreur. 

<b>[Var1, Var2, ..., VarN] = readvars(filename, opts)</b> utilise les paramètres définis dans l'objet d'options d'import <b>opts</b>. Tout argument supplémentaire est transmis à <b>readtable</b>.

## 💡 Exemple



```matlab
filename = [tempdir, 'readvars_1.csv']; Names = {'John'; 'Alice'; 'Bob'; 'Diana'}; Age = [28; 34; 22; 30]; Height = [175; 160; 180; 165]; T = table(Names, Age, Height); writetable(T, filename) [N, A, H] = readvars(filename)
```


## 🔗 Voir aussi

[readtable](../spreadsheet/readtable.md), [readmatrix](../spreadsheet/readmatrix.md), [readcell](../spreadsheet/readcell.md), [detectImportOptions](../spreadsheet/detectImportOptions.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

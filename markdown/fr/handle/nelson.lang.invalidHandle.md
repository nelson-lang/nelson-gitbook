# nelson.lang.invalidHandle

Créer un handle invalide avec une classe handle donnée.

## 📝 Syntaxe

- h = nelson.lang.invalidHandle(classname)
- h = nelson.lang.invalidHandle(classname, n)
- h = nelson.lang.invalidHandle(classname, m, n, ...)
- h = nelson.lang.invalidHandle(classname, sz)

## 📥 Argument d'entrée

- classname - nom d'une classe handle sous forme de vecteur de caractères ou de string scalaire.
- n, m, sz - dimensions entières positives ou nulles du tableau de handles retourné.

## 📤 Argument de sortie

- h - un scalaire ou tableau de handles invalides dont la classe est <b>classname</b>.

## 📄 Description


<b>nelson.lang.invalidHandle</b> crée une valeur handle qui possède la classe demandée mais qui n'est pas validé. 

<b>isvalid(h)</b> retourne faux pour chaque élément du résultat. 

Le nom de classe doit identifier une classe classdef handle. Les classes valeur et les noms de classe inconnus provoquent une erreur. 

Sans argument de dimension, le résultat est scalaire. Avec une dimension scalaire numérique <b>n</b>, le résultat est <b>n</b>-par-<b>n</b>. Avec plusieurs dimensions scalaires ou un vecteur numérique <b>sz</b>, le résultat a ces dimensions. 

Cette fonction est utile pour les API qui doivent conserver la classe d'une cible handle absente. 

La valeur retournée se comporte comme un tableau de handles pour la classe, la taille, la concaténation avec des tableaux de handles compatibles, et <b>isvalid</b>. Aucun objet vivant n'est associé à cette valeur. 

Les handles invalides ne deviennent pas valides ensuite. Pour obtenir un handle vivant, construire un nouvel objet de la même classe. 

Toutes les dimensions doivent être des entiers positifs ou nuls. Un vecteur de dimensions vide crée un tableau de handles vide. 

Une dimension scalaire unique suit la même convention que les constructeurs de tableaux courants: <b>nelson.lang.invalidHandle(classname, 3)</b> retourne un tableau 3-par-3. 

La classe est chargée avant la création du tableau de handles. Les classes handle définies par l'utilisateur et présentes sur le path peuvent donc être utilisées par nom. 

Utiliser <b>nelson.lang.HandlePlaceholder</b> quand aucune classe handle plus spécifique n'est disponible.

## 💡 Exemples

Créer un handle placeholder invalide.

```matlab
h = nelson.lang.invalidHandle('nelson.lang.HandlePlaceholder');
class(h)
isvalid(h)
```
Créer un tableau de handles invalides.

```matlab
h = nelson.lang.invalidHandle('nelson.lang.HandlePlaceholder', 2, 3);
size(h)
isvalid(h)
```
Créer un tableau de handles invalides depuis un vecteur de taille.

```matlab
h = nelson.lang.invalidHandle("nelson.lang.HandlePlaceholder", [1 4]);
size(h)
class(h)
isvalid(h)
```
Utiliser une classe handle définie par l'utilisateur.

```matlab
d = [tempdir(), 'nelson_help_invalid_handle/'];
mkdir(d);
filewrite([d, '/NelsonHelpInvalidHandleTarget.m'], ["classdef NelsonHelpInvalidHandleTarget < handle"; "end"]);
addpath(d);
h = nelson.lang.invalidHandle('NelsonHelpInvalidHandleTarget');
class(h)
isvalid(h)
```
Refuser un nom de classe valeur.

```matlab
try
  nelson.lang.invalidHandle('double');
catch exception
  disp(exception.message)
end
```


## 🔗 Voir aussi

[nelson.lang.WeakReference](../handle/nelson.lang.WeakReference.md), [nelson.lang.HandlePlaceholder](../handle/nelson.lang.HandlePlaceholder.md), [isvalid](../handle/isvalid.md), [class](../types/class.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

# nelson.lang.HandlePlaceholder

Classe handle de remplacement pour les cibles absentes.

## 📝 Syntaxe

- obj = nelson.lang.HandlePlaceholder()

## 📤 Argument de sortie

- obj - un objet handle scalaire.

## 📄 Description


<b>nelson.lang.HandlePlaceholder</b> est une classe handle concrete utilisée quand une API doit retourner un handle mais qu'aucune cible vivante n'est disponible. 

Un objet placeholder créé par le constructeur est un handle valide normal jusqu'a sa suppression. 

Une référence faible sans cible affectée retourne un handle invalide dont la classe est <b>nelson.lang.HandlePlaceholder</b>. 

La classe ne définit pas de propriétés ni de méthodes utilisateur au-dela des opérations communes aux handles. 

Utiliser cette classe comme classe handle neutre quand la classe de la cible originale est inconnue ou sans importance. 

Un objet placeholder construit et un handle placeholder invalide sont deux valeurs différentes. L'objet construit est validé jusqu'a sa suppression; un handle placeholder invalide n'est jamais validé. 

Les handles placeholder peuvent être vérifiés avec <b>isvalid</b>, comparés par nom de classe avec <b>class</b>, et utilisés partout où un placeholder handle générique est approprié. 

La classe est volontairement vide. Ce n'est pas un conteneur de données utilisateur.

## 💡 Exemples

Créer et supprimer un handle placeholder.

```matlab
p = nelson.lang.HandlePlaceholder();
class(p)
isvalid(p)
delete(p)
isvalid(p)
```
Examiner le handle retourné par défaut par une référence faible vide.

```matlab
w = nelson.lang.WeakReference();
h = w.Handle;
class(h)
isvalid(h)
```
Comparer un objet placeholder valide avec un handle placeholder invalide.

```matlab
p = nelson.lang.HandlePlaceholder();
q = nelson.lang.invalidHandle('nelson.lang.HandlePlaceholder');
class(p)
class(q)
isvalid(p)
isvalid(q)
```


## 🔗 Voir aussi

[nelson.lang.WeakReference](../handle/nelson.lang.WeakReference.md), [nelson.lang.invalidHandle](../handle/nelson.lang.invalidHandle.md), [isvalid](../handle/isvalid.md), [class](../types/class.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

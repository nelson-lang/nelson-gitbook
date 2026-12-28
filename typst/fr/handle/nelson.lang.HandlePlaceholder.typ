#import "nelson_help.typ": *

= nelson.lang.HandlePlaceholder <handle:nelson.lang.HandlePlaceholder>

Classe handle de remplacement pour les cibles absentes.

== Syntaxe

- #raw("obj = nelson.lang.HandlePlaceholder()");

== Argument de sortie

/ obj: un objet handle scalaire.

== Description

#strong[nelson.lang.HandlePlaceholder]; est une classe handle concrete utilisée quand une API doit retourner un handle mais qu'aucune cible vivante n'est disponible.

 Un objet placeholder créé par le constructeur est un handle valide normal jusqu'a sa suppression.

 Une référence faible sans cible affectée retourne un handle invalide dont la classe est #strong[nelson.lang.HandlePlaceholder];.

 La classe ne définit pas de propriétés ni de méthodes utilisateur au-dela des opérations communes aux handles.

 Utiliser cette classe comme classe handle neutre quand la classe de la cible originale est inconnue ou sans importance.

 Un objet placeholder construit et un handle placeholder invalide sont deux valeurs différentes. L'objet construit est validé jusqu'a sa suppression; un handle placeholder invalide n'est jamais validé.

 Les handles placeholder peuvent être vérifiés avec #strong[isvalid];, comparés par nom de classe avec #strong[class];, et utilisés partout où un placeholder handle générique est approprié.

 La classe est volontairement vide. Ce n'est pas un conteneur de données utilisateur.


== Exemples

Créer et supprimer un handle placeholder.

``````matlab
p = nelson.lang.HandlePlaceholder();
class(p)
isvalid(p)
delete(p)
isvalid(p)
``````

Examiner le handle retourné par défaut par une référence faible vide.

``````matlab
w = nelson.lang.WeakReference();
h = w.Handle;
class(h)
isvalid(h)
``````

Comparer un objet placeholder valide avec un handle placeholder invalide.

``````matlab
p = nelson.lang.HandlePlaceholder();
q = nelson.lang.invalidHandle('nelson.lang.HandlePlaceholder');
class(p)
class(q)
isvalid(p)
isvalid(q)
``````


== Voir aussi

#nlink(<handle:nelson.lang.WeakReference>)[nelson.lang.WeakReference];, #nlink(<handle:nelson.lang.invalidHandle>)[nelson.lang.invalidHandle];, #nlink(<handle:isvalid>)[isvalid];, #nlink(<types:class>)[class];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

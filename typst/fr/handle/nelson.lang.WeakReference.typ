#import "nelson_help.typ": *

= nelson.lang.WeakReference <handle:nelson.lang.WeakReference>

Référence faible vers un objet handle.

== Syntaxe

- #raw("w = nelson.lang.WeakReference()");
- #raw("w = nelson.lang.WeakReference(handleObject)");
- #raw("h = w.Handle");
- #raw("w.Handle = handleObject");
- #raw("h = w.ValidHandle");

== Argument d'entrée

/ handleObject: un objet handle scalaire.

== Argument de sortie

/ w: un handle scalaire de référence faible.
/ h: le handle cible courant, ou un handle invalide type quand la cible n'est pas vivante.

== Description

#strong[nelson.lang.WeakReference]; stocke une référence faible vers un objet handle scalaire.

 La référence faible ne maintient pas la cible en vie. Si toutes les références fortes vers la cible sont effacées, #strong[w.Handle]; retourne un handle invalide avec le nom de classe de la cible.

 Si la cible a été supprimée, #strong[w.Handle]; retourne aussi un handle invalide avec le nom de classe de la cible.

 La propriété dépendante #strong[Handle]; peut être lue et affectée. L'affectation remplace la cible faible.

 La propriété dépendante #strong[ValidHandle]; retourne la cible vivante. Si la cible est absente, expirée ou supprimée, la lecture de #strong[ValidHandle]; lève une erreur.

 Une référence faible créée sans entrée retourne un handle invalide #strong[nelson.lang.HandlePlaceholder]; via #strong[Handle];.

 Lire #strong[Handle]; depuis une référence faible vivante retourne une valeur handle forte normale. Conserver cette valeur dans une variable maintient la cible en vie jusqu'a ce que cette variable soit effacée ou remplacée.

 L'affectation d'un handle invalide est autorisée. La référence faible mémorise alors la classe du handle et retourne un handle invalide de cette classe.

 La cible affectée doit être un handle scalaire. Les valeurs numériques, strings, structs, cellules et tableaux de handles de plus d'un élément sont refusés.

 Utiliser #strong[isvalid(w.Handle)]; quand une cible absente est une condition ordinaire. Utiliser #strong[w.ValidHandle]; quand une cible absente doit être traitée comme une erreur.

 #strong[nelson.lang.WeakReference]; est elle-même un objet handle. Supprimer ou effacer l'objet référence faible ne supprime pas l'objet cible.

 L'objet référence faible ne stocke que l'identité du handle cible et le nom de classe de repli. Il ne copie pas les propriétés ni les données de la cible.


== Exemples

Créer une référence faible vide.

``````matlab
w = nelson.lang.WeakReference();
h = w.Handle;
class(h)
isvalid(h)
``````

Observer que la référence faible ne maintient pas la cible en vie.

``````matlab
d = [tempdir(), 'nelson_help_weak_reference/'];
mkdir(d);
filewrite([d, '/NelsonHelpWeakTarget.m'], ["classdef NelsonHelpWeakTarget < handle"; "  properties"; "    Value = 10"; "  end"; "end"]);
addpath(d);
target = NelsonHelpWeakTarget();
w = nelson.lang.WeakReference(target);
isvalid(w.Handle)
class(w.Handle)
clear target;
h = w.Handle;
isvalid(h)
class(h)
``````

Maintenir la cible en vie avec un handle fort retourné par Handle.

``````matlab
d = [tempdir(), 'nelson_help_weak_reference_strong/'];
mkdir(d);
filewrite([d, '/NelsonHelpWeakStrongTarget.m'], ["classdef NelsonHelpWeakStrongTarget < handle"; "  properties"; "    Value = 20"; "  end"; "end"]);
addpath(d);
target = NelsonHelpWeakStrongTarget();
w = nelson.lang.WeakReference(target);
strongTarget = w.Handle;
clear target;
isvalid(w.Handle)
strongTarget.Value
clear strongTarget;
isvalid(w.Handle)
``````

Utiliser ValidHandle quand une cible invalide doit être traitée comme une erreur.

``````matlab
d = [tempdir(), 'nelson_help_weak_reference_valid/'];
mkdir(d);
filewrite([d, '/NelsonHelpWeakValidTarget.m'], ["classdef NelsonHelpWeakValidTarget < handle"; "end"]);
addpath(d);
target = NelsonHelpWeakValidTarget();
w = nelson.lang.WeakReference(target);
liveTarget = w.ValidHandle;
clear target liveTarget;
try
  w.ValidHandle;
catch exception
  disp(exception.message)
end
``````

Remplacer la cible faible.

``````matlab
d = [tempdir(), 'nelson_help_weak_reference_replace/'];
mkdir(d);
filewrite([d, '/NelsonHelpWeakReplaceTarget.m'], ["classdef NelsonHelpWeakReplaceTarget < handle"; "  properties"; "    Name = ''first''"; "  end"; "end"]);
addpath(d);
a = NelsonHelpWeakReplaceTarget();
b = NelsonHelpWeakReplaceTarget();
b.Name = 'second';
w = nelson.lang.WeakReference(a);
w.Handle.Name
w.Handle = b;
w.ValidHandle.Name
delete(b);
isvalid(w.Handle)
``````


== Voir aussi

#nlink(<handle:nelson.lang.HandlePlaceholder>)[nelson.lang.HandlePlaceholder];, #nlink(<handle:nelson.lang.invalidHandle>)[nelson.lang.invalidHandle];, #nlink(<handle:isvalid>)[isvalid];, #nlink(<handle:delete>)[delete];, #nlink(<types:isa>)[isa];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

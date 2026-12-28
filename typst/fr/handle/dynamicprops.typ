#import "nelson_help.typ": *

= dynamicprops <handle:dynamicprops>

Classe de base pour objets handle avec propriétés dynamiques d'instance.

== Syntaxe

- #raw("classdef ClassName < dynamicprops");
- #raw("descriptor = addprop(obj, name)");
- #raw("obj = rmprop(obj, name)");

== Argument d'entrée

/ obj: un objet handle classdef scalaire qui hérite de #strong[dynamicprops];.
/ name: nom de propriété dynamique sous forme de vecteur de caractères ou de chaîne scalaire.

== Argument de sortie

/ descriptor: descripteur handle de propriété dynamique.
/ obj: le même objet handle après suppression de la propriété dynamique.

== Description

#strong[dynamicprops]; est une classe de base classdef pour les classes handle qui ajoutent des propriétés a des instances individuelles pendant l'exécution.

 #strong[addprop(obj, name)]; ajoute une propriété dynamique a un objet. La propriété peut ensuite être lue et écrite avec l'accès par champ, par exemple #strong[obj.X];.

 #strong[rmprop(obj, name)]; supprime une propriété dynamique d'un objet. Les propriétés déclarées par la classe ne peuvent pas être supprimées avec #strong[rmprop];.

 Les propriétés dynamiques sont visibles via #strong[isprop];, #strong[properties];, l'accès par champ d'objet, #strong[metaclass]; et la conversion #strong[struct];.

 Le descripteur renvoyé par #strong[addprop]; est un handle #strong[meta.DynamicProperty]; avec les champs #strong[Name];, #strong[DefiningClass];, #strong[Dynamic];, #strong[Dependent];, #strong[AbortSet];, #strong[GetMethod];, #strong[GetObservable];, #strong[Hidden];, #strong[NonCopyable];, #strong[SetMethod];, #strong[SetObservable];, #strong[Transient];, #strong[GetAccess];, #strong[SetAccess]; et #strong[ValidationExpression];.

 #strong[AbortSet];, #strong[Dependent];, #strong[GetAccess];, #strong[GetMethod];, #strong[GetObservable];, #strong[Hidden];, #strong[NonCopyable];, #strong[SetAccess];, #strong[SetMethod];, #strong[SetObservable];, #strong[Transient]; et #strong[ValidationExpression]; peuvent être modifiés sur le descripteur. #strong[GetAccess]; et #strong[SetAccess]; acceptent #strong[public];, #strong[private]; ou #strong[protected];. #strong[GetMethod]; doit être vide ou un handle de fonction appelé comme #strong[value \= f(obj)];. #strong[SetMethod]; doit être vide ou un handle de fonction appelé comme #strong[f(obj, value)];. Les propriétés dynamiques dépendantes utilisent #strong[GetMethod]; et #strong[SetMethod]; au lieu de valeurs stockées. #strong[ValidationExpression]; utilise la même syntaxe de validation que les propriétés déclarées. Les propriétés dynamiques masquées restent accessibles par champ et via #strong[isprop];, mais sont omises de #strong[properties];. Les propriétés dynamiques non copiables sont omises par #strong[copy];. Les propriétés dynamiques transitoires sont omises de la conversion #strong[struct]; et des données d'objet sauvegardées.

 #strong[GetObservable]; active les listeners #strong[PreGet]; et #strong[PostGet]; pour la propriété dynamique. #strong[SetObservable]; active les listeners #strong[PreSet]; et #strong[PostSet];. #strong[AbortSet]; évite les notifications de modification lorsque la valeur assignée est inchangée.

 Les objets qui héritent de #strong[dynamicprops]; émettent #strong[PropertyAdded]; après l'ajout d'une propriété dynamique et #strong[PropertyRemoved]; avant sa suppression. Les données d'événement contiennent #strong[Source];, #strong[EventName]; et #strong[PropertyName];.

 La suppression du descripteur avec #strong[delete(descriptor)]; supprime la propriété dynamique de l'objet source.


== Exemple

Ajouter et supprimer une propriété dynamique.

``````matlab
d = [tempdir(), 'nelson_help_dynamicprops/'];
if ~isdir(d)
  mkdir(d);
end
filewrite([d, '/NelsonHelpDynamicProps.m'], ["classdef NelsonHelpDynamicProps < dynamicprops"; "  properties"; "    Base = 1"; "  end"; "end"]);
addpath(d);
obj = NelsonHelpDynamicProps();
listenerAdded = addlistener(obj, 'PropertyAdded', @(src, eventData) disp(eventData.PropertyName));
listenerRemoved = addlistener(obj, 'PropertyRemoved', @(src, eventData) disp(eventData.PropertyName));
descriptor = addprop(obj, 'Extra');
obj.Extra = 42;
descriptor.Name
descriptor.Dynamic
descriptor.SetObservable = true;
setListener = addlistener(obj, 'Extra', 'PostSet', @(src, eventData) disp(eventData.PropertyName));
obj.Extra = 43;
descriptor.GetMethod = @(x) x.Base + 10;
obj.Extra
descriptor.GetMethod = [];
descriptor.Dependent = true;
descriptor.SetMethod = @(x, value) value;
descriptor.GetMethod = @(x) x.Base;
obj.Extra = 3;
obj.Extra
descriptor.Dependent = false;
descriptor.GetMethod = [];
descriptor.SetMethod = [];
descriptor.SetAccess = 'private';
descriptor.SetAccess = 'public';
descriptor.ValidationExpression = '(1, 1) double {mustBePositive}';
descriptor.NonCopyable = true;
descriptor.Hidden = true;
isprop(obj, 'Extra')
properties(obj)
descriptor.Hidden = false;
descriptor.Transient = true;
struct(obj)
delete(descriptor);
delete(listenerAdded);
delete(listenerRemoved);
delete(setListener);
isprop(obj, 'Extra')
clear obj descriptor;
rmpath(d);
rmdir(d, 's')
``````


== Voir aussi

#nlink(<interpreter:classdef>)[classdef];, #nlink(<handle:isprop>)[isprop];, #nlink(<handle:properties>)[properties];, #nlink(<handle:metaclass>)[metaclass];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

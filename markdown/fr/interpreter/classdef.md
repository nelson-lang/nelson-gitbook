# classdef

Définition de classe

## 📝 Syntaxe

- classdef ClassName
- classdef ClassName < SuperClass
- classdef ClassName < handle

## 📄 Description


<b>classdef</b> définit une classe valeur ou handle dans un fichier M. 

Nelson prend en charge les propriétés, méthodes, événements, enumerations avec arguments de constructeur, enumerations basées sur des types scalaires numériques, constantes, l'héritage, les propriétés handle dynamiques via <b>dynamicprops</b>, les méthodes séparées dans les dossiers <b>@ClassName</b>, les classes de paquet dans les dossiers <b>+package</b> et les déclarations continuées avec <b>...</b>. 

Les attributs de méthode incluent <b>Abstract</b>, <b>Access</b>, <b>Hidden</b>, <b>Sealed</b> et <b>Static</b>. Les attributs de propriété incluent <b>Abstract</b>, <b>Access</b>, <b>GetAccess</b>, <b>SetAccess</b>, <b>AbortSet</b>, <b>Constant</b>, <b>Dépendent</b>, <b>GetObservable</b>, <b>SetObservable</b>, <b>Transient</b>, <b>NonCopyable</b>, <b>WeakHandle</b> et les expressions de validation. 

<b>AbortSet</b> ignore les notifications et le setter d'une propriété handle lorsque la valeur affectée est égale à la valeur stockée. 

Les propriétés <b>Transient</b> sont exclues de <b>struct</b> et des données d'objet sauvegardées, puis rechargées avec leur valeur par défaut lorsqu'un constructeur par défaut est disponible. Les propriétés handle <b>NonCopyable</b> retrouvent leur valeur par défaut lors d'une copie via le mixin de copie. 

Les propriétés <b>WeakHandle</b> d'une classe handle conservent leurs handles sans maintenir les objets références en vie : un objet qui n'a plus d'autre référence est détruit et la propriété renvoie alors un handle supprime de la même classe. Elles servent aux références arrière (enfant vers parent, listener vers source) qui formeraient sinon un cycle de références, car les objets d'un cycle de références fortes ne sont jamais détruits. Une propriété <b>WeakHandle</b> doit déclarer une validation de classe, par exemple <b>Parent (1,1) Node</b>, et ne peut pas être <b>Constant</b> ni <b>Dépendent</b> ; sans valeur par défaut, elle contient des handles supprimés de la classe et de la taille validées. 

La validation de propriété prend en charge les dimensions fixes, les noms de type, les noms de fonctions de validation et les arguments de validation comme <b>mustBeGreaterThan(0)</b>. 

Les sous-classes handle peuvent définir des événements. Les attributs d'événement incluent <b>Hidden</b>, <b>ListenAccess</b> et <b>NotifyAccess</b>. Les attributs de classe incluent <b>Abstract</b>, <b>ConstructOnLoad</b>, <b>Hidden</b>, <b>InferiorClasses</b> et <b>Sealed</b>. 

Les attributs d'accès acceptent public, private, protected, un nom de métaclasse comme <b>?FriendClass</b>, ou une liste de classes comme <b>{?FriendA, ?FriendB}</b>. 

Les méthodes abstraites et les propriétés abstraites héritées doivent être implémentées par les sous-classes concrètes, et les noms de membres hérités en conflit sont signalés lors de l'analyse de la classe. 

Les propriétés abstraites peuvent être combinées avec les attributs d'accès, de constante, de dépendance, de masquage et de validation. Une déclaration de propriété abstraite ne doit pas définir de valeur initiale. 

Les méthodes classdef peuvent accéder aux membres privés de leur classe et aux membres protégés des superclasses. Les membres publics sont retournés par <b>methods</b>, <b>properties</b> et <b>events</b>. 

Les formes de méthodes prises en charge incluent les constructeurs, méthodes d'instance, méthodes statiques, définitions simples de méthodes sur une seule ligne, dispatch de méthodes héritées, déclarations scellées et abstraites, méthodes externes dans les dossiers <b>@ClassName</b>, accesseurs nommés <b>get.PropertyName</b> et <b>set.PropertyName</b>, hooks d'indexation traditionnels nommés <b>subsref</b>, <b>subsasgn</b> et <b>end</b>, hooks simples d'indexation par point nommés <b>dotReference</b> et <b>dotAssign</b>, hooks simples d'indexation par parenthèses <b>parenReference</b> et <b>parenAssign</b> pour les classes valeur et handle, hooks simples d'indexation par accolades nommés <b>braceReference</b> et <b>braceAssign</b>, méthodes utilisateur <b>delete</b> pour les classes handle, <b>copy</b> via <b>nelson.mixin.Copyable</b>, et méthodes protégées <b>displayScalarObject</b> via <b>nelson.mixin.CustomDisplay</b>. 

Les méthodes spéciales de persistance <b>saveObjectImpl</b> et <b>loadObjectImpl</b> statique peuvent convertir les objets vers et depuis des structures sauvegardées. Elles sont appliquées aux objets scalaires et élément par élément pour les tableaux d'objets non vides. 

Les tableaux d'objets classdef conservent les métadonnées de classe pendant l'affectation indexée. Les nouveaux éléments de classe valeur utilisent le constructeur par défaut, et les nouveaux éléments de classe handle reçoivent des handles par défaut distincts. <b>ClassName.empty(...)</b> crée des tableaux d'objets vides types pour les classes valeur et handle. 

Les classes handle qui héritent de <b>dynamicprops</b> peuvent ajouter des propriétés d'instance avec <b>addprop(obj, name)</b> et les supprimer avec <b>rmprop(obj, name)</b> ou <b>delete(descriptor)</b>. Les propriétés dynamiques apparaissent dans <b>isprop</b>, <b>properties</b>, l'accès par champ d'objet et la conversion <b>struct</b>. Le descripteur renvoyé par <b>addprop</b> est un handle <b>meta.DynamicProperty</b>. 

Les objets classdef fonctionnent avec la sauvegarde/chargement, le débogueur, le profileur et la complétion de Nelson. Les hooks de sauvegarde/chargement sont appliqués élément par élément pour les tableaux d'objets, y compris les tableaux imbriqués dans des cellules ou des structures. Les tableaux d'objets vides conservent leur classe et leurs dimensions après sauvegarde et chargement. Les tableaux de handles sont vérifiés avant l'appel des hooks de sauvegarde afin de détecter les éléments invalides. 

Les classes d'énumération numériques comme <b>classdef Mode < uint32</b> utilisent chaque argument de membre comme valeur numérique stockée, prennent en charge <b>isa(member, 'uint32')</b>, et exposent la conversion vers le type de base comme <b>uint32(member)</b>. 

<b>metaclass</b> expose les métadonnées de classe, propriété, méthode, événement et énumération. Les métadonnées de propriété incluent les expressions de valeur par défaut, expressions de validation, classe de définition, modes d'accès, et indicateurs <b>Constant</b>, <b>Dépendent</b>, <b>Abstract</b>, <b>Hidden</b>, <b>GetObservable</b>, <b>SetObservable</b>, <b>AbortSet</b>, <b>Transient</b>, <b>NonCopyable</b> et <b>Dynamic</b>. Les métadonnées de méthode incluent la classe de définition, l'accès, et les indicateurs <b>Static</b>, <b>Hidden</b>, <b>Sealed</b> et <b>Abstract</b>. Les métadonnées d'événement incluent <b>ListenAccess</b>, <b>NotifyAccess</b>, <b>Hidden</b> et les attributs bruts. Les métadonnées d'énumération incluent les noms de membres, la classe de définition et les arguments de constructeur.

## 💡 Exemples

Classe valeur

```matlab
d = [tempdir(), 'nelson_help_classdef/'];
mkdir(d);
filewrite([d, '/NelsonHelpPoint.m'], ["classdef NelsonHelpPoint"; "  properties"; "    X = 0"; "    Y = 0"; "  end"; "  methods"; "    function obj = NelsonHelpPoint(x, y)"; "      if nargin > 0"; "        obj.X = x;"; "        obj.Y = y;"; "      end"; "    end"; "  end"; "end"]);
addpath(d);
p = NelsonHelpPoint(3, 4);
p.X
```
Aides de sauvegarde/chargement objet

```matlab
d = [tempdir(), 'nelson_help_classdef/'];
mkdir(d);
filewrite([d, '/NelsonHelpSavedValue.m'], ["classdef NelsonHelpSavedValue"; "  properties"; "    Value = 0"; "  end"; "  methods"; "    function obj = NelsonHelpSavedValue(value)"; "      if nargin > 0"; "        obj.Value = value;"; "      end"; "    end"; "    function data = saveObjectImpl(obj)"; "      data = struct('Value', obj.Value);"; "    end"; "  end"; "  methods (Static)"; "    function obj = loadObjectImpl(data)"; "      obj = NelsonHelpSavedValue(data.Value);"; "    end"; "  end"; "end"]);
addpath(d);
obj = NelsonHelpSavedValue(12);
data = obj.saveObjectImpl();
copy = NelsonHelpSavedValue.loadObjectImpl(data);
fileName = [tempdir(), 'nelson_help_classdef_object.nh5'];
save(fileName, 'obj');
clear obj;
load(fileName);
[copy.Value, obj.Value]
```


## 🔗 Voir aussi

[tutoriel classdef](../interpreter/classdef_tutorial.md), [limitations classdef](../interpreter/classdef_limitations.md), [class](../types/class.md), [isa](../types/isa.md), [methods](../handle/methods.md), [properties](../handle/properties.md), [events](../handle/events.md), [metaclass](../handle/metaclass.md), [dynamicprops](../handle/dynamicprops.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

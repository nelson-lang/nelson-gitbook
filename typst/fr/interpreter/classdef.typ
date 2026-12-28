#import "nelson_help.typ": *

= classdef <interpreter:classdef>

Définition de classe

== Syntaxe

- #raw("classdef ClassName");
- #raw("classdef ClassName < SuperClass");
- #raw("classdef ClassName < handle");

== Description

#strong[classdef]; définit une classe valeur ou handle dans un fichier M.

 Nelson prend en charge les propriétés, méthodes, événements, enumerations avec arguments de constructeur, enumerations basées sur des types scalaires numériques, constantes, l'héritage, les propriétés handle dynamiques via #strong[dynamicprops];, les méthodes séparées dans les dossiers #strong[\@ClassName];, les classes de paquet dans les dossiers #strong[+package]; et les déclarations continuées avec #strong[...];.

 Les attributs de méthode incluent #strong[Abstract];, #strong[Access];, #strong[Hidden];, #strong[Sealed]; et #strong[Static];. Les attributs de propriété incluent #strong[Abstract];, #strong[Access];, #strong[GetAccess];, #strong[SetAccess];, #strong[AbortSet];, #strong[Constant];, #strong[Dépendent];, #strong[GetObservable];, #strong[SetObservable];, #strong[Transient];, #strong[NonCopyable];, #strong[WeakHandle]; et les expressions de validation.

 #strong[AbortSet]; ignore les notifications et le setter d'une propriété handle lorsque la valeur affectée est égale à la valeur stockée.

 Les propriétés #strong[Transient]; sont exclues de #strong[struct]; et des données d'objet sauvegardées, puis rechargées avec leur valeur par défaut lorsqu'un constructeur par défaut est disponible. Les propriétés handle #strong[NonCopyable]; retrouvent leur valeur par défaut lors d'une copie via le mixin de copie.

 Les propriétés #strong[WeakHandle]; d'une classe handle conservent leurs handles sans maintenir les objets références en vie : un objet qui n'a plus d'autre référence est détruit et la propriété renvoie alors un handle supprime de la même classe. Elles servent aux références arrière (enfant vers parent, listener vers source) qui formeraient sinon un cycle de références, car les objets d'un cycle de références fortes ne sont jamais détruits. Une propriété #strong[WeakHandle]; doit déclarer une validation de classe, par exemple #strong[Parent (1,1) Node];, et ne peut pas être #strong[Constant]; ni #strong[Dépendent]; ; sans valeur par défaut, elle contient des handles supprimés de la classe et de la taille validées.

 La validation de propriété prend en charge les dimensions fixes, les noms de type, les noms de fonctions de validation et les arguments de validation comme #strong[mustBeGreaterThan(0)];.

 Les sous-classes handle peuvent définir des événements. Les attributs d'événement incluent #strong[Hidden];, #strong[ListenAccess]; et #strong[NotifyAccess];. Les attributs de classe incluent #strong[Abstract];, #strong[ConstructOnLoad];, #strong[Hidden];, #strong[InferiorClasses]; et #strong[Sealed];.

 Les attributs d'accès acceptent public, private, protected, un nom de métaclasse comme #strong[?FriendClass];, ou une liste de classes comme #strong[{?FriendA, ?FriendB}];.

 Les méthodes abstraites et les propriétés abstraites héritées doivent être implémentées par les sous-classes concrètes, et les noms de membres hérités en conflit sont signalés lors de l'analyse de la classe.

 Les propriétés abstraites peuvent être combinées avec les attributs d'accès, de constante, de dépendance, de masquage et de validation. Une déclaration de propriété abstraite ne doit pas définir de valeur initiale.

 Les méthodes classdef peuvent accéder aux membres privés de leur classe et aux membres protégés des superclasses. Les membres publics sont retournés par #strong[methods];, #strong[properties]; et #strong[events];.

 Les formes de méthodes prises en charge incluent les constructeurs, méthodes d'instance, méthodes statiques, définitions simples de méthodes sur une seule ligne, dispatch de méthodes héritées, déclarations scellées et abstraites, méthodes externes dans les dossiers #strong[\@ClassName];, accesseurs nommés #strong[get.PropertyName]; et #strong[set.PropertyName];, hooks d'indexation traditionnels nommés #strong[subsref];, #strong[subsasgn]; et #strong[end];, hooks simples d'indexation par point nommés #strong[dotReference]; et #strong[dotAssign];, hooks simples d'indexation par parenthèses #strong[parenReference]; et #strong[parenAssign]; pour les classes valeur et handle, hooks simples d'indexation par accolades nommés #strong[braceReference]; et #strong[braceAssign];, méthodes utilisateur #strong[delete]; pour les classes handle, #strong[copy]; via #strong[nelson.mixin.Copyable];, et méthodes protégées #strong[displayScalarObject]; via #strong[nelson.mixin.CustomDisplay];.

 Les méthodes spéciales de persistance #strong[saveObjectImpl]; et #strong[loadObjectImpl]; statique peuvent convertir les objets vers et depuis des structures sauvegardées. Elles sont appliquées aux objets scalaires et élément par élément pour les tableaux d'objets non vides.

 Les tableaux d'objets classdef conservent les métadonnées de classe pendant l'affectation indexée. Les nouveaux éléments de classe valeur utilisent le constructeur par défaut, et les nouveaux éléments de classe handle reçoivent des handles par défaut distincts. #strong[ClassName.empty(...)]; crée des tableaux d'objets vides types pour les classes valeur et handle.

 Les classes handle qui héritent de #strong[dynamicprops]; peuvent ajouter des propriétés d'instance avec #strong[addprop(obj, name)]; et les supprimer avec #strong[rmprop(obj, name)]; ou #strong[delete(descriptor)];. Les propriétés dynamiques apparaissent dans #strong[isprop];, #strong[properties];, l'accès par champ d'objet et la conversion #strong[struct];. Le descripteur renvoyé par #strong[addprop]; est un handle #strong[meta.DynamicProperty];.

 Les objets classdef fonctionnent avec la sauvegarde\/chargement, le débogueur, le profileur et la complétion de Nelson. Les hooks de sauvegarde\/chargement sont appliqués élément par élément pour les tableaux d'objets, y compris les tableaux imbriqués dans des cellules ou des structures. Les tableaux d'objets vides conservent leur classe et leurs dimensions après sauvegarde et chargement. Les tableaux de handles sont vérifiés avant l'appel des hooks de sauvegarde afin de détecter les éléments invalides.

 Les classes d'énumération numériques comme #strong[classdef Mode \< uint32]; utilisent chaque argument de membre comme valeur numérique stockée, prennent en charge #strong[isa(member, 'uint32')];, et exposent la conversion vers le type de base comme #strong[uint32(member)];.

 #strong[metaclass]; expose les métadonnées de classe, propriété, méthode, événement et énumération. Les métadonnées de propriété incluent les expressions de valeur par défaut, expressions de validation, classe de définition, modes d'accès, et indicateurs #strong[Constant];, #strong[Dépendent];, #strong[Abstract];, #strong[Hidden];, #strong[GetObservable];, #strong[SetObservable];, #strong[AbortSet];, #strong[Transient];, #strong[NonCopyable]; et #strong[Dynamic];. Les métadonnées de méthode incluent la classe de définition, l'accès, et les indicateurs #strong[Static];, #strong[Hidden];, #strong[Sealed]; et #strong[Abstract];. Les métadonnées d'événement incluent #strong[ListenAccess];, #strong[NotifyAccess];, #strong[Hidden]; et les attributs bruts. Les métadonnées d'énumération incluent les noms de membres, la classe de définition et les arguments de constructeur.


== Exemples

Classe valeur

``````matlab
d = [tempdir(), 'nelson_help_classdef/'];
mkdir(d);
filewrite([d, '/NelsonHelpPoint.m'], ["classdef NelsonHelpPoint"; "  properties"; "    X = 0"; "    Y = 0"; "  end"; "  methods"; "    function obj = NelsonHelpPoint(x, y)"; "      if nargin > 0"; "        obj.X = x;"; "        obj.Y = y;"; "      end"; "    end"; "  end"; "end"]);
addpath(d);
p = NelsonHelpPoint(3, 4);
p.X
``````

Aides de sauvegarde\/chargement objet

``````matlab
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
``````


== Voir aussi

#nlink(<interpreter:classdef_tutorial>)[tutoriel classdef];, #nlink(<interpreter:classdef_limitations>)[limitations classdef];, #nlink(<types:class>)[class];, #nlink(<types:isa>)[isa];, #nlink(<handle:methods>)[methods];, #nlink(<handle:properties>)[properties];, #nlink(<handle:events>)[events];, #nlink(<handle:metaclass>)[metaclass];, #nlink(<handle:dynamicprops>)[dynamicprops];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

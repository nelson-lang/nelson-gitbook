#import "nelson_help.typ": *

=  <interpreter:classdef_limitations>

Limitations connues de classdef.

== Description

Nelson prend en charge de nombreuses fonctionnalités #strong[classdef]; : classes valeur et handle, héritage simple ou multiple, propriétés déclarées, propriétés abstraites, propriétés dépendantes, constantes, observables, transitoires et non copiables, valeurs par défaut, validation de dimensions, de types et de fonctions, méthodes d'instance, statiques, abstraites, scellées et cachées, méthodes sur une ligne, accesseurs #strong[get.PropertyName]; et #strong[set.PropertyName];, paquets, fichiers de méthodes séparés, continuation #strong[...];, événements et listeners, attributs #strong[ListenAccess];, #strong[NotifyAccess]; et #strong[Hidden];, enumerations avec arguments de constructeur, types de base numériques pour les enumerations, tableaux d'objets, #strong[ClassName.empty(...)];, hooks d'indexation simples, hooks de persistance, propriétés handle dynamiques et requêtes de métadonnées.

 Les pages d'aide principales documentent les comportements pris en charge : #strong[classdef]; décrit la syntaxe et les attributs, #strong[classdef\_tutorial]; donne les exemples de base, #strong[metaclass]; décrit les structures de métadonnées, #strong[events]; décrit la visibilité des événements, et #strong[dynamicprops]; décrit les propriétés dynamiques d'instance.

 Cette page liste les limites documentées pour Nelson. C'est une page d'état, pas une spécification complète du système objet.

 #strong[Limitations connues]; :

 

#table(
  columns: 3,
  [Domaine], [État], [Notes], 
  [Modèle d'objets de métadonnées], [Structures Nelson], [#strong[metaclass]; et #strong[?NomDeClasse]; renvoient des objets #strong[meta.class]; dont #strong[PropertyList];, #strong[MethodList];, #strong[EventList]; et #strong[EnumerationMemberList]; sont des tableaux types #strong[meta.property];, #strong[meta.method];, #strong[meta.event]; et #strong[meta.EnumerationMember];. Les propriétés de structures #strong[ClassDetails];, #strong[PropertyDetails];, #strong[MethodDetails];, #strong[EventDetails]; et #strong[EnumerationDetails]; restent disponibles pour compatibilité. #strong[meta.DynamicProperty]; est disponible pour les descripteurs de propriétés dynamiques d'instance. Les constructeurs statiques comme #strong[meta.class.fromName]; ne sont pas fournis.], 
  [Noms de méthodes d'indexation personnalisée], [Partiel], [Les hooks traditionnels comme #strong[subsref];, #strong[subsasgn]; et #strong[end]; utilisent le mécanisme commun de surcharge. Les formes #strong[dotReference];, #strong[dotAssign];, #strong[parenReference];, #strong[parenAssign];, #strong[braceReference]; et #strong[braceAssign]; sont prises en charge pour une indexation simple des classes valeur et handle. La personnalisation complété par objets d'opération n'est pas documentée comme prise en charge.], 
  [Formes de méthodes], [Déclarées ou séparées], [Les méthodes dans le fichier de classe, les prototypes de méthodes séparées et les fichiers de méthodes dans #strong[\@ClassName]; sont pris en charge. Les méthodes simples écrites sur une seule ligne avec leur corps et leur #strong[end]; final sont prises en charge. Les méthodes abstraites doivent rester des déclarations sans corps.], 
  [Attributs de classe], [Documentes], [#strong[Abstract];, #strong[ConstructOnLoad];, #strong[Hidden];, #strong[InferiorClasses]; et #strong[Sealed]; sont analysés et exposés dans les métadonnées. Les contraintes associées comme l'interdiction de combiner #strong[Sealed]; et #strong[Abstract]; sont vérifiées.], 
  [Attributs de propriétés], [Documentes], [#strong[Access];, #strong[GetAccess];, #strong[SetAccess];, #strong[Abstract];, #strong[AbortSet];, #strong[Constant];, #strong[Dépendent];, #strong[GetObservable];, #strong[SetObservable];, #strong[Hidden];, #strong[Transient];, #strong[NonCopyable];, #strong[WeakHandle]; et les expressions de validation sont pris en charge. Une propriété abstraite ne doit pas définir de valeur initiale. #strong[WeakHandle]; est limité aux classes handle, et les objets liés par un cycle de références fortes ne sont pas détruits.], 
  [Attributs de méthodes], [Documentes], [#strong[Access];, #strong[Abstract];, #strong[Hidden];, #strong[Sealed]; et #strong[Static]; sont pris en charge. Les méthodes abstraites privées ne sont pas instanciables dans une classe concrete; les méthodes scellées ne peuvent pas être remplacées.], 
  [Attributs d'événements], [Documentes], [Les événements ne peuvent être déclarés que par des sous-classes handle. #strong[ListenAccess];, #strong[NotifyAccess]; et #strong[Hidden]; sont pris en charge. #strong[events]; et #strong[metaclass(...).EventList]; exposent les événements publics visibles; #strong[EventDetails]; conserve les événements déclarés, y compris les événements non publics ou caches.], 
  [Accès par listes de classes], [Pris en charge], [Les attributs d'accès acceptent #strong[public];, #strong[private];, #strong[protected];, un nom de classe comme #strong[?FriendClass]; ou une liste comme #strong[{?FriendA, ?FriendB}];. Les contrôles d'accès s'appliquent aux propriétés, méthodes et événements.], 
  [Tableaux d'objets], [Pris en charge], [Les tableaux de classes valeur et handle conservent les métadonnées de classe. L'expansion indexée initialise les éléments manquants avec le constructeur par défaut ou des handles par défaut distincts. #strong[ClassName.empty(...)]; crée des tableaux vides types.], 
  [Persistance], [Pris en charge], [La sauvegarde et le chargement conservent les objets classdef, y compris dans les cellules et structures. #strong[saveObjectImpl]; et #strong[loadObjectImpl]; statique sont appliqués aux objets scalaires et élément par élément pour les tableaux non vides. Les propriétés #strong[Transient]; sont rechargées avec leurs valeurs par défaut lorsque c'est possible.], 
  [Héritage depuis les types de données intégrés], [Numerique, logical, char], [Les classes valeur peuvent hériter de #strong[double];, #strong[single];, des types entiers, #strong[logical]; et #strong[char];. Les données de base sont initialisées avec #strong[obj \= obj\@double(...)];; l'arithmétique, l'indexation, la concaténation et les opérations de forme renvoient la sous-classe, les conversions renvoient le type de base et les prédicats de type suivent le type de base. Le sous-classement des conteneurs (#strong[cell];, #strong[struct];) n'est pas pris en charge.], 
  [Propriétés dynamiques], [Classes handle uniquement], [Les propriétés dynamiques d'instance exigent une classe handle qui hérite de #strong[dynamicprops];. Les descripteurs dynamiques prennent en charge les indicateurs d'accès, les callbacks, les accesseurs dépendants, la validation, les indicateurs de stockage courants et les valeurs stockées persistantes. Les propriétés déclarées dans la classe ne peuvent pas être supprimées avec #strong[rmprop];.], 
  [Propriétés dynamiques de table], [API distincte], [Les fonctions #strong[addprop]; et #strong[rmprop]; existent aussi pour les tables avec une signature différente. Ce mécanisme ajoute des propriétés personnalisées aux métadonnées de table et ne renvoie pas de descripteur #strong[meta.DynamicProperty];.], 
  [Complétion, débogueur et profileur], [Intégration Nelson], [Les objets classdef sont pris en charge par les outils Nelson existants. Les interfaces de métadonnées exposées restent les structures documentées par #strong[metaclass];.], 
  [Suivi d'état], [Base sur les tests], [Avant d'ajouter ou de retirer une limitation, vérifier le comportement courant avec les tests classdef de Nelson et les pages d'aide liées.], 
)

== Voir aussi

#nlink(<interpreter:classdef>)[classdef];, #nlink(<interpreter:classdef_tutorial>)[tutoriel classdef];, #nlink(<handle:metaclass>)[metaclass];, #nlink(<handle:properties>)[properties];, #nlink(<handle:events>)[events];, #nlink(<handle:dynamicprops>)[dynamicprops];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

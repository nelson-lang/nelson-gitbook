# 

Limitations connues de classdef.

## 📄 Description


Nelson prend en charge de nombreuses fonctionnalités <b>classdef</b> : classes valeur et handle, héritage simple ou multiple, propriétés déclarées, propriétés abstraites, propriétés dépendantes, constantes, observables, transitoires et non copiables, valeurs par défaut, validation de dimensions, de types et de fonctions, méthodes d'instance, statiques, abstraites, scellées et cachées, méthodes sur une ligne, accesseurs <b>get.PropertyName</b> et <b>set.PropertyName</b>, paquets, fichiers de méthodes séparés, continuation <b>...</b>, événements et listeners, attributs <b>ListenAccess</b>, <b>NotifyAccess</b> et <b>Hidden</b>, enumerations avec arguments de constructeur, types de base numériques pour les enumerations, tableaux d'objets, <b>ClassName.empty(...)</b>, hooks d'indexation simples, hooks de persistance, propriétés handle dynamiques et requêtes de métadonnées. 

Les pages d'aide principales documentent les comportements pris en charge : <b>classdef</b> décrit la syntaxe et les attributs, <b>classdef\_tutorial</b> donne les exemples de base, <b>metaclass</b> décrit les structures de métadonnées, <b>events</b> décrit la visibilité des événements, et <b>dynamicprops</b> décrit les propriétés dynamiques d'instance. 

Cette page liste les limites documentées pour Nelson. C'est une page d'état, pas une spécification complète du système objet. 

<b>Limitations connues</b> : 

| Domaine | État | Notes | 
| --- | --- | --- | 
| Modèle d'objets de métadonnées | Structures Nelson | **metaclass** et **?NomDeClasse** renvoient des objets **meta.class** dont **PropertyList**, **MethodList**, **EventList** et **EnumerationMemberList** sont des tableaux types **meta.property**, **meta.method**, **meta.event** et **meta.EnumerationMember**. Les propriétés de structures **ClassDetails**, **PropertyDetails**, **MethodDetails**, **EventDetails** et **EnumerationDetails** restent disponibles pour compatibilité. **meta.DynamicProperty** est disponible pour les descripteurs de propriétés dynamiques d'instance. Les constructeurs statiques comme **meta.class.fromName** ne sont pas fournis. | 
| Noms de méthodes d'indexation personnalisée | Partiel | Les hooks traditionnels comme **subsref**, **subsasgn** et **end** utilisent le mécanisme commun de surcharge. Les formes **dotReference**, **dotAssign**, **parenReference**, **parenAssign**, **braceReference** et **braceAssign** sont prises en charge pour une indexation simple des classes valeur et handle. La personnalisation complété par objets d'opération n'est pas documentée comme prise en charge. | 
| Formes de méthodes | Déclarées ou séparées | Les méthodes dans le fichier de classe, les prototypes de méthodes séparées et les fichiers de méthodes dans **@ClassName** sont pris en charge. Les méthodes simples écrites sur une seule ligne avec leur corps et leur **end** final sont prises en charge. Les méthodes abstraites doivent rester des déclarations sans corps. | 
| Attributs de classe | Documentes | **Abstract**, **ConstructOnLoad**, **Hidden**, **InferiorClasses** et **Sealed** sont analysés et exposés dans les métadonnées. Les contraintes associées comme l'interdiction de combiner **Sealed** et **Abstract** sont vérifiées. | 
| Attributs de propriétés | Documentes | **Access**, **GetAccess**, **SetAccess**, **Abstract**, **AbortSet**, **Constant**, **Dépendent**, **GetObservable**, **SetObservable**, **Hidden**, **Transient**, **NonCopyable**, **WeakHandle** et les expressions de validation sont pris en charge. Une propriété abstraite ne doit pas définir de valeur initiale. **WeakHandle** est limité aux classes handle, et les objets liés par un cycle de références fortes ne sont pas détruits. | 
| Attributs de méthodes | Documentes | **Access**, **Abstract**, **Hidden**, **Sealed** et **Static** sont pris en charge. Les méthodes abstraites privées ne sont pas instanciables dans une classe concrete; les méthodes scellées ne peuvent pas être remplacées. | 
| Attributs d'événements | Documentes | Les événements ne peuvent être déclarés que par des sous-classes handle. **ListenAccess**, **NotifyAccess** et **Hidden** sont pris en charge. **events** et **metaclass(...).EventList** exposent les événements publics visibles; **EventDetails** conserve les événements déclarés, y compris les événements non publics ou caches. | 
| Accès par listes de classes | Pris en charge | Les attributs d'accès acceptent **public**, **private**, **protected**, un nom de classe comme **?FriendClass** ou une liste comme **{?FriendA, ?FriendB}**. Les contrôles d'accès s'appliquent aux propriétés, méthodes et événements. | 
| Tableaux d'objets | Pris en charge | Les tableaux de classes valeur et handle conservent les métadonnées de classe. L'expansion indexée initialise les éléments manquants avec le constructeur par défaut ou des handles par défaut distincts. **ClassName.empty(...)** crée des tableaux vides types. | 
| Persistance | Pris en charge | La sauvegarde et le chargement conservent les objets classdef, y compris dans les cellules et structures. **saveObjectImpl** et **loadObjectImpl** statique sont appliqués aux objets scalaires et élément par élément pour les tableaux non vides. Les propriétés **Transient** sont rechargées avec leurs valeurs par défaut lorsque c'est possible. | 
| Héritage depuis les types de données intégrés | Numerique, logical, char | Les classes valeur peuvent hériter de **double**, **single**, des types entiers, **logical** et **char**. Les données de base sont initialisées avec **obj = obj@double(...)**; l'arithmétique, l'indexation, la concaténation et les opérations de forme renvoient la sous-classe, les conversions renvoient le type de base et les prédicats de type suivent le type de base. Le sous-classement des conteneurs (**cell**, **struct**) n'est pas pris en charge. | 
| Propriétés dynamiques | Classes handle uniquement | Les propriétés dynamiques d'instance exigent une classe handle qui hérite de **dynamicprops**. Les descripteurs dynamiques prennent en charge les indicateurs d'accès, les callbacks, les accesseurs dépendants, la validation, les indicateurs de stockage courants et les valeurs stockées persistantes. Les propriétés déclarées dans la classe ne peuvent pas être supprimées avec **rmprop**. | 
| Propriétés dynamiques de table | API distincte | Les fonctions **addprop** et **rmprop** existent aussi pour les tables avec une signature différente. Ce mécanisme ajoute des propriétés personnalisées aux métadonnées de table et ne renvoie pas de descripteur **meta.DynamicProperty**. | 
| Complétion, débogueur et profileur | Intégration Nelson | Les objets classdef sont pris en charge par les outils Nelson existants. Les interfaces de métadonnées exposées restent les structures documentées par **metaclass**. | 
| Suivi d'état | Base sur les tests | Avant d'ajouter ou de retirer une limitation, vérifier le comportement courant avec les tests classdef de Nelson et les pages d'aide liées. | 




## 🔗 Voir aussi

[classdef](../interpreter/classdef.md), [tutoriel classdef](../interpreter/classdef_tutorial.md), [metaclass](../handle/metaclass.md), [properties](../handle/properties.md), [events](../handle/events.md), [dynamicprops](../handle/dynamicprops.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

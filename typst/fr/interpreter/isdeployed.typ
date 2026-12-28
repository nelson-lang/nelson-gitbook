#import "nelson_help.typ": *

= isdeployed <interpreter:isdeployed>

Indique si le code s'exécute dans une application déployée.

== Syntaxe

- #raw("state = isdeployed()");

== Argument de sortie

/ state: Scalaire logique.

== Description

#strong[isdeployed]; retourne true pendant l'exécution du code d'une application produite par #strong[nelsonc];, y compris ses callbacks graphiques. Il retourne false dans une session Nelson ordinaire, même si le module compiler est chargé.

 Le résultat ne dépend pas d'une variable d'environnement modifiable par l'application. Les modes de runtime livre et installe partagent le même comportement. Cette fonction appartient au module d'exécution et ne charge pas le compilateur.

 L'analyse des dépendances ne supprime pas automatiquement les branches conditionnelles utilisant cette fonction.


== Exemple

``````matlab
state = isdeployed()
``````


// Auteur: Allan CORNET

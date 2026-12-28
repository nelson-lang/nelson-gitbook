#import "nelson_help.typ": *

= nelson.unittest.makeref <tests_manager:nelson_unittest_makeref>

Créer un fichier de référence pour un test.

== Syntaxe

- #raw("status = nelson.unittest.makeref(filename)");

== Argument d'entrée

/ filename: fichier de test utilisé pour créer la sortie de référence.

== Argument de sortie

/ status: true si le fichier de référence a été créé correctement.

== Description

#strong[nelson.unittest.makeref]; crée le fichier de référence utilisé par les tests a référence. #strong[test\_makeref]; est l'alias de compatibilité.


== Voir aussi

#nlink(<tests_manager:test_makeref>)[test\_makeref];, #nlink(<tests_manager:nelson_unittest_run>)[nelson.unittest.run];.

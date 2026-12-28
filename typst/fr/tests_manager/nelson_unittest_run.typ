#import "nelson_help.typ": *

= nelson.unittest.run <tests_manager:nelson_unittest_run>

Exécuter des tests avec le runner moderne.

== Syntaxe

- #raw("results = nelson.unittest.run(targets, Name, Value)");
- #raw("results = nelson.unittest.run(plan, Name, Value)");

== Argument d'entrée

/ targets: nom de module, dossier, nom de fichier, tableau de cellules de cibles, TestSuite ou TestPlan.
/ Name, Value: options d'exécution : Workers, Timeout, StopOnFail, Retry, RetryOnlyOn, LogDir, Format, OutputFile et Launcher.

== Argument de sortie

/ results: structure TestRunResult avec status, summary, cases normalises, diagnostics, registry et données brutes de compatibilité.

== Description

#strong[nelson.unittest.run]; exécute chaque test ou bench dans un processus enfant supervise. Il n'existe pas de mode d'exécution in-process pour les tests ou les benches.

 Les tests et les benches s'exécutent par défaut dans des processus enfants séparés. Un fichier peut autoriser la réutilisation de processus avec le tag #strong[\<--REUSE PROCESS--\>];.

 Le superviseur natif utilise une file dynamique pondérée. Le tag optionnel #strong[\<--WEIGHT N--\>]; donne la priorité aux fichiers plus lourds sans modifier leur ordre stable d'affichage.

 Le tag optionnel #strong[\<--TIMEOUT N--\>]; remplace le délai d'exécution par fichier (en secondes) pour un seul fichier ; l'option globale #strong[Timeout];, lorsqu'elle est définie, reste prioritaire.

 Les résultats sont affichés progressivement dans l'ordre de découverte dès que les résultats précédents sont disponibles. Chaque ligne contient son statut et son temps d'exécution.

 Si un worker reutilisable crashe ou ne retourne aucun résultat, le runner relance une fois le test par le chemin isole. Un timeout est rapporté directement.

 Sans tag GUI ou ADV-CLI, le launcher isole est #strong[nelson-cli];, y compris lorsque le processus parent est graphique.

 L'option #strong[Launcher]; choisit le backend graphique des tests tagués ADV-CLI : #strong['default']; (les exécutables historiques) ou #strong['webview'];, qui exécute ces tests via #strong[nelson-adv-cli --webview]; afin que les figures soient rendues par le backend web headless (RenderWeb). Les tags CLI et GUI ne sont pas affectes. La valeur est aussi lue depuis la variable d'environnement #strong[NELSON\_UNITTEST\_LAUNCHER];, pratique en intégration continue.


== Exemple

``````matlab

results = nelson.unittest.run('core', 'Workers', 4, 'Format', 'json', ...
  'OutputFile', [tempdir(), 'core.json']);

``````


== Voir aussi

#nlink(<tests_manager:test_run>)[test\_run];, #nlink(<tests_manager:nelson_unittest_report>)[nelson.unittest.report];, #nlink(<tests_manager:nelson_unittest_tuneWeights>)[nelson.unittest.tuneWeights];, #nlink(<tests_manager:nelson_unittest_tuneReuse>)[nelson.unittest.tuneReuse];.

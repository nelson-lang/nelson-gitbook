#import "nelson_help.typ": *

= nelson.unittest <tests_manager:nelson_unittest>

Namespace moderne du runner de tests

== Syntaxe

- #raw("suite = nelson.unittest.discover(targets)");
- #raw("suite = nelson.unittest.select(suite, Name, Value)");
- #raw("plan = nelson.unittest.plan(suite, Name, Value)");
- #raw("results = nelson.unittest.run(targets, Name, Value)");
- #raw("results = nelson.unittest.run(plan, Name, Value)");
- #raw("proposal = nelson.unittest.tuneWeights(results, Name, Value)");
- #raw("proposal = nelson.unittest.tuneReuse(targets, Name, Value)");
- #raw("status = nelson.unittest.report(results, Name, Value)");
- #raw("nelson.unittest.assume(condition, reason)");

== Argument d'entrée

/ targets: un nom de module, un nom de fichier, un dossier ou un tableau de cellules de cibles.
/ Name, Value: options de sélection, planification, exécution et reporting.

== Argument de sortie

/ suite: structure TestSuite contenant les entrées TestCase découvertes.
/ plan: structure TestPlan contenant les tests sélectionnés, le shard, les workers et les groupes de ressources.
/ results: structure TestRunResult contenant le résume, les cas normalises, la registry et les données brutes de compatibilité.

== Description

Le namespace #strong[nelson.unittest]; fournit l'API moderne du runner de tests.

 Le runner sépare la découverte, la sélection, la planification, l'exécution et le reporting tout en conservant les wrappers de compatibilité #strong[test\_run];, #strong[test\_makeref]; et #strong[skip\_testsuite];.

 #strong[test\_run];, #strong[test\_makeref]; et #strong[skip\_testsuite]; sont des points d'entrée de compatibilité implémentés au dessus de ce namespace.

 Les détails internes du runner sont privés et ne font pas partie de l'API utilisateur.

 Chaque test et chaque bench est exécuté dans un processus enfant supervise par le runner. Il n'existe pas de mode d'exécution in-process pour les tests ou les benches.

 Le superviseur natif capture les sorties, applique les timeouts et retourne des diagnostics comme commande, pid, timeout, raison et job id.

 Les cas normalises exposent ces détails natifs dans #strong[results.cases(k).diagnostics];. La structure diagnostics contient #strong[kind];, #strong[index];, #strong[metadata];, #strong[job\_id];, #strong[pid];, #strong[timeout];, #strong[reason];, #strong[executable]; et #strong[process\_arguments];.

 Les options de sélection incluent #strong[Name];, #strong[Module];, #strong[File];, #strong[Kind];, #strong[Tags];, #strong[ExcludeTags];, #strong[Match]; et #strong[Exclude];.

 #strong[Kind]; accepte #strong[test];, #strong[bug];, #strong[bench];, #strong[all\_tests]; et #strong[all];.

 Les options d'exécution incluent #strong[Workers];, #strong[Timeout];, #strong[StopOnFail];, #strong[Retry];, #strong[RetryOnlyOn];, #strong[Shuffle];, #strong[Seed];, #strong[ShardIndex]; et #strong[ShardCount];.

 La réutilisation de processus est explicite. Les fichiers de test et de bench sans tag #strong[\<--REUSE PROCESS--\>]; sont exécutés dans des processus enfants séparés. Les fichiers tagués peuvent réutiliser le même processus enfant quand leur mode et leurs ressources le permettent.

 Le superviseur natif planifie les fichiers avec une file dynamique pondérée. Utilisez #strong[\<--WEIGHT N--\>]; pour définir un poids de planification positif.

 #strong[nelson.unittest.tuneWeights]; peut calculer puis appliquer explicitement ces poids versionnés dans les sources depuis un TestRunResult. Cette fonction n'utilise pas de cache de durées et simule les changements par défaut.

 #strong[nelson.unittest.tuneReuse]; peut auditer les tags de réutilisation existants ou proposer explicitement des ajouts. La fonction utilise des campagnes natives isolées et réutilisées avec des ordres déterministes, ne consulte aucun cache et simule les changements par défaut.

 Si un worker reutilisable tague crashe ou ne retourne aucun résultat, le runner relance une fois le fichier avec le chemin isole. Les timeouts sont rapportes directement.

 La découverte relit toujours les métadonnées et les tags courants. Les résultats sont affichés progressivement dans un ordre stable avec un temps d'exécution sur chaque ligne.

 #strong[LogDir]; écrit un fichier log JSON par cas de test normalise quand il est demandé.

 Les formats de rapport supportés sont #strong[console];, #strong[json];, #strong[junit];, #strong[tap]; et #strong[html];. JUnit produit du XML, TAP suit TAP13 et HTML produit un rapport autonome dans un fichier unique.

 Les rapports HTML incluent les cas les plus lents, un résumé par module, des tables de cas triables, des filtres rapides, des commandes de reproduction, les données JSON embarquées et un sidecar JSON à cote du fichier HTML.


== Exemple

``````matlab

suite = nelson.unittest.discover('string', 'Kind', 'all_tests');
suite = nelson.unittest.select(suite, 'Match', 'strfind');
plan = nelson.unittest.plan(suite, 'Workers', 1);
results = nelson.unittest.run(plan, 'Format', 'json', 'OutputFile', [tempdir(), 'tests.json']);
proposal = nelson.unittest.tuneWeights(results);
reuseProposal = nelson.unittest.tuneReuse('string');
nelson.unittest.report(results, 'Format', 'tap', 'OutputFile', [tempdir(), 'tests.tap']);
nelson.unittest.report(results, 'Format', 'html', 'OutputFile', [tempdir(), 'tests.html']);

``````


== Voir aussi

#nlink(<tests_manager:test_run>)[test\_run];, #nlink(<tests_manager:test_makeref>)[test\_makeref];, #nlink(<tests_manager:skip_testsuite>)[skip\_testsuite];, #nlink(<tests_manager:nelson_unittest_tuneWeights>)[nelson.unittest.tuneWeights];, #nlink(<tests_manager:nelson_unittest_tuneReuse>)[nelson.unittest.tuneReuse];.

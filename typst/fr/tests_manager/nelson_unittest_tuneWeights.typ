#import "nelson_help.typ": *

= nelson.unittest.tuneWeights <tests_manager:nelson_unittest_tuneWeights>

Calibrer les poids de planification avec les durées mesurées.

== Syntaxe

- #raw("proposal = nelson.unittest.tuneWeights(results)");
- #raw("proposal = nelson.unittest.tuneWeights(results, 'Apply', true)");
- #raw("[proposal, results] = nelson.unittest.tuneWeights(targets, Name, Value)");

== Argument d'entrée

/ results: TestRunResult retourné par nelson.unittest.run.
/ targets: nom de module, dossier, fichier, tableau de cellules de cibles, TestSuite ou TestPlan. Les cibles sont exécutées une fois pour mesurer leurs durées.
/ Apply: scalaire logique. La valeur par défaut est false. Avec true, les tags \<--WEIGHT N--\> sont ajoutés, modifiés ou supprimés dans les fichiers mesures.
/ MaxWeight: entier positif limitant les poids générés. La valeur par défaut est 64.
/ Name, Value: les autres options sont transmises à nelson.unittest.run quand des cibles sont fournies.

== Argument de sortie

/ proposal: structure WeightTuningResult contenant fichiers mesures, durées, anciens et nouveaux poids, actions et résume.
/ results: TestRunResult utilisé pour la calibration.

== Description

#strong[nelson.unittest.tuneWeights]; calcule des poids statiques de planification depuis les durées mesurées. Aucun cache de durées n'est créé ou consulte.

 Le comportement par défaut est une simulation. Les fichiers sources sont modifiés uniquement avec #strong[Apply]; égal à true.

 Seuls les tests réussis et les benches terminés sont éligibles. Les échecs, skips, timeouts, résultats manquants et fichiers supprimés sont ignorés.

 Les durées sont normalisées séparément pour chaque module et pour les catégories test et bench. La durée médiane correspond au poids 1. Les durées supérieures sont quantifiées en puissances de deux et limitées par #strong[MaxWeight];. Cette quantification évite les modifications dues a de petites variations.

 Le poids génère 1 est implicite : un tag de poids existant est supprimé. Les autres poids ajoutent ou remplacent un seul tag d'en-tête tout en conservant le style de fin de ligne.

 Fournir des cibles les exécute une fois avant de produire la proposition. Ce run de calibration prépare les exécutions suivantes ; l'utiliser comme prepass obligatoire executerait les mêmes tests deux fois.

 Si les tags de réutilisation sont aussi calibrés, les appliquer d'abord. La calibration des poids doit utiliser un nouveau run effectue avec la configuration finale de réutilisation des processus.


== Exemples

Vérifier puis appliquer une proposition issue d'un run existant.

``````matlab

results = nelson.unittest.run({'interpreter', 'statistics'});
proposal = nelson.unittest.tuneWeights(results);
proposal = nelson.unittest.tuneWeights(results, 'Apply', true);

``````

Calibrer les poids des tests d'un module, vérifier la proposition, puis appliquer les mêmes mesures sans nouveau run.

``````matlab

[proposal, results] = nelson.unittest.tuneWeights('interpreter', ...
  'Kind', 'test', 'Workers', 16);
proposal.summary
proposal.cases

applied = nelson.unittest.tuneWeights(results, 'Apply', true);

``````


== Voir aussi

#nlink(<tests_manager:nelson_unittest_run>)[nelson.unittest.run];, #nlink(<tests_manager:nelson_unittest_plan>)[nelson.unittest.plan];, #nlink(<tests_manager:nelson_unittest_tuneReuse>)[nelson.unittest.tuneReuse];.

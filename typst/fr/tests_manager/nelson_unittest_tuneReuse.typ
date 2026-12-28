#import "nelson_help.typ": *

= nelson.unittest.tuneReuse <tests_manager:nelson_unittest_tuneReuse>

Calibrer la réutilisation explicite des processus pour les tests et les benches.

== Syntaxe

- #raw("proposal = nelson.unittest.tuneReuse(targets)");
- #raw("proposal = nelson.unittest.tuneReuse(targets, 'AllowAdd', true)");
- #raw("[proposal, calibration] = nelson.unittest.tuneReuse(targets, Name, Value)");

== Argument d'entrée

/ targets: nom de module, dossier, fichier, tableau de cellules de cibles, TestSuite ou TestPlan.
/ Apply: scalaire logique. La valeur par défaut est false. Avec true, les ajouts et suppressions proposes du tag \<--REUSE PROCESS--\> sont appliqués.
/ AllowAdd: scalaire logique. La valeur par défaut est false. Avec false, seuls les fichiers déjà tagués sont calibrés. Utiliser true pour autoriser des propositions sur les fichiers éligibles non tagués.
/ Trials: entier positif indiquant le nombre de campagnes en processus réutilise. La valeur par défaut est 3.
/ MinGain: gain minimal du temps d'exécution du module exige pour les ajouts, entre -1 et 1. La valeur par défaut est 0.10. Utiliser -1 pour certifier la sûreté sans exiger de gain.
/ Name, Value: les options de sélection Name, Module, File, Kind, Tags, ExcludeTags, Match, Exclude et l'option d'exécution Timeout sont acceptées.

== Argument de sortie

/ proposal: structure ReuseTuningResult contenant preuves, temps, actions et résume.
/ calibration: structure ReuseCalibration contenant le résultat isole et les résultats reutilises.

== Description

#strong[nelson.unittest.tuneReuse]; valide la réutilisation explicite avec de vraies exécutions. La fonction ne déduit pas la sûreté en analysant le texte source et ne crée ni ne consulte de cache.

 La calibration utilise toujours un worker natif et désactive les retries. La référence isolée et chaque essai réutilise exécutent deux fois la même charge. Les essais reutilises suivent des ordres déterministes normal, inverse et rotatif afin de détecter les contaminations entre fichiers et entre répétitions.

 Les campagnes réutilisées emploient le protocole worker et le reset de production. Un fichier est certifie uniquement si les exécutions isolées réussissent et si chaque exécution réutilisée retourne un payload worker réussi, sans fallback ni résultat manquant.

 Si un fichier déjà tague réussit en isolation mais échoue en réutilisation, la suppression du tag est proposée. Un fichier non tague reçoit une proposition d'ajout uniquement avec #strong[AllowAdd]; a true, une calibration réussie et un gain de module au moins égal à #strong[MinGain];. Un échec isole ne modifie rien.

 Les cas GUI, ADV-CLI, MPI, séquentiels, IPC, file-watcher, audio, langue imposée et environnements externes sont exclus car ils ne sont pas éligibles au worker CLI reutilisable.

 Le comportement par défaut est une simulation. #strong[Apply]; doit être true pour modifier les sources. L'ajout et la suppression dans l'en-tête conservent le BOM UTF-8 et le style des fins de ligne.

 Cette commande de maintenance explicite n'est pas un prepass obligatoire. Elle exécute davantage de travail qu'un run normal et sert à calibrer périodiquement les tags avant les runs CI habituels.

 Pour maintenir les tags de réutilisation et de poids, calibrer et appliquer d'abord les tags de réutilisation. Mesurer ensuite de nouvelles durées avec #strong[nelson.unittest.tuneWeights]; afin que les poids décrivent la configuration d'exécution obtenue.


== Exemples

Auditer les tags existants sans modifier les fichiers.

``````matlab

proposal = nelson.unittest.tuneReuse({'interpreter', 'statistics'});

``````

Calibrer les tests d'un module, vérifier la proposition, puis recalibrer et appliquer les changements acceptés.

``````matlab

[proposal, calibration] = nelson.unittest.tuneReuse('interpreter', ...
  'Kind', 'test', 'Trials', 3, 'MinGain', 0.10, 'AllowAdd', true);
proposal.summary
proposal.cases

applied = nelson.unittest.tuneReuse('interpreter', ...
  'Kind', 'test', 'Trials', 3, 'MinGain', 0.10, ...
  'AllowAdd', true, 'Apply', true);

``````


== Voir aussi

#nlink(<tests_manager:nelson_unittest_run>)[nelson.unittest.run];, #nlink(<tests_manager:nelson_unittest_tuneWeights>)[nelson.unittest.tuneWeights];, #nlink(<tests_manager:nelson_unittest_discover>)[nelson.unittest.discover];.

# nelson.unittest.plan

Créer un plan d'exécution pour une suite de tests.

## 📝 Syntaxe

- plan = nelson.unittest.plan(suite)
- plan = nelson.unittest.plan(suite, Name, Value)

## 📥 Argument d'entrée

- suite - TestSuite retournée par nelson.unittest.discover ou nelson.unittest.select, ou cibles acceptées par nelson.unittest.discover (nom de module, fichier, dossier ou tableau de cellules de ceux-ci).
- Name, Value - options de planification : Workers, ShardIndex, ShardCount, Shuffle, Seed et options de ressources.

## 📤 Argument de sortie

- plan - structure TestPlan contenant cases, workers, shard, order et groupes de ressources.

## 📄 Description


<b>nelson.unittest.plan</b> prépare les cas sélectionnés pour l'exécution. 

Les benchs et les tests qui exigent une exécution séquentielle sont séparés des tests parallelisables.

## 💡 Exemple



```matlab

plan = nelson.unittest.plan(suite, 'Workers', 4, 'ShardIndex', 1, 'ShardCount', 2);

```


## 🔗 Voir aussi

[nelson.unittest.select](../tests_manager/nelson_unittest_select.md), [nelson.unittest.run](../tests_manager/nelson_unittest_run.md).
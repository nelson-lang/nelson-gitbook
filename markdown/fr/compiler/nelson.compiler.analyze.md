# nelson.compiler.analyze

Examiner les dépendances sans produire d'exécutable.

## 📝 Syntaxe

- plan = nelson.compiler.analyze(options)
- nelson.compiler.analyze(options)

## 📥 Argument d'entrée

- options - Un objet scalaire nelson.compiler.BuildOptions.

## 📤 Argument de sortie

- plan - Structure scalaire décrivant dépendances résolues, diagnostics et besoins du runtime.

## 📄 Description


Cette fonction est équivalente à <b>ncc(options, '--explain-link')</b>. Elle lit les sources, les ressources incluses et le catalogue des fonctions chargées. Elle n'exécute pas le point d'entrée, ne crée pas le dossier de sortie, ne construit pas d'exécutable et ne copie pas de runtime. 

<b>plan.complete</b> indique si l'analyse s'est terminée sans dépendance non résolue. Examiner les diagnostics lorsque cette valeur est false. Un plan statique complet ne prouve pas que tous les appels dynamiques et chemins de ressources possibles sont couverts. 

<b>plan.runtime</b> décrit les besoins du runtime ; <b>plan.runtime.modules</b> liste les modules sélectionnés. plan.noConsole et plan.executableVersion refletent la configuration du lanceur. Les autres champs décrivent les fonctions et ressources résolues, les exclusions et les raisons d'inclusion. 

Utiliser AdditionalFiles pour les chemins calculés dynamiquement et examiner les diagnostics avant construction. L'analyse reflète les fichiers et l'environnement courants. Elle ne fige pas les entrées : build effectue une nouvelle analyse. 

Sans sortie, le plan est affiché. Avec une sortie, la structure peut être examinée ou convertie avec jsonencode. Le rapport peut contenir des chemins absolus de la machine de construction.

## 💡 Exemple

Examiner une configuration

```matlab
options = ncc('options', 'app_entry.m', 'RuntimeMode', 'installed');
plan = nelson.compiler.analyze(options);
disp(plan.complete);
disp(plan.runtime.modules);
```


## 🔗 Voir aussi

[ncc](../modules_manager/ncc.md), [nelson.compiler.BuildOptions](../compiler/nelson.compiler.BuildOptions.md), [nelson.compiler.build](../compiler/nelson.compiler.build.md), [compiler_standalone_tutorial](../compiler/compiler_standalone_tutorial.md).
<!--
## 👤 Auteur

Allan CORNET
-->

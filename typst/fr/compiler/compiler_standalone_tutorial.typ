#import "nelson_help.typ": *

= compiler\_standalone\_tutorial <compiler:compiler_standalone_tutorial>

Tutoriel : distribuer une application avec plusieurs sources et des données.

== Syntaxe

- #raw("ncc('options', AppFile, Name, Value, ...)");
- #raw("result = ncc(options)");

== Description

Ce tutoriel utilise les interfaces disponibles ncc et nelson.compiler. Le module optionnel compiler et ses lanceurs précompilés doivent être installés. Aucun compilateur C++ n'est requis. Exécuter les quatre exemples suivants dans l'ordre, dans la même session Nelson.

 L'exemple fourni contient trois fichiers dans #strong[modules\/compiler\/examples\/standalone]; : #strong[app\_entry.m]; accepte un argument de ligne de commande, le convertit explicitement avec str2double, lit factor.txt et appelle #strong[helper\_value.m];. La fonction auxiliaire multiplié par deux et factor.txt contient trois. L'entrée 5 produit donc #strong[TUTORIAL\_RESULT\=30];.

 Le premier exemple prépare une copie de travail privée. Le second inclut explicitement factor.txt car son chemin est calculé relativement a mfilename('fullpath'). L'analyse statique sélectionne la fonction auxiliaire. L'exécutable contient le bytecode applicatif (.nbc) et la ressource ; les fichiers .m d'origine ne sont plus nécessaires à l'exécution.

 La construction installed produit un exécutable sans dossier runtime. Le troisième exemple sélectionne l'installation Nelson courante compatible avec NELSONC\_RUNTIME\_ROOT, exécute l'application puis restaure la variable d'environnement. L'architecture et l'empreinte du moteur doivent correspondre ; le numéro de version seul ne suffit pas.

 Le quatrième exemple modifie une copie des options pour utiliser bundled. Distribuer les deux chemins de bundledResult.Files : l'exécutable et le dossier .runtime voisin, en conservant leurs noms. C'est une distribution applicative portable, pas un installateur. Conserver les notices de licence du runtime.

 Examiner plan.runtime.modules et result.RuntimePlan pour comprendre la taille. Le mode bundled copie les dépendances sélectionnées. Les graphiques et les appels dynamiques insuffisamment résolus peuvent nécessiter davantage de modules. Retirer des dépendances sans analyse peut casser l'application déployée.

 Pour une application Windows sans console, définir #strong[NoConsole\=true]; et choisir un nouveau OutputDir ou ExecutableName. Utiliser #strong[Mode\='gui']; pour les graphiques ; NoConsole et le support graphique sont indépendants. Les callbacks des figures et uicontrol restent pris en charge par la boucle d'événements tant que les fenêtres applicatives existent.

 Construire sur chaque plateforme cible : Windows produit un .exe ; les autres plateformes prises en charge utilisent leur format exécutable natif. Le packaging utilise le moteur habituel et ne garantit ni accélération des calculs ni temps de premier lancement particulier.

 Utiliser isdeployed pour distinguer l'exécution déployée. ctfroot est un dossier d'extraction temporaire, supprime après l'arrêt normal. Conserver les résultats persistants ailleurs. Le tutoriel garde le dossier work disponible pour inspection ; ne pas supprimer ni déplacer de fichiers d'installation sans rapport avec cet exemple.


== Exemples

1. Préparer l'exemple

``````matlab
ncc('--help');
work = tempname();
mkdir(work);
source = fullfile(work, 'source');
mkdir(source);
example = fullfile(modulepath('compiler'), 'examples', 'standalone');
for file = {'app_entry.m', 'helper_value.m', 'factor.txt'}
  copyfile(fullfile(example, file{1}), fullfile(source, file{1}));
end
``````

2. Analyser et construire avec un runtime installé

``````matlab
options = ncc('options', fullfile(source, 'app_entry.m'), ...
  'ExecutableName', 'application', 'ExecutableVersion', '2.0', ...
  'OutputDir', fullfile(work, 'installed'), 'RuntimeMode', 'installed', ...
  'AdditionalFiles', fullfile(source, 'factor.txt'));
plan = nelson.compiler.analyze(options);
disp(plan.runtime.modules);
result = ncc(options);
disp(result.Files);
``````

3. Exécuter l'application avec le runtime installé

``````matlab
previousRuntime = getenv('NELSONC_RUNTIME_ROOT');
restoreRuntime = onCleanup(@() setenv('NELSONC_RUNTIME_ROOT', previousRuntime));
setenv('NELSONC_RUNTIME_ROOT', nelsonroot());
[status, output] = system(['"', result.Executable, '" 5'], 60);
clear restoreRuntime;
if status ~= 0
  error(output);
end
disp(output);
``````

4. Construire et exécuter avec un runtime distribué

``````matlab
bundledOptions = options;
bundledOptions.RuntimeMode = 'bundled';
bundledOptions.OutputDir = fullfile(work, 'bundled');
bundledResult = ncc(bundledOptions);
disp(bundledResult.Files);
[status, output] = system(['"', bundledResult.Executable, '" 5'], 60);
if status ~= 0
  error(output);
end
disp(output);
``````


== Voir aussi

#nlink(<modules_manager:ncc>)[ncc];, #nlink(<compiler:nelson.compiler.BuildOptions>)[nelson.compiler.BuildOptions];, #nlink(<compiler:nelson.compiler.BuildResult>)[nelson.compiler.BuildResult];, #nlink(<compiler:nelson.compiler.build>)[nelson.compiler.build];, #nlink(<compiler:nelson.compiler.analyze>)[nelson.compiler.analyze];, #nlink(<interpreter:isdeployed>)[isdeployed];, #nlink(<interpreter:ctfroot>)[ctfroot];.

// Auteur: Allan CORNET

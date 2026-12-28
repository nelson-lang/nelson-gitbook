#import "nelson_help.typ": *

= compiler\_build\_tutorial <compiler:compiler_build_tutorial>

Tutoriel : construire des applications avec et sans console.

== Syntaxe

- #raw("result = compiler.build.standaloneApplication(options)");
- #raw("result = compiler.build.standaloneWindowsApplication(options)");

== Description

Exécuter les trois blocs dans l'ordre, dans la même session. Cet exemple construit une application a plusieurs fonctions et embarque son fichier factor.txt. Chaque exécutable affiche TUTORIAL\_RESULT\=30 pour l'entrée 5.

 L'application avec console est native a la plateforme courante. Sous Windows, la seconde construction crée un exécutable distinct du sous-système Windows, sans demander de services graphiques pour cet exemple numérique.

 Chaque dossier de sortie contient un exécutable, readme.txt et le rapport de construction buildresult.json, pas de runtime ni d'installateur. Results.Files contient l'exécutable et readme.txt, ainsi que le .nca pour la variante externe. Distribuer ce dernier à cote de son exécutable, avec le même nom de base. Le dernier bloc choisit l'installation Nelson courante comme runtime compatible. Sur une autre machine, installer un runtime compatible et définir NELSONC\_RUNTIME\_ROOT vers sa racine.

 RuntimeDependencies.Required est l'inventaire capture des fichiers runtime ; le consulter ne les copie pas. Le code applicatif retenu et factor.txt sont déjà dans l'exécutable ou son archive externe : le dossier source copie n'est pas requis à l'exécution.

 Les effets des options restantes restent à implémenter. Les installateurs Windows d'applications et de runtime minimal partage sont décrits dans compiler\_installer\_tutorial et compiler\_runtime\_tutorial. Le mode ncc avec runtime adjacent est décrit dans compiler\_standalone\_tutorial.

 TreatInputsAsNumeric transmet l'entrée 5 comme un double a app\_entry. L'exemple fourni accepte aussi le texte lorsque l'option est false. Une entrée numérique invalide donne NaN ; les applications doivent valider leurs entrées avant le calcul.

 SupportPackages filtre les dépendances nmm installées ; cet exemple utilise none car ses sources ne requièrent aucun paquet externe.


== Exemples

1. Préparer les fichiers source

``````matlab
ncc('--help');
work = tempname();
mkdir(work);
source = fullfile(work, 'source');
mkdir(source);
example = fullfile(modulepath('compiler'), 'examples', 'standalone');
for name = {'app_entry.m', 'helper_value.m', 'factor.txt', 'app_icon.png'}
  copyfile(fullfile(example, name{1}), source);
end
``````

2. Construire et inspecter les résultats

``````matlab
options = compiler.build.StandaloneApplicationOptions(fullfile(source, 'app_entry.m'), ...
  'AdditionalFiles', fullfile(source, 'factor.txt'), ...
  'RuntimeLogFile', 'application.log', ...
  'TreatInputsAsNumeric', true, ...
  'SupportPackages', 'none', ...
  'OutputDir', fullfile(work, 'console'));
if ispc()
  options.ExecutableIcon = fullfile(source, 'app_icon.png');
end
result = compiler.build.standaloneApplication(options);
disp(result.Files);
disp(height(result.RuntimeDependencies.Required));
reportPath = fullfile(result.Options.OutputDir, 'buildresult.json');
report = jsondecode(fileread(reportPath));
disp(report.applicationName);
options.EmbedArchive = false;
options.OutputDir = fullfile(work, 'external');
external = compiler.build.standaloneApplication(options);
disp(external.Files);
options.EmbedArchive = true;
windowed = [];
if ispc()
  options.OutputDir = fullfile(work, 'windowed');
  windowed = compiler.build.standaloneWindowsApplication(options);
end
``````

3. Exécuter avec un runtime installé

``````matlab
previousRuntime = getenv('NELSONC_RUNTIME_ROOT');
restoreRuntime = onCleanup(@() setenv('NELSONC_RUNTIME_ROOT', previousRuntime));
setenv('NELSONC_RUNTIME_ROOT', nelsonroot());
applications = {result, external};
if ispc()
  applications{end + 1} = windowed;
end
for k = 1:numel(applications)
  executable = applications{k}.Files{1};
  [status, output] = system(['"', executable, '" 5'], 60);
  if status ~= 0
    error(output);
  end
  disp(output);
  logText = fileread(fullfile(applications{k}.Options.OutputDir, 'application.log'));
  asserts.istrue(contains(logText, 'TUTORIAL_RESULT=30'));
  disp(logText);
end
clear restoreRuntime;
``````


== Voir aussi

#nlink(<compiler:compiler.build.StandaloneApplicationOptions>)[compiler.build.StandaloneApplicationOptions];, #nlink(<compiler:compiler.build.Results>)[compiler.build.Results];, #nlink(<compiler:compiler.runtime.Dependencies>)[compiler.runtime.Dependencies];, #nlink(<compiler:compiler_standalone_tutorial>)[compiler\_standalone\_tutorial];.

// Auteur: Allan CORNET

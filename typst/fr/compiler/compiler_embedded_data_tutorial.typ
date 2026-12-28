#import "nelson_help.typ": *

= compiler\_embedded\_data\_tutorial <compiler:compiler_embedded_data_tutorial>

Tutoriel : embarquer des données NH5 et MAT dans un exécutable.

== Syntaxe

- #raw("options = ncc('options', entry, 'AdditionalFiles', files)");
- #raw("result = ncc(options)");

== Description

Les fichiers .nh5 et .mat peuvent être embarqués comme ressources binaires dans l'exécutable. Ils sont copiés sans modification dans l'archive applicative, sans conversion en bytecode et sans fichier de données sépare à cote de l'exécutable. Le runtime les extrait dans le dossier privé ctfroot avant leur lecture par l'application.

 Utiliser AdditionalFiles ou l'option nelsonc -a pour une inclusion explicite. AutoDetectDataFiles reconnait aussi les noms de fichiers littéraux passés à load, loadnh5 et loadmat. Les noms calculés, notamment avec fullfile, nécessitent une inclusion explicite. Désactiver la détection automatique ne retire pas les ressources explicitement incluses.

 La même option AdditionalFiles est disponible avec compiler.build.standaloneApplication et compiler.build.standaloneWindowsApplication. Les deux embarquent les données dans l'exécutable ; choisir un runtime déjà installé ne laisse pas les données applicatives à l'extérieur de l'exécutable.

 Pour un appel littéral load('mesures') ou load mesures sans extension, la détection automatique cherche d'abord le nom exact, puis mesures.nh5, puis mesures.mat dans chaque dossier de recherche applicatif. Une extension existante n'est pas remplacée. Cette règle appartient au load générique, pas a loadnh5, loadmat, fopen ou fileread. Preferer les noms explicites lorsque plusieurs formats coexistent.

 L'exemple crée un fichier .nh5 et un fichier .mat v7.3 contenant la même matrice, puis construit et exécute les deux modes de runtime. Exécuter les trois blocs dans l'ordre, dans la même session. Chaque exécution affiche EMBEDDED\_SUM\=10. Les fichiers d'origine ne sont pas requis sur la machine destinataire.

 Le point d'entrée fourni utilise fullfile(fileparts(mfilename('fullpath')), filename) pour ne pas dépendre du dossier courant du processus. Le load générique recherche aussi dans les chemins applicatifs et détecte le format. Les lecteurs explicites loadnh5 et loadmat prennent un chemin du système de fichiers.

 L'inclusion binaire et la sélection du runtime sont distinctes. loadnh5 requiert le module hdf5 ; loadmat requiert matio. Le load générique conserve les lecteurs natifs disponibles car le format est choisi à l'exécution. Une application sans chargement de données ne récupère pas ces modules du seul fait de cette fonctionnalité.

 Le lanceur actuel extrait les ressources applicatives à chaque lancement, sans cache d'extraction persistant. Les gros fichiers augmentent donc la taille de l'exécutable et les entrées\/sorties disque au démarrage. Le moteur de calcul numérique reste inchangé. Conserver les jeux de données très volumineux ou souvent modifiés à l'extérieur lorsque leur inclusion n'est pas nécessaire. Enregistrer les résultats hors de ctfroot : le dossier privé d'extraction est temporaire, pas un stockage persistant.

 Les lecteurs habituels conservent leur prise en charge des formats et types : .nh5, .mat v7 et .mat v7.3 sont vérifiés dans les tests de déploiement. Le packaging n'étend pas leurs types acceptés. Les objets sérialisés et les handles de fonctions peuvent nécessiter du code de classe ou de fonction impossible a déduire de l'extension ; inclure ce code explicitement avec AdditionalFiles ou une directive de dépendance de fonction.

 Les données embarquées ne sont pas chiffrées. Les contrôles SHA256 détectent les changements des octets d'entrée ; ce ne sont ni une protection de confidentialité ni une signature d'éditeur. Des données plus volumineuses augmentent la taille de l'exécutable et le travail d'extraction au démarrage. Aucun contrôle supplémentaire n'est ajouté à l'exécution numérique ou aux appels individuels de load.

 Ne pas enregistrer de modifications persistantes sous ctfroot : ce dossier d'extraction est supprimé après l'arrêt normal. Enregistrer les résultats dans un chemin externe choisi par l'utilisateur. Distribuer result.Executable seul avec un runtime installé compatible, ou les deux entrées de bundled.Files pour distribuer le runtime sélectionne.


== Exemples

1. Créer la source et les données

``````matlab
ncc('--help');
work = tempname();
mkdir(work);
source = fullfile(work, 'source');
mkdir(source);
example = fullfile(modulepath('compiler'), 'examples', 'embedded_data');
copyfile(fullfile(example, 'embedded_data_entry.m'), source);
A = [1, 2; 3, 4];
savenh5(fullfile(source, 'values.nh5'), 'A');
savemat(fullfile(source, 'values.mat'), '-v7.3', 'A');
``````

2. Embarquer explicitement les deux fichiers

``````matlab
options = ncc('options', fullfile(source, 'embedded_data_entry.m'), ...
  'AdditionalFiles', {fullfile(source, 'values.nh5'), fullfile(source, 'values.mat')}, ...
  'OutputDir', fullfile(work, 'installed'), 'RuntimeMode', 'installed');
result = ncc(options);
disp(result.Files);
``````

3. Exécuter les distributions installed et bundled

``````matlab
previousRuntime = getenv('NELSONC_RUNTIME_ROOT');
restoreRuntime = onCleanup(@() setenv('NELSONC_RUNTIME_ROOT', previousRuntime));
setenv('NELSONC_RUNTIME_ROOT', nelsonroot());
[status, output] = system(['"', result.Executable, '"'], 60);
if status ~= 0
  error(output);
end
disp(output);
options.RuntimeMode = 'bundled';
options.OutputDir = fullfile(work, 'bundled');
bundled = ncc(options);
[status, output] = system(['"', bundled.Executable, '"'], 60);
if status ~= 0
  error(output);
end
disp(output);
clear restoreRuntime;
``````


== Voir aussi

#nlink(<modules_manager:ncc>)[ncc];, #nlink(<compiler:compiler_standalone_tutorial>)[compiler\_standalone\_tutorial];, #nlink(<compiler:nelson.compiler.BuildOptions>)[nelson.compiler.BuildOptions];, #nlink(<hdf5:loadnh5>)[loadnh5];, #nlink(<matio:loadmat>)[loadmat];, #nlink(<interpreter:ctfroot>)[ctfroot];.

// Auteur: Allan CORNET

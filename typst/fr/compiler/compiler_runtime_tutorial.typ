#import "nelson_help.typ": *

= compiler\_runtime\_tutorial <compiler:compiler_runtime_tutorial>

Tutoriel : un runtime pour plusieurs applications.

== Syntaxe

- #raw("compiler.runtime.customInstaller(name, [first, second], 'RuntimeDelivery', 'installer')");

== Description

Exécuter ces trois blocs dans l'ordre sous Windows, avec Inno Setup 6 sur la machine de construction. L'installateur produit contient le runtime requis par les deux applications, mais pas les applications. Distribuer séparément leurs Results.Files.

 Cet exemple installe dans un répertoire temporaire privé avec \/PORTABLE\=1 et le sélectionne explicitement par NELSONC\_RUNTIME\_ROOT. Une installation normale enregistrée est découverte automatiquement par les lanceurs actuels. Le desinstalleur local dans target retire le runtime partage et conserve les exécutables des applications.

 Le bloc 3 utilise les arguments non interactifs du runtime. Pour employer un fichier de réponses, écrire agreeToLicense\=yes, destinationFolder\=la cible absolue et outputFile\=un nouveau journal sur des lignes séparées, puis appeler l'installateur avec -inputfile suivi du chemin du fichier. Conserver \/CURRENTUSER \/PORTABLE\=1 pour cet exemple isole ; omettre \/PORTABLE\=1 pour enregistrer un runtime partagé.

 Si le processus d'installation est interrompu, relancer la commande d'installation du bloc 3 avec le même installateur et la même cible. Ne pas supprimer .nelson-runtime-update. L'installateur vérifie son journal de reprise et termine l'installation avant le lancement des applications. Un autre paquet est refusé tant qu'une mise à jour incomplète subsiste. Les fichiers modifiés ou données de reprise altérées exigent une inspection, pas un remplacement force ; voir compiler.runtime.customInstaller pour les limites et répertoires de reprise conservés.


== Exemples

1. Construire deux applications

``````matlab
ncc('--help');
work = tempname();
mkdir(work);
entryA = fullfile(work, 'shared_one.m');
entryB = fullfile(work, 'shared_two.m');
filewrite(entryA, 'function shared_one(); disp(''SHARED_ONE_OK''); end');
filewrite(entryB, 'function shared_two(); disp(sin(0)); disp(''SHARED_TWO_OK''); end');
first = compiler.build.standaloneApplication(entryA, 'OutputDir', fullfile(work, 'one'));
second = compiler.build.standaloneApplication(entryB, 'OutputDir', fullfile(work, 'two'));
``````

2. Regrouper leur runtime partagé

``````matlab
compiler.runtime.customInstaller('SharedRuntime', [first, second], ...
  'RuntimeDelivery', 'installer', 'OptionalDependencies', 'none', ...
  'OutputDir', fullfile(work, 'installer'));
installer = fullfile(work, 'installer', 'SharedRuntime.exe');
``````

3. Installer et exécuter les applications

``````matlab
target = fullfile(work, 'runtime');
[status, output] = system(['"', installer, ...
  '" -agreeToLicense yes -destinationFolder "', target, '" /CURRENTUSER /PORTABLE=1'], 90);
asserts.istrue(status == 0, output);
previous = getenv('NELSONC_RUNTIME_ROOT');
restore = onCleanup(@() setenv('NELSONC_RUNTIME_ROOT', previous));
setenv('NELSONC_RUNTIME_ROOT', target);
[status, output] = system(['"', first.Files{1}, '"'], 60);
asserts.istrue(status == 0 && contains(output, 'SHARED_ONE_OK'), output);
disp(output);
[status, output] = system(['"', second.Files{1}, '"'], 60);
asserts.istrue(status == 0 && contains(output, 'SHARED_TWO_OK'), output);
disp(output);
clear restore;
``````


== Voir aussi

#nlink(<compiler:compiler.runtime.customInstaller>)[compiler.runtime.customInstaller];, #nlink(<compiler:compiler_installer_tutorial>)[compiler\_installer\_tutorial];.

// Auteur: Allan CORNET

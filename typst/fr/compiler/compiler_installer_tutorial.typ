#import "nelson_help.typ": *

= compiler\_installer\_tutorial <compiler:compiler_installer_tutorial>

Construire, installer et exécuter une application Windows.

== Syntaxe

- #raw("compiler.package.installer(result, 'Options', options)");

== Description

Ce tutoriel requiert Windows et Inno Setup 6 sur la machine de construction. Exécuter les trois blocs dans la même session. Ils utilisent uniquement un dossier temporaire, sans enregistrement de desinstallation ni raccourci global.

 Le premier bloc construit l'application ; le deuxième crée un installateur hors ligne avec son runtime minimal ; le troisième installe et exécute l'application sans utiliser un runtime externe. La sortie attendue est INSTALLER\_TUTORIAL\_OK. Reconstruire les applications avec les lanceurs actuels pour utiliser la découverte du runtime adjacent.

 Pour une distribution normale, transmettre le fichier .exe génère et lancer l'installateur interactivement. Ne pas utiliser \/PORTABLE\=1 pour enregistrer normalement l'application et son raccourci. L'installateur requiert une confirmation d'élévation par défaut ; \/CURRENTUSER permet une installation par utilisateur.

 RuntimeDelivery\='none' permet de livrer seulement l'application lorsqu'un runtime compatible est déjà disponible. RuntimeDelivery\='web' n'est pas encore disponible. Pour une archive ZIP de l'installateur, fixer PackageType\='zip'. AdditionalFiles au niveau de l'installateur installe des fichiers externes ; utiliser cette option au niveau du build pour les embarquer dans l'exécutable.

 Le dossier installe contient un desinstallateur unins\*.exe. La desinstallation retire les fichiers distribués, mais conserve les fichiers créés ensuite par l'utilisateur. La génération ne modifie pas l'exécutable construit ni le runtime Nelson source.

 Pour partager un runtime, utiliser le même installateur hors ligne avec -applicationFolder "C:\\Apps\\Hello" -runtimeFolder "C:\\NelsonRuntimes" \/CURRENTUSER, après -agreeToLicense yes. Ne pas utiliser \/PORTABLE\=1 ni -destinationFolder. Le runtime est enregistré sous C:\\NelsonRuntimes dans un sous-dossier nommé par l'empreinte du moteur. D'autres applications compatibles peuvent réutiliser ce parent et compléter son inventaire de dépendances. Désinstaller une ancienne installation privée avant de changer de mode ; le runtime partage survit a la suppression applicative et possède son propre unins\*.exe.

 Le dernier bloc utilise les arguments de déploiement non interactif et crée un nouveau journal. L'alternative -inputFile accepte un fichier UTF-8 commençant par agreeToLicense\=yes, puis applicationFolder\=chemin-absolu et outputFile\=nouveau-journal sur des lignes distinctes. desktopShortcut et startMenuShortcut peuvent être activés uniquement dans ce fichier ; leur valeur par défaut est false. \/PORTABLE\=1 désactive toujours les raccourcis globaux.

 Le deuxième bloc reconstruit aussi l'installateur dans un autre répertoire de sortie et compare son empreinte SHA-256. Avec des entrées inchangées et la même distribution Inno Setup, les deux installateurs non signes sont identiques octet par octet. Voir les conditions de reproductibilité dans #nlink(<compiler:compiler.package.installer>)[compiler.package.installer];.


== Exemples

Étape 1

``````matlab
ncc('--help');
work = tempname();
mkdir(work);
entry = fullfile(work, 'hello_install.m');
filewrite(entry, 'function hello_install(); disp(''INSTALLER_TUTORIAL_OK''); end');
result = compiler.build.standaloneApplication(entry, ...
  'OutputDir', fullfile(work, 'build'));
``````

Étape 2

``````matlab
options = compiler.package.InstallerOptions(result, ...
  'RuntimeDelivery', 'installer', 'OptionalDependencies', 'none', ...
  'OutputDir', fullfile(work, 'distribution'));
brand = fullfile(modulepath('compiler'), 'examples', 'standalone', 'app_icon.png');
options.InstallerIcon = brand;
options.InstallerLogo = brand;
options.AddRemoveProgramsIcon = brand;
compiler.package.installer(result, 'Options', options);
setup = fullfile(options.OutputDir, [options.InstallerName, '.exe']);
options.OutputDir = fullfile(work, 'distribution_repeat');
compiler.package.installer(result, 'Options', options);
repeatedSetup = fullfile(options.OutputDir, [options.InstallerName, '.exe']);
asserts.isequal(sha256(setup, '-file'), sha256(repeatedSetup, '-file'));
``````

Étape 3

``````matlab
target = fullfile(work, 'installed');
[status, output] = system(['"', setup, ...
  '" -agreeToLicense yes -applicationFolder "', target, ...
  '" -outputFile "', fullfile(work, 'installation.log'), '" /CURRENTUSER /PORTABLE=1'], 120);
if status ~= 0
  error(output);
end
oldRuntime = getenv('NELSONC_RUNTIME_ROOT');
restoreRuntime = onCleanup(@() setenv('NELSONC_RUNTIME_ROOT', oldRuntime));
setenv('NELSONC_RUNTIME_ROOT', '');
[status, output] = system(['"', fullfile(target, 'hello_install.exe'), '"'], 60);
clear restoreRuntime;
if status ~= 0
  error(output);
end
disp(output);
``````


== Voir aussi

#nlink(<compiler:compiler.package.installer>)[compiler.package.installer];, #nlink(<compiler:compiler.package.InstallerOptions>)[compiler.package.InstallerOptions];.

// Auteur: Allan CORNET

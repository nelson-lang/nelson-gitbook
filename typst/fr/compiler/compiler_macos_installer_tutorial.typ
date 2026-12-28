#import "nelson_help.typ": *

= compiler\_macos\_installer\_tutorial <compiler:compiler_macos_installer_tutorial>

Construire et empaqueter une application macOS native.

== Syntaxe

- #raw("compiler.package.installer(result, 'Options', options)");

== Description

Ce tutoriel s'exécute sous macOS avec les outils Apple en ligne de commande installés. Il construit une application graphique, crée un .pkg produit natif contenant son runtime minimal privé et vérifie le contenu du paquet. Exécuter les blocs dans une même session Nelson.

 Ouvrir le .pkg génère depuis Finder pour une installation normale. La cible par défaut est \/Applications\/MacGraphDemo et peut demander une autorisation administrateur. Pour un test automatise, choisir un DefaultInstallationDir absolu isole et appeler \/usr\/sbin\/installer avec une cible appropriée.

 L'application graphique installée est un bundle .app. Son runtime privé contient les dylib, bundles de frameworks, plugins Qt de plateforme, images et icônes ainsi que les ressources Nelson sélectionnés. L'application n'a besoin ni de ses sources .m ni du module compiler à l'exécution.

 Le paquet produit ici n'est pas signé. Les signatures ad hoc locales des binaires réécrits ne remplacent pas une signature Developer ID Application ou Developer ID Installer. Une distribution hors de la machine locale requiert le processus Apple de signature et notarisation adapté ; ce tutoriel ne revendique pas une validation Gatekeeper.

 Utiliser RuntimeDelivery\='none' lorsqu'un runtime compatible est installé séparément. compiler.runtime.customInstaller crée son .pkg de runtime partage natif. Le téléchargement web automatique est indisponible.


== Exemples

Construire l'application

``````matlab
ncc('--help');
previousUserPath = userpath();
restoreUserPath = onCleanup(@() userpath(previousUserPath));
userpath('clear');
work = fullfile(nelsonroot(), 'temp', 'compiler macOS tutorial');
if ~isfolder(work); mkdir(work); end
entry = fullfile(work, 'mac_graph_demo.m');
filewrite(entry,[ ...
'function mac_graph_demo()', newline(), ...
'f = figure(''Name'',''Packaged Nelson graph'',''NumberTitle'',''off'');', newline(), ...
'ax = axes(''Parent'',f); x = 0:0.1:2*pi;', newline(), ...
'line(''Parent'',ax,''XData'',x,''YData'',sin(x));', newline(), ...
'uicontrol(f,''Style'',''pushbutton'',''String'',''Close'',''Callback'',{@close_demo,f});', newline(), ...
'end', newline(), ...
'function close_demo(source,event,f); delete(f); end', newline()]);
result = compiler.build.standaloneApplication(entry, ...
  'OutputDir', fullfile(work, 'build'));
``````

Créer et inspecter le paquet

``````matlab
options = compiler.package.InstallerOptions(result, ...
  'ApplicationName', 'Mac Graph Demo', ...
  'InstallerName', 'Mac Graph Demo', ...
  'DefaultInstallationDir', '/Applications/MacGraphDemo', ...
  'RuntimeDelivery', 'installer', ...
  'OutputDir', fullfile(work, 'distribution'));
compiler.package.installer(result, 'Options', options);
package = fullfile(options.OutputDir, 'Mac Graph Demo.pkg');
[status, listing] = system(['/usr/sbin/pkgutil --payload-files "', package, '"']);
if status ~= 0 || ~contains(listing, '.app/Contents/MacOS')
  error('Le bundle applicatif macOS manque dans le paquet.');
end
disp(package);
``````

Créer le paquet du runtime partagé

``````matlab
compiler.runtime.customInstaller('Mac Graph Runtime', result, ...
  'RuntimeDelivery', 'installer', ...
  'OutputDir', fullfile(work, 'runtime distribution'));
runtimePackage = fullfile(work, 'runtime distribution', 'Mac Graph Runtime.pkg');
asserts.istrue(isfile(runtimePackage));
``````


== Voir aussi

#nlink(<compiler:compiler.build.standaloneApplication>)[compiler.build.standaloneApplication];, #nlink(<compiler:compiler.package.installer>)[compiler.package.installer];, #nlink(<compiler:compiler.runtime.customInstaller>)[compiler.runtime.customInstaller];.

// Auteur: Allan CORNET

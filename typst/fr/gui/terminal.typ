#import "nelson_help.typ": *

= terminal <gui:terminal>

Terminal shell en mode GUI

== Syntaxe

- #raw("t = terminal()");
- #raw("t = terminal('Name', 'Build')");
- #raw("t = terminal('WindowStyle', 'normal')");
- #raw("t = terminal('Shell', 'powershell.exe')");
- #raw("t = terminal('Theme', 'dark')");
- #raw("t = terminal('StartupCommand', 'git status')");

== Argument d'entrée

/ Name: une chaîne : titre du terminal. Le titre par défaut est Terminal.
/ WindowStyle: une chaîne : docked crée un terminal ancre dans la fenêtre principale Nelson, et normal crée une fenêtre de terminal flottante. La valeur par défaut est docked.
/ Shell: une chaîne : exécutable shell a démarrer. Si la valeur est vide, Nelson utilise le shell par défaut de la plateforme : %COMSPEC% avec cmd.exe en secours sur Windows, et \$SHELL avec \/bin\/sh en secours sur Linux et macOS.
/ Theme: une chaîne : thème de couleurs du terminal. Les valeurs prises en charge sont auto, light et dark. La valeur par défaut est auto.
/ StartupCommand: une chaîne : commande envoyée au shell après son démarrage. La valeur par défaut est une chaîne vide.

== Argument de sortie

/ t: un objet handle de terminal.

== Description

#raw("terminal"); ouvre un processus shell dans la GUI Nelson et retourne un objet handle.

 L'objet terminal prend en charge les propriétés #raw("Name");, #raw("Shell");, #raw("Place");, #raw("WindowStyle");, #raw("Running");, #raw("ExitCode");, #raw("ProcessId"); et #raw("Theme");.

 Options du constructeur :

 

#table(
  columns: 4,
  [Option], [Valeurs], [Défaut], [Description], 
  [Name], [scalaire string ou vecteur de caractères], [Terminal], [Titre du terminal. Cette propriété peut être modifiée après la création.], 
  [WindowStyle], [docked, normal], [docked], [docked crée un terminal ancre dans la fenêtre principale Nelson. normal crée une fenêtre de terminal flottante.], 
  [Shell], [exécutable shell], [défaut de la plateforme], [Si la valeur est vide, Nelson utilise %COMSPEC% avec cmd.exe en secours sur Windows, et \$SHELL avec \/bin\/sh en secours sur Linux et macOS.], 
  [Thème], [auto, light, dark], [auto], [Thème de couleurs du terminal. Cette propriété peut être modifiée après la création.], 
  [StartupCommand], [scalaire string ou vecteur de caractères], [chaîne vide], [Commande envoyée au shell après son démarrage.], 
)
 Les propriétés #raw("Name"); et #raw("Theme"); peuvent être modifiées après la création. Les autres propriétés d'état du terminal sont en lecture seule.

 La propriété #raw("Place"); retourne #raw("nelson"); dans cette version.


== Exemples

``````matlab

terminal.closeAll();
t = terminal();
t.run('echo NELSON_TERMINAL_EXAMPLE');
pause(1);
txt = t.read()
t.Place
t.Shell
t.WindowStyle
t.Running
t.ProcessId
delete(t);

``````

``````matlab

terminal.closeAll();
dockedTerminal = terminal('Name', 'Docked terminal', ...
  'WindowStyle', 'docked');
floatingTerminal = terminal('Name', 'Floating terminal', ...
  'WindowStyle', 'normal');
dockedTerminal.WindowStyle
floatingTerminal.WindowStyle
delete(dockedTerminal);
delete(floatingTerminal);

``````

``````matlab

terminal.closeAll();
probe = terminal();
defaultShell = probe.Shell;
delete(probe);
t = terminal('Name', 'Build terminal', ...
  'WindowStyle', 'normal', ...
  'Shell', defaultShell, ...
  'Theme', 'dark', ...
  'StartupCommand', 'echo NELSON_TERMINAL_STARTUP');
pause(1);
t.Name = 'Renamed terminal';
t.Theme = 'light';
txt = t.read()
delete(t);

``````

``````matlab

terminal.closeAll();
t1 = terminal('Name', 'First terminal');
t2 = terminal('Name', 'Second terminal');
items = terminal.list()
terminal.version()
terminal.themes()
terminal.closeAll();

``````


== Voir aussi

#nlink(<gui:commandhistory>)[commandhistory];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

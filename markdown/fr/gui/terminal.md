# terminal

Terminal shell en mode GUI

## 📝 Syntaxe

- t = terminal()
- t = terminal('Name', 'Build')
- t = terminal('WindowStyle', 'normal')
- t = terminal('Shell', 'powershell.exe')
- t = terminal('Theme', 'dark')
- t = terminal('StartupCommand', 'git status')

## 📥 Argument d'entrée

- Name - une chaîne : titre du terminal. Le titre par défaut est Terminal.
- WindowStyle - une chaîne : docked crée un terminal ancre dans la fenêtre principale Nelson, et normal crée une fenêtre de terminal flottante. La valeur par défaut est docked.
- Shell - une chaîne : exécutable shell a démarrer. Si la valeur est vide, Nelson utilise le shell par défaut de la plateforme : %COMSPEC% avec cmd.exe en secours sur Windows, et $SHELL avec /bin/sh en secours sur Linux et macOS.
- Theme - une chaîne : thème de couleurs du terminal. Les valeurs prises en charge sont auto, light et dark. La valeur par défaut est auto.
- StartupCommand - une chaîne : commande envoyée au shell après son démarrage. La valeur par défaut est une chaîne vide.

## 📤 Argument de sortie

- t - un objet handle de terminal.

## 📄 Description


<code>terminal</code> ouvre un processus shell dans la GUI Nelson et retourne un objet handle. 

L'objet terminal prend en charge les propriétés <code>Name</code>, <code>Shell</code>, <code>Place</code>, <code>WindowStyle</code>, <code>Running</code>, <code>ExitCode</code>, <code>ProcessId</code> et <code>Theme</code>. 

Options du constructeur : 

| Option | Valeurs | Défaut | Description | 
| --- | --- | --- | --- | 
| Name | scalaire string ou vecteur de caractères | Terminal | Titre du terminal. Cette propriété peut être modifiée après la création. | 
| WindowStyle | docked, normal | docked | docked crée un terminal ancre dans la fenêtre principale Nelson. normal crée une fenêtre de terminal flottante. | 
| Shell | exécutable shell | défaut de la plateforme | Si la valeur est vide, Nelson utilise %COMSPEC% avec cmd.exe en secours sur Windows, et $SHELL avec /bin/sh en secours sur Linux et macOS. | 
| Thème | auto, light, dark | auto | Thème de couleurs du terminal. Cette propriété peut être modifiée après la création. | 
| StartupCommand | scalaire string ou vecteur de caractères | chaîne vide | Commande envoyée au shell après son démarrage. | 

 

Les propriétés <code>Name</code> et <code>Theme</code> peuvent être modifiées après la création. Les autres propriétés d'état du terminal sont en lecture seule. 

La propriété <code>Place</code> retourne <code>nelson</code> dans cette version.

## 💡 Exemples



```matlab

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

```


```matlab

terminal.closeAll();
dockedTerminal = terminal('Name', 'Docked terminal', ...
  'WindowStyle', 'docked');
floatingTerminal = terminal('Name', 'Floating terminal', ...
  'WindowStyle', 'normal');
dockedTerminal.WindowStyle
floatingTerminal.WindowStyle
delete(dockedTerminal);
delete(floatingTerminal);

```


```matlab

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

```


```matlab

terminal.closeAll();
t1 = terminal('Name', 'First terminal');
t2 = terminal('Name', 'Second terminal');
items = terminal.list()
terminal.version()
terminal.themes()
terminal.closeAll();

```


## 🔗 Voir aussi

[commandhistory](../gui/commandhistory.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

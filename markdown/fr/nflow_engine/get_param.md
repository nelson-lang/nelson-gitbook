# get\_param

Interroge un paramètre de modèle ou de bloc.

## 📝 Syntaxe

- value = get\_param(object, name)

## 📥 Argument d'entrée

- args - see the syntaxes above.

## 📤 Argument de sortie

- varargout - see the syntaxes above.

## 📄 Description


<b>get\_param</b> interroge un paramètre de modèle ou de bloc. 

Paramètres de modèle : <b>Name</b>, <b>StartTime</b>, <b>StopTime</b>, <b>SampleTime</b>, <b>Solver</b>, <b>SolverType</b>, <b>FixedStep</b>, <b>RelTol</b>, <b>AbsTol</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>InitialStep</b>, <b>ZeroCrossControl</b>, <b>AutoRoute</b>, <b>Locked</b>, <b>ScreenColor</b>, <b>Variables</b>, ainsi que <b>Dirty</b> en lecture seule (<b>'on'</b> lorsque le modèle a des modifications non enregistrées) et <b>FileName</b> en lecture seule (chemin complet du fichier depuis lequel le modèle a été chargé ou dans lequel il a été enregistré, <b>''</b> pour un modèle jamais enregistré). 

<b>Solver</b> renvoie le nom tel qu'il est enregistré (un nom du standard de fait comme <b>'ode15s'</b> reste tel qu'il est écrit). <b>SolverType</b> en est déduit : <b>'Fixed-step'</b> ou <b>'Variable-step'</b>, le type que le standard de fait donne à ce nom. <b>FixedStep</b> est le pas d'échantillonnage du modèle. <b>ZeroCrossControl</b> vaut <b>'UseLocalSettings'</b> quand le modèle ne le définit pas ; les autres paramètres du solveur valent <b>''</b> quand ils sont absents. Les noms acceptés, leurs substitutions et le sens de chaque paramètre sont décrits dans [set_param](../nflow_engine/set_param.md).

## 💡 Exemple



```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
get_param('demo', 'Solver')
get_param('demo', 'SolverType')
get_param('demo', 'FileName')
bdclose('demo');
```


## 🔗 Voir aussi

[new_system](../nflow_engine/new_system.md), [add_block](../nflow_engine/add_block.md), [add_line](../nflow_engine/add_line.md), [set_param](../nflow_engine/set_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Paramètre de modèle FileName. |
| 1.2.0   | Paramètres de modèle SolverType, FixedStep, MinStep, InitialStep et ZeroCrossControl. |

<!--
## 👤 Auteur

Allan CORNET
-->

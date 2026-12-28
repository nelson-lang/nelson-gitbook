# load\_system

Charge un modèle nflow depuis un fichier .nflow sans ouvrir l'éditeur.

## 📝 Syntaxe

- h = load\_system(fileOrName)

## 📥 Argument d'entrée

- args - see the syntaxes above.

## 📤 Argument de sortie

- varargout - see the syntaxes above.

## 📄 Description


<b>load\_system</b> charge un modèle nflow depuis un fichier .nflow sans ouvrir l'éditeur.

Un fichier d'un autre format dont l'extension a un importeur enregistré (voir <b>NFlow.registerImporter</b>), par exemple une archive <b>.ssp</b>, est d'abord converti en modèle <b>.nflow</b> dans un dossier de <b>tempdir()</b> ; ce modèle est chargé.

## 💡 Exemple



```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
```


## 🔗 Voir aussi

[new_system](../nflow_engine/new_system.md), [NFlow.registerImporter](../nflow_engine/NFlow.registerImporter.md), [add_block](../nflow_engine/add_block.md), [add_line](../nflow_engine/add_line.md), [set_param](../nflow_engine/set_param.md), [get_param](../nflow_engine/get_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | les fichiers d'autres formats passent par le registre d'importeurs (NFlow.registerImporter) |

<!--
## 👤 Auteur

Allan CORNET
-->

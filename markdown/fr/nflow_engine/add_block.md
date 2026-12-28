# add\_block

Ajoute un bloc à un modèle nflow depuis une source de bibliothèque.

## 📝 Syntaxe

- h = add\_block(source, destination)
- h = add\_block(source, destination, name, value, ...)
- h = add\_block(source, destination, 'MakeNameUnique', 'on')

## 📥 Argument d'entrée

- args - see the syntaxes above.

## 📤 Argument de sortie

- varargout - see the syntaxes above.

## 📄 Description


<b>add\_block</b> ajoute un bloc à un modèle nflow depuis une source de bibliothèque.

## 💡 Exemple



```matlab
new_system('demo');
add_block('nflow/source/Sin', 'demo/Sine');
add_block('nflow/math/Gain', 'demo/Gain', 'Gain', 2);
add_line('demo', 'Sine/1', 'Gain/1');
bdclose('demo');
```


## 🔗 Voir aussi

[nflow_build_model](../nflow_engine/nflow_build_model.md), [nflow_model_format](../nflow_engine/nflow_model_format.md), [new_system](../nflow_engine/new_system.md), [add_line](../nflow_engine/add_line.md), [set_param](../nflow_engine/set_param.md), [get_param](../nflow_engine/get_param.md), [save_system](../nflow_engine/save_system.md), [close_system](../nflow_engine/close_system.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

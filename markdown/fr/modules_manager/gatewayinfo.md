# gatewayinfo

Retourne des informations sur une gateway.

## 📝 Syntaxe

- [gateway\_name, builtin\_list] = gatewayinfo(dyn\_lib\_path)
- [gateway\_name, builtin\_list, state] = gatewayinfo(dyn\_lib\_path)

## 📥 Argument d'entrée

- dyn\_lib\_path - chaîne : chemin d'une bibliothèque dynamique préparée pour Nelson.

## 📤 Argument de sortie

- gateway\_name - chaîne : nom de la gateway
- builtin\_list - cellule de chaînes : liste des builtin présents dans cette gateway
- state - chaîne : état courant de la gateway, <b>loaded</b>, <b>lazy</b> ou <b>not\_loaded</b>

## 📄 Description


<b>[gateway\_name, builtin\_list] = gatewayinfo(dyn\_lib\_path)</b> récupère des informations sur une gateway. 

La bibliothèque dynamique doit fournir un point d'entrée C nomme <b>GetGatewayDescriptor</b>. 

La troisième sortie optionnelle indique si la gateway est chargée, enregistrée en lazy-loading ou non enregistrée. 

Les métadonnées de descriptor peuvent être réutilisées depuis le cache unique <b>prefdir()/gateway\_cache.json</b>; l'entrée du cache est reconstruite automatiquement quand la bibliothèque dynamique est modifiée. 

Si le fichier n'existe pas, une erreur est levée.

## 💡 Exemple



```matlab
[gateway_name, builtin_list, state] = gatewayinfo(modulepath('time', 'builtin'))

```


## 🔗 Voir aussi

[addgateway](../modules_manager/addgateway.md), [removegateway](../modules_manager/removegateway.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

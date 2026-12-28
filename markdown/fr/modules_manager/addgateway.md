# addgateway

Ajoute dynamiquement des builtins au moment de l'exécution.

## 📝 Syntaxe

- addgateway(dyn\_lib\_path)
- addgateway(dyn\_lib\_path, mode)
- addgateway(dyn\_lib\_path, module\_name, mode)

## 📥 Argument d'entrée

- dyn\_lib\_path - chaîne : chemin d'une bibliothèque dynamique préparée pour Nelson.
- mode - chaîne : <b>auto</b> utilise le cache gateway et le lazy-loading quand c'est possible, <b>loaded</b> force le chargement immédiat.

## 📄 Description


<b>addgateway(dyn\_lib\_path)</b> ajoute dynamiquement des builtins au moment de l'exécution. 

La bibliothèque dynamique doit fournir <b>GetGatewayDescriptor</b> et <b>AddGateway</b>. 

Par défaut, le mode <b>auto</b> enregistre les builtins lazy depuis le cache quand c'est possible. Utiliser <b>loaded</b> force le chargement immédiat de la bibliothèque dynamique. 

Les descriptors de gateway sont stockés dans un cache unique, <b>prefdir()/gateway\_cache.json</b>. Nelson reconstruit automatiquement l'entrée du cache quand la bibliothèque dynamique est modifiée. 

Définir <b>NELSON\_GATEWAY\_TRACE=1</b> affiche les décisions de cache et de chargement des gateways. Définir <b>NELSON\_GATEWAY\_FORCE\_LOADED=1</b> force le chargement immédiat de toutes les gateways. 

Si la gateway est déjà chargée, aucune erreur ni avertissement ne sera levé.

## 💡 Exemple

Ajouter la gateway pour le module time :

```matlab
addgateway(modulepath('time', 'builtin'), 'loaded')
```


## 🔗 Voir aussi

[removegateway](../modules_manager/removegateway.md), [gatewayinfo](../modules_manager/gatewayinfo.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

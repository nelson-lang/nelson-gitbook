# getwebmode

Renvoie le mode de lancement effectif de Nelson WebView.

## 📝 Syntaxe

- mode = getwebmode()

## 📤 Argument de sortie

- mode - <b>'webview'</b>, <b>'server'</b>, <b>'browser'</b> ou <b>'none'</b>.

## 📄 Description


<b>getwebmode()</b> indique comment le bureau Nelson WebView courant a effectivement été lancé. La fonction renvoie <b>'none'</b> en dehors d'un lancement web actif. 

En WebAssembly, la fonction renvoie <b>'browser'</b> dans un navigateur web et <b>'none'</b> lors d'un lancement en ligne de commande sous Node.js.

## 💡 Exemple



```matlab
getwebmode()
```


## 🔗 Voir aussi

[getnelsonmode](../engine/getnelsonmode.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

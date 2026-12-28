# uisetpref

Réinitialise les réponses enregistrées par les boîtes de dialogue uigetpref.

## 📝 Syntaxe

- uisetpref('clearall')
- s = uisetpref('clearall')

## 📥 Argument d'entrée

- 'clearall' - un vecteur de caractères ou une chaîne scalaire : la seule commande prise en charge (sans tenir compte de la casse).

## 📤 Argument de sortie

- s - une structure contenant toutes les préférences enregistrées après la réinitialisation, rangées par groupe comme pour getpref().

## 📄 Description


<b>uisetpref('clearall')</b> remet à <b>'ask'</b> chaque préférence utilisée par une boîte de dialogue <b>uigetpref</b>. Le prochain appel à <b>uigetpref</b> pour ces préférences affiche de nouveau la boîte de dialogue. 

Les préférences créées uniquement avec <b>setpref</b> ou <b>addpref</b> ne sont pas modifiées. Toute autre commande lève une erreur. 

<b>uisetpref</b> n'ouvre pas de boîte de dialogue et fonctionne aussi sans interface graphique.

## 💡 Exemple

Réinitialise les réponses enregistrées pour que les questions soient de nouveau posées.

```matlab
answer = uigetpref('myToolboxDemo', 'saveOnExit', 'Exit', ...
  'Save the workspace before exiting?', {'Yes', 'No'})
uisetpref('clearall');
getpref('myToolboxDemo', 'saveOnExit')
rmpref('myToolboxDemo');
```


## 🔗 Voir aussi

[uigetpref](../preferences/uigetpref.md), [getpref](../preferences/getpref.md), [setpref](../preferences/setpref.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

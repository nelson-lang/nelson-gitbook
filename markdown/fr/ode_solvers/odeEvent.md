# odeEvent

Description d'événement pour le flux objet EDO.

## 📝 Syntaxe

- E = odeEvent(eventFcn)
- E = odeEvent(nom, valeur)

## 📄 Description


<b>odeEvent</b> stocke une fonction d'événement et sa politique pour le flux objet <b>ode</b>. 

| Objet | Rôle | Utilisé par | 
| --- | --- | --- | 
| **odeEvent** | Stocke une définition reutilisable pour le workflow objet **ode**. | La propriété correspondante de **ode** et **solve**. | 
| Validation | Vérifie les noms et formes supportés au moment de la construction. | Les tests et erreurs restent explicites avant intégration. | 

 

<b>EventFcn</b> peut retourner seulement les valeurs d'événement. Dans ce cas <b>Direction</b> contrôle le sens de croisement et <b>Response</b> contrôle si le solveur continue ou s'arrête. Les fonctions d'événement historiques qui retournent valeur, drapeaux terminaux et direction sont aussi acceptées. Ces trois sorties doivent contenir le même nombre d'éléments finis. 

<b>Direction</b> accepte <b>both</b>, <b>increasing</b> ou <b>decreasing</b>. <b>Response</b> accepte <b>proceed</b>, <b>stop</b> ou <b>callback</b>. Quand <b>Response</b> vaut <b>callback</b>, <b>CallbackFcn</b> est appelée avec le temps d'événement, la solution d'événement, l'indice d'événement et les paramètres optionnels du problème. Elle peut retourner un drapeau d'arrêt scalaire et une solution d'événement mise à jour.

## 💡 Exemples

Arrêter quand la solution atteint un demi.

```matlab
E = odeEvent('EventFcn', @(t,y) y - 0.5, ...
  'Direction', 'increasing', ...
  'Response', 'stop');
problem = ode('ODEFcn', @(t,y) 1, 'InitialValue', 0, 'EventDefinition', E);
result = solve(problem, 0, 1)
```
Appeler un callback au point d'événement.

```matlab
function [stop, y] = myEventCallback(t, y, index)
  stop = true;
end
E = odeEvent('EventFcn', @(t,y) y - 0.5, ...
  'Response', 'callback', ...
  'CallbackFcn', @myEventCallback);
problem = ode('ODEFcn', @(t,y) 1, 'InitialValue', 0, 'EventDefinition', E);
result = solve(problem, 0, 1)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [odeset](../ode_solvers/odeset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

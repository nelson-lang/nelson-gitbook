# timerfindall

Trouver tous les objets timer qui correspondent à des critères de propriétés, y compris les timers caches.

## 📝 Syntaxe

- out = timerfindall()
- out = timerfindall('PropertyName', PropertyValue, ...)
- out = timerfindall(t, 'PropertyName', PropertyValue, ...)
- out = timerfindall(values)

## 📥 Argument d'entrée

- t - Tableau d'objets timer utilisé comme source de recherche.
- PropertyName, PropertyValue - Critères de propriétés. Les timers retournés doivent correspondre à toutes les valeurs demandées.
- values - Structure scalaire dont les champs contiennent les critères de propriétés.

## 📤 Argument de sortie

- out - Tableau d'objets timer correspondants, y compris les objets dont la propriété <b>ObjectVisibility</b> vaut <b>off</b>.

## 📄 Description


<b>timerfindall</b> retourne les objets timer qui correspondent à tous les critères de propriétés spécifiés. Contrairement a <b>timerfind</b>, elle inclut les timers caches. 

Elle peut aussi retourner les objets timer dont la variable d'origine est sortie de portée, jusqu'a leur suppression.

## 💡 Exemples

Trouver un timer cache par tag.

```matlab
t = timer('ObjectVisibility', 'off', ...
  'Tag', 'demo-hidden', ...
  'TimerFcn', @(src, event) disp('hidden'));
visibleOnly = timerfind('Tag', 'demo-hidden')
includingHidden = timerfindall('Tag', 'demo-hidden')
delete(t);
```
Utiliser une structure de critères.

```matlab
t = timer('Name', 'criteriaTimer', ...
  'Tag', 'criteria', ...
  'TimerFcn', @(src, event) disp('criteria'));
criteria = struct('Name', 'criteriaTimer', 'Tag', 'criteria');
found = timerfindall(criteria)
delete(t);
```


## 🔗 Voir aussi

[timer](../../time/7_timers/timer.md), [timerfind](../../time/7_timers/timerfind.md), [get](../../time/7_timers/timer.get.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

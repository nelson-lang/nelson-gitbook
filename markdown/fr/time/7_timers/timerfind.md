# timerfind

Trouver les objets timer visibles qui correspondent à des critères de propriétés.

## 📝 Syntaxe

- out = timerfind()
- out = timerfind('PropertyName', PropertyValue, ...)
- out = timerfind(t, 'PropertyName', PropertyValue, ...)
- out = timerfind(values)

## 📥 Argument d'entrée

- t - Tableau d'objets timer utilisé comme source de recherche.
- PropertyName, PropertyValue - Critères de propriétés. Les timers retournés doivent correspondre à toutes les valeurs demandées.
- values - Structure scalaire dont les champs contiennent les critères de propriétés.

## 📤 Argument de sortie

- out - Tableau d'objets timer correspondants dont la propriété <b>ObjectVisibility</b> vaut <b>on</b>.

## 📄 Description


<b>timerfind</b> retourne les objets timer visibles qui correspondent à tous les critères de propriétés spécifiés. Sans critère, elle retourne tous les timers visibles. 

Utilisez <b>timerfindall</b> pour inclure les timers dont la propriété <b>ObjectVisibility</b> vaut <b>off</b>.

## 💡 Exemples

Trouver un timer visible par tag.

```matlab
t = timer('Name', 'visibleTimer', ...
  'Tag', 'demo-visible', ...
  'TimerFcn', @(src, event) disp('visible'));
found = timerfind('Tag', 'demo-visible')
delete(t);
```
Rechercher dans un tableau de timers fourni.

```matlab
t1 = timer('Tag', 'groupA', 'TimerFcn', @(src, event) disp('a'));
t2 = timer('Tag', 'groupB', 'TimerFcn', @(src, event) disp('b'));
found = timerfind([t1 t2], 'Tag', 'groupB')
delete([t1 t2]);
```


## 🔗 Voir aussi

[timer](../../time/7_timers/timer.md), [timerfindall](../../time/7_timers/timerfindall.md), [get](../../time/7_timers/timer.get.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

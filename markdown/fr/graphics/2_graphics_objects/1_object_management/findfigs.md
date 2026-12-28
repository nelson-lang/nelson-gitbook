# findfigs

Trouve les figures visibles placées hors de l'écran.

## 📝 Syntaxe

- h = findfigs()

## 📤 Argument de sortie

- h - un vecteur colonne d'objets figure, vide (0 x 1) s'il n'y en a aucune.

## 📄 Description


<b>h = findfigs()</b> retourne les figures qui sont visibles mais que l'on ne peut pas voir, car elles se trouvent entièrement en dehors de l'écran. 

Une figure est retenue lorsque sa propriété <b>Visible</b> vaut 'on' et que le rectangle de sa propriété <b>Position</b> ne recouvre pas le rectangle <b>ScreenSize</b> de l'objet racine. Les figures masquées ne sont jamais retenues. 

<b>findfigs</b> se contente de signaler ces figures : elle ne les déplace pas. Modifiez leur propriété <b>Position</b> pour les ramener à l'écran.

## 💡 Exemple



```matlab
f = figure('Visible', 'off', 'Position', [-2000 -2000 300 200]);
isempty(findfigs())
f.Visible = 'on';
h = findfigs();
any(h == f)
f.Position = [100 100 300 200];
isempty(findfigs())
```


## 🔗 Voir aussi

[figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [groot](../../../graphics/2_graphics_objects/1_object_management/groot.md), [findall](../../../graphics/2_graphics_objects/1_object_management/findall.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

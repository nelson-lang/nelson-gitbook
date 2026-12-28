# DashboardScope


<p align="center">
<img src="DashboardScope.svg" width="72"/>
</p>
Trace les signaux liés en fonction du temps de simulation.

## 📝 Syntaxe

- Block type: DashboardScope

## 📄 Description


Trace les signaux liés en fonction du temps de simulation. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>DashboardScope</code> | 
| Libellé | Dashboard Scope | 

  

<b>Description</b> 

Le bloc Dashboard Scope affiche un ou plusieurs signaux liés sous forme de courbes sur une fenêtre temporelle glissante. Il échantillonne les signaux connectés après chaque pas de simulation et rafraîchit le trace, permettant de suivre l evolution des signaux pendant l exécution. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>LabelPosition</code> | Hide | 
| <code>Binding</code> |  | 
| <code>ShowInitialText</code> | on | 
| <code>TimeSpan</code> | auto | 
| <code>LegendPosition</code> | Top | 
| <code>ScaleAtStop</code> | on | 
| <code>UpdateMode</code> | Wrap | 
| <code>NormalizeYAxis</code> | off | 
| <code>TicksPosition</code> | Outside | 
| <code>TickLabels</code> | All | 
| <code>Grid</code> | All | 
| <code>Border</code> | on | 
| <code>Markers</code> | off | 
| <code>FontColor</code> | [0, 0, 0] | 
| <code>YLimits</code> | [-3, 3] | 
| <code>Colors</code> | [] | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>TimeSpan</code> 
- <code>LegendPosition</code> 
- <code>ScaleAtStop</code> 
- <code>UpdateMode</code> 
- <code>NormalizeYAxis</code> 
- <code>TicksPosition</code> 
- <code>TickLabels</code> 
- <code>Grid</code> 
- <code>Border</code> 
- <code>Markers</code> 
- <code>FontColor</code> 
- <code>YLimits</code> 
- <code>Colors</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DashboardScope | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 230 x 165 | 
| Phases | INIT, AFTER\_STEP | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT réinitialise le widget a son affichage initial. 
- AFTER\_STEP échantillonne le signal lié et rafraîchit l affichage. 
- Le bloc ne fait que visualiser le signal; il ne déclare aucun port de signal en entrée ou sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/dashboard/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/DashboardHandlers.cpp`



## 🔗 Voir aussi

[DashboardDisplay](../../nflow_blocks/dashboard/DashboardDisplay.md), [Edit](../../nflow_blocks/dashboard/Edit.md), [Gauge](../../nflow_blocks/dashboard/Gauge.md), [HalfGauge](../../nflow_blocks/dashboard/HalfGauge.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

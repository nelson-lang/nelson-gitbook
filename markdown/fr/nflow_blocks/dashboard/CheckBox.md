# CheckBox


<p align="center">
<img src="CheckBox.svg" width="72"/>
</p>
Bascule un paramètre lié entre deux valeurs via une case a cocher.

## 📝 Syntaxe

- Block type: CheckBox

## 📄 Description


Bascule un paramètre lié entre deux valeurs via une case a cocher. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>CheckBox</code> | 
| Libellé | Check Box | 

  

<b>Description</b> 

Le bloc Check Box bascule le paramètre lié entre deux valeurs configurées selon qu il est coche ou non. 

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
| <code>Label</code> | Label | 
| <code>Values</code> | [0, 1] | 
| <code>Opacity</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>Label</code> 
- <code>Values</code> 
- <code>Opacity</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CheckBox | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 135 x 30 | 
| Phases | aucune | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Le bloc ne déclare aucune phase de simulation; il est piloté par le tableau de bord, pas par le solveur. 
- L interaction utilisateur écrit la valeur choisie dans le paramètre lié avant ou pendant l exécution. 
- Le bloc ne déclare aucun port de signal en entrée ou sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/dashboard/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/DashboardHandlers.cpp`



## 🔗 Voir aussi

[ComboBox](../../nflow_blocks/dashboard/ComboBox.md), [DashboardScope](../../nflow_blocks/dashboard/DashboardScope.md), [DashboardDisplay](../../nflow_blocks/dashboard/DashboardDisplay.md), [Edit](../../nflow_blocks/dashboard/Edit.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

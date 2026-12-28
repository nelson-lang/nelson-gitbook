# PushButton


<p align="center">
<img src="PushButton.svg" width="72"/>
</p>
Écrit une valeur dans un paramètre lié lorsqu on l actionne.

## 📝 Syntaxe

- Block type: PushButton

## 📄 Description


Écrit une valeur dans un paramètre lié lorsqu on l actionne. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>PushButton</code> | 
| Libellé | Push Button | 

  

<b>Description</b> 

Le bloc Push Button écrit une valeur dans le paramètre lié lorsqu on l actionne. Il peut fonctionner en mode momentané ou verrouille, et afficher un libellé ou une icône. 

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
| <code>ButtonText</code> | Button | 
| <code>OnValue</code> | 1 | 
| <code>Opacity</code> | 1 | 
| <code>ButtonType</code> | Momentary | 
| <code>Icon</code> | None | 
| <code>CustomIcon</code> |  | 
| <code>IconAlignment</code> | Left | 
| <code>IconOnColor</code> | [0, 0.39215686274509803, 0] | 
| <code>IconOffColor</code> | [0, 1, 0] | 
| <code>IconColor</code> | Off | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>ButtonText</code> 
- <code>OnValue</code> 
- <code>Opacity</code> 
- <code>ButtonType</code> 
- <code>Icon</code> 
- <code>CustomIcon</code> 
- <code>IconAlignment</code> 
- <code>IconOnColor</code> 
- <code>IconOffColor</code> 
- <code>IconColor</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | PushButton | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 91 x 44 | 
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

[QuarterGauge](../../nflow_blocks/dashboard/QuarterGauge.md), [RadioButton](../../nflow_blocks/dashboard/RadioButton.md), [RockerSwitch](../../nflow_blocks/dashboard/RockerSwitch.md), [RotarySwitch](../../nflow_blocks/dashboard/RotarySwitch.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

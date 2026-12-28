# Scope


<p align="center">
<img src="Scope.svg" width="72"/>
</p>
Stocke des séries temporelles pour affichage.

## 📝 Syntaxe

- Block type: Scope

## 📥 Argument d'entrée

- input ports - 3 port(s) d entrée déclare(s).

## 📄 Description


Stocke des séries temporelles pour affichage. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>Scope</code> | 
| Libellé | Scope | 

  

<b>Description</b> 

Stocke des séries temporelles pour affichage. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 
| Port\_2 | Signal numérique lu par le bloc. | left | x=0, y=80 | 
| Port\_3 | Signal numérique lu par le bloc. | left | x=0, y=120 | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>TMin</code> |  | 
| <code>TMax</code> |  | 
| <code>YMin</code> |  | 
| <code>YMax</code> |  | 
| <code>width</code> | 220 | 
| <code>height</code> | 160 | 
| <code>ShowTickLabels</code> | false | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>TMin</code> 
- <code>TMax</code> 
- <code>YMin</code> 
- <code>YMax</code> 
- <code>width</code> 
- <code>height</code> 
- <code>ShowTickLabels</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Scope | 
| Famille | Blocs puits | 
| Taille graphique | 220 x 160 | 
| Phases | INIT, AFTER\_STEP | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface les séries stockées. 
- AFTER\_STEP ajoute une valeur par entrée déclarée; les entrées absentes ajoutent NaN. 
- Le bloc n a pas de sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Scope.cpp`



## 🔗 Voir aussi

[xyScope](../../nflow_blocks/sink/xyScope.md), [xyzScope](../../nflow_blocks/sink/xyzScope.md), [Display](../../nflow_blocks/sink/Display.md), [ToFile](../../nflow_blocks/sink/ToFile.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

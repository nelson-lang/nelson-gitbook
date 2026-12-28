# xyzScope


<p align="center">
<img src="xyzScope.svg" width="72"/>
</p>
Stocke des échantillons X/Y/Z pour affichage 3D.

## 📝 Syntaxe

- Block type: xyzScope

## 📥 Argument d'entrée

- input ports - 3 port(s) d entrée déclare(s).

## 📄 Description


Stocke des échantillons X/Y/Z pour affichage 3D. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>xyzScope</code> | 
| Libellé | XYZ Scope | 

  

<b>Description</b> 

Stocke des échantillons X/Y/Z pour affichage 3D. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=50 | 
| Port\_2 | Signal numérique lu par le bloc. | left | x=0, y=90 | 
| Port\_3 | Signal numérique lu par le bloc. | left | x=0, y=130 | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>XMin</code> |  | 
| <code>XMax</code> |  | 
| <code>YMin</code> |  | 
| <code>YMax</code> |  | 
| <code>ZMin</code> |  | 
| <code>ZMax</code> |  | 
| <code>width</code> | 220 | 
| <code>height</code> | 180 | 
| <code>RotationX</code> | 30 | 
| <code>RotationY</code> | 45 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>XMin</code> 
- <code>XMax</code> 
- <code>YMin</code> 
- <code>YMax</code> 
- <code>ZMin</code> 
- <code>ZMax</code> 
- <code>width</code> 
- <code>height</code> 
- <code>RotationX</code> 
- <code>RotationY</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | xyzScope | 
| Famille | Blocs puits | 
| Taille graphique | 220 x 180 | 
| Phases | INIT, AFTER\_STEP | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface xSeries, ySeries et zSeries. 
- AFTER\_STEP ajoute les trois entrées; les entrées absentes ajoutent NaN. 
- Le bloc n a pas de sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/xyzScope.cpp`



## 🔗 Voir aussi

[Scope](../../nflow_blocks/sink/Scope.md), [xyScope](../../nflow_blocks/sink/xyScope.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

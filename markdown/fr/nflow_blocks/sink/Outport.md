# Outport


<p align="center">
<img src="Outport.svg" width="72"/>
</p>
Port de sortie d'un modèle ou d'un sous-système.

## 📝 Syntaxe

- Block type: Outport

## 📄 Description


Port de sortie d'un modèle ou d'un sous-système. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs puits | 
| Type | <code>Outport</code> | 
| Libellé | Out | 

  

<b>Description</b> 

Les blocs Outport d'un niveau de diagramme sont ses sorties. Dans un sous-système, chaque Outport est un port de sortie du bloc SubSystem, dans l'ordre du paramètre <code>Port</code> ; au niveau du modèle, ce sont les sorties du modèle : le vecteur de sortie y de [linmod](../../nflow_engine/linmod.md), les sorties du code généré et d'un FMU exporté. 

Les numéros de port d'un niveau sont des entiers à partir de 1, chacun utilisé une fois : sinon la simulation s'arrête sur <code>duplicatePortNumber</code> ou <code>invalidPortNumber</code>, qui nomment les blocs. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Côté | 
| --- | --- | --- | 
| Port\_1 | Signal envoyé hors du niveau. | left | 

 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucun port de sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Signification | 
| --- | --- | --- | 
| <code>Port</code> | 1 | Numéro du port (1..N) : fixe l'ordre des sorties du niveau. Un nouvel Outport prend le numéro suivant ; en supprimer un renumérote les autres. | 
| <code>name</code> |  | Nom du port ; l'identifiant du bloc s'il est vide. | 
| <code>PortDimensions</code> | -1 | Dimensions du signal ; -1 les hérite. | 
| <code>OutDataTypeStr</code> | Inherit: auto | Type de données du signal. | 
| <code>SampleTime</code> | -1 | Période d'échantillonnage ; -1 l'hérite. | 
| <code>Unit</code> | inherit | Unité physique du signal. | 
| <code>InitialOutput</code> | [] | Sortie d'un sous-système conditionnel avant sa première exécution, et quand il est désactivé si OutputWhenDisabled vaut reset ([] donne 0). | 
| <code>OutputWhenDisabled</code> | held | held : un sous-système activé (ou d'action) désactivé garde sa dernière sortie ; reset : la sortie revient à InitialOutput. | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Outport | 
| Famille | Blocs puits | 
| Phases | - | 

 

<b>Algorithmes</b> 

- Aucune phase propre : le bloc SubSystem lit le signal qui l'alimente. 
- Un sous-système activé ou d'action désactivé garde la sortie (held) ou la remet à InitialOutput (reset). 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d'implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Goto.cpp`



## 🔗 Voir aussi

[Inport](../../nflow_blocks/source/Inport.md), [SubSystem](../../nflow_blocks/utility/SubSystem.md), [Goto](../../nflow_blocks/sink/Goto.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | nouveau bloc : le port de sortie d'un niveau de diagramme |

<!--
## 👤 Auteur

Allan CORNET
-->

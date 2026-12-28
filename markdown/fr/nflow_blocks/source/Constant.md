# Constant


<p align="center">
<img src="Constant.svg" width="192"/>
</p>
Produit une valeur numérique constante.

## 📝 Syntaxe

- Block type: Constant

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Produit une valeur numérique constante. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs sources | 
| Type | <code>Constant</code> | 
| Libellé | Constant | 

  

<b>Description</b> 

Produit une valeur numérique constante. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Value</code> | 1 | 
| <code>OutDataType</code> | double | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>Value</code> 
- <code>OutDataType</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Constant | 
| Famille | Blocs sources | 
| Taille graphique | 80 x 80 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- Value est résolu numériquement et écrit à chaque phase de sortie. 

<b>Équation ou règle</b> 
$$y = Value$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/Constant.cpp`



## 🔗 Voir aussi

[Step](../../nflow_blocks/source/Step.md), [Ramp](../../nflow_blocks/source/Ramp.md), [Sin](../../nflow_blocks/source/Sin.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

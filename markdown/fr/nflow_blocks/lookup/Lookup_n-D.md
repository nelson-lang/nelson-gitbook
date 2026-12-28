# Lookup\_n-D


<p align="center">
<img src="Lookup_n-D.svg" width="72"/>
</p>
Table de consultation n-D : interpolation d'une table statique en une coordonnée par dimension.

## 📝 Syntaxe

- Type de bloc : Lookup\_n-D

## 📥 Argument d'entrée

- ports d'entrée - NumberOfTableDimensions port(s) d entrée (2 par défaut).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Table de consultation n-D : interpolation d'une table statique en une coordonnée par dimension. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Tables de consultation | 
| Type | <code>Lookup_n-D</code> | 
| Libellé | n-D Lookup Table | 

  

<b>Description</b> 

<code>NumberOfTableDimensions</code> donne le nombre N de dimensions de la table et le nombre de ports d'entrée : l'entrée k est la coordonnée selon la dimension k, cherchée dans <code>BreakpointsForDimension</code>k. <code>Table</code> contient les valeurs de la table, rangées par colonnes. 

<code>InterpMethod</code> choisit Flat, Nearest, Linear point-slope, Linear Lagrange, Cubic spline ou Akima spline ; pour N supérieur à 1, les méthodes linéaires combinent les 2^N coins de la cellule (multilinéaire) et les splines sont séparables. <code>ExtrapMethod</code> choisit Clip, Linear, Cubic spline ou Akima spline. Avec une dimension, <code>DiagnosticForOutOfRangeInput</code> (None, Warning ou Error) signale une entrée hors des points de rupture. Le bloc travaille élément par élément, avec expansion des scalaires. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 ... Port\_N | Coordonnée selon la dimension k (N = NumberOfTableDimensions). | gauche | répartis régulièrement | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Valeur interpolée de la table. | droite | x=90, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>NumberOfTableDimensions</code> | 2 | 
| <code>BreakpointsForDimension1</code> | [1 2 3] | 
| <code>BreakpointsForDimension2</code> | [1 2 3] | 
| <code>Table</code> | [4 5 6 5 7 8 6 8 10] | 
| <code>InterpMethod</code> | Linear point-slope | 
| <code>ExtrapMethod</code> | Linear | 
| <code>DiagnosticForOutOfRangeInput</code> | None | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Lookup\_n-D | 
| Famille | Tables de consultation | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : trouve la cellule de chaque coordonnée, puis interpole ou extrapole la table. 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/Lookup_n-D.cpp`
 

**Runtime (1-D):** `modules/nflow_blocks/src/cpp/lookup/LookupTable1D.cpp`
 

**Runtime (2-D):** `modules/nflow_blocks/src/cpp/lookup/LookupTable2D.cpp`
 

**Runtime (n-D):** `modules/nflow_blocks/src/cpp/lookup/LookupTableND.cpp`


## 💡 Exemple

Table à une dimension : la valeur en 1,5, entre les points de rupture 1 et 2.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1.5)), struct('id','l','type','Lookup_n-D','inputs',1,'outputs',1,'params',struct('NumberOfTableDimensions',1,'BreakpointsForDimension1',[0 1 2 3 4],'Table',[0 1 4 9 16],'InterpMethod','Linear point-slope','ExtrapMethod','Linear')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','l','fromIndex',0,'toIndex',0), struct('from','l','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[LookupNDDirect](../../nflow_blocks/lookup/LookupNDDirect.md), [PreLookup](../../nflow_blocks/lookup/PreLookup.md), [Interpolation_n-D](../../nflow_blocks/lookup/Interpolation_n-D.md), [LookupTableDynamic](../../nflow_blocks/lookup/LookupTableDynamic.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 2.0.0   | remplace les anciens blocs de table 1-D, 2-D et n-D (voir block_names) ; NumberOfTableDimensions choisit la dimension |

<!--
## 👤 Auteur

Allan CORNET
-->

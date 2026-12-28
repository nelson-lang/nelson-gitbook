# EnumeratedConstant


<p align="center">
<img src="EnumeratedConstant.svg" width="72"/>
</p>
Sort une valeur d énumération fixe (EnumClass la documente, Value est le nombre).

## 📝 Syntaxe

- Type de bloc : EnumeratedConstant

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort une valeur d énumération fixe (EnumClass la documente, Value est le nombre). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>EnumeratedConstant</code> | 
| Libellé | Enumerated Constant | 

  

<b>Description</b> 

Sort une valeur d'énumération fixe. <code>EnumClass</code> nomme l'énumération (documentation seulement) et <code>Value</code> est la valeur numérique sous-jacente du membre choisi. Se comporte comme une constante porteuse d'un sens énumère ; sortie scalaire. 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=25 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>EnumClass</code> |  | 
| <code>Value</code> | 0 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | EnumeratedConstant | 
| Famille | Source | 
| Taille rendue | 90 x 50 | 
| Phases | OUTPUT | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = Value (constante, a chaque pas). 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/EnumeratedConstant.cpp`


## 💡 Exemple

EnumClass 'Color', Value 7 sort 7 à chaque pas.

```matlab
d.blocks={ struct('id','e','type','EnumeratedConstant','inputs',0,'outputs',1,'params',struct('EnumClass','Color','Value',7)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','e','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Constant](../../nflow_blocks/source/Constant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

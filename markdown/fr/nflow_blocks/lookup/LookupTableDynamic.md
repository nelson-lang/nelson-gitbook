# LookupTableDynamic


<p align="center">
<img src="LookupTableDynamic.svg" width="72"/>
</p>
Recherche 1-D interpolée dont les breakpoints et la table sont pris sur les ports d entrée.

## 📝 Syntaxe

- Type de bloc : LookupTableDynamic

## 📥 Argument d'entrée

- ports d'entrée - 3 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Recherche 1-D interpolée dont les breakpoints et la table sont pris sur les ports d entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Tables de correspondance | 
| Type | <code>LookupTableDynamic</code> | 
| Libellé | Lookup Table Dynamic | 

  

<b>Description</b> 

Une lecture de table 1-D interpolée linéairement dont les données de breakpoints et de table proviennent de ports d'entrée plutôt que de paramètres, de sorte que la table peut changer à l'exécution. Port 0 = valeur x ; port 1 = vecteur de breakpoints xdat (strictement croissant) ; port 2 = vecteur de table ydat (même longueur). La sortie est l'interpolation linéaire de (xdat, ydat) en x, bornée hors plage. 

Exécution native (la table vectorielle à l'exécution sera générée en code ultérieurement). 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=20 | 
| Port\_2 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 
| Port\_3 | Signal numérique lu par le bloc. | gauche | x=0, y=60 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| *none* |  | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | LookupTableDynamic | 
| Famille | Tables de correspondance | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : localise l'intervalle dans xdat, interpole ydat linéairement, borne hors plage. 

<b>Équation ou règle</b> 
$$y = \text{interp}(\text{xdat}, \text{ydat}, x)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/LookupTableDynamic.cpp`


## 💡 Exemple

Interpoler ydat=[0 1 4 9 16] sur xdat=[0 1 2 3 4] en x=2.5 -> 6.5.

```matlab
d.blocks={ struct('id','x','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2.5)), struct('id','xd','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[0 1 2 3 4])), struct('id','yd','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[0 1 4 9 16])), struct('id','ld','type','LookupTableDynamic','inputs',3,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','x','to','ld','fromIndex',0,'toIndex',0), struct('from','xd','to','ld','fromIndex',0,'toIndex',1), struct('from','yd','to','ld','fromIndex',0,'toIndex',2), struct('from','ld','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Lookup_n-D](../../nflow_blocks/lookup/Lookup_n-D.md), [PreLookup](../../nflow_blocks/lookup/PreLookup.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

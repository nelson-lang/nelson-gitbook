# HitCross


<p align="center">
<img src="HitCross.svg" width="192"/>
</p>
Sort 1 au pas ou l entrée franchit HitCrossingOffset.

## 📝 Syntaxe

- Type de bloc : HitCross

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort 1 au pas ou l entrée franchit HitCrossingOffset. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Non linéaire | 
| Type | <code>HitCross</code> | 
| Libellé | Hit Crossing | 

  

<b>Description</b> 

Détecte quand l'entrée scalaire atteint <code>HitCrossingOffset</code> dans la direction configurée et sort 1 au pas ou le franchissement se produit, sinon 0. <code>HitCrossingDirection</code> vaut "rising", "falling" ou "either". Avec état : l'entrée précédente (relative à l'offset) est mémorisée pour détecter un chevauchement, et le premier pas est amorce pour ne jamais declencher a tort. 

Comme l'entrée est lue en phase OUTPUT, pilotez ce bloc depuis une source plutôt qu'à travers un bloc ALGEBRAIC transparent (dont la sortie serait en retard d'un pas). 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>HitCrossingOffset</code> | 0 | 
| <code>HitCrossingDirection</code> | either | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | HitCross | 
| Famille | Non linéaire | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = franchissement(prev - offset, u - offset, direction) ? 1 : 0. UPDATE : prev = u. 

<b>Équation ou règle</b> 
$$y_k = [\,(u_{k-1}-\text{off})\,\text{and}\,(u_k-\text{off})\ \text{straddle } 0\,]$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/HitCross.cpp`


## 💡 Exemple

Détecter un franchissement montant de 0.5 par une source échelon.

```matlab
d.blocks={ struct('id','s','type','Step','inputs',0,'outputs',1,'params',struct('Time',0.45)), struct('id','hc','type','HitCross','inputs',1,'outputs',1,'params',struct('HitCrossingOffset',0.5,'HitCrossingDirection','rising')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','hc','fromIndex',0,'toIndex',0), struct('from','hc','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[DetectChange](../../nflow_blocks/discrete/DetectChange.md), [IntervalTest](../../nflow_blocks/logic/IntervalTest.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

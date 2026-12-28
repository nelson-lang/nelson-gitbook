# CoulombicandViscousFriction


<p align="center">
<img src="CoulombicandViscousFriction.svg" width="72"/>
</p>
Friction statique : terme visqueux Gain\*u plus terme de Coulomb signe Offset\*sign(u).

## 📝 Syntaxe

- Type de bloc : CoulombicandViscousFriction

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Friction statique : terme visqueux Gain\*u plus terme de Coulomb signe Offset\*sign(u). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Non linéaire | 
| Type | <code>CoulombicandViscousFriction</code> | 
| Libellé | Coulomb & Viscous Friction | 

  

<b>Description</b> 

Modélise une caractéristique de friction statique combinant un terme visqueux proportionnel à l'entrée (<code>Gain</code>) et un terme de Coulomb de magnitude fixe (<code>Offset</code>) opposant le sens du mouvement : <code>y = Gain*u + Offset*sign(u)</code>. Comme <code>sign(0) = 0</code>, la sortie vaut exactement 0 au repos. Deux segments parallèles avec un saut de 2\*Offset à l'origine. Scalaire ou vecteur (élément par élément). 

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
| <code>Gain</code> | 1 | 
| <code>Offset</code> | 1 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CoulombicandViscousFriction | 
| Famille | Non linéaire | 
| Taille rendue | 80 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : y = Gain\*u + Offset\*sign(u), élément par élément sur la largeur d'entrée. 

<b>Équation ou règle</b> 
$$y = \text{Gain}\cdot u + \text{Offset}\cdot \operatorname{sign}(u)$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/CoulombicandViscousFriction.cpp`


## 💡 Exemple

Gain = 2, Offset = 3 : entrée 2 -> 7, entrée -2 -> -7, entrée 0 -> 0.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','f','type','CoulombicandViscousFriction','inputs',1,'outputs',1,'params',struct('Gain',2,'Offset',3)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','f','fromIndex',0,'toIndex',0), struct('from','f','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[DeadZone](../../nflow_blocks/nonlinear/DeadZone.md), [Saturate](../../nflow_blocks/nonlinear/Saturate.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

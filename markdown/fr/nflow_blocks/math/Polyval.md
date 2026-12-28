# Polyval


<p align="center">
<img src="Polyval.svg" width="72"/>
</p>
Évalue un polynôme de Coefficients constants (puissance la plus haute d abord).

## 📝 Syntaxe

- Type de bloc : Polyval

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Évalue un polynôme de Coefficients constants (puissance la plus haute d abord). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Opérations mathématiques | 
| Type | <code>Polyval</code> | 
| Libellé | Polynomial | 

  

<b>Description</b> 

Évalue un polynôme de <code>Coefficients</code> constants (puissance la plus haute d'abord, ordre polyval) a l'entrée par la méthode de Horner. Pour Coefficients = [a b c], out = a\*u^2 + b\*u + c. Retour algébrique pur, élément par élément ; la forme de Horner est déroulée sur les coefficients statiques dans le code génère. 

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
| <code>Coefficients</code> | [1 0 0] | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Polyval | 
| Famille | Opérations mathématiques | 
| Taille rendue | 80 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : évaluation de Horner acc = c[0] ; acc = acc\*u + c[k] pour k = 1..n-1. 

<b>Équation ou règle</b> 
$$y = \sum_{k=0}^{n-1} c_k\, u^{\,n-1-k}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/Polyval.cpp`


## 💡 Exemple

Coefficients [1 -2 3] en u = 2 : 1*4 - 2*2 + 3 = 3.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',2)), struct('id','g','type','Polyval','inputs',1,'outputs',1,'params',struct('Coefficients',[1 -2 3])), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','g','fromIndex',0,'toIndex',0), struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Gain](../../nflow_blocks/math/Gain.md), [Math](../../nflow_blocks/math/Math.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

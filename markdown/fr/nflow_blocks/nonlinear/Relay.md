# Relay


<p align="center">
<img src="Relay.svg" width="192"/>
</p>
Relais : bascule à deux seuils avec mémoire (OnSwitchValue, OffSwitchValue, OnOutputValue, OffOutputValue).

## 📝 Syntaxe

- Type de bloc : Relay

## 📥 Argument d'entrée

- ports d'entrée - 1 port d'entrée déclaré.

## 📤 Argument de sortie

- ports de sortie - 1 port de sortie déclaré.

## 📄 Description


Relais : une bascule à mémoire avec deux seuils (hystérésis). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Nonlinear | 
| Type | <code>Relay</code> | 
| Libellé | Relay | 

  

<b>Description</b> 

La sortie est mémorisée : elle bascule à <code>OnOutputValue</code> quand l'entrée u est supérieure ou égale à <code>OnSwitchValue</code>, à <code>OffOutputValue</code> quand u est inférieure ou égale à <code>OffSwitchValue</code>, et conserve sa valeur précédente entre les deux. Elle démarre à l'arrêt (<code>OffOutputValue</code>). Ce comportement à deux seuils est le relais classique avec hystérésis. Avec état (sortie mémorisée). 

<b>Ports</b> 

| Port | Rôle | Côté | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Entrée de commande comparée aux seuils. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Côté | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Sortie relais mémorisée (OnOutputValue ou OffOutputValue). | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>OnSwitchValue</code> | eps | 
| <code>OffSwitchValue</code> | eps | 
| <code>OnOutputValue</code> | 1 | 
| <code>OffOutputValue</code> | 0 | 

 

Les paramètres sont des expressions (<code>eps</code> est résolu). <code>OnSwitchValue</code> doit être supérieur ou égal à <code>OffSwitchValue</code>, sinon le bloc est refusé avec une erreur. Les anciens noms de paramètres sont refusés avec une erreur qui nomme le nouveau (voir block\_names). 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Relay | 
| Famille | Nonlinear | 
| Taille de rendu | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui (sortie mémorisée) | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT : démarre à l'arrêt, à OffOutputValue. 
- OUTPUT : émet la valeur mémorisée. 
- UPDATE : bascule à OnOutputValue quand u >= OnSwitchValue, à OffOutputValue quand u <= OffSwitchValue, sinon conservé. 

<b>Équation ou règle</b> 
$$y \leftarrow \begin{cases} \mathrm{OnOutputValue} & u \ge \mathrm{OnSwitchValue} \\ \mathrm{OffOutputValue} & u \le \mathrm{OffSwitchValue} \\ y & \text{sinon} \end{cases}$$
 

<b>Capacités étendues</b> 

Génération de code : supportée pour C et Rust. 

<b>Sources d'implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/Relay.cpp`


## 💡 Exemple

Relais piloté par un sinus franchissant les deux seuils.

```matlab
d.format='nflow-3';
d.blocks={ struct('id','s','type','Sin','inputs',0,'outputs',1,'params',struct('Amplitude',2,'Frequency',2*pi)), struct('id','r','type','Relay','inputs',1,'outputs',1,'params',struct('OnSwitchValue',1,'OffSwitchValue',-1,'OnOutputValue',1,'OffOutputValue',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','r','fromIndex',0,'toIndex',0), struct('from','r','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.02; d.duration=2.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [DeadZone](../../nflow_blocks/nonlinear/DeadZone.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | paramètres OnSwitchValue, OffSwitchValue, OnOutputValue et OffOutputValue du standard de fait |

<!--
## 👤 Auteur

Allan CORNET
-->

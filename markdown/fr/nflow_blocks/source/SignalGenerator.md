# SignalGenerator


<p align="center">
<img src="SignalGenerator.svg" width="72"/>
</p>
Source périodique configurable : sinus, carré ou dent de scie (Amplitude, Frequency).

## 📝 Syntaxe

- Type de bloc : SignalGenerator

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Source périodique configurable : sinus, carré ou dent de scie (Amplitude, Frequency). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>SignalGenerator</code> | 
| Libellé | Signal Generator | 

  

<b>Description</b> 

Une source périodique configurable sans entrée. <code>Waveform</code> vaut "sine", "square" ou "sawtooth", mise à l'échelle par <code>Amplitude</code>, avec <code>Frequency</code> donnée dans l'unité choisie par <code>Units</code> : "rad/sec" (par défaut) ou "Hertz". Avec f la fréquence en Hz (Frequency/(2\*pi) en rad/sec), sine = A\*sin(2\*pi\*f\*t) ; square = A\*signe(sin(2\*pi\*f\*t)) ; sawtooth monte linéairement de -A a +A sur chaque période. Sans état (fonction pure du temps). 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>Waveform</code> | sine | 
| <code>Amplitude</code> | 1 | 
| <code>Frequency</code> | 1 | 
| <code>Units</code> | rad/sec | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | SignalGenerator | 
| Famille | Source | 
| Taille rendue | 80 x 80 | 
| Phases | OUTPUT | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : évalue la forme d'onde choisie au temps courant. 

<b>Équation ou règle</b> 
$$y(t) = A\,\sin(2\pi f t) \quad(\text{sine})$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/SignalGenerator.cpp`


## 💡 Exemple

Générer un sinus 1 Hz d'amplitude 2.

```matlab
d.format='nflow-3';
d.blocks={ struct('id','g','type','SignalGenerator','inputs',0,'outputs',1,'params',struct('Waveform','sine','Amplitude',2,'Frequency',1,'Units','Hertz')), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','g','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Sin](../../nflow_blocks/source/Sin.md), [RepeatingSequenceInterpolated](../../nflow_blocks/source/RepeatingSequenceInterpolated.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |
| 1.1.0   | Paramètre Units ("rad/sec" par défaut, ou "Hertz"). |

<!--
## 👤 Auteur

Allan CORNET
-->

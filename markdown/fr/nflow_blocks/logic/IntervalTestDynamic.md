# IntervalTestDynamic


<p align="center">
<img src="IntervalTestDynamic.svg" width="72"/>
</p>
Comme IntervalTest mais les bornes proviennent des ports d entrée (lo, u, up).

## 📝 Syntaxe

- Type de bloc : IntervalTestDynamic

## 📥 Argument d'entrée

- ports d'entrée - 3 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Comme IntervalTest mais les bornes proviennent des ports d entrée (lo, u, up). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>IntervalTestDynamic</code> | 
| Libellé | Interval Test Dynamic | 

  

<b>Description</b> 

Variante pilotée par signaux de <code>IntervalTest</code> : au lieu de paramètres, la borne basse, la valeur et la borne haute proviennent des ports d'entrée 1, 2 et 3, de sorte que la fenêtre d'acceptation peut bouger à l'exécution. Sortie 1 quand <code>lo <= u <= up</code>. <code>IntervalClosedLeft</code>/<code>IntervalClosedRight</code> contrôlent l'inclusion des bornes. Élément par élément sur la largeur de la valeur ; les bornes scalaires sont diffusées. 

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
| Port\_1 | Signal numérique produit par le bloc. | droite | x=100, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>IntervalClosedLeft</code> | 1 | 
| <code>IntervalClosedRight</code> | 1 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | IntervalTestDynamic | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 100 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : lit port 0 = borne basse, port 1 = valeur, port 2 = borne haute ; out = 1 si la valeur est dans l'intervalle (éventuellement ouvert). 

<b>Équation ou règle</b> 
$$y = \begin{cases} 1 & \text{lo} \le u \le \text{up} \\ 0 & \text{otherwise} \end{cases}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/IntervalTestDynamic.cpp`


## 💡 Exemple

Fournir lo=1, u=rampe, up=3 et enregistrer quand la rampe entre dans la fenêtre.

```matlab
d.blocks={ struct('id','lo','type','Constant','inputs',0,'outputs',1,'params',struct('Value',1)), struct('id','u','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',1)), struct('id','up','type','Constant','inputs',0,'outputs',1,'params',struct('Value',3)), struct('id','it','type','IntervalTestDynamic','inputs',3,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','lo','to','it','fromIndex',0,'toIndex',0), struct('from','u','to','it','fromIndex',0,'toIndex',1), struct('from','up','to','it','fromIndex',0,'toIndex',2), struct('from','it','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[IntervalTest](../../nflow_blocks/logic/IntervalTest.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

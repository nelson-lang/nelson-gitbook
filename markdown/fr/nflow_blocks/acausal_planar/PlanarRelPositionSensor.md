# PlanarRelPositionSensor


<p align="center">
<img src="PlanarRelPositionSensor.svg" width="72"/>
</p>
Position relative du point du repère à moins le point du repère b selon l axe choisi (x, y).

## 📝 Syntaxe

- Type de bloc : PlanarRelPositionSensor

## 📥 Argument d'entrée

- broches physiques - 2 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 1 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Planaire (acausal)). Position relative du point du repère à moins le point du repère b selon l axe choisi (x, y). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Planaire (acausal) | 
| Type | <code>PlanarRelPositionSensor</code> | 
| Libellé | PlanarRelPositionSensor | 
| Solveur | Abaisse vers <code>planarMechanicalIsland</code>. Solveur de référence <code>dae</code> (algébro-différentiel) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_planar/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/planarCatalog.m</code></summary>

```matlab
  c{end + 1} = pl_entry('PlanarRelPositionSensor', 'Sensors', {'a', 'b'}, ...
    {{'axis', 'x', 'x|y'}}, 'output', ...
    'Relative position of the frame-a point minus the frame-b point along the chosen axis (x, y).');
```

</details>



## 🔗 Voir aussi

[PlanarWorld](../../nflow_blocks/acausal_planar/PlanarWorld.md), [PlanarFixed](../../nflow_blocks/acausal_planar/PlanarFixed.md), [PlanarBody](../../nflow_blocks/acausal_planar/PlanarBody.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

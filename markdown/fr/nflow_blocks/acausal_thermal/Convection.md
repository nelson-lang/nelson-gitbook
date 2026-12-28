# Convection


<p align="center">
<img src="Convection.svg" width="192"/>
</p>
Convection : Q\_flow = Gc (T\_a - T\_b) avec un coefficient Gc piloté par signal.

## 📝 Syntaxe

- Type de bloc : Convection

## 📥 Argument d'entrée

- broches physiques - 2 broche(s) physique(s) non orientée(s) ; 1 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 0 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Thermique (acausal)). Convection : Q\_flow = Gc (T\_a - T\_b) avec un coefficient Gc piloté par signal. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Thermique (acausal) | 
| Type | <code>Convection</code> | 
| Libellé | Convection | 
| Solveur | Abaisse vers <code>physicalIsland</code>. Solveur de référence <code>dae</code> (différentiel-algébrique) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_thermal/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/acausalCatalog.m</code></summary>

```matlab
  c{end + 1} = entry('Convection', 'Thermal', 'thermal', 'physicalIsland', ...
    'variableConductor', {{'a', 'a'}, {'b', 'b'}}, {}, 'G', '', ...
    'Convection: Q_flow = Gc (T_a - T_b) with a signal-driven coefficient Gc.');
```

</details>



## 🔗 Voir aussi

[HeatCapacitor](../../nflow_blocks/acausal_thermal/HeatCapacitor.md), [ThermalConductor](../../nflow_blocks/acausal_thermal/ThermalConductor.md), [ThermalResistor](../../nflow_blocks/acausal_thermal/ThermalResistor.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->

# surfl

Afficher une surface éclairée.

## 📝 Syntaxe

- surfl(Z)
- surfl(X, Y, Z)
- surfl(..., 'light')
- surfl(parent, ...)
- h = surfl(...)

## 📄 Description


<b>surfl</b> affiche une surface avec une reflectance basée sur l'éclairage stockée dans les données de couleur de la surface. 

<b>surfl(..., 'light')</b> crée une lumière infinie et retourne les handles de la surface et de la lumière.

## 💡 Exemple

Surface éclairée.

```matlab
surfl(peaks(30));
shading interp;
```
<img src="surfl_1.svg" align="middle"/>


## 🔗 Voir aussi

[surf](../../../graphics/1_plots/7_surfaces_volumes_polygons/surf.md), [light](../../../graphics/3_labels_styling/3_interactions_camera_lighting/light.md).
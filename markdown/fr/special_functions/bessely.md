# bessely

Fonction de Bessel de seconde espèce.

## 📝 Syntaxe

- Y = bessely(nu, Z)
- Y = bessely(nu, Z, scale)

## 📥 Argument d'entrée

- nu - ordre : tableau réel.
- Z - argument : tableau réel ou complexe.
- scale - 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

## 📤 Argument de sortie

- Y - fonction de Bessel de seconde espèce.

## 📄 Description


<b>bessely(nu, Z)</b> calcule la fonction de Bessel de seconde espèce Y pour chaque élément de NU et Z. Y est infinie en Z = 0 et complexe sur l'axe réel négatif. 

Les fonctions de Bessel sont les solutions de l'équation différentielle de Bessel : 
$$z^2 \frac{d^2 w}{dz^2} + z \frac{dw}{dz} + (z^2 - \nu^2) w = 0$$
 

<b>bessely(nu, Z, 1)</b> retourne <b>bessely(nu, Z) .\* exp(-abs(imag(Z)))</b>. 

NU et Z doivent avoir la même taille, ou l'un des deux peut être un scalaire. 

Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles. 

Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.

## 📚 Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Exemples



```matlab
Y = bessely(0:3, 2.5)
```


```matlab
Y = bessely(1, -2)
```


```matlab
f = figure();
x = linspace(0.1, 20, 400);
[N, X] = meshgrid(0:2, x);
Y = bessely(N, X);
plot(x, Y);
ylim([-2, 1]);
grid on;
legend('Y_0', 'Y_1', 'Y_2');
xlabel('x');
```
<img src="bessely.svg" align="middle"/>


## 🔗 Voir aussi

[besselj](../special_functions/besselj.md), [besselh](../special_functions/besselh.md), [besselk](../special_functions/besselk.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

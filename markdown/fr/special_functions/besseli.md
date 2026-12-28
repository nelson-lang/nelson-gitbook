# besseli

Fonction de Bessel modifiée de première espèce.

## 📝 Syntaxe

- I = besseli(nu, Z)
- I = besseli(nu, Z, scale)

## 📥 Argument d'entrée

- nu - ordre : tableau réel.
- Z - argument : tableau réel ou complexe.
- scale - 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

## 📤 Argument de sortie

- I - fonction de Bessel modifiée de première espèce.

## 📄 Description


<b>besseli(nu, Z)</b> calcule la fonction de Bessel modifiée de première espèce I pour chaque élément de NU et Z. 

Les fonctions de Bessel modifiées sont les solutions de l'équation de Bessel modifiée : 
$$z^2 \frac{d^2 w}{dz^2} + z \frac{dw}{dz} - (z^2 + \nu^2) w = 0$$
 

<b>besseli(nu, Z, 1)</b> retourne <b>besseli(nu, Z) .\* exp(-abs(real(Z)))</b>, ce qui évite le dépassement pour les grands arguments. 

NU et Z doivent avoir la même taille, ou l'un des deux peut être un scalaire. 

Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles. 

Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.

## 📚 Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Exemples



```matlab
I = besseli(0:3, 2.5)
```


```matlab
I = besseli(1, 800, 1)
```


```matlab
f = figure();
x = linspace(0, 4, 400);
[N, X] = meshgrid(0:2, x);
I = besseli(N, X);
plot(x, I);
grid on;
legend('I_0', 'I_1', 'I_2');
xlabel('x');
```
<img src="besseli.svg" align="middle"/>


## 🔗 Voir aussi

[besselk](../special_functions/besselk.md), [besselj](../special_functions/besselj.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

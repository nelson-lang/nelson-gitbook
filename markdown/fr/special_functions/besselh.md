# besselh

Fonction de Bessel de troisième espèce (fonction de Hankel).

## 📝 Syntaxe

- H = besselh(nu, Z)
- H = besselh(nu, K, Z)
- H = besselh(nu, K, Z, scale)

## 📥 Argument d'entrée

- nu - ordre : tableau réel.
- K - 1 (défaut) pour la première espèce, 2 pour la seconde espèce.
- Z - argument : tableau réel ou complexe.
- scale - 0 (défaut) ou 1 pour retourner les valeurs mises à l'échelle.

## 📤 Argument de sortie

- H - fonction de Hankel.

## 📄 Description


<b>besselh(nu, K, Z)</b> calcule la fonction de Hankel de première espèce (K = 1), J + iY, ou de seconde espèce (K = 2), J - iY, pour chaque élément de NU et Z. <b>besselh(nu, Z)</b> utilise K = 1. 

<b>besselh(nu, K, Z, 1)</b> retourne <b>besselh(nu, K, Z) .\* exp(-1i \* Z)</b> pour K = 1 et <b>besselh(nu, K, Z) .\* exp(1i \* Z)</b> pour K = 2. 

NU et Z doivent avoir la même taille, ou l'un des deux peut être un scalaire. 

Le résultat est single si une entrée est single, et réel si toutes les parties imaginaires sont nulles. 

Les valeurs sont calculées par un portage C++ des algorithmes d'Amos, pour tout ordre réel et tout argument complexe.

## 📚 Bibliographie

D. E. Amos, Algorithm 644: A portable package for Bessel functions of a complex argument and nonnegative order, ACM Transactions on Mathematical Software, 12 (1986), pp. 265-273.

## 💡 Exemples



```matlab
H = besselh(0, 1, [0.5, 2.5])
```


```matlab
H = besselh(1.5, 2, 3 + 1i, 1)
```


```matlab
f = figure();
x = linspace(0.5, 15, 400);
H = besselh(0, 1, x);
plot(x, real(H), x, imag(H), x, abs(H));
ylim([-1.5, 1.5]);
grid on;
legend('real', 'imag', 'abs');
xlabel('x');
```
<img src="besselh.svg" align="middle"/>


## 🔗 Voir aussi

[besselj](../special_functions/besselj.md), [bessely](../special_functions/bessely.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

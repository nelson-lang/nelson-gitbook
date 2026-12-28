# uihtml

Crée un composant HTML.

## 📝 Syntaxe

- h = uihtml()
- h = uihtml(parent)
- h = uihtml(..., nomPropriete, valeurPropriete)

## 📥 Argument d'entrée

- parent - objet parent.
- nomPropriete, valeurPropriete - paires nom-valeur.

## 📤 Argument de sortie

- h - objet graphique.

## 📄 Description


<b>h = uihtml()</b> crée un composant qui affiche une page HTML dans une figure et échange des données avec elle. 

<b>uihtml fonctionne dans les bureaux WebView et WebAssembly.</b> Les autres modes lèvent l'erreur <b>Nelson:uihtml:webviewDesktopRequired</b>. En WebAssembly, fournissez le code HTML directement dans <b>HTMLSource</b>. Le bureau WebView accepte aussi les fichiers HTML. 

<b>HTMLSource</b> accepte deux formes : du balisage HTML, ou le nom d'un fichier HTML (relatif ou absolu). La valeur est conservée telle quelle. Une URL n'est pas acceptée. 

La page doit définir une fonction globale <b>setup</b> prenant un argument. Elle s'exécute une fois le contenu chargé, puis à chaque fois que <b>HTMLSource</b> prend une valeur différente. Réaffecter la même valeur ne change rien. 

L'objet passé à <b>setup</b> porte la propriété <b>Data</b>, les méthodes <b>addEventListener</b> et <b>removeEventListener</b>, et la méthode <b>sendEventToNelson(nom, données)</b>. Les pages écrites pour d'autres environnements nomment cette dernière méthode autrement et doivent être modifiées. 

La notification est asymétrique. Écrire <b>Data</b> depuis Nelson lève l'événement <b>DataChanged</b> dans la page et n'exécute <b>pas</b> <b>DataChangedFcn</b>. L'écrire depuis la page exécute <b>DataChangedFcn</b>, dont l'événement porte <b>Data</b> et <b>PreviousData</b>, et n'est pas renvoyée vers la page. Écrire une valeur égale à la valeur courante ne notifie personne. 

<b>Data</b> transite en JSON dans les deux sens : une valeur revient donc telle que <b>jsonencode</b> puis <b>jsondecode</b> la laissent. Les entiers reviennent en double, les vecteurs ligne reviennent en colonne, <b>datetime</b> et <b>categorical</b> reviennent en texte, et les valeurs complexes ne peuvent pas être transmises. 

<b>sendEventToHTMLSource</b> envoie un événement nommé à la page, que celle-ci reçoit via <b>addEventListener</b>. Un événement de la page parvient à Nelson via <b>HTMLEventReceivedFcn</b>, dont l'événement porte <b>HTMLEventName</b> et <b>HTMLEventData</b>. Les événements de la page sont délivrés dans l'ordre où elle les a envoyés. 

La page conserve son état lorsqu'elle est masquée, lorsque son onglet n'est pas sélectionné, et lors d'un changement de parent au sein du bureau. Déplacer une figure entre sa propre fenêtre et le bureau ancré n'en fait pas partie : la page change de document, elle est reconstruite et <b>setup</b> s'exécute à nouveau. 

Écrivez une page capable de se reconstruire. <b>Data</b> conserve sa valeur au travers d'une telle reconstruction : lisez-la dans <b>setup</b> et affichez à partir d'elle, plutôt que d'attendre <b>DataChanged</b>, une notification qu'une page neuve a déjà manquée. Une page qui n'affiche que sur <b>DataChanged</b> revient vide, et rejouer la poignée de main ne la sauve pas : écrire la valeur déjà publiée ne notifie personne.

## 💡 Exemple

une page qui lit Data et répond par un événement

```matlab

f = uifigure();
page = ['<html><body><p id="out">waiting</p><script>', ...
  'function setup(h) {', ...
  '  h.addEventListener("DataChanged", function () {', ...
  '    document.getElementById("out").textContent = JSON.stringify(h.Data);', ...
  '  });', ...
  '  h.sendEventToNelson("ready", {});', ...
  '}</script></body></html>'];
h = uihtml(f, 'Position', [10 10 400 200], 'HTMLSource', page);
h.HTMLEventReceivedFcn = @(src, evt) disp(evt.HTMLEventName);
h.Data = struct('temperature', 21.5);

```


## 🔗 Voir aussi

[uifigure](../../../gui/uifigure.md), [jsonencode](../../../json/jsonencode.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->

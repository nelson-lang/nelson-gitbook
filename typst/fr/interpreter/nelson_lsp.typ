#import "nelson_help.typ": *

= nelson-lsp <interpreter:nelson_lsp>

Point d'entrée Language Server Protocol pour les diagnostics de code Nelson.

== Syntaxe

- #raw("nelson-lsp");

== Description

#strong[nelson-lsp]; est un serveur JSON-RPC Language Server Protocol sur l'entrée standard et la sortie standard.

 L'exécutable est destine à être lancé par un éditeur ou un environnement de développement. Il n'ouvre pas d'invite interactive et ne lit pas de fichiers source depuis la ligne de commande. Le client envoie les messages Language Server Protocol sur stdin avec l'en-tête standard #strong[Content-Length];, et le serveur écrit les réponses et notifications JSON-RPC sur stdout.

 Le serveur maintient un modèle léger de document et de workspace. Les documents ouverts sont indexés avec leur texte courant, leur version, leurs diagnostics, leurs symboles, leurs fonctions locales, leurs classes, leurs imports et leurs variables locales. Les racines de workspace sont indexées séparément; chaque racine garde les fichiers #strong[.m]; trouvés, les fonctions publiques, les fonctions locales, les classes, les chemins de modules et un cache invalide par date de fichier, hash de contenu et configuration lint.

 Le serveur publie les diagnostics de l'analyseur de code Nelson pour les buffers ouverts. Les diagnostics utilisent #strong[nelson-lint]; comme source et exposent l'identifiant de règle, la sévérité, le message, la plage de texte, des #strong[data]; stables pour les actions de code ultérieures, les liens d'aide #strong[codeDescription];, #strong[relatedInformation]; et les tags LSP pour les éléments inutilises ou obsolètes lorsque c'est applicable.

 Les éditeurs qui utilisent les diagnostics en pull peuvent appeler #strong[textDocument\/diagnostic]; pour un document ou #strong[workspace\/diagnostic]; pour tous les fichiers sous les racines de workspace initialisées. Les diagnostics workspace reutilisent l'analyse récursive, respectent la configuration partagée d'inclusion et d'exclusion, et prennent en charge les notifications de progression partielle.

 Les corrections rapides sont renvoyées par #strong[textDocument\/codeAction];. Si un diagnostic porte des edits de texte sûrs, le serveur renvoie une action #strong[quickfix]; qui applique ces edits. Pour chaque diagnostic non supprimé, le serveur propose aussi une action de suppression locale qui ajoute #strong[%\#ok\<ID\>]; sur la ligne du diagnostic et une action de suppression fichier en tête du fichier.

 Les actions source incluent #strong[source.fixAll.nelson-lint]; pour toutes les corrections lint sures d'un document, #strong[source.organizeImports]; pour nettoyer les imports et #strong[source.nelson.generateHelpSkeleton]; pour générer une commande de squelette d'aide. Certains diagnostics peuvent aussi proposer des corrections plus riches, comme créer un fichier de fonction manquant ou ajouter un stub de fonction locale.

 Le formatage est exposé par #strong[textDocument\/formatting];, #strong[textDocument\/rangeFormatting]; et #strong[textDocument\/onTypeFormatting];. Le serveur utilise le même coeur de formatage Nelson que #strong[nelson-format]; et renvoie des edits utilisables pour le format-on-save et le formatage déclenché par l'éditeur.

 La surface de navigation et d'édition prend en charge #strong[textDocument\/hover];, #strong[textDocument\/completion];, #strong[completionItem\/resolve];, #strong[textDocument\/signatureHelp];, #strong[textDocument\/definition];, #strong[textDocument\/declaration];, #strong[textDocument\/implementation];, #strong[textDocument\/references];, #strong[textDocument\/documentHighlight];, #strong[textDocument\/prepareRename]; et #strong[textDocument\/rename];. Le renommage est volontairement limite aux edits locaux dans le document courant.

 Les completions couvrent les mots-clés Nelson, les snippets, les variables locales, les fonctions locales, les fonctions du workspace, les classes et les chemins de modules connus. Les requêtes hover renvoient les informations de règle de l'analyseur lorsque le curseur est sur un diagnostic, ou les informations de symbole lorsque le curseur est sur un symbole local ou workspace connu.

 La surface IDE structurelle prend en charge #strong[textDocument\/documentSymbol];, #strong[workspace\/symbol];, #strong[textDocument\/foldingRange];, #strong[textDocument\/selectionRange];, #strong[textDocument\/semanticTokens\/full];, #strong[textDocument\/codeLens]; et #strong[textDocument\/documentLink];. Les semantic tokens identifient les mots-clés, fonctions, variables, classes, propriétés, méthodes, chaînes et commentaires.

 Les code lenses exposent des actions préparées pour lancer le fichier courant, lancer les tests du module et inspecter le nombre d'issues du document courant. Les liens de document sont renvoyés pour les chemins de type fichier trouvés dans le texte source.

 Le provider #strong[workspace\/executeCommand]; accepte #strong[nelson.runFile];, #strong[nelson.runSelection];, #strong[nelson.runTestsForModule];, #strong[nelson.openHelp];, #strong[nelson.lintWorkspace];, #strong[nelson.clearLspCache]; et #strong[nelson.createFunctionFile];. Les commandes renvoient des données structurées que le client peut exécuter ou afficher; le serveur ne modifie pas les fichiers sauf si le client applique explicitement un workspace edit ou un résultat de commande renvoyé.

 La surface actuelle du protocole prend en charge #strong[initialize];, #strong[shutdown];, #strong[exit];, #strong[\$\/cancelRequest];, #strong[workspace\/didChangeConfiguration];, #strong[workspace\/didChangeWorkspaceFolders];, #strong[workspace\/executeCommand];, #strong[workspace\/symbol];, #strong[textDocument\/didOpen];, #strong[textDocument\/didChange];, #strong[textDocument\/didSave];, #strong[textDocument\/didClose];, #strong[textDocument\/willSaveWaitUntil];, #strong[textDocument\/diagnostic];, #strong[workspace\/diagnostic];, #strong[textDocument\/formatting];, #strong[textDocument\/rangeFormatting];, #strong[textDocument\/onTypeFormatting];, #strong[textDocument\/codeAction];, #strong[codeAction\/resolve];, #strong[textDocument\/hover];, #strong[textDocument\/completion];, #strong[completionItem\/resolve];, #strong[textDocument\/signatureHelp];, #strong[textDocument\/definition];, #strong[textDocument\/declaration];, #strong[textDocument\/implementation];, #strong[textDocument\/references];, #strong[textDocument\/documentHighlight];, #strong[textDocument\/prepareRename];, #strong[textDocument\/rename];, #strong[textDocument\/documentSymbol];, #strong[textDocument\/foldingRange];, #strong[textDocument\/selectionRange];, #strong[textDocument\/semanticTokens\/full];, #strong[textDocument\/codeLens]; et #strong[textDocument\/documentLink];.

 La réponse #strong[initialize]; annonce une synchronisation incrémentale du texte, les notifications d'ouverture et de fermeture, les diagnostics en pull, les diagnostics workspace, le formatage de document, le formatage de plage, le formatage on-type, les actions de code avec support de résolution, les informations de hover, la complétion avec support de résolution, l'aide de signature, la navigation vers définition, déclaration et implémentation, les références, les highlights de document, le prépare-rename, les symboles de document, les symboles workspace, les folding ranges, les sélection ranges, les semantic tokens, les code lenses, les liens de document, les commandes exécute, les dossiers workspace et les notifications de sauvegarde. #strong[textDocument\/didChange]; accepte les changements de document complet et les patches incrémentaux avec plage de texte dans l'ordre envoyé par le client.

 Lorsqu'un client envoie des versions de document, les diagnostics publiés pour les documents ouverts incluent la même version. Les diagnostics workspace utilisent #strong[null]; comme version pour les fichiers analyses depuis le disque et la version courante pour les buffers ouverts.

 Les diagnostics workspace prennent en charge #strong[partialResultToken];. Lorsque le token est present, le serveur envoie les éléments de diagnostic via une notification de résultat partiel #strong[\$\/progress]; et renvoie une liste finale vide pour cette requête.

 Les requêtes de hover sur un diagnostic actif renvoient du Markdown avec l'identifiant de règle, le nom de règle, la sévérité, la catégorie, la fixabilité, une description courte, le message du diagnostic et le lien d'aide lorsqu'il existe.

 Les URI de fichier au format #strong[file:\/\/\/]; sont converties en chemins locaux avant l'analyse. Les autres schémas d'URI sont analysés comme un buffer en mémoire nommé #strong[buffer.m];.

 La configuration est partagée avec l'analyseur de code. Lorsqu'un espace de travail contient un fichier de configuration de lint Nelson, les diagnostics suivent les mêmes sévérités et seuils que #strong[checkcode];, #strong[codeIssues]; et #strong[nelson-lint];.

 Les éditeurs peuvent aussi envoyer #strong[workspace\/didChangeConfiguration];. Le serveur accepte les réglages lint sous #strong[settings.nelson.lint];, #strong[settings.nelsonLint];, #strong[settings.nelson-lint];, ou dans un objet de premier niveau contenant #strong[rules]; ou #strong[files];. Les champs pris en charge reprennent la forme de la configuration lint pour #strong[rules];, #strong[files.include]; et #strong[files.exclude];; ces réglages sont appliqués au-dessus de la configuration workspace pour les diagnostics suivants et les buffers ouverts sont rafraîchis.

 L'annulation suit la notification Language Server Protocol #strong[\$\/cancelRequest];. Si une requête en attente est annulée avant son traitement, le serveur renvoie une erreur JSON-RPC avec le code #strong[-32800];.


== Fonction(s) utilisée(s)

checkcode, codeIssues, nelson-lint, nelson-format

== Exemples

Démarrer le serveur depuis un client éditeur.

``````matlab
nelson-lsp
``````

Configuration typique d'une commande éditeur.

``````matlab

{
  "command": "nelson-lsp",
  "args": [],
  "transport": "stdio",
  "filetypes": ["nelson", "m"]
}

``````

Corps minimal d'une requête initialize envoyée après l'en-tête Content-Length.

``````matlab

{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "initialize",
  "params": {
    "processId": null,
    "rootUri": "file:///C:/work/project",
    "capabilities": {}
  }
}

``````

Ouvrir un document et recevoir les diagnostics.

``````matlab

{
  "jsonrpc": "2.0",
  "method": "textDocument/didOpen",
  "params": {
    "textDocument": {
      "uri": "file:///C:/work/project/example.m",
      "languageId": "nelson",
      "version": 1,
      "text": "function y = example(x)\ny = x + 1;\nend\n"
    }
  }
}

``````

Demander les corrections rapides et suppressions pour le buffer courant.

``````matlab

{
  "jsonrpc": "2.0",
  "id": 2,
  "method": "textDocument/codeAction",
  "params": {
    "textDocument": {
      "uri": "file:///C:/work/project/example.m"
    },
    "range": {
      "start": { "line": 0, "character": 0 },
      "end": { "line": 0, "character": 0 }
    },
    "context": {
      "diagnostics": []
    }
  }
}

``````

Appliquer un changement incremental avec une plage de texte.

``````matlab

{
  "jsonrpc": "2.0",
  "method": "textDocument/didChange",
  "params": {
    "textDocument": {
      "uri": "file:///C:/work/project/example.m",
      "version": 2
    },
    "contentChanges": [
      {
        "range": {
          "start": { "line": 1, "character": 5 },
          "end": { "line": 1, "character": 5 }
        },
        "text": " + 1"
      }
    ]
  }
}

``````

Demander les edits de formatage avant sauvegarde.

``````matlab

{
  "jsonrpc": "2.0",
  "id": 3,
  "method": "textDocument/willSaveWaitUntil",
  "params": {
    "textDocument": {
      "uri": "file:///C:/work/project/example.m"
    },
    "reason": 1
  }
}

``````

Mettre à jour les réglages lint depuis un éditeur.

``````matlab

{
  "jsonrpc": "2.0",
  "method": "workspace/didChangeConfiguration",
  "params": {
    "settings": {
      "nelson": {
        "lint": {
          "rules": {
            "NLS0010": { "level": "allow" }
          }
        }
      }
    }
  }
}

``````

Demander les diagnostics workspace après initialize.

``````matlab

{
  "jsonrpc": "2.0",
  "id": 4,
  "method": "workspace/diagnostic",
  "params": {
    "previousResultIds": []
  }
}

``````

Demander les completions a la position courante du curseur.

``````matlab

{
  "jsonrpc": "2.0",
  "id": 5,
  "method": "textDocument/completion",
  "params": {
    "textDocument": {
      "uri": "file:///C:/work/project/example.m"
    },
    "position": { "line": 1, "character": 4 }
  }
}

``````

Demander une commande préparée via le provider de commandes LSP.

``````matlab

{
  "jsonrpc": "2.0",
  "id": 6,
  "method": "workspace/executeCommand",
  "params": {
    "command": "nelson.runFile",
    "arguments": ["file:///C:/work/project/example.m"]
  }
}

``````


== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET

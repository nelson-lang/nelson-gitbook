# nelson.ai.mcp.server

Démarre le serveur MCP Nelson sur l'entrée et la sortie standard.

## 📝 Syntaxe

- nelson.ai.mcp.server()
- nelson.ai.mcp.server('--nelson-display-mode=gui')

## 📄 Description


<b>nelson.ai.mcp.server</b> démarre un serveur MCP stdio exposant des outils adaptés a Nelson. 

Le transport utilise l'entrée standard et la sortie standard. Les messages JSON-RPC MCP sont les seules données écrites sur la sortie standard; les diagnostics vont sur l'erreur standard. 

Le mode d'affichage par défaut est <b>adv-cli</b>. Il permet les commandes graphiques utilisées par <b>create\_nelson\_plot</b> tout en conservant le transport MCP sur la sortie standard. Le mode <b>cli</b> est réservé au texte. Le mode <b>gui</b> indique qu'une session graphique visible est souhaitée, avec un serveur toujours lancé par <b>nelson-adv-cli</b>. 

Les outils exposés sont <b>detect\_nelson\_modules</b>, <b>check\_nelson\_code</b>, <b>lint\_nelson\_code</b>, <b>check\_nelson\_format</b>, <b>evaluate\_nelson\_code</b>, <b>run\_nelson\_file</b>, <b>run\_nelson\_test\_file</b>, <b>format\_nelson\_file</b>, <b>get\_nelson\_help</b>, <b>find\_nelson\_symbol</b>, <b>get\_nelson\_function\_info</b>, <b>get\_nelson\_workspace</b>, <b>get\_nelson\_version</b> et <b>create\_nelson\_plot</b>. 

Les outils bases sur des fichiers résolvent les chemins relatifs depuis la racine de workspace configurée et refusent les chemins hors de cette racine. La racine par défaut est <b>nelsonroot</b>. 

Les appels d'outils retournent à la fois un contenu texte et un contenu structure avec les champs <b>success</b>, <b>output</b>, <b>error</b>, <b>image</b> et <b>duration</b>. 

Les champs longs <b>output</b> et <b>error</b> sont limites par <b>--max-output-characters</b>. Le contenu structure inclut les indicateurs <b>output\_truncated</b> et <b>error\_truncated</b>. 

Certains outils retournent aussi des métadonnées typées dans le champ structure <b>data</b>, par exemple les modules, les compteurs de tests, les informations de version et les métadonnées PNG. 

Le serveur expose aussi des ressources locales en lecture seule sous <b>guidelines://</b> et des prompts réutilisables comme <b>nelson-code-review</b>, <b>nelson-test-author</b> et <b>nelson-plot-agent</b>. 

Ollama peut fournir le modèle local pour un agent compatible MCP. Dans cette configuration, Ollama exécute le modèle, l'agent parle MCP, et <b>nelson.ai.mcp.server</b> expose les outils Nelson a l'agent. 

Le transport JSON-RPC valide la version de protocole <b>2.0</b>, refuse les requêtes invalides et accepte les requêtes par lots. 

Les options serveur peuvent être passées comme chaînes: <b>--initial-working-folder=CHEMIN</b>, <b>--workspace-root=CHEMIN</b>, <b>--max-output-characters=N</b>, <b>--initialize-nelson-on-startup=true\|false</b>, <b>--nelson-display-mode=cli\|adv-cli\|gui</b>, <b>--allow-execution=true\|false</b>, <b>--allow-format=true\|false</b>, <b>--log-folder=CHEMIN</b> et <b>--log-level=error\|warn\|info\|debug</b>.

## 💡 Exemples

Déclarer Nelson dans Codex.

```matlab

codex mcp add nelson -- nelson-adv-cli --quiet --no-ipc --no-user-startup --no-user-modules -e "nelson.ai.mcp.server"

```
Déclarer Nelson avec le mode graphique visible.

```matlab

codex mcp add nelson -- nelson-adv-cli --quiet --no-ipc --no-user-startup --no-user-modules -e "nelson.ai.mcp.server('--nelson-display-mode=gui')"

```
Utiliser Nelson MCP avec un agent base sur Ollama.

```matlab

# Terminal 1: demarrer Ollama et verifier qu'un modele est disponible.
ollama serve
ollama pull llama3.2

# Terminal 2: configurer l'agent compatible MCP avec:
#   fournisseur modele: Ollama
#   endpoint modele: http://127.0.0.1:11434
#   nom du modele: llama3.2
#   nom du serveur MCP: nelson
#   commande du serveur MCP:
nelson-adv-cli --quiet --no-ipc --no-user-startup --no-user-modules -e "nelson.ai.mcp.server('--workspace-root=D:/work/nelson-project --nelson-display-mode=adv-cli --max-output-characters=200000')"

```
Configuration MCP générique de style JSON pour un agent base sur Ollama.

```matlab

{
  "model": {
    "provider": "ollama",
    "baseUrl": "http://127.0.0.1:11434",
    "name": "llama3.2"
  },
  "mcpServers": {
    "nelson": {
      "command": "nelson-adv-cli",
      "args": [
        "--quiet",
        "--no-ipc",
        "--no-user-startup",
        "--no-user-modules",
        "-e",
        "nelson.ai.mcp.server('--workspace-root=D:/work/nelson-project --nelson-display-mode=adv-cli --allow-execution=true --allow-format=true')"
      ]
    }
  }
}

```
Prompt a donner a un agent Ollama avec outils Nelson.

```matlab

Utilise le serveur MCP Nelson.
Appelle d'abord get_nelson_workspace.
Appelle ensuite get_nelson_help pour "plot".
Cree et execute un script Nelson qui trace sin(0:0.1:10).
Retourne le chemin PNG produit par create_nelson_plot et resume la sortie Nelson.

```


## 🔗 Voir aussi

[nelson.ai.ask](../ai/nelson.ai.ask.md), [nelson.ai.mcp.info](../ai/nelson.ai.mcp.info.md), [mcpusage](../ai/mcpusage.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

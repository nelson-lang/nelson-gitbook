#import "nelson_help.typ": *

= Intégration IA et MCP.

== Functions

- #nlink(<ai:mcpusage>)[mcpusage]: Utiliser Nelson via MCP depuis un agent IA.
- #nlink(<ai:nelson.ai.acp.permissionMode>)[nelson.ai.acp.permissionMode]: Lit ou définit le mode de permission d'accès aux fichiers de l'assistant.
- #nlink(<ai:nelson.ai.agent>)[nelson.ai.agent]: Execute une boucle d'assistant agentique capable d'appeler des outils Nelson.
- #nlink(<ai:nelson.ai.ask>)[nelson.ai.ask]: Interroge un fournisseur IA externe depuis Nelson.
- #nlink(<ai:nelson.ai.attachImage>)[nelson.ai.attachImage]: Attache une image aux options IA pour un modèle de vision.
- #nlink(<ai:nelson.ai.isAssistantEnabled>)[nelson.ai.isAssistantEnabled]: Vrai lorsque l'interface de l'assistant IA est activee.
- #nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install]: Installe un paquet de compétence de l'assistant.
- #nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed]: Liste les paquets de compétence installés de l'assistant.
- #nlink(<ai:nelson.ai.marketplace.remove>)[nelson.ai.marketplace.remove]: Supprime un paquet de compétence installé de l'assistant.
- #nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search]: Recherche dans le catalogue de la marketplace de compétences.
- #nlink(<ai:nelson.ai.mcp.call>)[nelson.ai.mcp.call]: Appelle un outil de l'assistant Nelson dans la session courante.
- #nlink(<ai:nelson.ai.mcp.info>)[nelson.ai.mcp.info]: Retourne les informations du serveur MCP Nelson.
- #nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server]: Démarre le serveur MCP Nelson sur l'entrée et la sortie standard.
- #nlink(<ai:nelson.ai.models>)[nelson.ai.models]: Liste les modèles disponibles chez un fournisseur IA.
- #nlink(<ai:nelson.ai.options>)[nelson.ai.options]: Crée les options pour les requêtes a un fournisseur IA.
- #nlink(<ai:nelson.ai.skills>)[nelson.ai.skills]: Liste les compétences disponibles de l'assistant.


#nested[
#pagebreak(weak: true)
#include "mcpusage.typ"
#pagebreak(weak: true)
#include "nelson.ai.acp.permissionMode.typ"
#pagebreak(weak: true)
#include "nelson.ai.agent.typ"
#pagebreak(weak: true)
#include "nelson.ai.ask.typ"
#pagebreak(weak: true)
#include "nelson.ai.attachImage.typ"
#pagebreak(weak: true)
#include "nelson.ai.isAssistantEnabled.typ"
#pagebreak(weak: true)
#include "nelson.ai.marketplace.install.typ"
#pagebreak(weak: true)
#include "nelson.ai.marketplace.installed.typ"
#pagebreak(weak: true)
#include "nelson.ai.marketplace.remove.typ"
#pagebreak(weak: true)
#include "nelson.ai.marketplace.search.typ"
#pagebreak(weak: true)
#include "nelson.ai.mcp.call.typ"
#pagebreak(weak: true)
#include "nelson.ai.mcp.info.typ"
#pagebreak(weak: true)
#include "nelson.ai.mcp.server.typ"
#pagebreak(weak: true)
#include "nelson.ai.models.typ"
#pagebreak(weak: true)
#include "nelson.ai.options.typ"
#pagebreak(weak: true)
#include "nelson.ai.skills.typ"
]

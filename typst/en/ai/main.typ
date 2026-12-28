#import "nelson_help.typ": *

= AI and MCP integration.

== Functions

- #nlink(<ai:mcpusage>)[mcpusage]: Use Nelson through MCP from an AI agent.
- #nlink(<ai:nelson.ai.acp.permissionMode>)[nelson.ai.acp.permissionMode]: Get or set the assistant file-access permission mode.
- #nlink(<ai:nelson.ai.agent>)[nelson.ai.agent]: Run an agentic assistant loop that can call Nelson tools.
- #nlink(<ai:nelson.ai.ask>)[nelson.ai.ask]: Ask an external AI provider from Nelson.
- #nlink(<ai:nelson.ai.attachImage>)[nelson.ai.attachImage]: Attach an image to the AI options for a vision model.
- #nlink(<ai:nelson.ai.isAssistantEnabled>)[nelson.ai.isAssistantEnabled]: True when the AI assistant UI is enabled.
- #nlink(<ai:nelson.ai.marketplace.install>)[nelson.ai.marketplace.install]: Install an assistant skill package.
- #nlink(<ai:nelson.ai.marketplace.installed>)[nelson.ai.marketplace.installed]: List the installed assistant skill packages.
- #nlink(<ai:nelson.ai.marketplace.remove>)[nelson.ai.marketplace.remove]: Remove an installed assistant skill package.
- #nlink(<ai:nelson.ai.marketplace.search>)[nelson.ai.marketplace.search]: Search the assistant skill marketplace catalog.
- #nlink(<ai:nelson.ai.mcp.call>)[nelson.ai.mcp.call]: Invoke a Nelson assistant tool in the current session.
- #nlink(<ai:nelson.ai.mcp.info>)[nelson.ai.mcp.info]: Return Nelson MCP server information.
- #nlink(<ai:nelson.ai.mcp.server>)[nelson.ai.mcp.server]: Start Nelson MCP server on standard input and output.
- #nlink(<ai:nelson.ai.models>)[nelson.ai.models]: List models available from an AI provider.
- #nlink(<ai:nelson.ai.options>)[nelson.ai.options]: Create options for AI provider requests.
- #nlink(<ai:nelson.ai.skills>)[nelson.ai.skills]: List the available assistant skills.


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

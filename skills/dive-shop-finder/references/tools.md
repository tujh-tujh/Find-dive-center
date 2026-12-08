# Tools — actions and what they are called

The skill names actions, not tools. Use whatever your app provides for each action.

| Action | Claude (Claude Code / claude.ai) | Codex | OpenCode | If missing |
|---|---|---|---|---|
| web search | WebSearch / web search | web search (enable it in Codex config if off) | websearch (or an MCP search server) | Ask the user to enable web access; without it, stop and say so |
| fetch a page | WebFetch / web fetch | fetch via its web tool, if enabled (the sandbox usually blocks shell network access) | webfetch | Use search-result snippets and label them "snippet only" |
| map / places search | a places or maps tool, if connected | — | — | Web search "<destination> dive shop" and the agency locators; note "no places tool" in Sources |
| browser | Claude in Chrome, built-in browser | — | — | Skip; list the page as blocked in Sources |
| read / write a file | Read / Write | shell or apply_patch | read / write | Use the chat fallback in references/setup.md |

Do not invent a tool. If an action is unavailable, say which one under "Sources checked / blocked".

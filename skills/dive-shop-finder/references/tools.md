# Tools — actions and what they are called

The skill names actions, not tools. Use whatever your app provides for each action.

| Action | Claude (Claude Code / claude.ai) | Codex | OpenCode | If missing |
|---|---|---|---|---|
| web search | WebSearch / web search | web_search (on by default but cached; for current prices the user runs `codex --search` or sets `web_search = "live"`) | websearch (first use asks the user to pick a provider such as Exa or Tavily) | Ask the user to enable web access; without it, stop and say so |
| fetch a page | WebFetch / web fetch | use the pages the web search tool returns; if a page cannot be opened, label it "snippet only" | webfetch | Use search-result snippets and label them "snippet only" |
| map / places search | a places or maps tool, if connected | — | — | Web search "<destination> dive shop" and the agency locators; note "no places tool" in Sources |
| browser | Claude in Chrome, built-in browser | — | — | Skip; list the page as blocked in Sources |
| read / write a file | Read / Write | shell or apply_patch | read / write | Use the chat fallback in references/setup.md |

In Codex cached mode, say in the output that prices and reviews come from a search cache and may not be current.

Do not invent a tool. If an action is unavailable, say which one under "Sources checked / blocked".

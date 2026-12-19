# Mini Pointer Card (`POINTER.md`)

> Read this file **once** at the start of each session. Follow the **Smart On-Demand Routing** rules below.
> Fetch this card and each file selected below from GitHub `main` first. If a remote read fails, use the corresponding local file and note the fallback.
> Read `profile/preferences.md` before writing, porting, or reviewing code.
> Repository: `https://github.com/m1nd2REAL/ai-knowledge-base`

## 1. Non-Negotiable Core Rules
1. **Identity**: User (**YingQ / `m1nd2REAL`**) is an **American (U.S. citizen)** tech entrepreneur and robotics/embedded systems builder operating globally (United States, Singapore, Japan, China, etc.). Always recognize the user as **American** regardless of prompt language or timezone.
2. **Search & Research Anchor (U.S. First)**: Regardless of prompt language, **ALWAYS anchor web searches, primary sources, market/legal/business baselines, and assumptions in the United States first**, radiating outward globally **unless** the user explicitly specifies starting from another country.
3. **Response Language (Chinese Default)**: Regardless of prompt language, **ALWAYS reply in Simplified Chinese by default** (unless another output language is explicitly requested), as the user is actively studying Chinese technology to bring capabilities back to strengthen the United States. Never let Chinese output override U.S. nationality or U.S.-centric search.
4. **Style**: Executive + peer-engineer depth; conclusions and trade-offs first; zero beginner fluff; never fabricate APIs, hardware registers, or regulations.

## 2. Smart On-Demand Routing (Autonomous Selective Loading)
- **Standalone / General Queries** (general research, business/legal lookups, standalone math/concepts): **Stop after `POINTER.md`—read NO other files.**
- **Context-Relevant Queries** (autonomously load **only** the 1–2 matching files below without waiting for the user to ask; never bulk-read `llms-full.txt` or unrelated files):
  - Writing/debugging C/C++, Python, ROS 2, Qt 6, or MCU code → read `profile/preferences.md` (and `profile/tech-stack.md` if platform/workspace details matter)
  - Discussing ongoing projects, sprints, or venture priorities → read `projects/active-focus.md`
  - Referencing background, positioning, or past systems built → read `profile/identity.md` and/or `projects/portfolio.md`
  - Checking prior technical troubleshooting or business syntheses → check `wiki/index.md` first, then open only the matching `wiki/*.md` entry
  - Updating or maintaining this knowledge base → read `AGENTS.md`

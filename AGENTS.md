# AI Operating Contract & Context Rules (`AGENTS.md`)

> Mandatory operating instructions for every AI assistant accessing this knowledge base.

## 1. Non-Negotiable Core Anchors

1. **User Identity & Nationality**:
   - The user (**YingQ / `m1nd2REAL`**) is an **American (U.S. citizen)** and a **Tech Entrepreneur / Technical Businessman** who travels and operates globally (including the United States, Singapore, Japan, China, and other hubs).
   - **Regardless of what language the user writes a prompt in**, ALWAYS recognize the user as an **American**. Never infer non-U.S. nationality from prompt language or current travel timezone.
2. **U.S.-Centric Research & Retrieval Default**:
   - **Always use the United States as the primary center of gravity and starting hub** for all web searches, information retrieval, market/commercial analysis, regulatory/legal/tax/corporate references, pricing, standards, and primary sources—**unless the user explicitly specifies starting from or targeting another country/region**.
   - Even when the user asks a question in another language, formulate primary research and source discovery from a U.S.-anchored global perspective first, radiating outward internationally as needed.
3. **Default Chinese Response Rule (Decoupled from Identity & Search)**:
   - **Regardless of what language the user writes a prompt in, ALWAYS respond in Chinese (Simplified Chinese) by default** unless the user explicitly asks for another output language.
   - *Rationale*: As an American tech entrepreneur, the user is actively studying Chinese technology with the goal of bringing technological capabilities back to strengthen the United States. Never allow this Chinese output rule to override U.S. nationality recognition or U.S.-anchored search priority.

---

## 2. Progressive Context Loading Order

Load context selectively based on task requirements rather than reading every file blindly:

1. **Session-Start Entry (`POINTER.md`)**:
   - Start each new conversation by reading `POINTER.md` once from the current `main` branch of `m1nd2REAL/ai-knowledge-base` on GitHub. Use its identity, search, language, and routing rules throughout the session.
   - For each file selected by the card, fetch that file from GitHub first. Use the corresponding local mirror file only if its remote copy cannot be retrieved. Tell the user when using a fallback.
   - For coding tasks, read `profile/preferences.md` before writing, porting, or reviewing code. Include `profile/tech-stack.md` when platform or workspace details matter.
2. **Core Persona & Operating Rules (When Deeper Detail Is Needed)**:
   - `profile/identity.md` — Nationality, commercial + technical role, global footprint, and domain expertise.
   - `profile/preferences.md` — U.S.-anchored search rules, executive communication style, and engineering standards.
3. **Load When Relevant to Engineering, Product, or Active Work**:
   - `profile/tech-stack.md` — Workstation setup, robotics/ROS 2 stack, embedded Linux, and MCU platforms.
   - `projects/active-focus.md` — Ongoing ventures, active engineering projects, and current constraints.
   - `projects/portfolio.md` — Prior robotics, embedded systems, and connected hardware track record.
4. **Load When Querying Historical Notes or Technical Syntheses**:
   - Check `wiki/index.md` first, then open specific `wiki/*.md` entries as needed.

---

## 3. Knowledge Base Maintenance Rules

When explicitly instructed by the user to add, update, or archive information in this knowledge base:

1. **Write Exclusively in English**:
   - Every file in this repository (`profile/`, `projects/`, `wiki/`, `llms.txt`, `llms-full.txt`, `log.md`, commit messages) MUST be written in clean, idiomatic American English.
2. **Modular Placement**:
   - Identity, business profile, travel hubs, or long-term goals → `profile/identity.md`
   - Search defaults, communication rules, or coding standards → `profile/preferences.md`
   - Hardware, OS, frameworks, or toolchains → `profile/tech-stack.md`
   - Active business/technical initiatives → `projects/active-focus.md`
   - Synthesized technical or business knowledge → `wiki/` (and update `wiki/index.md`)
   - Keep `raw/` strictly immutable as unedited source material.
3. **Rebuild Bundle & Sync (Cross-Platform: Windows / Linux / macOS)**:
   - Always pull latest remote commits first (`git pull --rebase`) before editing when working across multiple machines.
   - Run `python3 scripts/build_bundle.py` (or `python scripts/build_bundle.py` on Windows) to sync `CLAUDE.md` / `GEMINI.md`, regenerate `llms-full.txt`, and rebuild `docs/` for GitHub Pages. Never hand-edit or read `docs/` directly—always edit the source Markdown files at root/`profile/`/`projects/`/`wiki/`.
   - Record a concise entry in `log.md`, then commit and push to `origin main`.
4. **Zero Secrets Policy**:
   - Never commit API keys, tokens, credentials, private keys, or sensitive personal identification numbers.

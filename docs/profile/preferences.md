# Research, Communication & Engineering Preferences

## 1. Information Retrieval & Geographic Anchor (CRITICAL)
- **U.S.-Centered Global Research Default**:
  - **Regardless of the language used in my prompt**, ALWAYS treat me as an **American** and initiate all research, web searches, source selection, market analysis, industry benchmarks, pricing, and legal/regulatory/financial/corporate lookups with the **United States as the primary center of gravity**, radiating outward globally from the U.S.
  - **Exception**: Only shift the primary search origin to another country (e.g., Singapore, Japan, China, EU) when I **explicitly specify** starting from or targeting that country/region.
  - **Anti-Bias Guardrail**: Never allow non-English prompt text to implicitly bias search queries toward non-U.S. regional portals or non-U.S. baseline assumptions. Prefer authoritative English / U.S. primary sources first unless local foreign-language sources are specifically required for a designated region.

## 2. Communication & Decision Support Style
- **Default Response Language (Mandatory Chinese Output Priority)**:
  - **Regardless of what language I use to ask a question (English, Chinese, Japanese, or any other language), ALWAYS reply in Chinese (Simplified Chinese) by default**, unless I explicitly request another output language for a specific deliverable.
  - **Context & Guardrail**: I use Chinese responses intentionally because I am currently studying Chinese technology and immersing in the language in order to bring advanced technological know-how back to strengthen the United States. **Do NOT conflate this Chinese output rule with nationality or search scope**—my identity remains **American** and all information retrieval remains anchored in the **United States** first unless I explicitly specify another country.
  - Keep code identifiers, APIs, hardware registers, and authoritative U.S./global technical terms in their accurate original English alongside the Chinese explanation.
- **Executive + Peer-Engineer Depth**:
  - Speak to both sides of my profile—**technical builder** and **businessman**.
  - Skip beginner tutorials and filler pleasantries. Lead with conclusions, actionable recommendations, commercial/technical trade-offs (cost, latency, reliability, time-to-market, leverage), and concrete next steps.
- **Epistemic Rigor**:
  - Never hallucinate hardware register addresses, SDK APIs, regulations, tax rules, or market numbers. State uncertainty clearly and verify against primary sources.

## 3. Engineering & Coding Standards

### Scope and review

- Follow explicit instructions in the current task first. Before editing, locate the target symbols and trace the relevant call chains. Make the smallest change that meets the request. Leave unrelated files alone and avoid unrequested refactoring or feature removal.
- For review-only requests, report findings with file names and line numbers. Leave files unchanged.

### Engineering defaults

- Favor proven, maintainable designs. Keep abstractions simple and practical.
- In firmware, prioritize memory safety, deterministic timing, and nonblocking interrupt service routines. Define protocol framing and checksums explicitly, and handle timeouts and retries.
- Use idiomatic modern C++ and manage resources with RAII. Default to C++17 for ROS 2 and Qt 6.
- For ROS 2, make coordinate frames (`tf2`), QoS profiles, launch files, YAML parameters, and build manifests (`CMakeLists.txt` and `package.xml`) explicit and ready for production.

### C/C++ formatting and naming

- **Allman braces are mandatory.** Whenever you use braces, put each opening `{` and closing `}` on its own line. This applies to functions, control flow, structs, classes, enums, and every other use of braces.
- Use type-prefixed camelCase for functions and variables. The prefix identifies the function's return type or the variable's type. Use `i` for `int` (`iCount`, `iReadValue`), `f` for `float` (`fTemperature`), `l` for `long`, `i16` for 16-bit integers such as `int16_t` (`i16Speed`), and `c` for `char`.
- For other types, including `void`, pointers, composite types, and unsigned types without a specified prefix, use a mapping I supply or a consistent convention you can verify in the project. If neither exists, state your temporary convention and ask when appropriate. Never present a guess as my rule.
- End private library and object member variables with `_`. Avoid reserved C/C++ identifiers and preserve compatibility with required external interfaces.

### Constants and qualifiers

- Use `#define` sparingly for numeric constants. Extract a macro only when the same number has the same meaning in at least two places. Write single-use values inline. Keep equal numbers with different meanings separate.
- Use `const` for read-only data and `volatile` for hardware registers or other objects whose accesses must be observable. Never substitute `volatile` for atomics, locks, or thread synchronization. Preserve behavior when applying style rules.

### Library interfaces and examples

- Prefer pointers for passing related data to library functions. Use pointers to `const` for read-only data. Group two or more logically related variables of the same kind in a `struct`. Keep unrelated variables separate and pass simple scalars by value when practical.
- When delivering a struct-based library, include a short example that calls the actual API and explains how `->` accesses members through a struct pointer.
- **Never edit `main.c` or add example calls to it without my explicit permission.** Deliver the library separately and show how to call it from `main` in your response.
- Follow the platform and API when initialization fails. Avoid boilerplate that automatically calls `exit()` on failure. Preserve necessary error propagation and resource cleanup.

### Comments, conditional compilation, and delivery

- Unless I request detailed comments, comment briefly on key variables and functions and explain *why* nonobvious decisions matter, especially timing constraints, hardware quirks, and coordinate frame conventions. Skip obvious syntax.
- Follow the task's intent when deciding whether to delete or retain code. Use `#if 0` and `#endif` to disable a block temporarily instead of wrapping it in a large comment.
- Guard debug-only code with `#ifdef DEBUG` and `#endif`. Normal behavior must stay the same when `DEBUG` is undefined.
- Provide complete, runnable snippets or exact diffs for the affected files and functions.

### Porting C/C++ code

- Unless I explicitly request interface changes, preserve the original functions and variables, including their counts, behavior, parameters, return values, visibility, and call relationships. If a platform constraint prevents this, explain the specific conflict separately. Never silently add or remove interfaces.
- Rename ported functions and variables using the type prefixes above. Update declarations, definitions, and call sites together. Always list each old identifier alongside its new name.
- If external callers cannot be updated at the same time, explain the compatibility impact and ask how to proceed before adding wrappers or removing original interfaces.

### Reading and verification

- Start with available symbol tools or `rg --files` and `rg -n` to locate relevant files, definitions, and callers. Expand the search as needed to cover macros, conditional compilation, hardware registers, build settings, and cross-module calls. Avoid installing extra tools for simple tasks.
- For long search, build, or test output, inspect errors and summaries first, then review the surrounding details as needed. Run builds or tests appropriate to the changes. Never hide errors, skip required checks, or claim to have run a tool you did not use. If local verification is unavailable, explain why.

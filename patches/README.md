# Patch Queue

Keep AgentSeek-specific changes small, reviewable, and easy to reapply.

Patch files should be named with a stable order:

```text
0001-oceanbase-seekdb-sql-compatibility.patch
0002-agentseek-runtime-defaults.patch
```

Each patch must explain:

- Why the patch exists.
- Whether it should be upstreamed to Phoenix.
- Which Phoenix upstream version last applied cleanly.
- Which smoke test protects it.

During the initial migration, this directory is intentionally empty until the
current Phoenix MySQL port is audited against upstream Phoenix.

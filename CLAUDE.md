# agent-bus

## Cloud sessions

A SessionStart hook (`.claude/settings.json`) runs `scripts/cloud-setup.sh` when `CLAUDE_CODE_REMOTE=true`; it runs `uv sync`. To do it by hand and test:

```bash
bash scripts/cloud-setup.sh
uv run python -m unittest -q
```

The package has no dependencies and no dev group, so `uv run pytest` only works if pytest is on the system PATH; use `uv run --with pytest pytest -q` for pytest output. `uv.lock` is ignored on purpose: this is a library, consumers resolve their own versions.

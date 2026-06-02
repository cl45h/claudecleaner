# claudecleaner

Redact sensitive strings from Claude Code history, memory and settings.

## What it does

Searches recursively through `~/.claude/` (history, transcripts, memories, commands, settings) and replaces a string you specify with a redacted placeholder.

Useful when you accidentally paste an API key, password or personal data in a Claude Code session and want to remove it from all local files.

## Usage

```bash
./redact_string.sh
```

You will be prompted for:
- **String to redact** — typed silently (not shown on screen)
- **Replacement** — defaults to `REDACTED` if left empty

## Example

```
String a redactar: 
Reemplazo [REDACTED]: 

Buscando en ~/.claude/ (memorias, historial, comandos, settings)...

Cleaned: /home/user/.claude/history.jsonl
Cleaned: /home/user/.claude/projects/abc123.jsonl

Listo — 2 archivo(s) limpiado(s).
```

## Notes

- Does not affect Claude's cloud/server-side history, only local files
- Run it again after each Claude session where sensitive data was shared
- The replacement string is shown in plain text — keep it generic (e.g. `REDACTED`)

# Enable WebSearch and WebFetch in Claude Code

This helper adds Claude Code's built-in `WebSearch` and `WebFetch` tools to the allowed permissions list in `~/.claude/settings.json`.

## Install on Linux

```bash
unzip Webfetch-claude.zip
cd Webfetch-claude
chmod +x enable-web-tools.sh
./enable-web-tools.sh
```

The script requires Bash and Python 3. It creates a timestamped backup of an existing settings file and preserves other settings while adding the two tool permissions.

## Finish

1. Restart Claude Code.
2. Run `/permissions`.
3. Check that `WebSearch` and `WebFetch` are listed as allowed.

## Notes

These are native Claude Code tools. This script only updates permission settings; availability can still depend on your Claude Code version, account, and environment.

`settings.example.json` is an example only. Do not overwrite an existing settings file with it unless you intend to replace your other settings.

# Troubleshooting

**Navigator doesn't seem to be running (Claude Code).**
Ask "which workflow are you following?". If it doesn't name Navigator: check you trusted the folder; check `.claude/hooks/navigator-context.sh` is executable (`chmod +x`); run it by hand with `CLAUDE_PROJECT_DIR=$PWD .claude/hooks/navigator-context.sh` and look for the playbook. On Windows without Git Bash, the hook can't run; AGENTS.md still points Claude to the playbook.

**Navigator doesn't seem to be running (Copilot).**
Pick **navigator** in the agent picker. Check `.github/agents/navigator.agent.md` exists; if not, run `bash scripts/agentic/sync.sh`.

**Navigator doesn't seem to be running (Cursor).**
Check `.cursor/rules/navigator.mdc` exists and shows as "Always" in Cursor's rules settings.

**It asks too many questions.**
Say "skip the questions". If it keeps asking what the code could answer, add the fact to AGENTS.md Project facts or Conventions.

**It asks no questions on vague work.**
Say "go deeper". If this happens often, tell the kit owner; the rule for when to ask may need tightening.

**A skill isn't found.**
Community skills are optional; Navigator does the step itself and says which skill was missing. For our own skills, run `bash scripts/agentic/check.sh`, then `bash scripts/agentic/sync.sh`.

**`check.sh` says the tool copies are out of date.**
Someone edited a source without syncing, or edited a generated file. Run `bash scripts/agentic/sync.sh` and commit the result.

**CI fails with "touches a risk path".**
The change is Critical. Put `Level: Critical` in the PR description and run `critical-readiness`. If the path shouldn't be a risk path, change `RISK_PATHS` in the workflow and AGENTS.md together.

**CI secret scan fails.**
Remove the secret, rotate it (it's in git history now), and install the pre-commit hook so it's caught before the next commit.

**Spike branch can't merge.**
That's by design. Redo the work at Standard on a new branch, using what the spike taught you.

**The reviewer finds something wrong.**
Navigator checks each finding against the code and pushes back with a reason when one is wrong. You have the final say.

**Install script said "kept existing" for AGENTS.md or CLAUDE.md.**
Your repo already had one. Merge the kit's sections in by hand from `template/AGENTS.md`, keeping your own facts.

**Windows: `check.sh` says "tool copies out of date" on a fresh repo.**
Git converted line endings. The template's `.gitattributes` forces LF; if your repo predates it, copy that file in, then run `git add --renormalize .` and `git rm --cached -r . && git reset --hard`.

**Windows: `tests/test-kit.sh` fails the JSON and YAML checks.**
It calls `python3` and needs PyYAML. Install Python, `python -m pip install pyyaml`, and make sure `python3` is on the PATH (the Microsoft Store stub doesn't count).

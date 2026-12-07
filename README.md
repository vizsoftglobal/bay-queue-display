# Bay Queue Display Software

Truck queue display software for a refinery loading area with 60 bays, by Vizsoft for Ascent Networks.
This repo holds everything from the planning conversation so the work can continue on another computer.

**Private repo.** It contains client details, commercial terms and a signature image.

## Continue on another PC

1. Install [Git](https://git-scm.com/downloads) and the [GitHub CLI](https://cli.github.com/).
2. Sign in to GitHub as the account that owns this repo:

   ```bash
   gh auth login
   ```

3. Download the repo:

   ```bash
   gh repo clone vizsoftglobal/bay-queue-display
   ```

4. Open the Claude desktop app, go to the Code tab, and choose the `bay-queue-display` folder as the project folder. In a terminal, `cd bay-queue-display` and run `claude` does the same.
5. Send this as the first message:

   > Read CLAUDE.md and docs/HANDOFF.md, then tell me where we stand and what the next step is.

The new session does not remember the old chat. It learns everything from the files here, so step 5 matters.

## Save your work back

After working on the other PC, ask Claude to "update docs/HANDOFF.md, commit and push", or run:

```bash
git add -A
```

```bash
git commit -m "Update"
```

```bash
git push
```

## What is in here

| Path | What it is |
|---|---|
| `docs/HANDOFF.md` | **Start here.** Current state, decisions, scope, open questions, next steps |
| `docs/requirements/` | The tender text, the client's email and the wish list, word for word |
| `docs/BLM616L1-protocol-text.txt` | Text of the display protocol manual |
| `reference/` | The protocol PDF, the old software screenshot, and the earlier proposal used as a template |
| `proposal/` | The proposal PDF for this project and the source to rebuild it |
| `conversation/conversation.md` | The whole conversation in readable form |
| `CLAUDE.md` | Instructions Claude reads automatically when it opens this folder |

## Not in this repo

The raw session export (a 27 MB zip with every tool call) is not included, because it may hold
machine details that should not be uploaded. It was saved on the original Mac at
`~/Downloads/session-export-1796626715938.zip`. `conversation/conversation.md` has everything that was said.

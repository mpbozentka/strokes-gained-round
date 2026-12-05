# Strokes Gained Round

Tell an AI about your round the way you'd tell a friend, and get back real strokes gained numbers: off the tee, approach, around the green and putting, compared against the PGA TOUR benchmark.

> "Driver down the right side, 157 left in the rough. Wedge into the back bunker. Splashed out to 10 feet, two-putted for bogey."

You don't need to know anything about code. Setup takes about five minutes, and you do it once.

**Pick your app:** [Claude](#claude) · [ChatGPT](#chatgpt) · [Codex](#codex)

---

## Claude

Works on every Claude plan, including Free, on the website, desktop app or phone app (setup is easiest on a computer).

1. **Download the skill:** [strokes-gained-round.zip](https://github.com/mpbozentka/strokes-gained-round/releases/latest/download/strokes-gained-round.zip). Don't unzip it. Claude wants the zip.
2. Go to [claude.ai](https://claude.ai) and open **Settings → Capabilities**. Make sure **Code execution** is turned on. The skill can't do its math without it.
3. Open **Customize → Skills**, click **+**, choose **Create skill → Upload a skill**, and pick the zip you downloaded.
4. Make sure the skill's switch is on. That's it.

Start a new chat and use the [starter message](#describe-your-round). Claude uses the skill automatically.

> Menus move around. If you can't find **Skills**, search Claude's help center for "use skills in Claude".

## ChatGPT

**Use the ChatGPT desktop app if you can.** It's the setup that's been tested start to finish.

### ChatGPT desktop app (Mac)

1. Download [strokes-gained-round.zip](https://github.com/mpbozentka/strokes-gained-round/releases/latest/download/strokes-gained-round.zip) and double-click it to unzip. Move the `strokes-gained-round` folder somewhere it can stay, like **Documents**. ChatGPT reads it from there every time.
2. In the ChatGPT app, choose **File → New Project…** from the menu bar. Name it "Strokes Gained".
3. Under **Source folders**, click **Add** and pick the `strokes-gained-round` folder. Click **Create project**, then **Trust folder** when it asks.
4. Start a new chat in the project and switch the toggle at the top of the window from **Chat** to **Work**. This step matters: in Chat mode ChatGPT ignores the folder and guesses at the math.

Use the [starter message](#describe-your-round). When it's working you'll see "Ran a command" in its activity. That's the calculator.

### ChatGPT website

Uses a ChatGPT **Project**, which remembers files and instructions for every chat inside it.

1. Download [strokes-gained-chatgpt.zip](https://github.com/mpbozentka/strokes-gained-round/releases/latest/download/strokes-gained-chatgpt.zip) and double-click it to unzip. Inside you'll find `paste-into-instructions.txt` and a folder called `files-to-upload` with four files.
2. At [chatgpt.com](https://chatgpt.com), hover over **Projects** in the sidebar and click **+** (New project). Name it "Strokes Gained".
3. Click the project's **⋯** menu → **Project settings**. Open `paste-into-instructions.txt`, copy everything, paste it into **Instructions**, and click **Save**.
4. Open the project's **Sources** tab, click **Add sources**, and upload all four files from `files-to-upload`. Don't upload the instructions file.

Start a new chat inside the project and use the [starter message](#describe-your-round).

**If the upload fails with a storage limit error**, or ChatGPT says it can't run the calculator, attach the four files directly to your chat message with the **+** button and ask again. If it starts doing the math in its head instead, stop it. Those numbers aren't trustworthy, which is why the calculator exists.

**On a ChatGPT Business, Enterprise or Edu account?** You may have a **Skills** page instead (Plugins → Skills → Add → Upload from your computer). Upload the Claude zip from step 1 of the [Claude](#claude) section. Same file, works there too.

> Custom GPTs are being retired by OpenAI in December 2026, so this setup doesn't use them.

## Codex

Codex reads the skill as-is. You need to put the folder in the right place on your computer.

1. Download [strokes-gained-round.zip](https://github.com/mpbozentka/strokes-gained-round/releases/latest/download/strokes-gained-round.zip) and double-click it to unzip. You'll get a folder called `strokes-gained-round`.
2. Move that folder into a folder called `.codex/skills` inside your home folder. Create `skills` if it doesn't exist.
   - **Mac:** in Finder press **Cmd + Shift + G**, type `~/.codex`, press Enter. Press **Cmd + Shift + .** if you need to see hidden folders.
   - **Windows:** paste `%USERPROFILE%\.codex` into File Explorer's address bar.
3. Restart Codex. Type `/skills` to confirm it loaded.

---

## Describe your round

Copy this into a new chat:

```
Use the strokes gained skill to analyze my round. I'll describe each hole: the hole length, par, each shot's distance to the hole and where the ball was sitting, any penalties, and my score. Ask me for anything essential I leave out.
```

Then talk through your round, one hole at a time if you like. For every shot, the two things that matter most:

- **How far from the hole** you were: yards off the green, feet on it.
- **Where the ball was sitting:** tee, fairway, rough, bunker, green, or trouble (trees, blocked out).

Clubs are nice to include. Penalties count, so mention them. Finish each hole with your score.

**It won't make things up.** If you skip a detail, it either groups those shots together or asks you, and it tells you which numbers are firm and which are rough. If your hole scores don't add up to the total you gave it, it'll point that out too.

## What you get back

- A shot-by-shot table with the strokes gained or lost on each shot.
- Totals for **off the tee, approach, around the green and putting**.
- Your putting compared to a **scratch golfer** and a **90 shooter**, which is usually the more useful comparison for most of us.
- Any mismatches in your score and the few missing details worth filling in.

## Good to know

- The benchmark is the **published 2003–2010 PGA TOUR averages** (Mark Broadie's ShotLink research). Negative numbers are normal. You're being compared to tour players.
- One round is one round. Look for patterns across several before drawing conclusions.
- The AI doesn't do the math itself. It hands your round to a small calculator included in the download, so the numbers come out the same every time.

---

## For coders

### Install with git

The same files work in Claude Code, Codex and Cursor. Only the folder differs.

| Tool | Clone into |
|---|---|
| Claude Code / Claude Desktop | `~/.claude/skills/strokes-gained-round` |
| Codex CLI | `~/.codex/skills/strokes-gained-round` |
| Cursor | `~/.cursor/skills/strokes-gained-round` |

```bash
git clone https://github.com/mpbozentka/strokes-gained-round.git ~/.claude/skills/strokes-gained-round
```

Claude Code picks it up next session. Codex and Cursor want a restart. In Cursor you can also put it in a project at `.cursor/skills/strokes-gained-round/`.

### Verify the install

```bash
python3 scripts/calculate_strokes_gained.py examples/sample-round.json --pretty
```

Exit code 0, and the summary should report:

| | |
|---|---|
| score | 95 |
| strokes gained | −24.36 |
| holes calculated | 18 of 18 |
| round_errors | 2 |
| advance_conflicts | 1 |
| open_questions | 5 |

The errors are intentional. The sample round contains a miscounted back nine and a contradictory distance, and catching them is the point. Different numbers mean a file is missing or altered.

Exit codes: `0` all holes calculated, `1` some rejected, `2` none usable.

### Layout

`SKILL.md` resolves these by relative path. Don't move them.

```
SKILL.md                              the skill itself
AGENTS.md                             points folder-based agents (ChatGPT Work mode) at SKILL.md and the calculator
scripts/calculate_strokes_gained.py   the calculator, no dependencies
references/pga-tour-baselines.csv     the benchmark table
references/methodology.md             the math, and its limits
examples/sample-round.json            the verification round
setup/                                ChatGPT instructions and the release build script
```

Requirements: Python 3. No packages, no network, no API keys.

### Releasing

The download links point at the latest GitHub release. After changing the skill, run `sh setup/build-release.sh` and attach both zips from `dist/` to a new release.

### Caveats

- **Published 2003–2010 TOUR benchmark**, not a current field-adjusted TOUR result.
- Putting is also scored against scratch and 90-golfer curves, reported separately and never added to the TOUR total.
- When more than about 20% of the strokes lost sit in grouped segments, the category split stops being a safe basis for conclusions. The output says so and names the missing facts.

See `references/methodology.md` for the full treatment.

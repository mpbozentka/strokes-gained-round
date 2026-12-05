# Strokes Gained Round

This folder is a strokes gained calculator for golfers. Whenever the golfer describes a round, a hole, or asks about strokes gained:

1. Read `SKILL.md` in this folder in full and follow it. It is the rulebook.
2. Write the round as JSON in the format `SKILL.md` shows and run, from this folder:
   `python3 scripts/calculate_strokes_gained.py round.json --pretty`
3. Every number in the report comes from that script. Never calculate strokes gained yourself, never read values off the table, and never substitute another benchmark or source. If the script will not run, say so plainly and stop.

The golfer is not a programmer. Do not show JSON, code, file paths or error traces unless asked. Present the results as readable tables.

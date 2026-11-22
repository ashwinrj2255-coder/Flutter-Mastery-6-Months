---
description: Student confirms a topic is learned. Only this command (or the student saying so) marks a topic as taught.
---
The student runs `/taught <topic or chunk>`. With no argument, the topic is the chunk in "Current position" of `MEMORY.md`.

Do this now:
1. Find the topic in `MEMORY.md`, the matching file in `lessons/`, and the checklist in `CLAUDE.md`.
2. Mark it as taught, with today's date:
   - `MEMORY.md`: update "Current position" and the session log.
   - The lesson file: set `Status:` to `taught (confirmed by student <date>)`.
   - `CLAUDE.md` checklist: tick a box only when the student confirmed the whole week or project.
3. Reply in one or two lines: what was marked, and what comes next. Do not start exercises or quizzes unless the student asks.

Rule (student's, 2026-11-22): never write "taught", "learned", "done" or "understood" anywhere unless the student ran `/taught` or said so in words. Until then use "presented in chat, not confirmed".

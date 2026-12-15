# Video to social: pipeline routing

Turns raw videos from the library into ready-to-post clips and captions for LinkedIn and social, then a posting schedule.
The repeating unit is one **batch**: a set of source videos processed together. Each batch gets a slug, `YYYY-MM-DD-topic`.

| Stage | Job | Check |
|-------|-----|-------|
| 01-intake | List the source videos for this batch and their metadata | Daniel confirms the list |
| 02-log | Transcribe and log each video: moments, quotes, timestamps | Script: every video has a log |
| 03-select | Pick clip moments and the angle for each post | Daniel approves the picks |
| 04-edit | Write the edit spec per clip (in/out, crop, captions, music) and run or hand off the edit | Daniel reviews the cuts |
| 05-copy | Write captions / post copy per platform in our voice | Daniel approves copy |
| 06-schedule | Build the posting calendar (phase 2: hand to upload agents) | Daniel approves before anything is published |

Run one stage at a time. Read only that stage's CONTEXT.md and the inputs it names.
Settings for this pipeline live in `_config/`. Brand rules live in `../../brand/`.

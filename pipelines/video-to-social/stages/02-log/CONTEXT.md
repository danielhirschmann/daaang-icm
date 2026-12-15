# 02-log: transcribe and log

## Inputs
| Source | File/Location | Why |
|--------|--------------|-----|
| Manifest | ../01-intake/output/[batch]/manifest.md | Videos to process |
| Sources config | ../../_config/sources.md | Transcription method |

## Process
1. Transcribe each video with timestamps.
2. Log strong moments: quotes, visuals, reactions, with in/out times.
3. Save one log per video.

## Outputs
| Artifact | Location | Format |
|----------|----------|--------|
| Video log | output/[batch]/[video-slug].md | Transcript + moment list |

## Check
Script check: every manifest row has a log. Writes check.md.

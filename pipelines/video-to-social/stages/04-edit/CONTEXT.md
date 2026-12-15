# 04-edit: edit the clips

## Inputs
| Source | File/Location | Why |
|--------|--------------|-----|
| Clip plan | ../03-select/output/[batch]/clip-plan.md | What to cut |
| Sources config | ../../_config/sources.md | Editing software |
| Platforms | ../../_config/platforms.md | Ratios, lengths |

## Process
Routes:
1. **Quick cuts (default):** Claude cuts directly with ffmpeg on Daniel's Mac (trim, reframe to 9:16 / 4:5 / 1:1, burned-in captions from the transcript, loudness normalise, export). Good for most social clips.
2. **Polished edits (Editroom):** Claude edits in Editroom over its MCP (a Claude session on Daniel's Mac, connected in Editroom Settings > Magic): assemble clips from the plan, reframe per platform, captions, grade, loudness, export. Daniel watches and can undo any step.
3. **Heavy finishing:** Premiere / After Effects by Daniel, from the same clip plan.
ArtCraft (AI image/video generation) is optional, only for generated extras such as title cards or stylised b-roll. Never to alter the real footage of the work.

## Outputs
| Artifact | Location | Format |
|----------|----------|--------|
| Edit spec | output/[batch]/edit-spec.md | Per clip settings |
| Edit projects | <project>/working/ on Daniel's Mac | Editroom project, rough cuts |
| Finished clips | <project>/finalcut/[batch]/[clip]-[platform].mp4 on Daniel's Mac | Exported video per platform |

## Check
Daniel reviews the cuts.

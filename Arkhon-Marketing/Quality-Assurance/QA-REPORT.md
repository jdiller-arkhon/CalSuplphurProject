# QA report — four primary films

Method: probe each export for duration, format and loudness (EBU R128). Build frame contact sheets every 2–2.5 s. Check every spoken and on-screen claim against `Verified-Marketing-Claims/`.

## Results
| Check | 01 | 02 | 03 | 04 |
|---|---|---|---|---|
| Duration in brief range | 47.5 s ✔ (45–60) | 35.8 s ✔ (30–45) | 34.9 s ✔ | 36.0 s ✔ |
| 1920×1080, 24 fps, H.264 yuv420p | ✔ | ✔ | ✔ | ✔ |
| Loudness ≈ −14 LUFS, true peak ≤ −1 dBFS | ✔ | ✔ | ✔ | ✔ |
| Correct logo (silver A / Roster / RouteHQ + Lane) | ✔ | ✔ | ✔ | ✔ |
| No "Argus", no star logo | ✔ | ✔ | ✔ | ✔ |
| Capitalisation: RouteHQ, Lane, Roster, Arkhon Industries | ✔ | ✔ | ✔ | ✔ |
| Claims verified; no prices or pay figures | ✔ | ✔ | ✔ | ✔ |
| Upscaling disclosed | n/a (native) | opening plate only | in filename | in filename |

## Claim notes
- 02: "drafts / answers from your files with sources / nothing goes out until you approve / on your own computer". These match the captured behaviour. The narration doesn't say "AI writes"; in these captures Lane uses a demo planner. Every UI shot is captioned "sample company data". RouteHQ isn't publicly launched and has no URL, so the film has no purchase CTA.
- 03: "pay shown before you accept" and "credentials reviewed by a real person" are live in code. Contractor status, the fee split and the paused $29 plan are not mentioned.
- 04: "dedicated aerial team" and "deliverables you approve" are live copy. The OC/LA service area is live. "Survey-grade" is not claimed, and nothing suggests the footage replaces engineering inspections.
- 03/04 end card: "Your aerial team, *on retainer.*" was added at the client's request ("fix Roster's slogan"). It is the live site headline. **Owner sign-off needed:** the retainer programme is still a draft (prices and back end not approved).

## Known issues and scores (honest)
| Film | Score /10 | Issues |
|---|---|---|
| 01 | 8.0 | The engineer's grin reads a touch theatrical. The lockup is limited to 540 px by the 640 px source raster. |
| 02 | 7.5 | Long stretch of light UI on obsidian. A brighter, warmer grade on the opening plate would bridge it better. Opening owner shot is framed neck-down by design. |
| 03 | 7.5 | Preflight drone landing gear is slightly malformed (on screen ~3 s). Website captures show the site's chat button bottom-right. |
| 04 | 8.0 | Same chat-button artefact. The real-estate page capture is dark/low-contrast. |
Fixed during QA: mixed pixel formats broke the film 01 concat; the audio truncated the film 01 end card; UI captions were overlapped by the zoom (UI now 1440 px, raised).

## Owner actions
1. Approve or replace "on retainer" in ads while retainer terms are draft.
2. Supply a vector or ≥2000 px Arkhon logo master (enables 4K end cards).
3. Settle "marketplace" vs "agency" wording in the site metadata.
4. Confirm commercial-use terms for the Higgsfield models before paid media.

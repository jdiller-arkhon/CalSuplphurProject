# Arkhon campaign — production manifest

Branch `claude/arkhon-brand-commercial-1qj5fc`. Every edit is reproducible from `*/edit/assemble.sh` + `Shared-Cinematic-Identity/lib.sh` (FFmpeg) and the layer renderers (`render_layers.js`, `make_endcards.js`, Playwright).

## Final exports (`Final-Exports/`)
| File | Length | Picture | Audio |
|---|---|---|---|
| 01_Arkhon-Industries_Beyond-What-Is_16x9_1080p.mp4 | 47.5 s | 1080p24 **native** generation + real screen captures | AAC 256k, ≈ −14 LUFS, TP ≤ −1.1 dBFS |
| 02_RouteHQ-with-Lane_Work-Reimagined_16x9_1080p.mp4 | 35.8 s | 720p plate (opening, **upscaled**) + native 1080p UI captures/recordings | same |
| 03_Roster_Built-for-Those-Who-Fly_16x9_1080p-upscaled.mp4 | 34.9 s | 720p plates **upscaled** to 1080p + native site captures | same |
| 04_Roster_A-Higher-Standard-of-Perspective_16x9_1080p-upscaled.mp4 | 36.0 s | 720p plates **upscaled** to 1080p + native site captures | same |
Subtitles: `Final-Exports/subtitles/*.en.srt`. No 4K masters exist; nothing is labelled native 4K. `01_…_MASTER-crf14.mp4` (local, gitignored) is a higher-bitrate copy of film 01.

## Generated media (Higgsfield) — job IDs
| Film | Asset | Model / setting | Job | Credits |
|---|---|---|---|---|
| 01 | A_pencil, A_ridge, A_studio, A_engineer, A_solar_drone, A_aluminum_sweep | Cinema Studio Video 3.0, 1080p, 5 s, no audio | a9b9ad97, a37f6319, 1fbab052, 69d195a6, a77b427f, ebc673a6 | 65 each |
| 01 | Narration (voice "Alistair") / score | Text to Speech V2 (ElevenLabs) / ElevenLabs Music v2.5 | 7a2313ae / 827d360a | — |
| 02 | R_office | Cinema Studio Video 3.0, 720p | b3a877fb | 25 |
| 03 | P_case, P_preflight, P_takeoff, P_orbit | Cinema Studio Video 3.0, 720p | 952436eb, 5db6eebb, 684772d2, 75cd5dc1 | 25 each |
| 04 | B_topdown, B_roof, B_pm, B_dusk | Cinema Studio Video 3.0, 720p | fe6b77d9, fb0eb9af, df743c9b, 3c6d7832 | 25 each |
| 02/03/04 | Narration (Holden / Alistair / Helena) | Text to Speech V2 (ElevenLabs preset) | df933d2b, 2f249f76, db19ef53 | ≈21 total with the three scores |
| 02/03/04 | Scores, 40 s instrumental | ElevenLabs Music v2.5 | 953917b7, bf5214a0, cc041dd9 | (incl. above) |

## Credit report
- Balance at start of the four-film phase: **864**. Balance now: **349.12**. Spent: **≈515**.
- Of that, the video plates cost about 9 × 25 + 6 × 65 = 615 if every plate was billed separately. That's more than 515, so some plates were already paid for before this phase. Audio cost ≈ 21 for the six jobs in the second batch.
- Remaining 349 ≈ 40% of the starting balance. The 15–20% reserve is intact. **No purchases, upgrades or other spend.**

## Non-generated sources
- Arkhon logo: `arkhon-industries/public/arkhon-lockup.png` (approved via `USE_NEW_LOGO=false`). Star SVGs set aside, unused.
- Roster marks: `public/roster-icon.svg` → `Brand-Assets/Roster/` (lockup built from the `RosterMark` component).
- RouteHQ/Lane marks and UI: `arkhon-ai-suite` app, run locally with **sample data (Coastline Mechanical, fictional)**; captured by us.
- Roster website: local build of `arkhon-industries` main @1237c62, captured by us. No portals, no customer data.
- Fonts: Inter / Inter Display (SIL OFL).

## Rights and usage
- Higgsfield output is used under the account's Plus plan terms. Re-check commercial-use terms for each model before paid placement.
- All people in the films are AI-generated. None depicts a real person, customer or employee. **No testimonials, customer names or logos are used.**
- Screens show company-owned products with fictional sample data. Nothing confidential (prices, pilot pay, margins, internal docs) is shown or spoken.
- Nothing was sent to generation services except text prompts and narration scripts. No source code, documents, credentials or customer data were uploaded.
- Nothing has been published and no campaign has been launched.

# Focal — "Beyond Browsing" — 60 s product reveal
Production package · prepared 2026-12-22 · status: **pre-production, nothing generated yet**

## 0. Production status (honest)
| Item | Status |
|---|---|
| ElevenLabs access from this session | **Blocked.** ElevenLabs connector is installed but "connect incomplete"; API key request was declined. No ElevenLabs calls have been made. |
| ElevenLabs capabilities (docs read 2026-12-22) | Image + video via ElevenCreative and `/v1/flows/image`, `/v1/flows/video` (API needs **Pro plan+**; ByteDance models need API approval). Voice Design `/v1/text-to-voice/design`. Music `/v1/music` (music_v2_5). SFX `/v1/sound-generation` (≤30 s). **Timeline assembly/video export: ElevenCreative UI only** (Studio API is audio-only, sales-gated). |
| Credits / cost | Not checked (no access). ElevenLabs does not publish per-model image/video credit costs; the app shows cost before submit. Budget estimate in §7 is a planning range to confirm in-app. |
| Product source | `jdiller-arkhon/Focal-Software`, branch `claude/zen-davinci-cdebri`. Real logo `browser/shell/static/focal-mark.svg`, Geist type, 80+ real UI screenshots in `docs/redesign/screenshots/` and `docs/phase1/screenshots/`. |

To unblock: finish connecting ElevenLabs in claude.ai → Settings → Connectors (and confirm it exposes generation, not only ElevenAgents), **or** add an ElevenLabs API key to this environment, **or** run §4–§6 by hand in ElevenCreative using the prompts below.

## 1. Product truth sheet (what the ad may and may not say)
- Focal is **pre-release**, built and run on **Linux only**. Do not show or say Windows availability.
- Lens and Tasks: tested with **scripted responses only** → every Lens/Tasks shot carries the on-screen line **"Concept demonstration. Scripted AI responses."** (Geist 14 px, Ice White 60 %, bottom-left, whole duration of the shot).
- No claims of speed, accuracy, universal site compatibility, or autonomous reliability.
- Roadmap items (local AI, dev tools, site testing, enterprise mgmt, Cloudflare models) **not shown**.
- CTA is exactly **"Coming soon."**
- Note for owner: the repo README positions Focal as "developer- and enterprise-focused"; the brief positions it broadly. Script below works for both — confirm.
- Brand: official mark is the periwinkle gradient rounded square `#7656E8 → #939CE1` with white open-ring glyph. The brief palette (Obsidian `#08090D`, Graphite `#15171D`, Periwinkle `#A7AFF5`, Ice White `#F5F6FA`, Silver `#A8ACB7`) is compatible; use the official mark colours for the logo itself.

## 2. Asset inventory (authentic sources to upload as references)
| Use | File (in Focal repo) |
|---|---|
| Logo | `browser/shell/static/focal-mark.svg` (export 4096 px PNG, transparent) |
| Spaces | `docs/redesign/screenshots/r1-spaces-dark.webp`, `-light.webp`; `docs/phase1/screenshots/m13-spaces*.png` |
| Sidebar tabs / browsing | `r1-browsing-dark/light.webp`, `r1-collapsed-*.webp`, `docs/phase1/screenshots/mk-tabs*.png` |
| Light ↔ dark | any `*-dark` / `*-light` pair (identical framing — ideal for a wipe) |
| Bookmarks / history / downloads | `r2-bookmarks-menu-*`, `r2-history-*`, `r2-downloads-filled-*` |
| Command palette | `r2-palette-typed-*` |
| Lens / Tasks / approval UI | **Needs capture.** Run the Linux build with scripted Lens/Tasks and record 1440p screen captures of: Lens panel + answer + source jump; Tasks prompt, cursor run, approval sheet. Without these, Scenes 4–5 must stay abstract (no fabricated UI). |

Rule: real UI is composited flat onto generated glass/studio plates. **Never let an image/video model redraw UI text.**

## 3. Script (VO) — 60 s
| Time | VO | On-screen |
|---|---|---|
| 00:00–00:07 | "We built the internet to make life easier." … "So why are we doing all the work?" | — |
| 00:07–00:14 | "Meet Focal." | Introducing Focal. |
| 00:14–00:23 | "Your work. Your projects. Your own space for each." | A place for everything. |
| 00:23–00:35 | "Ask a question. Understand the answer. See exactly where it came from." | Meet Lens. / Answers you can trace. + disclosure |
| 00:35–00:49 | "Give Focal a task. Watch it work. Step in whenever you want." … "You're always in control." | Meet Tasks. / You decide what happens next. + disclosure |
| 00:49–00:55 | "Imagine what you could do with the time you get back." | Browse. Understand. Accomplish. |
| 00:55–01:00 | "Focal. Beyond browsing." | FOCAL · Beyond Browsing. · Coming soon. · By Arkhon Industries |

## 4. ElevenCreative scene prompts (generate each scene separately)
Global suffix for every visual prompt:
> photoreal, cinematic 35 mm anamorphic, 24 fps, obsidian black #08090D environment, soft periwinkle #A7AFF5 rim light, ice-white highlights, precision optical glass, subtle chromatic dispersion, shallow depth of field, restrained, minimal, premium wallpaper composition. **Exclude:** text, letters, logos, UI text, robots, brains, binary code, neon, cyberpunk, lens flare spam, clutter, people's faces.

Model choice (strongest documented in ElevenLabs): stills **gemini-3-pro-image** (Nano Banana Pro) or **gpt-image-2.5**; video **veo-3.1-generate-001** for refraction/light physics, **bytedance-seedance-v2.5** for camera moves from a start frame. Generate a 2K still first, approve it, then animate it with `start_frame` (and `end_frame` for seamless joins).

**S1 · The problem (7 s)** — Still A: "Endless dark void filled with hundreds of blank translucent glass panels of browser-window proportions floating at varied depths, faint white edge light, receding to infinity." Video (Seedance 2.5, 7 s, start_frame A): "Camera drifts forward through the field as more blank glass panels fade in around it, density increasing, slight camera shake building; at the final second all motion freezes." *(UI composited later onto a few panels from real screenshots.)*

**S2 · The reveal (7 s)** — Still B: "A single flawless optical glass lens element, polished bevel, suspended in black void, a thin periwinkle light beam passing through its centre and refracting into a clean point." Video (Veo 3.1, 7 s, start_frame B, end_frame = clean studio plate C): "Glass panels from the void slide into perfect parallel alignment behind the lens; camera pushes through the lens centre, refraction bloom, emerging into a minimal graphite studio with a single soft-lit floating screen surface." Still C: "Immaculate graphite studio, one large blank floating glass display at eye level, soft top light, reflections on a dark floor."

**S3 · Spaces (9 s)** — Plate D: still C angled 15°. Video (Seedance, 9 s): "Slow orbit left around the floating display; soft light sweeps across it from dark to bright." *(Composite: r1-spaces-dark → light screenshots, Space switches Personal/Development/Research/Work as hard UI cuts synced to the sweep; split view only if a real capture exists.)*

**S4 · Lens (12 s)** — Still E: "Macro of a glass lens hovering over a softly glowing document page, a single line beneath the lens magnified and sharply in focus while the rest falls into blur." Video (Veo 3.1, 6 s): "Lens glides down the page and stops; focus ring pulls; one line becomes crisp." Then 6 s of real Lens capture composited on plate C with focus-pull transition. **Disclosure on screen.**

**S5 · Tasks (14 s)** — Plate F: "Graphite studio, the floating display now wider, a faint periwinkle line tracing paths across its surface like a cursor trail." Video (Seedance, 5 s): "Camera tracks laterally, quickening pace, light trail moving purposefully across the surface." Then real Tasks capture (cursor run → comparison → form fill → **approval sheet, not submitted**), match-cut every 1–1.5 s. **Disclosure on screen throughout.**

**S6 · Bigger picture (6 s)** — Still G: "Three floating glass displays arranged in a calm arc in the graphite studio, converging toward a single centre display, everything perfectly clear and still." Video (Veo 3.1, 6 s, start G, end = single display): "Slow pull back, then the side displays glide into the centre display and merge; ambient light brightens."

**S7 · Signature (5 s)** — Still H: "Pure obsidian background, a single beam of periwinkle light refracting through an unseen lens into a small bright point." Video (Veo 3.1, 5 s): "Point of light blooms softly and resolves to stillness." *(Composite the real focal-mark.svg and Geist type; never generated.)*

## 5. Voice — ElevenLabs Voice Design
`POST /v1/text-to-voice/design`, model `eleven_ttv_v3`, 3 previews:
> "Male, early-to-mid thirties, natural General American accent. Warm, intelligent, quietly confident, slight natural texture in the voice. Conversational and unhurried, like a thoughtful engineer introducing something he genuinely believes in. Not an announcer, not salesy. Close-mic studio quality."
Preview text: "We built the internet to make life easier. So why are we doing all the work? Meet Focal."
Pick one, save it, then TTS the §3 lines **one line per generation** (eleven_v3) so each can be retimed.

## 6. Music + sound (ElevenLabs)
**Music** — `/v1/music`, `music_v2_5`, 60000 ms, `force_instrumental: true`, prompt = the brief's §06 prompt verbatim, plus: "structure: 0–7 s sparse glass harmonics; 7 s three-note motif (rising: G4–D5–A5) on soft bell-synth; 14–35 s restrained pulse; 35–49 s momentum, tighter percussion; 49–55 s expansive peak; 55–60 s resolve on the three-note motif, ring out."
**SFX** — `/v1/sound-generation`, `eleven_text_to_sound_v3`, prompt_influence 0.6:
| Cue | Prompt | Dur |
|---|---|---|
| Tabs accumulate | "soft glass panels materialising one after another, accelerating, airy whooshes, subtle" | 6 |
| Keyboard overload | "distant keyboard typing, mouse clicks and notification pings layering into overwhelming clutter" | 6 |
| Freeze | "sudden hard cut to silence with a faint glass ring" | 1.5 |
| Lens adjust | "precision optical lens focus ring turning, fine mechanical clicks" | 2 |
| Glass refraction | "crystalline shimmer of light passing through glass" | 2 |
| Magnetic align | "soft magnetic snap of panels aligning, satisfying, low thump" | 1.5 |
| Space switch | "clean short swipe, glassy, premium UI transition" | 0.8 |
| Lens AI | "gentle soft chime with airy bloom, intelligent, subtle" | 1.5 |
| Source highlight | "bright precise glass tick with soft glow" | 1 |
| Cursor | "faint smooth gliding tick, autonomous pointer movement" | 3 |
| Task done | "warm two-tone confirmation, understated" | 1.2 |
| Approval request | "polite soft pause tone, rising, waiting" | 1.2 |
| Brand reveal | "single deep resonant glass bell with long tail and optical focus click" | 4 |

## 7. Budget (confirm in-app before spending)
Stills: ~10 + 2 retakes each. Video: ~9 clips (~60 s) + one retake each. Voice design 1 run + ~10 TTS lines. Music 1–2 × 60 s. SFX ~13 cues. Exact ElevenLabs credit costs for image/video are shown only in the app — **get approval on the in-app total before generating.**

## 8. Assembly (ElevenCreative editor — API cannot export video)
Timeline per §3; real UI layers over plates; Geist type, Ice White, tracking +2 %; disclosure lines on S4–S5; VO −14 LUFS integrated, music ducked −8 dB under VO; three-note signature at 00:07 and 00:58. Exports: 60 s master (4K if offered, else 1080p — label honestly), 30 s, three 15 s (Lens/Tasks/Spaces), 6 s bumper, 9:16 and 1:1 reframes, clean + captioned.

## 9. QA checklist
Real UI unaltered and legible · no generated text anywhere · disclosure on every scripted AI shot · approval shown, never submitted · no Windows/OS claims · CTA "Coming soon." · logo = official mark · loudness −14 LUFS ±1 · no artefacts in glass/light · VO timing within ±0.2 s of cuts.

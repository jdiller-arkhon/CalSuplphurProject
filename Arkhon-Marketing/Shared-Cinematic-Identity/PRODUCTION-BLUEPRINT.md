# Arkhon Industries — Campaign Production Blueprint

Status: in production. Every claim in narration is checked against `../Verified-Marketing-Claims/`.

## Brand hierarchy (as found in code, Dec 2026)

| Identity | What it is | Source of truth |
|---|---|---|
| **Arkhon Industries** | Parent company | Approved logo: the silver **"A" peak + skyline** lockup, `public/arkhon-lockup.png` (640×538) and mark `public/arkhon-mark.png` (1029×720). `components/brand/logo.tsx` has `USE_NEW_LOGO = false`; the star + "arkhon" SVGs in `public/brand/` were previewed and **set aside — never use them**. |
| **Roster** (formerly Argus) | Managed aerial services platform + professional pilot network | `Arkhon-Industries` commit 1237c62 "Rename Argus to Roster, new product logos" |
| **RouteHQ** (formerly Bench) | Private AI suite that runs on the customer's own computer | `Arkhon-AI-Suite` README; commit "rename the app to RouteHQ and the assistant to Lane" |
| **Lane** (formerly Calla/Meris) | The assistant inside RouteHQ — a panel ("Ask Lane", ⌘/Ctrl+J), not a character | `suite/app/design/app/js/shell.js`, `meris.js` |

Note: `Arkhon-AI-Suite/docs/brand/README.md` still says Bench/Calla — stale; flagged in the QA report.

## Creative concepts considered (3 per film) and selection

Scoring: originality / brand fit / emotion / retention / conversion / credibility / feasibility / cost (1–5 each, max 40).

### 01 Arkhon Industries
| Concept | Idea | Score |
|---|---|---|
| A. "Beyond What Is" — the question | Pencil line → landscape → studio → engineer → aerial work → light on machined metal → logo. Thesis: progress starts with refusing "good enough". | **35** ✔ |
| B. "The work is real" | Industrial yards, job sites, ledgers — software that answers to physical work. Strong truth, weaker aspiration. | 31 |
| C. "Signal" | One continuous light line travels through every product world. Elegant but abstract; harder to read in 45 s. | 28 |

### 02 RouteHQ featuring Lane
| Concept | Idea | Score |
|---|---|---|
| A. "Monday, handled" — one real morning | A trades-business owner opens RouteHQ; Lane drafts, cites, waits for approval. Real UI carries the film. | **36** ✔ |
| B. "Stays in the room" | Privacy-first: data never leaves the machine. True and distinctive, but abstract as an opener. Folded into A as the payoff. | 32 |
| C. "Ask in your own words" | Pure UI typography film. Clean but thin emotionally. | 29 |

### 03 Roster — Pilots
| Concept | Idea | Score |
|---|---|---|
| A. "Built for those who fly" — the ritual | Case latch → prop check → takeoff → the aerial → delivery. The pilot's discipline is the hero. | **35** ✔ |
| B. "Logbook" | Told through a pilot's logbook entries. Charming, slower. | 30 |
| C. "Not a gig" | Contrast gig chaos vs. Roster order. Risks negative framing of competitors. | 27 |

### 04 Roster — Businesses
| Concept | Idea | Score |
|---|---|---|
| A. "The bigger picture" — one project over time | Foundation → frame → roof → finished building; PM reviews delivered imagery. | **35** ✔ |
| B. "One call" | Coordination burden removed. Practical, less cinematic. Folded into A's middle act. | 31 |
| C. "Scale" | Pure aerial spectacle. Beautiful, weak conversion. | 27 |

## Shared cinematic identity
- **Palette:** led by the logo itself — obsidian `#0B0B0F` and brushed titanium/silver gradients (`#B8BAC6` → `#F4F5FA`). Muted periwinkle `#5459B5` (the site's UI accent) is used sparingly in light and grade only, never on the logo.
- **Logo resolution note:** the approved lockup is 640 px wide; end cards show it at ≤540 px (downscaled, sharp). A vector or ≥2000 px master would allow larger use and 4K end cards — requested in the QA report. RouteHQ keeps its own warm "Velvet" accent (peach `#FF9B6A` → rose `#F2668B`) on its UI — it is a distinct product.
- **Type:** Inter Display / Inter (installed locally) for supers; Arkhon wordmark is always the SVG, never retyped.
- **Grade:** deep blacks, cool graphite shadows, restrained warm highlights, light grain, gentle vignette. Same curves on every film.
- **Motion rules:** one camera idea per shot; cuts on motion or on the sound downbeat; titles fade in over 12 frames, hold, fade out over 10. No glitch, no whip pans, no particles.
- **Sonic signature:** a soft two-note rising tone (perfect fifth) under every end card.
- **End card system:** black → product mark → wordmark → line → "Built by Arkhon Industries" (product films) → URL.

## Model and cost plan (Higgsfield, Plus plan, max 6 concurrent jobs)
| Use | Model | Setting | Cost |
|---|---|---|---|
| Arkhon hero shots | Cinema Studio Video 3.0 | 1080p native, 5 s, no audio | 65 cr each |
| Roster / RouteHQ live action | Cinema Studio Video 3.0 | 720p native, 5 s, no audio | 25 cr each (upscaled to 1080p in post — labelled as such) |
| Narration | Text to Speech V2 (ElevenLabs engine) | preset voice | per quote |
| Score | ElevenLabs Music v2.5 | instrumental | per quote |

Budget at start of this phase: 864 credits. Target reserve: ≥130 credits (15%).

## Shot lists
See each film folder's `STORYBOARD.md` for timestamped boards, prompts, and the job IDs behind every clip.

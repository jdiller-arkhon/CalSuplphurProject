# RouteHQ + Lane: verified capabilities and claims

Checked against `arkhon-ai-suite` main (HEAD `adb0e9f`) on 2026-12-05. Paths are relative to that repo.
"Working in demo" means I saw it myself in the dev server (`cargo run -p arkhon-suite-dev -- --reset`, with no local AI model). That mode uses the sample company "Coastline Mechanical", which ships with the repo.

Status key: **Working in demo** · **Implemented, needs setup** (code and tests exist, but it needs the local runtime/model, a connector or a deploy) · **Spec-only** · **Planned**

## Names and positioning
| Item | Verified value | Evidence |
|---|---|---|
| App name | **RouteHQ** ("RouteHQ by Arkhon"), maker Arkhon Industries | `README.md` l.8-10 |
| Assistant name | **Lane** (internal code names: `meris`, `calla`) | `README.md`; `suite/app/design/app/js/meris.js` |
| Stale doc | `docs/brand/README.md` and `docs/HANDOFF.md` still say Bench/Calla. Do not quote them for names | — |
| Target customer | Small and mid-sized businesses (README). HANDOFF narrows this to small trade businesses: HVAC, plumbing, electrical. The sample company is an HVAC firm | `README.md` l.3; `docs/HANDOFF.md` l.7 |
| One-liner (site) | "Your company's AI, on your own computer." / "Nothing leaves your building. Nothing is sent until someone says yes." | `server/site/index.html` (hero) |

## Privacy claims
| Claim | Status | Evidence |
|---|---|---|
| Customer data never leaves the customer's machine (**N1**) | Implemented, a design rule. Supported by checks | `README.md` l.6; `docs/release/readiness.md` (L3 schema test, N1-T1 `tools/outbound-check.sh`) |
| Lane chat only goes to a model on the same computer. Any non-loopback runtime URL is refused | Implemented (code) | `suite/devserver/src/chat.rs` `RuntimeUrl::parse` (127.0.0.1 / localhost / [::1] only) |
| Dev/app server binds to 127.0.0.1 only, with Host/Origin checks | Implemented | `suite/devserver/README.md` |
| License server cannot hold customer content | Implemented, tested | `docs/release/readiness.md` (`schema_has_no_place_for_customer_content`) |
| Company data sealed on disk, keys in the OS key store, tamper-evident activity log | Implemented, tested | `docs/release/readiness.md` (S3/S7) |
| "0 customer data sent to the cloud" (site stat) | Marketing copy. It matches N1 | `server/site/index.html` |

## Approval before send
| Claim | Status | Evidence |
|---|---|---|
| Nothing goes to a customer until a person approves it. Drafts wait with **Send / Edit / Skip / Dismiss** | Working in demo (screens 02, 03) | `captures/02-*.png`, `03-*.png`; `README.md` l.6 |
| The email connector sends only the exact text of an approved queue item | Implemented, tested | `suite/connectors/src/lib.rs` header (`check_approval`) |
| Lane's multi-step plans show "nothing changes until you approve", with Approve per step plus "Approve all" | Working in demo (video lane-01) | `suite/app/design/app/js/meris.js` `renderPlan`; `suite/devserver/src/agent.rs` |
| Approving an invoice reminder **copies** the draft for the user to send and marks it sent. Lane does not send it | Working in demo | text Lane showed: "Nothing is sent: approving copies the draft for you to send" |
| Quote-to-cash: "Nothing ever moves money, and nothing is sent to a customer by RouteHQ itself" | Spec plus partial implementation (the quotes UI works with sample data) | `docs/specs/quote-to-cash.md` |

## What Lane can do
| Capability | Status | Evidence |
|---|---|---|
| Opens as a side panel from any page (Ctrl/Cmd+J or "Ask Lane for help"), aware of the current page ("Looking at: …") and with suggested prompts | Working in demo | `captures/10-lane-panel-open.png`; `shell.js` l.110 |
| Answers company questions from the company's own files and **cites the source** (e.g. warranty: "10 years on parts and 2 years on labor…", source "Warranty policy") | Working in demo (no model needed) | video lane-03; `chat.rs` demo branch (`suite.ask`) |
| Refuses to guess when the files don't have the answer ("I couldn't find that… so I won't guess") | Implemented. Seen on Home ("RouteHQ didn't guess") | `chat.rs` `demo_reply`; `captures/01` |
| "Brief me": a daily or weekly brief built from the review queue, with one-click actions (Send, File it) | Working in demo | video lane-04; `memory.rs` `brief_ask` |
| Multi-step plans: chase unpaid invoices, write a team recap email, find cover for a shift | Working in demo through a **rule-based demo planner**, not an LLM | `agent.rs` `demo_ask` / `demo_plan` |
| Remembers or forgets facts on request ("Remember that…") | Implemented | `chat.rs` → `memory.rs` |
| Pre-drafted email replies in the company's voice, with source chips (price list, job, warranty policy) and a confidence label ("Lane is sure") | Working in demo (pre-seeded drafts in the sample company) | `captures/02`, `03` |
| Free-form chat and drafting with a real LLM (Qwen3.5-4B via llama.cpp, local) with tool calls (calculator, company search) | Implemented, needs setup (`ARKHON_RUNTIME_URL` + RouteHQ runtime + models) | `chat.rs` `spawn_runtime_reply`; `docs/release/readiness.md` ("Real model end to end") |
| Reading receipts and photos (vision) | Implemented, needs setup (says "not available" without the runtime) | `suite/devserver/src/extract.rs` `NOT_AVAILABLE` |
| Voice input / transcription | Implemented, needs setup (runtime) | `chat.rs` `transcribe_route`; `app/js/voice.js` |

## What Lane cannot do (or did not do here)
- With no runtime, any free-form question gets an explicit "**This is a demo reply.** A real model writes answers here once the RouteHQ runtime is running" (`chat.rs` `demo_reply`). None of the captured footage shows an LLM writing text.
- Lane does not send email or move money by itself. Approval is always a human step.
- Trained "company voice" (Arkhon Tune) is **planned** (`docs/release/readiness.md` "Still to build"; the site says "coming soon").

## Other RouteHQ features seen
| Feature | Status | Evidence |
|---|---|---|
| Home "N need you" review queue (urgent reply, bill to file, unanswered customer question) | Working in demo | `captures/01` |
| Messages: Reply / Pay / Schedule / FYI tabs, Morning digest, Focus mode | Working in demo | `captures/04`, `12` |
| Bill matched to a purchase order and job ("matches PO 1187 exactly") | Working in demo | `captures/01`, `11` |
| Quotes and invoices, with lines, acceptance and "what happens next" | Working in demo with the **sample quotes** button (each marked SAMPLE) | `captures/05`, `09`; `docs/specs/quote-to-cash.md` |
| Time saved / value report ("15.6 h given back… about $902") | Working in demo. The page itself labels this "example data" | `captures/08` |
| Team schedule | UI works, but the sample company has nobody set up, so it shows empty states | `captures/06` |
| Dashboard Studio (role dashboards) | Spec, with routes present | `docs/specs/dashboard-studio.md`; `nav.js` |
| Desktop app (Tauri), installers for Win/macOS/Linux | Implemented, needs setup (code signing and real-device testing are owner tasks) | `docs/release/readiness.md`, `docs/release/installers.md` |

## Pricing: DRAFT, do not publish as final
`docs/release/pricing.md` lists "recommended launch prices", one-time with lifetime updates: Solo $399 · Starter $1,999 · Business $4,900 · Pro $11,900 · extra person $249 · Custom about $350–450/person. `docs/release/readiness.md` puts "Prices" in the **owner-only** list ("apply… after deploy"), and Stripe is in **test mode**. The site falls back to "Prices are coming soon" when no prices are set. Treat these prices as a draft.

## Launch and availability
- Website: "private until launch" (`docs/release/readiness.md`). Purchases run on Stripe **test** keys. Hosting, code signing and the license root key are still owner tasks. **Not launched / not generally available.**
- Site CTAs: "See pricing", "Start a 14-day trial" / "Try it free" (`#trial`), "Buy {plan}" or "Contact us to buy", and the account portal at `/portal`. No public production domain is written in the repo for RouteHQ, so **no public URL is verified**.

## Visual identity (from code)
- The app has **one light palette** and no dark mode (`app/js/theme.js`: "RouteHQ has one palette"). Canvas `#fafaf9`, surface `#f3f3f1`, raised `#ffffff`, ink `#141414`, muted `#5f5f5c`, lines `#e6e5e2`, danger `#9e3b33` (`suite/app/design/app/app.css` `:root`). The accent seen on buttons and the logo tile is an indigo/violet (site favicon `#a5a8ff` highlight).
- Fonts: display **Inter Tight**, UI system sans (`app.css` l.1108-1109). Mono is the system mono. Bundled fonts include Geist, Inter Tight, Onest, Instrument Serif and Spline Sans Mono (`suite/app/design/fonts/`). The website uses Instrument Serif for headlines.
- `suite/app/design/tokens.css` holds the older Arkhon brand tokens (graphite `#2b2b2e`, night `#0c0e12`, mist `#f2f3f6`, sage `#2f7a55`; Geist / Geist Mono), "dark-first" for the console. The customer app's `app.css` overrides them.
- Marks: RouteHQ = "a route between two stops"; Lane = "a route bending forward with an arrival dot" (`suite/app/design/app/js/ui.js` `BENCH` / `MERIS`). The files `bench.svg` / `calla.svg` / `meris.svg` in `suite/app/design/` are older marks.

# Arkhon Industries: verified company claims

Sources: `arkhon-industries` main `1237c62`, `arkhon-command`, `CalSuplphurProject`, and the sibling file `RouteHQ-Lane.md`.

## What the company is (from code)
- "Arkhon Industries builds Roster, a marketplace for professional drone services that connects clients with pilots whose FAA Part 107 certificate and insurance have been reviewed." (`lib/site/config.ts` `siteDescription`)
- Current home page: "Arkhon is a drone agency for Orange County and Los Angeles businesses..." (`app/(site)/page.tsx` l.15)
- About: "works one-on-one with businesses in Orange County and Los Angeles, places a dedicated licensed pilot on each account, and runs every job in Roster" (`app/(site)/about/page.tsx` l.106)

## Product lineup
| Product | What it is | Status / caution |
|---|---|---|
| **Roster** (formerly Argus) | Drone services platform plus managed aerial agency | Live. See `Roster.md` |
| **Certa** | Flight logbook and Part 107 compliance (`/logbook`) | Listed in the site nav as a platform product (`lib/site/navigation.ts`). I didn't audit how mature it is |
| **Security** | A page (`/security`), not a product | — |
| **RouteHQ + Lane** | Local-first AI for SMB trades (`arkhon-ai-suite`) | See `RouteHQ-Lane.md` |
| **Cerberus** | "Operational intelligence for project-based service companies" (`arkhon-command/README.md`) | **Conflict:** the arkhon-industries design doc says "Cerberus was discontinued (2026-10) and removed", and the site redirects `/cerberus` → `/`. Don't advertise it without owner confirmation |
| **CSC Command** | Private ops platform for California Sulphur Company, up to three users (`CalSuplphurProject/README.md`) | **Private client system.** Don't name it or show it in public ads without the client's consent |

## Mission and taglines in use
- About MISSION: "Quote — A price set by a published formula, not a negotiation." / "Verify — A person on our team checks each pilot's license and insurance." / "Deliver — The client approves the files before anyone is paid." (`app/(site)/about/page.tsx` l.17)
- "Your aerial team, on retainer." (home hero)
- "The platform that runs every account." (/roster hero)
- Metadata tagline: "The Marketplace for Professional Drone Services" (`app/layout.tsx`). This is out of date next to the agency positioning.
- Header CTA: "Book a call". Hero CTA: "Book a discovery call".

## Brand
- Current company logo: the "A" mark recolored charcoal (`public/brand/arkhon-mark-mist.png`, `arkhon-lockup-mist.png`), selected by `USE_NEW_LOGO = false` in `components/brand/logo.tsx`. The star logo SVGs in `public/brand/` were "previewed and set aside". Only raster masters exist (max 640px).
- Roster logo: the five-blade glyph `public/roster-icon.svg`, gradient #FF8A4C → #E0508A → #6E56F2; wordmark "Roster" semibold, tracking -0.03em (`RosterMark`).
- Colors (`app/globals.css`, authoritative): ink #1d1d1f, primary/brand #2b2b2e, brand-ink #111113, muted text #5f6168, secondary #f7f7f8, border #e6e6e9, sage #2f7a55, destructive #d92d20. Charts: #2b9fd0, #e2a03f, #3aa876, #e5484d.
- **Conflict:** `docs/design-system.md` still describes a "purple mist" palette (#5459b5 primary, #373844 ink, #777BC4 star). The CSS no longer uses it.
- Fonts: SF Pro Text/Display (Apple system), falling back to **Geist** (next/font/google) and Geist Mono. Headline gradient on the live hero runs blue-violet to coral.

## Safe claims
- Serves Orange County and Los Angeles.
- Pilots' FAA Part 107 certificate, insurance, ID and drone registration are reviewed by a person before they can take work.
- Instant itemized quotes from a published formula. Clients approve files before the pilot is paid.
- Payments through Stripe.
- Recurring monthly or quarterly programs with a dedicated pilot (copy is live; see DRAFT caveat).

## Unsafe claims (don't use)
- SOC 2, ISO, HIPAA, or "enterprise-grade security" certifications: none exist.
- Arkhon itself as "FAA certified", "fully insured", or with coverage amounts.
- Survey-grade or stamped surveys.
- Any customer count, flight count, rating, testimonial or client logo: none verified.
- Retainer prices or terms, as final: they're DRAFT.
- Pilot pay, margins, partner splits: confidential.
- Cerberus as an active product. CSC Command publicly.
- "Argus" anywhere.
- Coverage beyond OC and LA.

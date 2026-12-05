# Roster: verified capabilities and claims

Checked against `arkhon-industries` main at HEAD `1237c62` ("Rename Argus to Roster, new product logos...", 2026-12-05), plus remote branches `claude/argus-2-agency-foundation` (`23676fa`) and `claude/agency-heroes-1796409865` (`a850e83`), and `roster-bot/docs`. Paths are relative to `arkhon-industries` unless noted. Nothing was fetched from the live site.

Status key: **Live in code** (on main, rendered or enforced) · **On a branch** (not merged) · **Docs only** · **DRAFT** (numbers or terms not approved)

## Positioning (as it reads on main today)
- Home hero: "Your aerial team, on retainer." Eyebrow: "Arkhon Industries · Aerial agency". (`app/(site)/page.tsx`, captured in `home-hero-1920x1080.png`)
- /roster hero: "The platform that runs every account." "Roster is the software behind the agency..." (`app/(site)/roster/page.tsx`)
- **Conflict:** the `<title>`/OG metadata still say "The Marketplace for Professional Drone Services" (`app/layout.tsx` l.19-50), and `siteDescription` calls Roster "a marketplace" (`lib/site/config.ts`). Pick agency or marketplace language before the campaign. Don't mix them.

## Client capabilities
| Capability | Status | Evidence |
|---|---|---|
| Services: mapping/orthomosaics, commercial roof and structure, residential roof, real estate media, thermal/IR, construction progress, agriculture/NDVI, aerial video and content | Live in code | `lib/platform/pricing.ts` `SERVICES` (l.100+) |
| Survey-grade or stamped surveys | Explicitly **not offered** | `components/home/use-cases.tsx` l.47 |
| Market: Orange County and Los Angeles | Live in code | `lib/site/config.ts` `serviceArea` |
| Instant quote, no account needed (home quote box) | Live in code | `lib/site/niches.ts` `estimateHref`; `computeQuote` in `lib/platform/pricing.ts`; `docs/pricing.md` |
| Server-side price recompute (Stripe charges the stored total) | Live in code | `docs/pricing.md`; `app/actions/client.ts` `createQuote` |
| Booking (sign up, then `/app/client/request?service=`) | Live in code | `lib/site/niches.ts` `quoteHref` |
| Live job tracking (en_route → on_site → preflight → airspace_cleared → in_flight → landed → uploading) | Live in code | `roster-bot/docs/roster-product-context.md` |
| Deliverables (image/video/map/report), approved by client before pilot is paid | Live in code | `roster-product-context.md`; `app/(site)/about/page.tsx` MISSION "Deliver" |
| Shareable quotes (144-bit token, 30-day expiry, revocable) | Live in code | `docs/argus-2-agency-foundation.md` (branch) audit section |
| Recurring programs / retainers shown publicly (Construction, Roof, Listings, Monthly content) | Live on the public site, **DRAFT prices** | `lib/site/agency.ts` + `components/home/programs.tsx` (main). Source comment: "Roster Agency Model SOP, Nov 27, 2026 draft" |
| Dedicated pilot plus named backup per account | Live copy; backend on branch only | copy: `lib/site/agency.ts` ENGAGEMENT_STEPS; enforcement: `agency_retainers` (backup ≠ primary) in `drizzle/add-agency-foundation.sql` (branch) |
| Retainer visit ledger, rollover, weather holds don't use up a visit | **On a branch** (domain + tables; no customer UI, migration not applied) | `lib/agency/entitlements.ts`, `assignment-state.ts`, `docs/argus-2-agency-foundation.md` §2, §4 |
| Agency client portal (agreements, visits remaining, change requests) | **Docs only** (roadmap) | `docs/argus-2-agency-foundation.md` §5.3 |
| Business inquiry: "Book a call" / "Book a discovery call" → `/contact?topic=sales#message` | Live in code | `lib/site/navigation.ts` `NAV_CTA.primary`; `lib/site/agency.ts` `DISCOVERY_HREF` |

## Pilot capabilities
| Capability | Status | Evidence |
|---|---|---|
| Apply: `/signup?role=pilot` ("Join free") | Live in code | `app/(site)/pilots/page.tsx` plans |
| Verification: FAA Part 107, insurance, government ID, drone registration, reviewed by a person; expired credential blocks new jobs | Live in code | `app/(site)/pilots/page.tsx` l.40-157; `app/(site)/roster/page.tsx` l.223; credential enum in `roster-product-context.md` |
| Pay shown before acceptance | Live in code (marketplace) | `app/(site)/pilots/page.tsx` Starter description |
| Payouts via Stripe to bank; 20% platform fee, pilot gets 80% | Live in code, **DRAFT for ads** (compensation) | `lib/platform/fees.ts`; `docs/pricing.md`; pilots page "20% platform fee per job" |
| Payout safety: no payout on unsettled, disputed or refunded funds | Live (ACH settle check); payout race fix **on a branch** | `docs/argus-2-agency-foundation.md` §1 |
| 1099-ready earnings CSV export | Live copy | `app/(site)/pilots/page.tsx` l.142 |
| Pilot "Professional" $29/mo subscription | **Paused** (`PILOT_SUBSCRIPTIONS_ENABLED` false unless test flag). Don't advertise | `lib/platform/subscription-plans.ts` l.24 |
| Pilot terms: **independent contractors, not employees** | Live (terms) | `lib/site/legal.ts` l.162 |
| Agency pilot comp (fixed per package) | **DRAFT, confidential** | `lib/agency/draft-catalog.ts` (branch) |
| Pilot workspace for agency offers, preflight checklists | **Docs only** | `docs/argus-2-agency-foundation.md` §5.4 |

## Certifications and trust claims
| Claim | Verdict |
|---|---|
| "FAA Part 107-certified pilots" | Safe as **"pilots' Part 107 certificates are reviewed by our team"**. The code checks pilot credentials. It does not certify Arkhon as an operator. |
| "Insured" pilots | Safe as "proof of insurance reviewed". The code doesn't show Arkhon carrying its own aviation liability policy or giving clients a COI. Don't claim "fully insured" or a coverage amount. A `flight-insurance.yml` workflow exists, but I didn't verify what it covers. |
| SOC 2 / ISO 27001 / HIPAA | **Not claimed anywhere.** I found none in the site code. Don't add them. |
| "Licensed" (pilots page, home) | Means the Part 107 certificate. Keep it to that. |
| Survey-grade | Not offered (see above). |
| Testimonials, client logos, job counts, ratings | None verified. The branch doc says to use "no invented testimonials, statistics or certifications". |

## Agency / retainer model status
- **Public copy and pricing are live on main**: `lib/site/agency.ts` shows $1,530/mo (construction, 4 visits), $765 (2 visits), $1,346/quarter (roof, 5 buildings), $2,700/mo (8 listings), $698/mo (content). Program terms: 6/12-month terms, 30-day notice, one-month rollover.
- **The backend is unmerged**: `claude/argus-2-agency-foundation` adds 11 tables and the admin economics page. The migration hasn't been applied, and the doc says owners still need to approve "any draft package".
- **Treat every retainer price and term as DRAFT** until an owner approves them, even though they already render publicly. That's a red flag for the owner to resolve.

## Confidential: must NOT appear in ads
- Pilot compensation per package (e.g. $900 of a $1,530 construction package), margins, "contribution", partner commission splits (50/50) — `lib/agency/draft-catalog.ts`, `economics.ts` (branch)
- Names of people or partners from the Nov 27 proposal
- Admin screens (`/app/admin/*`), the audit findings in `docs/argus-2-agency-foundation.md` and `AUDIT_REPORT_2026-08-02.md`
- The old name "Argus" (branches and pre-rename screenshots still use it)
- Real customer data. The portal screenshots at the repo root (`client-overview.png`, `pilot-*.png`, `admin-*.png`) predate the rename and may show Argus or real records. I didn't use them.

## Verified URLs (from code)
- Domain: `https://arkhonindustries.com` (+ `www.`) — `lib/site/config.ts`, `wrangler.jsonc` routes
- Roster page: `https://arkhonindustries.com/roster`
- Business inquiry: `https://arkhonindustries.com/contact?topic=sales#message` (header CTA "Book a call")
- Instant quote: `https://arkhonindustries.com/#quote` (or `/?service=<id>#quote`)
- Pilot info: `https://arkhonindustries.com/pilots` · Pilot apply: `https://arkhonindustries.com/signup?role=pilot`
- Niche pages: `/construction`, `/real-estate`, `/inspections`, `/solutions` (there is **no** `/roofing`; it returns 404)
- Mailboxes: sales@, pilots@, info@, support@, media@arkhonindustries.com

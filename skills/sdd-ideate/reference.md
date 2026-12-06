# sdd-ideate reference

## Scorecard (0–5, higher = better)

| Axis | 0 | 3 | 5 |
| --- | --- | --- | --- |
| demanda | No evidence | Weak/indirect signal | Clear repeated demand + who pays |
| alcance | Cannot reach buyer | Reachable with friction | Buyer in PE/LATAM or known channel |
| cobro | No PE-viable collection | Awkward / manual only | Clear PE path (Yape/Plin, Culqi, MP, PayPal, Stripe, invoice) |
| vibe | Needs heavy domain/ops | Doable with care | Solo vibe-codable MVP |
| diff | Pure clone | Thin wedge | Local/price/channel wedge |
| riesgo | Legal/ops landmine | Manageable caveats | Low legal/ops risk |

Critical: if demanda, alcance, or cobro is 0 → discard.

## Markets

- `PE-local` — Lima/Perú buyers (WhatsApp, Facebook groups, local SMBs, professionals)
- `LATAM-ES` — Spanish remote SaaS / info products
- `diaspora` — communities the user can actually reach
- `global-EN` — only if collection + support from Perú is realistic

Prefer PE/LATAM when scores tie.

## Payment from Perú (pick per idea)

Prefer, in rough order of local ease when the buyer is PE: Yape/Plin (manual or linked), Culqi, Mercado Pago, transfer + invoice. For LATAM/global: PayPal, Stripe (if account/country allows), or clear manual invoice. Name the method; if none fits → discard.

## Research hints (queries to try)

Run several; adapt language to ES/EN as needed:

- Lima/Perú SMB pain + WhatsApp workflows + "no encuentro herramienta"
- LATAM micro-SaaS / facturación / citas / inventario / cobranza
- Product Hunt / Indie Hackers analogs with Spanish gap
- Competitor pricing pages + review complaints
- X/Twitter: complaints in ES about tools, "alguien recomienda", "pago por"

Cite what you find. No source → no pass.

## Anti-patterns (reject or hard-penalize)

- ChatGPT wrapper with no clear buyer
- Apps needing colegio/licencia/ops heavy in PE with no plan
- Global-first Stripe-US assumptions with no PE alternative
- US SaaS clone with no local wedge (language, price, Yape, WhatsApp, regulation)

## Host tools

- Prefer WebSearch + WebFetch; use XSearch when social signal matters
- Engram optional: read at start, save choices at end
- If the host has no research tools → abort validation (do not fake results)

## Effort tags

- `weekend` — demo / waitlist / first paid smoke
- `1-2w` — usable MVP + first customers path
- `~1mo` — denser product still shippable solo

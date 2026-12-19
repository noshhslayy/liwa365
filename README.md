# LIWA 365 · Tatweer 2026 Community Track

Could a young photographer in Liwa cover the cost of a workshop after the festival? LIWA 365 lets a host check a proposed session against anonymous visitor preferences before spending money.

[Open the working MVP](https://noshhslayy.github.io/liwa365/) · [Source code](../index.html) · [Pitch deck (8 slides)](LIWA365-Pitch.pdf) · [Captioned demo (85 seconds)](LIWA365-Demo.mp4) · [Comparison and AI tools](Comparison-and-AI.md)

Download the MP4 if GitHub does not display a player. The video shows a later mobile test. The pitch deck and screenshots show the 15 December test. The shared data changed between runs. The earlier photography test had one match (AED 2,880 projected shortfall). The mobile test had two (AED 2,760 projected shortfall). Neither test established paid bookings.

## Reproduce the example without adding records

1. Open the MVP and scroll to the Community Opportunity Engine. Check the shared database connection.
2. Choose Desert photography for 19 January 2027. Use AED 150 as the original price, a 20% discount, AED 3,000 in total costs, zero sponsorship and 30 hypothetical paying guests.
3. Select **Evaluate opportunity**. A ticket costs AED 120. It takes 25 paying guests to cover AED 3,000. At 30 paid places the projected surplus is AED 600.
4. Compare that scenario with the saved interest below. The test captured one match, leaving a projected AED 2,880 gap if that person paid. A host should seek confirmations or revise the plan before committing funds.

Shared records can change. The screenshots preserve the test result. The visitor count can include repeat entries. No tickets were sold.

## Testing evidence

Two people tried the working core. These are paraphrases of their feedback, recorded without names.

| Device | Feedback | What it suggests |
| --- | --- | --- |
| Laptop | The tester found it easy to plan a trip around their needs and budget. | Keep the budget visible alongside the date and activity. |
| Mobile phone | The tester felt that showing potential opportunities could help young people. | Test the decision with an actual host and local cost estimates. |

The two screenshots show stages of the workflow. They do not identify individual participants. The four entries displayed by the app are test records, including technical checks. They do not establish four unique visitors.

### Visitor registration

![Saved interest for desert photography at a maximum of AED 120](visitor.webp)

### Host decision

![The calculation shows one compatible entry and 25 paying attendees needed](result.webp)

## What the core checks

Activity and date must match exactly. The visitor's budget must cover the discounted ticket. The engine groups requests for shared travel by departure city. The host proposal form additionally caps potential attendance at the proposed capacity.

For a positive ticket price, break-even attendance is the uncovered cost divided by the ticket price, rounded up with a minimum of zero. The model treats the entered total cost as fixed for each scenario. A host must update costs if group size, transport or supplier terms change.

For a repeatable calculation test, run `node submission/verify.cjs` from the repository root with Node.js. This optional check exercises the calculation in index.html using synthetic inputs without contacting the database. It covers matching, budget boundaries, travel requests, sponsorship, capacity and a price change.

## Proposed pilot and limits

Use one festival QR link to invite interest in a youth-led photography session. Ask a local venue and host for quotes. Seek paid confirmations through a separate booking process before committing. With ten AED 120 tickets, an illustrative AED 400 host fee, AED 600 for local venue and materials and AED 100 for coordination would leave AED 100. This is a lower-cost pilot scenario, separate from the AED 3,000 test case. Transport would need a separate provider quote.

Measure confirmed attendance, actual host pay, receipts from local suppliers and coordination time. Repeat only if the host earns the agreed fee and the coordination allowance covers the work.

The MVP collects anonymous preferences and evaluates proposals. It does not process payments, verify unique visitors, contact them, issue redeemable passes or reserve vehicles. The wider Shabab, Hikaya and LIWA Pass concepts would require host onboarding, consent for cultural stories and a way to redeem rewards. No partnership, earned income or verified return visits are claimed.

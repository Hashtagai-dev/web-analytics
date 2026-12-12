# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Whose websites will be measured?**
- a) ★ Our own sites
- b) Our customers' sites (a product we sell)

→ b: accounts, plans by monthly pageviews (`#saas-starter`), usage limits.

**2. How many pageviews per month, all sites together?**
- a) ★ Up to 10 million
- b) Up to 1 billion
- c) More

→ b/c: ClickHouse (`decisions/003`).

**3. What do you need to see?** (choose)
- ★ Visitors, pages, where people come from, countries, devices
- ★ Custom events (button clicks, sign-ups)
- Goals with conversion rates
- Funnels (steps people go through)
- Revenue per goal
- Real-time visitors

**4. Should anyone outside the team see the stats?**
- a) ★ No
- b) Yes, with a secret link
- c) Yes, fully public

**5. Do you want weekly or monthly email reports?**
- a) ★ Yes
- b) No

**6. How long should the data be kept?**
- a) ★ 2 years
- b) Other: ___

**7. Must the data stay in a specific country or region (for example the EU)?**
- a) Yes: ___
- b) ★ No

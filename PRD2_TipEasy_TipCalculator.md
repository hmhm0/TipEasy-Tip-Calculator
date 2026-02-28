# PRD #2 — Tip Calculator & Bill Splitter App
**Google Play Store · Passive Income App · February 2026**

---

## 1. Product Overview

| Field | Details |
|---|---|
| **App Name** | TipEasy — Tip Calculator & Splitter |
| **Platform** | Android (Google Play Store) |
| **Target Version** | MVP v1.0 |
| **Monetization** | AdMob Banner + One-time Ad-Free Unlock ($0.99) |
| **Document Version** | 1.0 |

---

## 2. Problem Statement

Every time people eat out, they need to calculate a tip and often split the bill among friends. Most phone calculators require manual math. Existing tip calculator apps are outdated, cluttered, or have poor UX. A fast, clean, and visually appealing tip calculator can rank well in Play Store search for high-intent keywords like 'tip calculator' and 'bill splitter'.

---

## 3. Target Audience

- Anyone who eats at restaurants — effectively everyone
- Groups of friends splitting bills
- Budget-conscious diners who want to tip precisely
- Travelers unfamiliar with local tipping customs

---

## 4. Goals & Success Metrics

- Rank on page 1 of Play Store for 'tip calculator' within 6 months
- Achieve 4.5+ star rating (simplicity and speed are key)
- Average app launch to result: under 10 seconds
- 10% ad-free conversion rate (low price point encourages impulse buys)

---

## 5. Feature List

| Feature | Description | Tier |
|---|---|---|
| Bill Amount Input | Large numeric keypad or system keyboard. Currency symbol auto-detected from device locale. | Free |
| Tip % Selector | Quick-select buttons: 10%, 15%, 18%, 20%, 25%. Plus a custom % slider. | Free |
| Per-Person Split | Input number of people (1–20). Shows tip per person and total per person. | Free |
| Rounding Options | Round up to nearest dollar, round total, or no rounding. | Free |
| Tipping Guide | Small info card showing tipping customs by service type (restaurant, taxi, hotel, etc.) | Free |
| History Log | Last 10 calculations saved automatically for reference. | Free |
| Ad-Free Mode | Removes the bottom banner ad permanently. | Premium ($0.99) |
| Custom Tip Presets | Save your own default tip percentages (e.g. always default to 20%). | Premium ($0.99) |
| Currency Selector | Manually select currency symbol if locale detection is wrong. | Free |

---

## 6. User Stories

- As a user, I want to open the app and get my tip amount in under 3 taps so I'm not fumbling at the table.
- As a user, I want to split the bill 4 ways so I know exactly what each person owes.
- As a user, I want to round up my total to the nearest dollar so the math is clean.
- As a user, I want to remember my last calculation in case I close the app by accident.
- As a user traveling abroad, I want to know what the standard tip is for a taxi driver.

---

## 7. Screen Layout

Single-screen app design (no navigation tabs needed):

- **Zone 1 — Input Area (top):** Large bill amount display field. Numeric input pad below it. Currency symbol on left.
- **Zone 2 — Tip Selector (middle):** Row of 5 quick-select tip % buttons. Custom slider below. Selected % highlighted.
- **Zone 3 — Split (below tip):** 'Split between' row with +/- stepper and number display.
- **Zone 4 — Results (prominent):** Large card showing: Total Tip, Total Bill, Per Person Amount. All update in real-time.
- **Zone 5 — Bottom:** AdMob banner (free users). Tipping guide accordion. History button.

---

## 8. Technical Requirements

- **Framework:** Flutter (single codebase, fast UI, easy to maintain)
- **State Management:** Provider or Riverpod. All calculations reactive and real-time.
- **Persistence:** SharedPreferences for history log and user preferences (tip default, currency).
- **AdMob:** Banner ad anchored to bottom. Load ad asynchronously so it never delays app startup.
- **IAP:** Google Play Billing. Product ID: 'remove_ads' (non-consumable). Check purchase status on launch.
- **Locale:** Use device locale for currency symbol default. Allow manual override.
- **No internet required:** App must work fully offline. Ads simply don't load without connection.
- **Min SDK:** Android 6.0 (API 23). Target SDK: Latest stable.

---

## 9. Monetization Strategy

**Free Tier:** Full functionality with AdMob banner at the bottom.

**Premium ($0.99 one-time):** Ad-free experience + custom tip presets. Low price point maximizes conversion.

**Revenue Estimate:** High-volume, low-revenue per user model. At 5,000 downloads/month, 10% conversion = 500 sales = $500/mo + significant AdMob volume from 4,500 free users.

---

## 10. Out of Scope (v1.0)

- Tax calculation (keep it focused on tips)
- Restaurant recommendations or integrations
- Receipt scanning / OCR
- Widget

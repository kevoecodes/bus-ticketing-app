# App UI Milestones (No Backend/API)

This document outlines the remaining UI-only features to implement. No backend, data, or API logic is required.

## Milestone 1 — Core Booking Experience
- Advanced search filters: price slider, time window, operators, amenities, bus type; applied filter chips and clear-all.
- Multi-day date picker: cheapest-day badges (mock); sticky selected date bar.
- Results list polish: inline badges (refundable, express), sorting dropdown, sticky summary bar.
- Bus details: reviews block (list + star breakdown), operator profile sheet, “similar buses” carousel.
- Seat selection: floating legend, seat type tags (window/aisle/extra), quick actions (best seats, bulk selection), price overlays.

## Milestone 2 — Checkout & Tickets
- Checkout: promo code input (apply state), fare breakdown (base/taxes/fees/discount), collapsible billing address section.
- Payment methods vault (UI): saved methods list, add/edit/remove; card brand icons.
- Ticket details: QR placeholder, share/print buttons, trip timeline (Booked → Departed → Completed), map placeholder, “Add to calendar” mock success.

## Milestone 3 — Profile & Settings
- Profile editing: avatar placeholder, name/email/phone with validation states.
- Preferences: currency, language, time format, default seat preference, theme mode.
- Documents: ID upload placeholders with status chips (Pending/Verified/Rejected).
- Loyalty (mock): points balance, tier progress, reward carousel.

## Milestone 4 — Notifications & Support
- Notifications center: tabs (All/Trips/Promotions/System), unread badges, swipe-to-archive.
- In-app banners: promo ribbons and advisories (dismissible).
- Help Center: searchable FAQ, categories, empty states.
- Chat UI (mock): conversation list, chat thread with quick replies (send disabled).

## Milestone 5 — Accessibility, i18n & States
- Accessibility pass: larger text support, minimum tap targets, semantic labels for SR.
- RTL support pass: proper mirroring for Arabic/Hebrew.
- High-contrast theme variant (UI-only).
- Offline/error states: uniform skeletons, empty screens, inline error banners, retry bars.

## Milestone 6 — Polish & Micro-interactions
- Page transitions and micro-animations (chip select, button press, loaders).
- Optional Lottie hooks for success/empty/loading.
- Perceived performance: consistent shimmer patterns, list placeholders, reduced layout shifts.

## Deliverables Per Milestone
- Screens: Search, Results, Details, Seats, Checkout, Payment (UI-only), Success, Ticket Details, Tickets List, Profile, Settings, Notifications, Help Center.
- Components: Filter chips, price slider, rating bars, operator sheet, seat legend, promo input, fare breakdown, payment method cards, QR placeholder, timeline, banners, toasts/snackbars, skeletons.

## Notes
- All items are UI/UX only. No backend integration, no API calls, and no persistent data storage beyond in-memory state.
- All new UI should be responsive, SafeArea-aware, and support dark mode.


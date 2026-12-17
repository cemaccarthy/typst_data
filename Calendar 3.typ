// ── 1. PAGE SETUP ──────────────────────────────────────────
#set page(
  paper: "us-letter",
  flipped: true,        // Landscape fits 7 writable columns comfortably
  margin: (x: 0.45in, y: 0.45in),
)

// ── 2. TYPOGRAPHY ──────────────────────────────────────────
#set text(
  font: "Space Mono", // Swap for "Inter", "IBM Plex Sans", "EB Garamond", etc.
  size: 9pt,
  fill: rgb("#1f2328"),
)

// ── 3. COLOR PALETTE ───────────────────────────────────────
#let accent = rgb("#2b4c7e")        // Header & weekend numbers
#let border-color = rgb("#c8ced6")  // Grid lines
#let weekend-bg = rgb("#f6f7f9")    // Subtle tint for Sat/Sun
#let muted-bg = rgb("#fafafa")      // Empty padding cells

#let holiday-color = rgb("#991b1b") // Deep red for holidays
#let event-color = rgb("#1e40af")   // Cobalt blue for scheduled events

// ── 4. ENTRY TAG HELPERS ───────────────────────────────────
// Highlighted banner for holidays
#let holiday(label) = block(
  below: 2.5pt,
  width: 100%,
  fill: holiday-color.lighten(88%),
  stroke: (left: 2pt + holiday-color),
  inset: (x: 3.5pt, y: 2pt),
  radius: (right: 2pt),
)[#text(size: 7.5pt, weight: "bold", fill: holiday-color.darken(10%))[#label]]

// Soft tinted pill for scheduled events
#let event(label) = block(
  below: 2.5pt,
  width: 100%,
  fill: event-color.lighten(90%),
  stroke: (left: 2pt + event-color),
  inset: (x: 3.5pt, y: 2pt),
  radius: (right: 2pt),
)[#text(size: 7.5pt, fill: event-color.darken(15%))[#label]]

// Transparent background, no highlight for daily tasks / to-dos
#let todo(label) = block(
  below: 2.5pt,
  width: 100%,
  fill: none,
  inset: (x: 1pt, y: 1pt),
)[#text(size: 7.5pt, fill: rgb("#1f2328"))[☐ #label]]

// ── 5. CALENDAR DATA ───────────────────────────────────────
#let month-title = "January 2027"
#let days-in-month = 31
// Starting weekday offset: 0 = Sun, 1 = Mon, 2 = Tue, 3 = Wed, 4 = Thu, 5 = Fri, 6 = Sat
#let start-day = 5

// Mix holidays, events, and to-dos freely inside each day's tuple
#let entries = (
  "1": (
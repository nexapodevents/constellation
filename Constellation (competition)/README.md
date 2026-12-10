# Constellation

**Get unstuck. Be someone's hero.**

Constellation is a lightweight, open demo built on Supabase for this event by [Out of Office Hour](https://outofofficehour.com).

Everyone in the room scans one QR code, types a first name, and taps three answers: what they are building, what they are stuck on, and what they can help with. Each person becomes a star on the big screen. Constellation points each guest to the person in the room who can help with what they are stuck on, and draws a line between them. When they meet and the helper sorts the problem, the guest taps "unstuck me": a shooting star flies to the helper, their line turns gold and their star grows. Help three people and your star goes supernova. The big screen keeps a live board of the room's heroes.

## Built with Supabase

- **Postgres** stores the people in each room and who has met.
- **Realtime** (Postgres changes) lights up a new star on the big screen the moment someone joins, and turns a line gold the moment two people meet.
- **Row Level Security** keeps each table to read and insert only.
- No sign-up: guests join with a first name, nothing else.

## Run it

1. Create a Supabase project and run `schema.sql` in the SQL Editor.
2. In `index.html`, paste your project URL and anon public key into the two lines at the top.
3. Host `index.html` anywhere static (Netlify, Vercel, GitHub Pages).
4. Open `your-link/?screen&r=myroom` on the big screen. Guests scan the QR it shows.

Without keys, `?screen&sim` runs a built-in simulation, useful as a backup if the venue Wi-Fi fails.

## How matching works

For each guest, everyone else in the room is scored: 2 points if they can help with what the guest is stuck on, 1 point if the guest can help them back. The highest score is their match, with ties going to the person who has the fewest matches already.

## About Out of Office Hour

Out of Office Hour runs events where no one leaves a stranger, and builds the software organizers use to connect their room. Our production platform (EventPulse, the game rooms and how we mix teams) is proprietary and is not part of this repository. Constellation was built separately, from scratch, as an open demo for this competition.

© 2026 Out of Office Hour Pte Ltd.

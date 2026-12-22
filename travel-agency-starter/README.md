# Drifters travel website starter

A branded Next.js homepage for **Drifters**, a budget-friendly travel agency with two launch offerings:

1. Self-operated domestic group trips in India (weekend and multi-day departures).
2. Thailand holiday packages sold through a travel partner (enquiry, supplier quotation and confirmation).

The site is currently a responsive frontend preview. Destination cards are illustrative concepts, not confirmed departures or live bookable offers. The contact section is intentionally marked as a placeholder because the business email, WhatsApp number and social links have not yet been supplied.

## Requirements

- Node.js 20.9 or newer
- npm
- VS Code (recommended)

## Run on Windows 11

1. Extract the ZIP file to a folder you can find, for example `Documents\\Drifters-Website`.
2. Open that folder in VS Code (`File` → `Open Folder`).
3. Open the VS Code terminal (`Terminal` → `New Terminal`).
4. Run:

   ```powershell
   npm install
   npm run dev
   ```

5. Open `http://localhost:3000` in your browser.

If PowerShell says `npm` is not recognised, install Node.js LTS, close and reopen VS Code, then retry.

## Project structure

```text
app/
  globals.css       # Responsive Drifters visual system
  layout.tsx        # Page title and metadata
  page.tsx          # Homepage
components/
  site-header.tsx   # Responsive navigation and logo
public/
  drifters-logo.png # Approved blue-border logo
supabase/
  schema.sql        # Initial database schema and RLS baseline
```

## Before publishing

- Add the final domain, official email, WhatsApp number and social media links.
- Replace sample destinations and stock photos with actual trips and approved supplier content.
- Add confirmed itineraries, departure dates, seat counts, inclusions, exclusions, prices and cancellation terms.
- Connect enquiry submission to a secure backend and admin workflow.
- Configure customer/admin authentication and role-based access.
- Implement atomic seat holds, booking confirmation, server-side payment verification, webhook idempotency, supplier quotation expiry, cancellation/refund workflows and automated tests before accepting real bookings or payments.
- Review applicable Indian business, tax, privacy, consumer and travel requirements.

## Database setup (later milestone)

1. Create a Supabase project.
2. Open its SQL Editor and review `supabase/schema.sql` before running it against a fresh project.
3. Add the project URL and public anon key to `.env.local`.
4. Keep service-role, Razorpay and webhook secrets server-side only.

The schema is a starting point, not a complete production booking engine. The current homepage does not yet submit enquiries, take payments, hold seats or confirm supplier inventory.

## Recommended next build steps

1. Confirm contact details and real trip/package content.
2. Connect Supabase and build enquiry capture plus admin sign-in.
3. Build trip/departure management and safe seat-hold transactions.
4. Build the Thailand supplier quotation and confirmation workflow.
5. Integrate Razorpay with server-side verification and webhook handling.
6. Add customer booking pages, receipts, balance reminders and refund handling.
7. Test security, privacy, mobile usability and payment edge cases before launch.

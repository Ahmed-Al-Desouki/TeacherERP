# Flutter Project UI Standards

These standards apply across every Flutter feature and screen. Keep this file tracked so project-wide UI decisions travel with the source.

## Low-entry, QR-first product flows

- Treat near-zero manual data entry as a system-wide product goal across attendance, fees/payments, enrollment, identity lookup, and other suitable workflows: prefer scanning, selecting, importing, or reusing server-known data over asking users to type values the system already knows.
- When a workflow has an official QR/barcode payload, make camera scanning the primary path and keep manual code entry as an accessible fallback. This applies to student/class identification for attendance, payment or fee references where the API supports them, and group/center enrollment. Decoding must pass the exact payload through that workflow's API contract; do not invent lookup rules or transform signed/expiring values.
- Make QR display and QR scanning complementary flows: users should be able to display a server-issued identifier or payment/join credential for another party to scan, and scan an official code to continue directly to its intended action when supported by the backend.
- Ask users to type only when no scan/select/reuse path is available or when the API explicitly requires additional information. Keep those fields minimal and explain why they are needed.
- Handle camera permission denial, unsupported camera access, invalid/expired QR values, network failures, and retry/scan-again states. Never silently fall back to a different person, group, fee, or action.
- Before implementing a QR flow, confirm the backend contract for that domain. Do not claim a fee/payment QR flow exists until its endpoint and payload are confirmed; where none exists, record the backend/API work needed instead of fabricating a client-only credential.

## QR codes

- Any value intended to be scanned must be rendered as a real QR code using the exact API-issued value. Never substitute a locally invented token, code, or URL.
- Use the shared `AppQrCode` in `lib/core/widgets/app_qr_code.dart` for every QR display. A compact QR must open the shared action view when tapped.
- Every credential QR must provide copy, native share (including the QR image and payload), and save-to-phone-gallery actions. Keep one-time credentials, expiry, visibility, and authorization controlled by the server response.
- Keep raw values available through a clearly labeled copy action where users need them. Do not log credential values or save credentials automatically unless an existing approved flow requires it.
- When adding a new QR use, locate the exact API source and confirm the payload semantics before rendering it.
- For group enrollment, the API accepts the server-issued static or dynamic join code through `POST /Enrollment/requests/by-code`; dynamic values are time-sensitive. Scan and submit the exact decoded value, then use the same enrollment request flow and server result as manual code entry.

## Attendance scanner experience

- Use the camera as the main attendance surface, with the active center/group context visible and a manual code entry option available from the same screen.
- After each scan, show a student review card below the camera with server-confirmed identity, group, membership/attendance state, and any relevant absence or compensation information. Keep multiple scans visible in the current session.
- Show accept, reject, or compensation decision actions only when a preview/decision API supports them. Do not present a review card after a mutation-only scan as if the action were still pending, and never offer a fake reject action after attendance has already been recorded.
- Confirm attendance outcomes from the server and keep the camera ready for the next student after the result is resolved.

## External links

- Show every user-facing external URL with the shared `AppLink` component from `lib/core/widgets/app_link.dart`. Tapping the displayed URL opens it in an external app/browser; the copy button copies the exact URL.
- Detect known link brands for their icon (currently WhatsApp) and use a generic link icon for other URLs. Keep the link label and full value readable in RTL/LTR layouts.
- Validate user-entered URLs before saving, permit only the intended schemes, and show localized feedback when opening or copying fails.

## Profile images

- Use the shared `AppAvatar` for student and teacher identity wherever the DTO supplies `profileImageUrl`; always pass the display name so null or failed URLs fall back to initials.
- Keep avatar bounds fixed so network loading does not shift list rows. Preserve the shared shimmer and failure fallback.
- Do not infer a photo URL from another user, tenant, or identifier. Directory DTOs now return the tenant owner's nullable profile image explicitly; other surfaces must use their own confirmed DTO field.

## Time entry

- Use `AppTimePickerButton` from `lib/core/widgets/app_time_picker_button.dart` for every time selection. Do not add feature-specific time buttons or call `showTimePicker` elsewhere.
- Keep the selected value on one line in Arabic/RTL and English/LTR. On narrow screens, stack schedule fields instead of compressing the time value vertically.
- Use the shared application `TimePickerTheme`; retain a comfortably tappable control and verify layouts at phone and tablet widths.

## Group details

- Group details use an educational identity hero followed by structured class, center, room, capacity, and fee facts, a legible weekly schedule, and a clearly labeled student roster.
- Use only fields present in confirmed DTOs. Keep student status paired with localized text and a semantic icon, not color alone.

## Scrolling and viewport constraints

- Every long screen must have a scroll owner. If the shell does not wrap that destination in a scroll view, the destination must scroll within its finite body height; do not set `NeverScrollableScrollPhysics` on a long phone page.
- Avoid nested vertical scroll views with competing gestures. When a screen is shared between a bounded phone body and an outer-scrolling wide layout, select its scroll behavior from `LayoutBuilder` constraints and keep only one active vertical scroll owner.
- Do not place `Expanded`/`Flexible` in a shrink-wrapping vertical scroll context unless the parent supplies a finite height. Keep tab views in bounded shell bodies so `TabBarView` can size itself.

## Schedule exceptions

Implemented in `lib/features/schedule/`. TenantStaff (owner/assistant) may list, add, reschedule, cancel, and restore sessions. Moving a session and both bulk operations are owner-only per the API controller. The endpoint contracts are recorded in `.ai/API_CONTRACT.md`:

- `GET /Schedule/sessions` for the session list and filters.
- `POST /Schedule/sessions` with `AddExtraSessionCommand` for a one-off session on a selected date.
- `PUT /Schedule/sessions/{id}/reschedule` with `RescheduleSessionRequest` for moving one session in time.
- `POST /Schedule/sessions/{id}/move` with `MoveSessionRequest` to move a session to another group.
- `POST /Schedule/sessions/{id}/cancel` with `CancelSessionRequest`, and `POST /Schedule/sessions/{id}/restore` for cancel/restore.
- `POST /Schedule/sessions/bulk-cancel` with `BulkCancelSessionsCommand`, and `POST /Schedule/sessions/bulk-shift` with `BulkShiftSessionsCommand` for bulk changes.

Use `AppTimePickerButton` for time entry; display API timestamps in device-local time and send UTC timestamps. Keep individual actions in a session overflow menu on phones. Place bulk actions in a separate owner-only action sheet, require confirmation, observe server room-conflict responses, and reload the affected date range after every successful mutation.

The UI uses exact request/response DTOs and authorization rules, shows clear confirmations for destructive/bulk actions, and refreshes affected sessions from the API after success.

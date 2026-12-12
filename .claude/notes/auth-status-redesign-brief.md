# Brief: auth + status screens redesign (approved by the user)

Repo: trazzo-webapp. Branch: keep on `feature/trazo-identity` (PR #82). The new identity tokens are not on `develop` yet, so a branch cut from `develop` would not have them. Follow the workspace code rules, and run lint/typecheck/test/build before calling it done.

## 1. Auth base (`components/layout/auth-shell.tsx`, shared with onboarding)
- **Desktop:** split screen.
  - Left: a marino panel (`--side-*` tokens) with the Trazo isotype, a subtle blueprint grid and one short line of copy plus 2–3 product proof points (es/en under `AuthShell`).
  - Right: the form on `bg-bg`, with no floating card.
- **Phone:** a marino strip with the logo, and the form below it.
- Language and theme switches go in a corner. Keep `NavProgress`.

## 2. Forms (login, register, forgot-password, mfa)
- Same order on every form: heading, fields, an orange primary action, secondary links, then errors in `--bad`.
- **Login:** a show/hide password toggle; demo access as a visible secondary action, not as hint text.
- **Forgot password:** a confirmation state that shows the address and offers a resend.
- **MFA:** six OTP boxes for the 6-digit code.
- Subtle entrance motion that respects reduced motion. Every interactive element gets its interaction states.

## 3. Real Supabase password recovery
Today `application/auth/request-password-reset.ts` is a mock: it validates the email and sends nothing.

**Port and adapter**
- Add `ports/auth/password-reset-service.ts` with `requestReset(email, redirectTo)` and `updatePassword(password)`.
- Implement it in `infrastructure/auth/supabase-password-reset-service.ts`:
  - `requestReset` calls `supabase.auth.resetPasswordForEmail`, with `redirectTo = origin + "/api/auth/recovery"`. Reuse the `requestOrigin` pattern from `supabase-account-registrar.ts`.
  - `updatePassword` calls `supabase.auth.updateUser({ password })`.

**Recovery route:** add `app/api/auth/recovery/route.ts`.
- It exchanges `?code=` or calls `verifyOtp` with `type: "recovery"`.
- On success it redirects to `/reset-password`; on failure to `/login?reset=expired`.
- Destinations are fixed only, never taken from the query.

**Use cases**
- `request-password-reset` always answers ok for a valid email, so the form can't be used to enumerate accounts. Log adapter errors through the logger.
- Add a new `application/auth/reset-password.ts`:
  - Validate with a new `resetPasswordSchema`: password of at least `PASSWORD_MIN_LENGTH`, and the confirmation must match.
  - Return structured results.
  - Add tests.

**Screen:** add `app/[locale]/(auth)/reset-password/` (page, form, actions). On success, redirect to `/`.

**Routing**
- Add `RESET_PASSWORD_PATH` to `infrastructure/auth/constants.ts`.
- In `domain/auth/route-access.ts`, allow it for any session after the MFA check, whatever the workspace state. Without a session, redirect to `/login`.
- Add cases to `route-access.test.ts`.

**Remaining pieces**
- Login shows a `reset=expired` message.
- Add es/en messages.
- In the Supabase dashboard, `/api/auth/recovery` must be listed in the redirect URLs. No local `config.toml` was found in the workspace, so note this in the PR.

## 4. Status screens
- One shared pattern: a large code in Geist Mono with the orange point (404 / 500 / 403 / session expired), a title, one line of copy and two actions: "Go home" and "Back".
- **Localization:** move them under `app/[locale]/`. Add `[locale]/not-found.tsx` and a catch-all `[...rest]` page that calls `notFound()`, plus `[locale]/error.tsx`, all translated in es/en.
- Inside the panel, add `(dashboard)/error.tsx` so the error keeps the sidebar.
- `app/global-error.tsx` stays self-contained, with the literal brand colours.

## Split
- Implementer A: (1) + (2) + the reset screen UI.
- Implementer B: (3) backend layers (port, adapter, route, use cases, routing, tests).
- Implementer C: (4).
- Then the main session reviews and runs the visual pass in light, dark and phone.

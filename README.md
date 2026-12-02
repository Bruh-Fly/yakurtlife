# YakurtLife

Nutrition and lifestyle tracker built with Flutter, a FastAPI backend, PostgreSQL storage and replaceable food-recognition providers.

## Architecture

```mermaid
flowchart LR
  Flutter[Flutter app] -->|Google ID token / app JWT| API[FastAPI]
  Flutter -->|meal photo| API
  API --> Image[Validate, rotate, resize, strip metadata]
  Image --> Adapter[FoodRecognitionService]
  Adapter --> Groq[Groq API / Qwen vision model]
  API --> DB[(PostgreSQL)]
  API --> Flutter
```

The Flutter UI keeps Provider state management and its current screens/theme. Google sign-in is verified by the backend; the backend then issues short-lived access and rotating refresh tokens. Tokens are stored with platform secure storage. Food photos are sent to FastAPI, normalized in memory, and forwarded to the configured provider. Analysis is saved as pending review; confirmed meal values are stored separately from the original model estimate.

AI settings are backend-only: `FOOD_RECOGNITION_PROVIDER`, `GROQ_MODEL`, and `GROQ_API_KEY`. The default provider is Groq using `qwen/qwen3.8-27b` for food-photo analysis and recipe translations. Groq's free plan has request and token limits; check the account's current limits in the Groq Console. Gemini remains available as an optional provider by setting `FOOD_RECOGNITION_PROVIDER=gemini` and configuring its backend key.

## Backend setup (local development)

Requirements: Python 3.11+, Docker Desktop, and a Google OAuth web client ID configured for Google Sign-In.

```powershell
Copy-Item backend/.env.example backend/.env
docker compose up -d postgres
```

Edit `backend/.env` and set:

- `JWT_SECRET`: a long random secret, for example `python -c "import secrets; print(secrets.token_urlsafe(48))"`
- `GOOGLE_CLIENT_ID`: OAuth **Web application** client ID; use the same ID for the Flutter `GOOGLE_SERVER_CLIENT_ID` build define.
- `GROQ_API_KEY`: API key kept on the backend only. Create one in the Groq Console and configure it as a secret on Render.
- `GROQ_MODEL`: defaults to `qwen/qwen3.8-27b`.
- `DATABASE_URL`: local PostgreSQL URL matching the compose service.

Then install and run the backend:

```powershell
Set-Location backend
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -e .
alembic upgrade head
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

FastAPI docs are available at `http://localhost:8000/docs` and health at `/health`.

## Public account deletion

The FastAPI service hosts a public Google Play account-deletion page at `/delete-account`. With the current Render service, use `https://caloai-api.onrender.com/delete-account` as the account-deletion URL in Play Console after deploying this change. Users sign in with Google and confirm deletion; the server verifies the Google ID token and removes the YakurtLife account and linked records. Add the deployed page's origin (`https://caloai-api.onrender.com`, or the production custom domain) to the Google OAuth web client's **Authorized JavaScript origins** so Google Sign-In can run on the page.

## Early product-quality signal

After a food scan, users can optionally rate whether the estimate was accurate and select the main issue when it was not. The API stores one response per analysis and exposes 30-day aggregates in the Admin Center; no user IDs or individual meal details are returned by the metrics endpoints.

## Admin Center

The Flutter app shows **Admin Center** in the Profile tab for accounts with an admin role. Permissions are checked by the API on every protected request:

- `owner`: overview, AI feedback, user list, role and account-status management, and audit log.
- `admin`: overview, AI feedback, user list, and account-status management.
- `analyst`: aggregate product metrics and AI feedback.
- `support`: user lookup only.
- `user`: no admin access.

Configure `SUPER_ADMIN_EMAILS` in the Render service as a comma-separated list of Google account emails that should be Owners. An existing user receives the Owner role on their next Google sign-in; a new user is created as Owner on first sign-in. Remove an email from this setting before changing its role, or sign-in will promote it again. `BUSINESS_ADMIN_EMAILS` remains a temporary compatibility alias for existing deployments; migrate its emails to `SUPER_ADMIN_EMAILS` and then clear it. Keep both settings secret and limited to trusted operators. The API prevents an Owner from removing their own role and prevents removing or disabling the last active Owner.

The dashboard only presents aggregate analytics and account metadata. It does not expose personal food diaries, weight records, or individual analysis feedback. Role changes and account enable/disable actions are recorded in the Owner-only audit log.

## YakurtLife Pro subscriptions

The Android app includes a monthly Google Play subscription target of **US$2/month**. The Play Console listing controls the real checkout price and its regional conversions; the app displays the localized price returned by Google Play. The product ID is `yakurtlife_pro_monthly`, the base plan ID is `monthly`, and the backend defaults to 5 AI scans/day for Free and 30/day for Pro. Change the Play Console price to adjust the target later without changing entitlement logic.

Before purchases can be made, create that subscription and monthly auto-renewing base plan in Play Console, set the US price to $2.00, and make the app available to an internal testing track. Grant a Google Cloud service account access to the Play Console app and Android Publisher API. Set `GOOGLE_PLAY_SERVICE_ACCOUNT_JSON` in Render to the service account JSON and `GOOGLE_PLAY_ACCOUNT_BINDING_SECRET` to a long, stable random secret; never store either in Git or rotate the binding secret after customers subscribe. The app build's Android package is currently `com.example.calo_ai`, so the Play app entry must use that package unless the Android application ID is intentionally changed.

For renewals and cancellations to update entitlements, configure Google Play Real-time developer notifications through Pub/Sub and an authenticated push subscription to `https://caloai-api.onrender.com/api/v1/webhooks/google-play`. Set `GOOGLE_PLAY_PUBSUB_AUDIENCE` to the exact audience configured on the push subscription, and `GOOGLE_PLAY_PUBSUB_SERVICE_ACCOUNT_EMAIL` to the OIDC service account email. The backend verifies purchase tokens with Google's `subscriptionsv2.get`, checks the product/base plan and app-account binding, acknowledges verified purchases, and updates entitlements from authenticated notifications. A debug APK installed directly from a file cannot be used to validate normal Google Play checkout; use the Play internal testing track and a licensed tester.

## Flutter setup

From the repository root:

```powershell
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000 --dart-define=GOOGLE_SERVER_CLIENT_ID=YOUR_WEB_CLIENT_ID
```

`10.0.2.2` is the Android emulator address for the host machine. For an iOS simulator, use `http://localhost:8000`; for a physical device, use the development computer's LAN address. Use HTTPS outside local development.

### Local database (Drift) code generation

Local offline storage uses Drift/SQLite ([lib/services/app_database.dart](lib/services/app_database.dart) and [lib/services/app_database_tables.dart](lib/services/app_database_tables.dart)). Whenever you change tables or queries, regenerate `lib/services/app_database.g.dart` with:

```powershell
dart run build_runner build --force-jit
```

> Note: `--force-jit` is required on Flutter 3.38.6 / Dart 3.10.7 with `build_runner 2.15.x` because `dart compile` (AOT) does not support native build hooks pulled in by transitive dependencies. Do not edit `lib/services/app_database.g.dart` manually, and always commit the regenerated file alongside schema changes.

## Initial database model

- `users`, `auth_identities`, `auth_sessions`: app users, verified Google identities, and hashed/rotating refresh sessions.
- `meals`, `meal_items`: user diary and user-confirmed food nutrition.
- `food_analysis_results`: provider/model, original estimate, review state and latency; linked to a meal after confirmation.
- `daily_nutrition`: recomputable per-user/per-day totals.
- `weight_entries`: date-stamped weight history.

Images are not persisted by the analysis endpoint. The API strips image metadata and stores only the analysis result. Do not put production secrets in this repository; `.env` files are ignored by Git.

## API endpoints

- `POST /api/v1/auth/google`, `POST /api/v1/auth/refresh`, `POST /api/v1/auth/logout`
- `GET/PUT /api/v1/me/profile`
- `POST /api/v1/food/analyze`
- `GET/POST /api/v1/me/meals`, `DELETE /api/v1/me/meals/{meal_id}`
- `GET/POST /api/v1/me/weight`

## Tests

```powershell
flutter test
Set-Location backend
python -m pip install -e ".[dev]"
pytest
```

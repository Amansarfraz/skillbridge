# SkillBridge — Setup & Run (Windows PowerShell)

Project layout on your PC (suggested):

```
D:\Projects\skillbridge\
├── docs\PROJECT_PLAN.md
├── skillbridge_app\        (Flutter)
└── skillbridge_backend\    (FastAPI)
```

---

## A. Check your environment first

```powershell
flutter --version          # need Flutter 3.29+ (Dart 3.7+)
flutter doctor             # Android toolchain must be ✓
python --version           # 3.11, 3.12 or 3.13
mongod --version           # only if you use local MongoDB (else use Atlas)
```

If Flutter is older than 3.29: `flutter upgrade`.

---

## B. Flutter app — Phase 1

```powershell
cd D:\Projects\skillbridge
flutter create --org com.skillbridge --project-name skillbridge --platforms android skillbridge_app
cd skillbridge_app
```

Now copy the Phase 1 files **over** the generated ones (replace when asked):

- `pubspec.yaml`, `analysis_options.yaml`
- the whole `lib\` folder (delete the generated `lib\main.dart` first or overwrite it)
- `test\widget_test.dart`

Then:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run            # with an emulator running or a phone connected (USB debugging on)
```

Expected:
- `flutter analyze` → `No issues found!` (a few `info` lint hints are harmless)
- `flutter test` → `All tests passed!` (5 tests)
- App: gradient splash with animated logo → Home tab. Four bottom tabs switch instantly and keep their scroll position. Each tab honestly says which phase builds it.
- On **Home**, tap **Open UI kit (debug only)** to see every reusable component: score ring, stat cards, quick actions, topic bars, form validation, loading/empty/error states, confirm dialog, snackbars.

Fonts: Inter/Poppins are downloaded by `google_fonts` on first launch (needs internet once, then cached). Phase 9 can bundle them as assets for fully offline use.

---

## C. Backend — Phase 1

```powershell
cd D:\Projects\skillbridge\skillbridge_backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
# If you see "running scripts is disabled": 
#   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned   (then run the line above again)
pip install -r requirements.txt
# create the empty package files Python needs (run once)
"app","app\core","app\routers","app\schemas","app\services","app\dependencies","app\models","tests","scripts" |
  ForEach-Object { New-Item -ItemType Directory -Force $_ | Out-Null; New-Item -ItemType File -Force "$_\__init__.py" | Out-Null }
Copy-Item .env.example .env
pytest -v
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Open http://localhost:8000/docs and call `GET /api/v1/health`.

Expected `/api/v1/health`:
- No MongoDB running and no Firebase key yet → `"status": "degraded", "database": "unreachable", "firebase": "not_configured"` — this is correct and honest for Phase 1.
- MongoDB running → `"database": "connected"` and indexes for all 8 collections are created in `skillbridge_db`.
- After Phase 2 adds `firebase-service-account.json` → `"firebase": "configured"`, `"status": "ok"`.

### MongoDB options
- **Local:** install MongoDB Community Server (MSI, "Run as a Service"). URI `mongodb://localhost:27017`.
- **Atlas (free M0):** create cluster → Database Access user → Network Access → add your IP → copy the `mongodb+srv://...` string into `.env`.

### Reaching the backend from the app
- Android emulator → `http://10.0.2.2:8000`
- Real phone on same Wi-Fi → `http://<your PC IPv4 from ipconfig>:8000` (allow Python through Windows Firewall)

---

## Error format

Every error from the API looks like:

```json
{ "error": { "code": "validation_error", "message": "Some fields are invalid.", "details": [ { "field": "email", "message": "..." } ] } }
```

Stack traces are only written to the server log, never sent to the app.

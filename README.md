# Flutter Starter Template

A ready-to-use Flutter base with clean architecture. Start new apps from here instead of the default `flutter create` project. Theming, networking, dependency injection, error handling, auth session and permissions are already set up.

## Tech stack

| Area | Package |
|---|---|
| State management | `flutter_bloc`, `bloc`, `equatable` |
| Dependency injection | `get_it` |
| Networking | `dio` (retry + auth-refresh interceptors) |
| Connectivity | `connectivity_plus` |
| Responsive sizing | `flutter_screenutil` (design frame 402×874) |
| Fonts / icons | `google_fonts`, `flutter_svg` |
| Storage | `shared_preferences`, `flutter_secure_storage` (tokens) |
| Config | `flutter_dotenv` |
| Permissions | `permission_handler` |

## Getting started

```bash
cp .env.example .env      # then set BASE_URL and APP_NAME
flutter pub get
flutter run
```

`.env` is git-ignored. Only `.env.example` is committed, so never put secrets in the example file.

## Folder structure

```
lib/
  core/                     app-wide code shared by all features
    api/                    API endpoints
    config/                 .env loading (AppConfig)
    di/                     get_it service locator + one module per feature
    error/                  Result / Failure error model
    network/                Dio factory, interceptors, connectivity
    permission_manager/     permission requests + dialogs
    routes/                 route names and route table
    theme/                  colours (light/dark), text styles, dimens
    utils/                  validators, logger, helpers
    multi_screen_widgets/   shared widgets (button, form field, loader, ...)
  features/
    splash/                 startup screen
    auth/session/           token storage, restore session, session expiry
    posts/                  EXAMPLE feature showing the full pattern
    showcase/               preview screen for all shared widgets
```

Every feature uses three layers:

```
features/<feature>/
  data/          models, repository implementation, dummy repository
  domain/        entities, repository interface, use cases
  presentation/  bloc, screen, widgets
```

## How data flows

```
Screen → Bloc → UseCase → Repository (interface) → RepositoryImpl (real or dummy)
```

The real or dummy implementation is chosen in `core/di/modules/<feature>_module/<feature>_module.dart`. To work without a backend, comment out the **REAL API** block and uncomment the **DUMMY API** block.

## Rules to follow

**Architecture**
- A feature never imports another feature's `data/` folder.
- Repositories wrap every call in `guard()` and return a `Result`. They don't use try/catch, check `statusCode` or cast with `as`. Parse JSON with the `Json.*` helpers.
- Blocs are lazy singletons, provided once in `app.dart` with `BlocProvider.value`. Each screen resets its bloc in `initState`.
- Screens contain no business logic.

**UI and theming**
- Use `context.colors`, `context.text` and `context.dimens`.
- Don't use raw `Color(0x...)`, `Colors.*` or `TextStyle(...)` outside `core/theme/`.
- All sizes use `.r` (for example `16.r`). Never use `.sp`, `.h` or `.w`.
- A widget used on more than one screen goes in `core/multi_screen_widgets/<name>/<name>.dart` and must be added to `WidgetShowcaseScreen`.

## Adding a new feature

Use the `posts` feature as the reference:

1. **domain/**: entity, repository interface, use case
2. **data/**: model, repository implementation, dummy repository
3. **presentation/**: bloc (events/states), screen, widgets
4. **DI module**: `core/di/modules/<feature>_module/` registered in `service_locator.dart`
5. **Route**: add it to `core/routes/`
6. **Bloc provider**: add a `BlocProvider.value` in `app.dart`

## Before shipping a new app from this template

- [ ] Set the refresh-token endpoint in `core/api/api_endpoints.dart`
- [ ] Match your backend's token keys in `features/auth/session/data/models/auth_session_model.dart`
- [ ] Point session expiry to your sign-in route in `features/auth/session/presentation/session_expiry_listener.dart`
- [ ] Trim the `AppPermission` enum, `Info.plist` and `AndroidManifest.xml` to the permissions you really use
- [ ] After the first iOS build, add the `PERMISSION_*=1` macros to `ios/Podfile` `post_install`
- [ ] Change the brand colours in `core/theme/colors/app_colors_light.dart` and `app_colors_dark.dart`

## Before opening a PR

```bash
dart format lib
flutter analyze   # must say: No issues found!
```

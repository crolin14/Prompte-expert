# Firebase Initialisation Fix

## Problem
The app was showing the error: `[Firebase Init] Erreur: [core/duplicate-app] A Firebase App named "[DEFAULT]" already exists`

## Cause
This error typically occurs during development when using Flutter's hot restart feature. When you perform a hot restart:
1. The app's state is reset but Firebase remains initialized in memory
2. The `main()` function runs again and tries to initialize Firebase
3. Firebase detects that a DEFAULT app already exists and throws the duplicate app error

## Solution
The Firebase initialization in `main.dart` has been updated with better error handling:

```dart
// Vérifier si Firebase est déjà initialisé (gère les hot restarts)
if (Firebase.apps.isEmpty) {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  debugPrint('[Firebase Init] Application initialisée avec succès');
} else {
  debugPrint('[Firebase Init] Application déjà initialisée (${Firebase.apps.length} apps)');
}
```

## Key Improvements
1. **Check existing apps**: `Firebase.apps.isEmpty` ensures we only initialize once
2. **Better logging**: Shows number of existing Firebase apps for debugging
3. **Graceful handling**: App continues even if Firebase fails to initialize (development mode)
4. **AppCheck isolation**: AppCheck initialization is separated and marked as non-critical

## Testing
After this fix:
1. Hot restart should work without Firebase errors
2. Cold start should initialize Firebase normally
3. Debug logs will show Firebase initialization status

## Notes
- This is a common issue in Flutter development with Firebase
- The fix is safe for production builds
- AppCheck errors are non-critical and won't block app startup

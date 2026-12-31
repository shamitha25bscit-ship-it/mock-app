# Firebase Firestore Setup for Introva

The app already includes `firebase_core`, `cloud_firestore`, `FirebaseBootstrap`, and `FirestoreService` in `lib/service/`.
Until your Firebase project files are added, Introva runs cleanly in **offline-first mode** using `SharedPreferences`.

## 1. Connect Your Firebase Project

1. Install the FlutterFire CLI (once):
   ```bash
   dart pub global activate flutterfire_cli
   ```
2. Inside `Source-Code/`, run:
   ```bash
   flutterfire configure
   ```
   This creates `lib/firebase_options.dart` and places `android/app/google-services.json`.
3. In Firebase Console, open **Build → Firestore Database** and click **Create database**.

## 2. Firestore Data Structure

```text
users/{userId}
  - name: string
  - email: string
  - bookmarkedTopics: string[]
  - completedTopics: string[]
  - completedActivities: string[]
  - updatedAt: timestamp

  /practice_drafts/{draftId}
    - id: string
    - title: string
    - content: string
    - updatedAt: ISO-8601 string

  /quiz_results/{resultId}
    - category: string
    - score: int
    - total: int
    - percent: int
    - completedAt: timestamp
```

## 3. Recommended Security Rules (Production)

Once you enable Firebase Authentication, restrict each user to their own document:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

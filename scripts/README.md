# Local Announcement Sender

Sends an FCM push to the `announcements` topic and writes the matching document to the Firestore `announcements` collection in one command (no Cloud Functions required).

## Setup (once)

1. Install dependencies:
   ```powershell
   cd scripts
   npm install
   ```
2. Download a Service Account key from **Firebase Console -> Project Settings -> Service accounts -> Generate new private key**.
3. Save it as `scripts/service-account.json` (or `scripts/service-account.dev.json` / `scripts/service-account.prod.json` if you want separate keys per environment). These files are gitignored.

## Usage

From the project root:
```powershell
node scripts/send_announcement.mjs --title "New feature" --body "Check out the new Discover tab!"
```

With `--env` (`dev` or `prod`) or a custom `--key` path:
```powershell
node scripts/send_announcement.mjs --env dev --title "Test" --body "Hello from dev"
```

Preview without sending (`--dry-run`):
```powershell
node scripts/send_announcement.mjs --dry-run --title "Test" --body "Preview only"
```

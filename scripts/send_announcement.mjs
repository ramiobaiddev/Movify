import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { cert, initializeApp } from 'firebase-admin/app';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';
import { getMessaging } from 'firebase-admin/messaging';

const __dirname = path.dirname(fileURLToPath(import.meta.url));

function parseArgs(argv) {
  const args = {};
  for (let i = 0; i < argv.length; i++) {
    const token = argv[i];
    if (!token.startsWith('--')) continue;
    const key = token.slice(2);
    const next = argv[i + 1];
    if (!next || next.startsWith('--')) {
      args[key] = true;
    } else {
      args[key] = next;
      i++;
    }
  }
  return args;
}

function resolveKeyPath(args) {
  if (typeof args.key === 'string') {
    return path.resolve(args.key);
  }
  if (process.env.GOOGLE_APPLICATION_CREDENTIALS) {
    return path.resolve(process.env.GOOGLE_APPLICATION_CREDENTIALS);
  }
  if (typeof args.env === 'string') {
    return path.join(__dirname, `service-account.${args.env}.json`);
  }
  return path.join(__dirname, 'service-account.json');
}

function printUsage() {
  console.error(
    [
      'Usage:',
      '  node scripts/send_announcement.mjs --title "Title" --body "Message" [--env dev|prod] [--key path/to/key.json] [--dry-run]',
      '',
      'Options:',
      '  --title      Notification & announcement title (required)',
      '  --body       Notification & announcement body (required)',
      '  --env        Uses scripts/service-account.<env>.json (optional)',
      '  --key        Explicit path to Firebase service account JSON (optional)',
      '  --dry-run    Print payload without writing to Firestore or sending FCM',
    ].join('\n'),
  );
}

async function main() {
  const args = parseArgs(process.argv.slice(2));
  const title = typeof args.title === 'string' ? args.title.trim() : '';
  const body = typeof args.body === 'string' ? args.body.trim() : '';

  if (!title || !body) {
    printUsage();
    process.exit(1);
  }

  const keyPath = resolveKeyPath(args);
  if (!fs.existsSync(keyPath)) {
    console.error(`Service account key not found at: ${keyPath}`);
    console.error('Download it from Firebase Console -> Project Settings -> Service accounts.');
    process.exit(1);
  }

  const serviceAccount = JSON.parse(fs.readFileSync(keyPath, 'utf8'));

  if (args['dry-run']) {
    console.log('[dry-run] Would write to Firestore "announcements":', {
      title,
      body,
      createdAt: 'FieldValue.serverTimestamp()',
    });
    console.log('[dry-run] Would send FCM to topic "announcements":', {
      notification: { title, body },
      android: { notification: { channelId: 'high_importance_channel' } },
    });
    return;
  }

  initializeApp({ credential: cert(serviceAccount) });

  const docRef = await getFirestore().collection('announcements').add({
    title,
    body,
    createdAt: FieldValue.serverTimestamp(),
  });
  console.log(`Firestore announcement created: announcements/${docRef.id}`);

  const messageId = await getMessaging().send({
    topic: 'announcements',
    notification: { title, body },
    android: {
      notification: {
        channelId: 'high_importance_channel',
      },
    },
    apns: {
      payload: {
        aps: {
          sound: 'default',
        },
      },
    },
  });
  console.log(`FCM topic message sent: ${messageId}`);
}

main().catch((err) => {
  console.error('Failed to send announcement:', err);
  process.exit(1);
});

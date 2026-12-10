# Citewise RAG

A citation-first Retrieval-Augmented Generation web application that is ready to host on Firebase's free Spark plan. It works immediately with local semantic-style (cosine bag-of-words) retrieval and extractive answers; optionally, a user can add their own Gemini API key in the browser to generate a natural-language answer from the retrieved passages.

## Features

- Upload `.txt` knowledge sources; data stays in the browser's local storage.
- Retrieves the three best matching passages, then displays a grounded answer and citations.
- Optional Gemini generation that is explicitly limited to retrieved context.
- No backend, database, paid Firebase service, or secret required for the default experience.

## Run locally

```bash
npm install
npm run dev
npm test
```

## Deploy to Firebase Hosting (free)

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/) and keep it on the Spark plan.
2. This project is already configured for Firebase project ID `rag-choquenaapp`. If you deploy to another Firebase project, update `.firebaserc` and `.github/workflows/firebase-hosting.yml`.
3. Install the CLI and authenticate: `npx firebase-tools login`.
4. Test deployment locally: `npx firebase-tools deploy --only hosting`.
5. For automated GitHub deployment, create a Firebase service account JSON key, save its complete JSON as the GitHub Actions secret named `FIREBASE_SERVICE_ACCOUNT_RAG_CHOQUENAAPP`, and push this project to a **public GitHub repository**. Every push to `main` deploys the live site.

Firebase will report the public URL in the deploy output, expected as `https://rag-choquenaapp.web.app`.

## Security note

The optional Gemini key is saved only in the current browser's `localStorage`, never committed to the repository. A browser key is appropriate for a personal demo only; production apps should route model calls through an authenticated server with quotas and secret management.

## Submission material

See [`submission/links.md`](submission/links.md) for the repository, deployment, article, and ZIP submission checklist.

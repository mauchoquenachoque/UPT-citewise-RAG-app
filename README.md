# Citewise RAG UPT

Aplicación web de **Retrieval-Augmented Generation (RAG)** orientada a respuestas verificables. Citewise recupera fragmentos relevantes de documentos, genera una respuesta fundamentada y muestra las fuentes utilizadas como citas. Está preparada para Firebase Hosting en el plan gratuito Spark.

## Enlaces del proyecto

| Recurso | Enlace |
| --- | --- |
| Aplicación publicada | [rag-choquenaapp.web.app](https://rag-choquenaapp.web.app/) |
| Repositorio público | [UPT-citewise-RAG-app](https://github.com/mauchoquenachoque/UPT-citewise-RAG-app) |
| Artículo en Dev.to | [Implementación de una Aplicación RAG Transparente](https://dev.to/mauricio_arianchoqueac/implementacion-de-una-aplicacion-rag-transparente-con-gemini-y-firebase-hosting-g4a) |
| Video explicativo | [YouTube](https://youtu.be/MsAXZjHOmxU) |

## Flujo RAG

1. El usuario carga documentos de texto en la base de conocimiento.
2. La aplicación divide el contenido en pasajes y recupera los tres más relevantes para una pregunta.
3. Se muestra una respuesta fundamentada con citas de las fuentes recuperadas.
4. De forma opcional, Gemini genera una respuesta en lenguaje natural limitada al contexto recuperado.

## Features

- Carga de fuentes `.txt`; los datos permanecen en el almacenamiento local del navegador.
- Recuperación de los tres pasajes con mayor coincidencia y visualización de citas.
- Generación opcional con Gemini, limitada explícitamente al contexto recuperado.
- Funcionamiento base sin backend, base de datos ni servicio Firebase de pago.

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

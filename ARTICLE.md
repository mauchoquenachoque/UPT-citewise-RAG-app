# Building a transparent RAG app on Firebase Hosting

Retrieval-Augmented Generation (RAG) improves an AI answer by first locating relevant evidence and then constraining the answer to that evidence. The key benefit is not just better answers: it is inspectability. A user can see which passages supplied the result.

This project, Citewise, demonstrates a small RAG pipeline that can run on Firebase Hosting's free Spark plan. Its browser client breaks documents into sentences, scores a question against each chunk with cosine similarity over term-frequency vectors, and retains the best three passages. The default response is extractive and displays source citations. That makes the application useful even without a paid model endpoint.

For a more conversational answer, the app optionally calls Gemini from the browser. The prompt supplies only retrieved passages and instructs the model to cite each claim. This separation is deliberate: retrieval and generation should be evaluated independently. Retrieval quality asks whether the correct evidence is present among the top results; groundedness asks whether every answer claim is supported by that evidence.

Firebase Hosting is a good fit for this version because it serves the complete static application globally and needs no server or database. GitHub Actions automates releases: when changes reach `main`, Firebase's deployment action publishes the new version. For production, model calls should move to an authenticated server so API keys stay private and usage can be controlled.

The complete public repository, live deployment, and ZIP submission links can be listed in the included submission manifest after publication.

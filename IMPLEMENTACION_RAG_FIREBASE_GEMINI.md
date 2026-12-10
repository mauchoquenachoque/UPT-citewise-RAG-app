# Implementación de una Aplicación RAG con Firebase Hosting y Gemini

La inteligencia artificial generativa puede redactar respuestas rápidas, pero una respuesta útil no siempre es una respuesta verificable. Cuando trabajamos con apuntes, reglamentos, manuales o documentos institucionales, necesitamos saber de dónde proviene cada afirmación. Esa necesidad motivó la creación de **Citewise**, una aplicación web basada en Retrieval-Augmented Generation (RAG).

## El problema: responder no es suficiente

Un modelo generativo puede responder una consulta de manera convincente incluso si no cuenta con la información correcta. Este riesgo es importante en escenarios académicos y organizacionales: el usuario debe poder contrastar la respuesta con documentos reales.

Citewise propone una experiencia diferente. En lugar de responder únicamente desde el conocimiento general del modelo, primero consulta una base documental y luego utiliza los pasajes recuperados como evidencia para construir la respuesta.

## ¿Qué es RAG?

RAG significa **Retrieval-Augmented Generation**, o generación aumentada por recuperación. Es un enfoque que integra dos etapas:

1. **Recuperación:** identifica los fragmentos de documentos más relacionados con la pregunta.
2. **Generación:** redacta una respuesta utilizando los fragmentos recuperados como contexto.

El resultado es una respuesta más trazable. La recuperación aporta el conocimiento específico y la generación transforma esa evidencia en una explicación clara para el usuario.

## Cómo funciona Citewise

La aplicación fue desarrollada con JavaScript y funciona directamente en el navegador. El flujo principal es el siguiente:

1. El usuario carga archivos de texto con su material de consulta.
2. Citewise divide el contenido en fragmentos manejables.
3. Al recibir una pregunta, compara los términos de la consulta con cada fragmento mediante una medida de similitud.
4. Conserva los tres pasajes más relevantes.
5. Muestra una respuesta fundamentada junto con las citas de los documentos utilizados.

Como opción adicional, el usuario puede conectar Gemini. En ese caso, los pasajes recuperados se envían como contexto y el modelo recibe la instrucción de responder únicamente con esa información y citar sus afirmaciones. Esto convierte a Citewise en una **aplicación de IA generativa con RAG**.

## Transparencia desde el diseño

La característica principal del proyecto no es sólo que responde preguntas, sino que muestra cómo se obtuvo la respuesta. Cada resultado incluye referencias a las fuentes recuperadas. Esta decisión mejora la confianza del usuario y facilita verificar, corregir o ampliar la información.

Además, la versión base puede entregar una respuesta extractiva sin requerir un modelo remoto. Esto permite demostrar la recuperación local, controlar costos y mantener los archivos personalizados en el almacenamiento del navegador. La integración con Gemini puede habilitarse cuando se necesita una redacción más natural.

## Despliegue en Firebase Hosting

Citewise se publica con **Firebase Hosting** en el plan gratuito. Al ser una aplicación estática, no requiere servidor, base de datos ni infraestructura adicional para la demostración inicial.

El proceso de publicación está automatizado con **GitHub Actions**. Cada actualización enviada a la rama `main` activa el workflow de Firebase Hosting y publica la nueva versión. De esta manera, el repositorio público conserva el código fuente y Firebase entrega la aplicación en una URL accesible desde cualquier navegador.

## Qué aporta el proyecto

Citewise demuestra que una aplicación generativa no necesita ocultar su razonamiento documental. Al combinar recuperación, generación opcional y citas visibles, el proyecto ofrece una alternativa práctica para consultar conocimiento específico con mayor transparencia.

El siguiente paso natural es incorporar documentos en otros formatos, búsqueda semántica mediante embeddings, autenticación de usuarios y una capa de servidor para administrar claves de IA de forma segura. Aun así, la versión actual ya muestra el principio central de RAG: **primero encontrar la evidencia; después, generar la respuesta**.

---

**Repositorio:** <https://github.com/mauchoquenachoque/UPT-citewise-RAG-app>

**Aplicación publicada:** <https://rag-choquenaapp.web.app>

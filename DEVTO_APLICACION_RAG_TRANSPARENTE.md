---
title: Implementación de una Aplicación RAG Transparente con Gemini y Firebase Hosting
published: false
description: Implementación de Citewise, una aplicación de generación aumentada por recuperación que responde con evidencia y citas visibles.
tags: inteligenciaartificial, firebase, javascript, webdev
canonical_url: https://github.com/mauchoquenachoque/UPT-citewise-RAG-app
---

# Implementación de una Aplicación RAG Transparente con Gemini y Firebase Hosting

La inteligencia artificial generativa puede ofrecer respuestas rápidas, pero una respuesta útil también debe poder verificarse. En contextos académicos, institucionales y de gestión del conocimiento, es necesario identificar los documentos que respaldan cada afirmación.

Con ese objetivo se desarrolló **Citewise**, una aplicación web de *Retrieval-Augmented Generation* (RAG) que recupera evidencia antes de responder y muestra las fuentes utilizadas mediante citas visibles.

**Aplicación publicada:** https://rag-choquenaapp.web.app/  
**Repositorio público:** https://github.com/mauchoquenachoque/UPT-citewise-RAG-app  
**Video del proyecto:** https://youtu.be/MsAXZjHOmxU

## El problema: respuestas sin evidencia verificable

Un modelo de lenguaje puede generar una respuesta convincente aun cuando no esté sustentada en los documentos que necesita consultar el usuario. Esta limitación es relevante al trabajar con apuntes, reglamentos, manuales, procedimientos internos o material de un curso.

Citewise no busca responder únicamente; busca que cada respuesta sea **trazable**. Por ello, antes de generar contenido, consulta una base documental y selecciona los pasajes más relacionados con la pregunta.

## ¿Qué es RAG?

RAG significa *Retrieval-Augmented Generation*, o generación aumentada por recuperación. Este enfoque combina dos etapas:

1. **Recuperación:** identifica los fragmentos de la base de conocimiento que tienen mayor relación con la consulta.
2. **Generación:** utiliza los fragmentos recuperados como contexto para redactar una respuesta en lenguaje natural.

En consecuencia, el modelo no actúa como una fuente aislada. La aplicación primero encuentra evidencia documental y después comunica esa información de manera clara.

## Funcionamiento de Citewise

Citewise fue desarrollado con JavaScript y se ejecuta directamente en el navegador. Su flujo de trabajo es el siguiente:

1. El usuario carga archivos de texto para crear una base de conocimiento.
2. La aplicación divide el contenido en fragmentos o pasajes.
3. Cuando se formula una pregunta, Citewise compara la consulta con cada pasaje mediante similitud coseno sobre vectores de frecuencia de términos.
4. Selecciona los tres pasajes con mayor relevancia.
5. Presenta una respuesta fundamentada y las citas de los documentos utilizados.

La aplicación ofrece un modo extractivo por defecto, que mantiene visible la evidencia recuperada incluso sin un modelo remoto. Esto permite demostrar el proceso de recuperación, controlar costos y usar el sistema sin una infraestructura adicional.

De forma opcional, Citewise puede conectarse con Gemini. Los pasajes recuperados se incorporan al contexto enviado al modelo y la instrucción establece que la respuesta debe basarse exclusivamente en dicha evidencia e incluir citas. Esta etapa convierte el proyecto en una **aplicación generativa con RAG**, no sólo en un buscador documental.

## Transparencia desde el diseño

La decisión principal de diseño es una interfaz orientada a citas. Cada respuesta muestra los nombres de los documentos que aportaron evidencia. Esto permite al usuario contrastar los resultados, detectar vacíos en la base de conocimiento y decidir si la respuesta está suficientemente sustentada.

Para la demostración, los documentos personalizados se mantienen en el almacenamiento local del navegador. Una versión de producción podría incorporar embeddings, una base de datos vectorial, autenticación, controles de acceso documental y una capa de servidor para proteger las claves de los modelos de IA.

## Despliegue en Firebase Hosting

Citewise se publica como aplicación estática mediante Firebase Hosting. Esta opción permite ofrecer una URL pública con HTTPS sin administrar servidores, ya que la interfaz y la lógica de recuperación local se ejecutan en el cliente.

El despliegue está automatizado con GitHub Actions:

1. Se envían cambios a la rama `main` del repositorio público.
2. GitHub Actions ejecuta el workflow de Firebase Hosting.
3. Firebase publica la versión actualizada de la aplicación.

Este flujo vincula el código fuente, la configuración de despliegue y el historial de versiones en un único proyecto público y reproducible.

## Aprendizajes principales

- La calidad de recuperación y la calidad de generación deben evaluarse por separado.
- Mostrar evidencia y citas mejora la confianza y facilita la revisión de respuestas generadas por IA.
- Un prototipo web ligero puede demostrar el flujo central de RAG sin requerir infraestructura compleja.
- La automatización con GitHub Actions permite publicar cambios de forma consistente.

## Conclusión

Citewise demuestra un principio práctico para construir aplicaciones de IA más responsables: **primero recuperar la evidencia; después generar la respuesta**. Al combinar recuperación local, generación opcional con Gemini, citas visibles, Firebase Hosting y GitHub Actions, el proyecto transforma una colección de documentos en un asistente de conocimiento transparente y accesible.

Puedes probar la aplicación, revisar el código fuente o visualizar el video del proyecto mediante los enlaces incluidos al inicio del artículo.

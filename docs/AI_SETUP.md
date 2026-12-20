# BuildAI: conectar la inteligencia artificial real

Hoy la app usa **adaptadores de demostración**:

- `MockAiDesignService`: no llama a ninguna IA. La app dibuja una ilustración
  esquemática con los datos del proyecto y la marca como
  "Ilustración de demostración · no generada por IA".
- `MockAiAssistantService`: responde con reglas fijas y los cálculos de la app.

La app solo depende de las interfaces `AiDesignService` y `AiAssistantService`
(`lib/core/ai/`). El prompt lo arma `AiPromptBuilder` con los datos guardados
y `AiResponseValidator` revisa cada respuesta antes de mostrarla.

## Por qué hace falta un backend

Las claves de un proveedor de IA (Gemini, un servicio de imágenes, etc.)
**nunca** deben ir dentro de la app, porque cualquiera puede extraerlas del
APK. La app llama a un backend propio y el backend llama al proveedor.

## Contrato del backend

`POST {BUILDAI_AI_BACKEND}/generateDesign`

```json
{ "prompt": "texto", "description": "texto", "photos": ["base64", "..."] }
```

Respuesta 200:

```json
{ "summary": "texto", "imageBase64": "PNG o JPEG en base64" }
```

Funciones previstas: `generateDesign`, `askAssistant`, `optimizeBudget`.
El backend debe tener autenticación, límites de uso por usuario, control de
tamaño de imágenes (máx. 3 fotos), timeout, registro de errores sin datos
personales y control de costos.

## Activarlo en la app

Cuando el backend exista:

```powershell
flutter run --dart-define=BUILDAI_AI_BACKEND=https://tu-backend.example.com
```

Sin ese valor, la app sigue en modo demostración. `RemoteAiDesignService`
está implementado pero **no se ha probado contra un servicio real**.
El asistente remoto (`askAssistant`) queda pendiente.

## Pasos pendientes

1. Elegir proveedor y comprobar qué modelos de imagen y texto están disponibles.
2. Crear el backend (por ejemplo, Cloud Functions de Firebase, que llegará con
   la etapa de Firebase) con la clave guardada como secreto.
3. Probar con pocas solicitudes, autorizadas, porque cada una puede costar.

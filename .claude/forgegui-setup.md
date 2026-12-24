# Configuración de ForgeGUI en este proyecto

> Guía operativa de **INFRA-009**. Antes de usar: [[12 - RECURSOS Y REFERENCIAS/ForgeGUI|nota canónica de ForgeGUI]].
> **Nunca** guardes la API key de ForgeGUI ni la de Roblox en archivos del repo, en el chat ni como argumento de comando.

ForgeGUI es una plataforma externa de generación asistida de assets para Roblox (modelos, GUI, VFX y audio) con un servidor MCP (`mcp@forgegui`, v1.9.7, endpoint `https://azyjlkhpdgafuobyxoax.supabase.co/functions/v1/forgegui-mcp`). La generación usa **créditos de pago** de la cuenta de ForgeGUI y la publicación en Roblox requiere autorizar la conexión con la cuenta creadora.

## 1. Elegir una sola instalación

El proyecto incluye `.mcp.json` con la conexión manual usando la variable de entorno `${FORGEGUI_API_KEY}`. Si se instala el plugin oficial del marketplace, **desactiva o borra primero `.mcp.json`** para no tener dos conexiones `forgegui` duplicadas.

### Opción A — Plugin oficial (recomendada por el proveedor)

```bash
claude plugin marketplace add elwinhe/forgegui-plugins
claude plugin install mcp@forgegui
```

Después, en Claude Code:

1. `/plugin configure mcp@forgegui` → introducir `forgegui_api_key` en el campo enmascarado.
2. Reiniciar la sesión y comprobar con `/mcp` que hay **una** conexión ForgeGUI.
3. Invocar el flujo con `/mcp:forgegui-roblox-builder`.

### Opción B — Configuración del proyecto (`.mcp.json`)

1. Crear la clave en **ForgeGUI → Profile → MCP API keys** de la cuenta de producción:
   - `library:read` para buscar y reutilizar gratis.
   - `generation:read` para inspeccionar trabajos propios.
   - `generation:write` **solo** cuando el equipo autorice generación de pago.
2. Definir `FORGEGUI_API_KEY` como **variable de entorno local** del sistema (fuera de la bóveda y fuera de Git). No escribirla en `.env`, `.claude/settings.json` ni en ningún archivo versionado.
3. Reiniciar Claude Code, ejecutar `/mcp` y comprobar la conexión.
4. Antes de cualquier llamada de pago, ejecutar una consulta gratuita (`library_search` o `generation_list`). Si devuelve `insufficient_credits` o `upgrade_url`, detenerse y avisar: `https://forgegui.com/plans`.

> Cargar el servidor no demuestra que la clave autenticó ni que Studio esté conectado: la verificación gratuita y la importación real son comprobaciones separadas.

## 2. Roblox Studio

ForgeGUI **no** configura el servidor oficial de Roblox Studio. Hay que habilitarlo por separado siguiendo el *Quick Connect* de `SETUP.md` del plugin y reiniciar la sesión. La place oficial es **84500108687089** (universo **10778093657**); no usar otra sin aprobación.

## 3. Flujo obligatorio antes de importar assets

1. **Reutilizar primero** (`library_search` / `generation_list`, gratis) antes de pagar una generación nueva.
2. **Pedir OK de Jhonn y Zadiel** para el alcance, número de generaciones y coste. Claude no lanza generaciones de pago ni publica assets por iniciativa propia.
3. Generar con un `request_id` estable y conservar el `job_id`; esperar a estado terminal y **no reintentar** automáticamente `outcome_unknown`.
4. Revisar el artefacto localmente con la herramienta del proyecto:
   ```bash
   python game/tools/forgegui.py game/tools/forgegui_manifest.example.json
   python game/tools/forgegui.py <manifiesto.json> --report <informe.md>
   ```
   Valida formato, nombres, rutas, presupuestos, duplicados, permisos de audio y ausencia de secretos.
5. Importar al lugar correcto en Studio y comprobar en Play (`PreloadAsync`, orientación, escala y rendimiento) antes de dar el asset por terminado.
6. Registrar los IDs en `art/texturas/ids_roblox.md`, el avance en `09 - TAREAS Y DESARROLLO/Changelog.md` y la memoria del área, **cuando esas rutas estén libres** (ART-018 y ART-019 tienen reservas activas).

### Audio (BUG-004)

Los audios subidos desde una cuenta distinta a la dueña del universo necesitan permiso `Use` para `10778093657`:
`PATCH /asset-permissions-api/v1/assets/permissions` con `{"subjectType":"Universe","subjectId":"10778093657","action":"Use","requests":[{"assetId":…}]}` (alcance `asset-permissions:write`). Las imágenes y los modelos no lo necesitan. Comprobar siempre con `PreloadAsync` en Play.

## 4. Seguridad y rollback

- La clave se guarda **solo** en la configuración autenticada de ForgeGUI o en una variable de entorno local; si se expuso, revocarla en *Profile → MCP API keys*.
- Ninguna generación ni publicación sin aprobación humana; Studio y la place se guardan solo con el OK del equipo y sin guardar simultáneamente desde dos equipos en Team Create (DEC-021).
- Para desactivar la integración: borrar `.mcp.json` o ejecutar `claude plugin uninstall mcp@forgegui`, reiniciar Claude Code y revocar la clave si hace falta.

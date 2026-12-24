# 🛠️ ForgeGUI — generación asistida de assets para Roblox

> Herramienta incorporada al proyecto en **INFRA-009** (2026-12-23) por encargo del equipo.
> **Estado:** integrada en los archivos del juego (`configuración MCP + guía + validador local`); **sin claves en el repositorio, sin generaciones de pago ni importaciones ejecutadas**.
> Guía de instalación: [`.claude/forgegui-setup.md`](../../.claude/forgegui-setup.md) · Configuración del proyecto: [`.mcp.json`](../../.mcp.json) · Herramienta local: [`game/tools/forgegui.py`](../../game/tools/forgegui.py).

## 1. Qué es y para qué se usa

ForgeGUI es una plataforma externa que genera assets de Roblox con IA (modelos 3D, GUI/HUD, VFX, skyboxes y audio) y los publica en la cuenta de Roblox del creador tras autorizar la conexión. Se controla desde Claude Code mediante un servidor MCP (`mcp@forgegui`, versión 1.9.7, endpoint de producción `azyjlkhpdgafuobyxoax.supabase.co`).

En **BUILD A WATCH!** se usa como apoyo al pipeline propio de arte, **no como sustituto** del contrato de nombres, presupuesto de triángulos ni de la revisión en Studio:

- Referencias: [[Pipeline-de-Arte]] y [[PROMPT_PIEZAS_RELOJ_ZADIEL]] (contrato `pz_<reloj>_<clase>`, `mdl_reloj_*`, presupuesto §5).
- Place oficial: **84500108687089**, universo **10778093657** (Jhonn `Lubu465`, Zadiel `zadiel799` en Team Create; DEC-020 y DEC-021).
- IDs ya subidos y permisos de audio: `art/texturas/ids_roblox.md` (ruta reservada por ART-018 hasta su cierre).

## 2. Costes, cuentas y permisos

| Aspecto | Regla del proyecto |
|---|---|
| Cuenta ForgeGUI | Cuenta de **producción** de la persona responsable; las claves de staging no sirven para producción |
| API key | `FORGEGUI_API_KEY` solo como variable de entorno local o en `/plugin configure mcp@forgegui`; **nunca** en el repo, en el chat ni como argumento |
| Scopes | `library:read` (gratis) y `generation:read`; `generation:write` solo si se autoriza generación de pago |
| Créditos | La generación consume créditos de ForgeGUI (`https://forgegui.com/plans`); antes de pagar, buscar y reutilizar con `library_search` / `generation_list` |
| Roblox | La conexión de publicación se vincula desde ForgeGUI con el inicio de sesión de Roblox y aprobación de acceso a assets; **no** se guardan credenciales de Roblox en agentes ni scripts |
| Aprobación | Ninguna generación de pago, publicación ni cambio en la place sin OK de **Jhonn y Zadiel** (DEC-020) |

## 3. Flujo de trabajo

1. Comprobar la conexión con `/mcp` y hacer una consulta **gratuita** (`library_search` o `generation_list`). Si sale `insufficient_credits`, parar y avisar.
2. Definir con el equipo qué se genera, formato, destino y límite de gasto; pedir aprobación antes de llamadas de pago.
3. Generar con `request_id` estable, guardar `job_id`, esperar a estado terminal y **no reintentar** `outcome_unknown`.
4. Validar el artefacto y el manifiesto antes de importar:
   ```bash
   python game/tools/forgegui.py game/tools/forgegui_manifest.example.json
   ```
   El validador comprueba nombre, formato, ruta de origen, destino permitido, duplicados, presupuesto de triángulos, permisos de audio para el universo y que no haya secretos en el manifiesto ni en los archivos.
5. Importar en Roblox Studio en el contenedor correcto (`ReplicatedStorage/Assets`, `StarterGui`, etc.), probar en Play (`PreloadAsync`, escala, orientación, rendimiento) y solo entonces registrar el ID.
6. Documentar en el Backlog, el Changelog y `art/texturas/ids_roblox.md` cuando esas rutas no estén reservadas.

### Audio

Si el audio se sube desde una cuenta que no es la dueña del universo, hay que conceder permiso `Use` a `10778093657` con Open Cloud `asset-permissions` antes de probarlo en Play (procedimiento en `.claude/forgegui-setup.md` §3; origen del problema en BUG-004). Las imágenes y los modelos no requieren ese permiso.

## 4. Límites y verificación

- Instalar el servidor MCP **no** demuestra que la clave autenticó, que el backend aceptó la publicación ni que el asset se importó o suena en Studio: cada paso se comprueba por separado.
- El plugin oficial y `.mcp.json` son formas alternativas de conectar ForgeGUI; **no deben estar activas las dos a la vez**.
- La place oficial y sus versiones solo las guarda el equipo desde Studio; Claude nunca publica el juego.

## 5. Enlaces

- Guía de instalación y rollback: [`.claude/forgegui-setup.md`](../../.claude/forgegui-setup.md)
- Configuración MCP del proyecto: [`.mcp.json`](../../.mcp.json)
- Validador local y manifiesto de ejemplo: [`game/tools/forgegui.py`](../../game/tools/forgegui.py) · [`forgegui_manifest.example.json`](../../game/tools/forgegui_manifest.example.json)
- Relacionado: [[Recursos-y-Referencias]] · [[Pipeline-de-Arte]] · [[PROMPT_PIEZAS_RELOJ_ZADIEL]] · [[Backlog]] · [[Registro-de-Decisiones]]

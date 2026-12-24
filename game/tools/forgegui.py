"""
forgegui.py — validador local de manifiestos de assets generados con ForgeGUI.

Prepara y comprueba un lote de assets ANTES de importarlo a Roblox Studio.
No llama a la API de ForgeGUI, no gasta créditos, no sube assets y no guarda
credenciales. Solo usa la biblioteca estándar de Python 3.10+.

Uso (desde cualquier carpeta):
    python game/tools/forgegui.py game/tools/forgegui_manifest.example.json
    python game/tools/forgegui.py <manifiesto.json> --report <informe.md>

Formato del manifiesto (ver game/tools/forgegui_manifest.example.json):
    {
      "place_id": 84500108687089,
      "universe_id": 10778093657,
      "assets": [
        {
          "name": "mdl_reloj_lunamaster_forgegui",
          "kind": "Model",               // Model | Image | Audio | Gui
          "source": "art/export/modelos/rlj_lunamaster.fbx",
          "target": "ReplicatedStorage/Assets",
          "asset_id": 0,                 // 0 = pendiente de subir a Roblox
          "triangles": 1800,             // opcional
          "max_triangles": 3000,         // opcional (presupuesto §5)
          "audio_permission": true       // obligatorio en Audio con asset_id > 0
        }
      ]
    }

Comprobaciones:
    1. Place y universo coinciden con la experiencia oficial (84500108687089 / 10778093657).
    2. Nombres válidos y sin duplicados; formato de archivo coherente con kind.
    3. Origen dentro del repositorio y archivo existente; destino de Studio permitido.
    4. Triángulos dentro del presupuesto declarado.
    5. Audio de otra cuenta con ID: permiso `Use` para el universo (BUG-004).
    6. Sin claves, tokens ni secretos en el manifiesto ni en los archivos de origen.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]  # raíz de la bóveda
PLACE_ID = 84500108687089
UNIVERSE_ID = 10778093657

KIND_EXTENSIONS = {
    "Model": {".fbx", ".rbxm", ".rbxmx"},
    "Image": {".png", ".jpg", ".jpeg"},
    "Audio": {".ogg", ".mp3"},
    "Gui": {".rbxm", ".rbxmx", ".luau"},
}
ALLOWED_TARGETS = {
    "ReplicatedStorage/Assets",
    "StarterGui",
    "StarterPlayer/StarterPlayerScripts/Client",
    "ServerStorage",
    "Workspace",
}
NAME_RE = re.compile(r"^[A-Za-z][A-Za-z0-9_]{1,63}$")
SECRET_PATTERNS = [
    re.compile(r"Bearer\s+[A-Za-z0-9._~+/=-]{16,}"),
    re.compile(r"(?i)forgegui_api_key\s*[:=]\s*[\"']?[A-Za-z0-9._-]{12,}"),
    re.compile(r"(?i)roblox_api_key\s*[:=]\s*[\"']?[A-Za-z0-9._-]{12,}"),
    re.compile(r"(?:sk|ghp|gho|ghu|ghs|ghr)_[A-Za-z0-9]{20,}"),
    re.compile(r"-----BEGIN [A-Z ]*PRIVATE KEY-----"),
]
FORBIDDEN_FIELDS = {"api_key", "apikey", "token", "password", "secret"}


def scan_secrets(text: str) -> list[str]:
    return [p.pattern for p in SECRET_PATTERNS if p.search(text)]


def validate(manifest_path: Path) -> tuple[list[str], list[str], list[dict]]:
    errors: list[str] = []
    warnings: list[str] = []
    rows: list[dict] = []

    try:
        raw = manifest_path.read_text(encoding="utf-8")
    except OSError as exc:
        return [f"No se pudo leer el manifiesto: {exc}"], [], []

    for hit in scan_secrets(raw):
        errors.append(f"Secreto detectado en el manifiesto (patrón {hit}); no subir este archivo.")

    try:
        data = json.loads(raw)
    except json.JSONDecodeError as exc:
        return errors + [f"JSON inválido: {exc}"], [], []
    if not isinstance(data, dict):
        return errors + ["El manifiesto debe ser un objeto JSON."], [], []

    if data.get("place_id") != PLACE_ID:
        errors.append(f"place_id debe ser {PLACE_ID} (experience oficial), no {data.get('place_id')!r}.")
    if data.get("universe_id") != UNIVERSE_ID:
        errors.append(f"universe_id debe ser {UNIVERSE_ID}, no {data.get('universe_id')!r}.")

    assets = data.get("assets")
    if not isinstance(assets, list) or not assets:
        return errors + ["Falta la lista no vacía 'assets'."], warnings, rows

    seen: set[str] = set()
    for index, item in enumerate(assets):
        label = f"assets[{index}]"
        if not isinstance(item, dict):
            errors.append(f"{label}: cada asset debe ser un objeto.")
            continue

        for field in FORBIDDEN_FIELDS:
            if field in item and item[field]:
                errors.append(f"{label}: no se permite el campo '{field}' en un manifiesto.")

        name = item.get("name")
        if not isinstance(name, str) or not NAME_RE.match(name):
            errors.append(f"{label}: 'name' debe ser un identificador ASCII de letra inicial y guiones bajos.")
            name = str(name)
        elif name in seen:
            errors.append(f"{label}: nombre duplicado '{name}'.")
        else:
            seen.add(name)

        kind = item.get("kind")
        if kind not in KIND_EXTENSIONS:
            errors.append(f"{label} ({name}): 'kind' debe ser una de {', '.join(sorted(KIND_EXTENSIONS))}.")
            kind = ""

        source_raw = item.get("source")
        source_path = None
        if not isinstance(source_raw, str) or not source_raw.strip():
            errors.append(f"{label} ({name}): falta 'source'.")
        else:
            candidate = Path(source_raw.replace("\\", "/"))
            if candidate.is_absolute() or ".." in candidate.parts or ":" in candidate.parts[0]:
                errors.append(f"{label} ({name}): 'source' debe ser una ruta relativa dentro del repo: {source_raw}")
            else:
                source_path = ROOT / candidate
                if not source_path.is_file():
                    errors.append(f"{label} ({name}): no existe el archivo {source_raw}")
                elif kind and source_path.suffix.lower() not in KIND_EXTENSIONS[kind]:
                    errors.append(
                        f"{label} ({name}): extensión {source_path.suffix} no permitida para kind '{kind}' "
                        f"({', '.join(sorted(KIND_EXTENSIONS[kind]))})."
                    )
                else:
                    try:
                        content = source_path.read_bytes().decode("utf-8", errors="ignore")
                        for hit in scan_secrets(content):
                            errors.append(f"{label} ({name}): secreto detectado en {source_raw} (patrón {hit}).")
                    except OSError as exc:
                        errors.append(f"{label} ({name}): no se pudo leer {source_raw}: {exc}")

        target = item.get("target")
        if target not in ALLOWED_TARGETS:
            errors.append(
                f"{label} ({name}): 'target' debe ser uno de {', '.join(sorted(ALLOWED_TARGETS))}; "
                "no se permite escribir sobre game/src."
            )

        asset_id = item.get("asset_id", 0)
        if isinstance(asset_id, bool) or not isinstance(asset_id, int) or asset_id < 0:
            errors.append(f"{label} ({name}): 'asset_id' debe ser un entero >= 0.")
            asset_id = 0
        elif asset_id == 0:
            warnings.append(f"{name}: asset_id = 0 -> pendiente de subir a Roblox y registrar el ID.")

        triangles = item.get("triangles")
        max_triangles = item.get("max_triangles")
        if triangles is not None:
            if isinstance(triangles, bool) or not isinstance(triangles, int) or triangles < 0:
                errors.append(f"{label} ({name}): 'triangles' debe ser un entero >= 0.")
            elif max_triangles is not None:
                if isinstance(max_triangles, bool) or not isinstance(max_triangles, int) or max_triangles <= 0:
                    errors.append(f"{label} ({name}): 'max_triangles' debe ser un entero > 0.")
                elif triangles > max_triangles:
                    errors.append(
                        f"{label} ({name}): {triangles} triángulos superan el presupuesto de {max_triangles}."
                    )

        if kind == "Audio":
            if asset_id > 0 and item.get("audio_permission") is not True:
                errors.append(
                    f"{label} ({name}): audio con ID requiere 'audio_permission': true "
                    "(permiso `Use` para el universo 10778093657, BUG-004)."
                )
            elif asset_id == 0:
                warnings.append(
                    f"{name}: al subir el audio desde otra cuenta, dar permiso `Use` "
                    "al universo 10778093657 (BUG-004)."
                )

        rows.append(
            {
                "name": name,
                "kind": kind or "?",
                "source": item.get("source") or "",
                "target": target or "?",
                "asset_id": asset_id,
                "triangles": triangles,
            }
        )

    return errors, warnings, rows


def write_report(path: Path, rows: list[dict], errors: list[str], warnings: list[str]) -> None:
    lines = [
        "# Informe de validación ForgeGUI (INFRA-009)",
        "",
        f"- Place: `{PLACE_ID}` · Universo: `{UNIVERSE_ID}`",
        f"- Assets revisados: **{len(rows)}**",
        f"- Errores: **{len(errors)}** · Avisos: **{len(warnings)}**",
        "",
        "| Nombre | Tipo | Origen | Destino | Asset ID | Triángulos |",
        "|---|---|---|---|---|---|",
    ]
    for row in rows:
        tri = "" if row["triangles"] is None else str(row["triangles"])
        lines.append(
            f"| `{row['name']}` | {row['kind']} | `{row['source']}` | `{row['target']}` | "
            f"{row['asset_id']} | {tri} |"
        )
    if errors:
        lines += ["", "## Errores"] + [f"- {e}" for e in errors]
    if warnings:
        lines += ["", "## Avisos"] + [f"- {w}" for w in warnings]
    lines += ["", "Sin generación, subida ni publicación: validación local previa a Studio.", ""]
    path.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description="Valida un manifiesto de assets de ForgeGUI antes de Studio.")
    parser.add_argument("manifest", type=Path, help="Ruta al manifiesto JSON")
    parser.add_argument("--report", type=Path, help="Escribe un informe Markdown en esta ruta")
    args = parser.parse_args()

    errors, warnings, rows = validate(args.manifest)
    for row in rows:
        print(f"  {row['kind']:<6} {row['name']:<36} ID={row['asset_id']} -> {row['target']}")
    for warning in warnings:
        print(f"AVISO: {warning}")
    for error in errors:
        print(f"ERROR: {error}", file=sys.stderr)

    if args.report:
        write_report(args.report, rows, errors, warnings)
        print(f"Informe escrito en {args.report}")

    if errors:
        print(f"Falló la validación: {len(errors)} error(es), {len(warnings)} aviso(s).")
        return 1
    print(f"Validación correcta: {len(rows)} asset(s), 0 errores, {len(warnings)} aviso(s).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

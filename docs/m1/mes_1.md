# Mes 1

## 6. Mes 1 — Fundamentos: cultura, Linux, Git, pruebas e integración continua

Al terminar el mes 1, ningún cambio entra a la rama `main` de CrediScore sin pasar por un *pull request* revisado y por un pipeline que ejecuta lint, pruebas con cobertura mínima de 80 % y detección de secretos. Ese es el hito P-M1.

### 6.1. Identificación de la etapa

| Campo | Contenido |
| --- | --- |
| Objetivo general | Operar Linux desde la terminal, colaborar con Git mediante PRs revisados, escribir pruebas automatizadas y validar cada cambio con integración continua. |
| Justificación | Todo lo que viene después (Dockerfiles, manifiestos, Terraform, pipelines de ML) es código en Git validado por un pipeline. Este mes construye ese andamiaje. |
| Competencias | ABET-COM-01 (diagnóstico de la situación inicial), ABET-COM-02 (API con pruebas), RA1 (propuesta inicial), RA2 (primer flujo automatizado) |
| Conocimientos previos | Python: funciones, clases, módulos y entornos virtuales. Nociones de HTTP (métodos, códigos de estado). |
| Horas | 24 (4 semanas × 6 h) |

Resultados de aprendizaje medibles:

1. **RA-M1.1** Explica DevOps con el modelo CALMS y las métricas DORA, y fija metas medibles para un caso.
2. **RA-M1.2** Resuelve desde la terminal tareas de archivos, permisos, procesos, servicios y texto; sus scripts Bash pasan ShellCheck sin advertencias.
3. **RA-M1.3** Trabaja con ramas cortas, Conventional Commits y PRs; resuelve conflictos y revierte cambios sin perder historial.
4. **RA-M1.4** Escribe pruebas unitarias con pytest que alcanzan al menos 80 % de cobertura de líneas.
5. **RA-M1.5** Construye un workflow de GitHub Actions que bloquea la fusión de un PR con errores.

### 6.2. Contenidos de aprendizaje

#### Tema 1.1 — Cultura y principios DevOps (sílabo 6.1)

- **Importancia.** DevOps es primero un cambio de organización: automatizar un proceso con silos y transferencias manuales solo hace más rápido el desorden.
- **Conceptos que debe dominar.** Origen del movimiento (2009) y el conflicto desarrollo–operaciones; el modelo CALMS (cultura, automatización, *lean*, medición, compartir); los "tres caminos" (flujo, retroalimentación, aprendizaje continuo); las métricas de DORA (frecuencia de despliegue, tiempo de entrega de cambios, tasa de fallo de cambios y tiempo de recuperación ante un despliegue fallido; la guía vigente de dora.dev añade una quinta, la tasa de retrabajo de despliegues); diferencia entre ágil (desarrollo–negocio) y DevOps (que extiende el ciclo hasta la operación); rasgos de la práctica tradicional: entregas trimestrales, comités de cambio y pase a producción manual.
- **Herramientas.** Ninguna: es la base para justificar las demás.
- **Aplicación en el proyecto.** Las métricas DORA se convierten en metas de CrediScore que se miden de nuevo en la semana 16.
- **Antes de avanzar** debe poder explicar por qué la tasa de fallo y la frecuencia de despliegue no son objetivos opuestos.

#### Tema 1.2 — Linux y la terminal (sílabo 6.2.4)

- **Importancia.** Los contenedores, los runners de CI y las VMs en la nube son Linux. Diagnosticar un fallo exige leer procesos, logs y puertos sin interfaz gráfica.
- **Conceptos.** Jerarquía de directorios (`/etc`, `/var/log`, `/home`, `/usr/bin`); rutas absolutas y relativas; permisos `rwx` en notación simbólica y octal; usuarios, grupos y `sudo`; procesos, PID y señales (`SIGTERM` frente a `SIGKILL`, clave para el apagado ordenado de contenedores); `systemd` con `systemctl` y `journalctl`; flujos estándar, redirecciones y tuberías; procesamiento de texto con `grep`, `awk`, `cut`, `sort`, `uniq`, `wc`; variables de entorno; paquetes con `apt`; red con `ip`, `ss`, `curl`, `dig`; claves SSH.
- **Herramientas.** Bash, coreutils, systemd, OpenSSH.
- **Aplicación.** Inspeccionar qué proceso ocupa el puerto de la API, filtrar logs y configurar la aplicación por variables de entorno.

#### Tema 1.3 — Scripting en Bash (sílabo 6.2.5)

- **Importancia.** Bash es el pegamento de toda automatización: pasos de pipelines, scripts de arranque y pruebas de humo.
- **Conceptos.** *Shebang*; `set -euo pipefail` (detenerse ante errores, variables no definidas y fallos en tuberías); variables y comillas; condicionales `[[ ]]`; bucles `for` y `while`; funciones; códigos de salida; argumentos posicionales; `trap` para limpieza.
- **Herramientas.** Bash, ShellCheck.
- **Aplicación.** `scripts/check_env.sh`, `scripts/server_report.sh` y, en el mes 4, `scripts/smoke_test.sh` del despliegue.

#### Tema 1.4 — Git y flujos de colaboración (sílabo 6.2.1–6.2.3)

- **Importancia.** Git es la fuente de verdad de código, infraestructura y configuración; GitOps (mes 4) depende de ello.
- **Conceptos.** Modelo de objetos (blob, tree, commit), referencias, `HEAD` y área de preparación; `merge` frente a `rebase`; GitFlow (ramas `develop`, `release` y `hotfix`) frente a trunk-based development (ramas de vida corta sobre `main`, *feature flags* y *branch by abstraction*); Conventional Commits (`feat`, `fix`, `chore`, `BREAKING CHANGE`) y su relación con el versionado semántico; etiquetas; ramas protegidas.
- **Herramientas.** Git, GitHub, GitHub CLI (`gh`), pre-commit.
- **Aplicación.** CrediScore usa trunk-based development: ramas `feat/...` de menos de dos días y fusión por PR. La decisión queda registrada en el ADR-0001.

#### Tema 1.5 — Pruebas unitarias, calidad y revisión de pares (sílabo 6.3.2–6.3.3)

- **Importancia.** La CI solo es tan buena como las pruebas que ejecuta.
- **Conceptos.** Pirámide de pruebas; patrón *Arrange–Act–Assert*; *fixtures* y `parametrize`; dobles de prueba; cobertura de líneas y de ramas y sus límites; TDD; linters y formateadores; revisión de código con PRs pequeños, lista de verificación y propietarios de código (`CODEOWNERS`).
- **Herramientas.** pytest, pytest-cov, Ruff, plantilla de PR de GitHub.
- **Aplicación.** El módulo de reglas de negocio y la API se prueban sin depender del modelo real ni de la red.

#### Tema 1.6 — Asistentes de IA, agentes y MCP (sílabo 6.3.1 y 6.3.4)

- **Importancia.** Los asistentes aceleran tareas repetitivas, pero generan código plausible y erróneo; en DevOps un error se automatiza y se propaga.
- **Conceptos.** Autocompletado, chat y agentes (modelo + herramientas + bucle de decisión); el Model Context Protocol como protocolo abierto que conecta asistentes con herramientas y datos (servidores que exponen herramientas, recursos y *prompts*); riesgos: APIs inventadas, código inseguro, fuga de secretos en el contexto e inyección de instrucciones; tokens con mínimo privilegio para los agentes.
- **Herramientas.** Un asistente a elección (GitHub Copilot, Gemini Code Assist, Cursor o Claude Code) y el servidor MCP oficial de GitHub.
- **Aplicación.** Generar borradores de pruebas y revisarlos con la misma exigencia que el código de un compañero.

#### Tema 1.7 — Integración continua con GitHub Actions (sílabo 6.7)

- **Importancia.** La CI convierte "en mi máquina funciona" en una verificación objetiva y repetible de cada cambio.
- **Conceptos.** Principios de CI (línea principal única, build que se prueba solo, integrar a diario, reparar el build roto de inmediato, mantenerlo rápido); estructura de GitHub Actions: workflow, evento, job, step, runner, action, matriz, caché, artefactos y secretos; permisos del `GITHUB_TOKEN`; fijar acciones por SHA; checks obligatorios en reglas de rama; detección de secretos con Gitleaks.
- **Herramientas.** GitHub Actions, Gitleaks, Dependabot.
- **Aplicación.** `.github/workflows/ci.yml`, la base sobre la que crecen todos los pipelines posteriores.

### 6.3. Actividades de aprendizaje autodidacta

#### A-1.1 — Diagnóstico DevOps de CrediScore (Investigación · semana 1 · 1,5 h)

1. **Objetivo.** Aplicar CALMS y DORA para describir la situación inicial y fijar metas medibles (RA1, RA-M1.1).
2. **Problema.** La cooperativa ficticia "Crédito Andino" evalúa microcréditos con una hoja de cálculo; cada cambio del criterio tarda semanas y nadie sabe qué versión se usó en cada decisión.
3. **Conceptos a investigar.** CALMS, tres caminos, cuatro métricas DORA y sus niveles de desempeño.
4. **Instrucciones.** (a) Leer la guía de métricas de DORA y el artículo de Fowler sobre CI. (b) Responder por escrito: ¿qué parte del problema es cultural, cuál es de proceso y cuál es técnica? (c) Clasificar la situación actual en cada métrica DORA.
5. **Herramientas.** Editor Markdown.
6. **Recursos.** dora.dev (guía de métricas); M. Fowler, *Continuous Integration* (referencia \[3\] del sílabo).
7. **Implementación.** Crear `docs/01-diagnostico.md` con tres secciones: situación actual, brechas por pilar CALMS y una tabla de metas DORA para la semana 16 (por ejemplo, "tiempo de entrega de un cambio: de semanas a menos de un día").
8. **Evidencias.** El documento en el repositorio, fusionado por PR.
9. **Verificación.** Cada meta tiene valor actual, valor objetivo y forma de medirlo; cada brecha se asocia a una semana del programa.

#### A-1.2 — Estrategia de ramas y ADR-0001 (Investigación · semana 2 · 1 h)

1. **Objetivo.** Elegir y justificar un flujo de trabajo Git (RA3).
2. **Problema.** Sin una estrategia explícita, las ramas viven semanas y la integración se vuelve un evento doloroso.
3. **Conceptos.** GitFlow, GitHub Flow, trunk-based development, *feature flags*, *branch by abstraction*.
4. **Instrucciones.** Leer trunkbaseddevelopment.com (referencia \[4\] del sílabo) y el artículo original de GitFlow. Construir una tabla con cinco criterios: tamaño de equipo, frecuencia de entrega, versiones en paralelo, costo de integración y compatibilidad con CI.
5. **Herramientas.** Plantilla ADR (*Architecture Decision Record*).
6. **Recursos.** trunkbaseddevelopment.com; especificación de Conventional Commits.
7. **Implementación.** `docs/adr/0001-estrategia-de-ramas.md` con contexto, opciones, decisión y consecuencias.
8. **Evidencias.** ADR fusionado.
9. **Verificación.** La decisión cita al menos dos consecuencias negativas aceptadas (por ejemplo, la necesidad de *feature flags*).

#### A-1.3 — Revisión de pares con plantilla (Implementación · semana 2 · 0,5 h, luego continua)

1. **Objetivo.** Institucionalizar la revisión de código (sílabo 6.3.3).
2. **Problema.** Trabajando solo, nadie revisa; se simula la revisión con una lista de verificación y una espera de al menos una hora entre abrir y aprobar el PR.
3. **Conceptos.** Tamaño de PR, revisión centrada en riesgos, `CODEOWNERS`.
4. **Instrucciones.** Crear `.github/pull_request_template.md` con: qué cambia, por qué, cómo se probó, riesgos y lista de verificación (pruebas añadidas, sin secretos, documentación actualizada).
5. **Herramientas.** GitHub.
6. **Recursos.** Guía de revisión de código de Google (*Engineering Practices*).
7. **Implementación.** A partir de esta semana, todo cambio llega por PR con la plantilla completa. En grupo: cada PR lo aprueba otra persona.
8. **Evidencias.** Enlaces a tres PRs con la plantilla completa.
9. **Verificación.** Ningún commit en `main` sin PR asociado (`git log --merges` lo muestra).

#### A-1.4 — IA asistida con revisión y MCP (Experimentación · semana 3 · 1,5 h)

1. **Objetivo.** Usar un asistente para generar pruebas y medir cuántas requieren corrección (sílabo 6.3.1 y 6.3.4).
2. **Problema.** Las pruebas generadas pueden pasar sin probar nada (por ejemplo, afirmar lo que el código devuelve, sea correcto o no).
3. **Conceptos.** Agentes, MCP, inyección de instrucciones, mínimo privilegio para tokens.
4. **Instrucciones.** (a) Pedir al asistente pruebas para `scoring.decide` sin mostrarle las existentes. (b) Revisar cada prueba: ¿prueba un requisito o solo el comportamiento actual? (c) Configurar el servidor MCP oficial de GitHub en el asistente con un token de grano fino limitado al repositorio de CrediScore y permiso de solo lectura. (d) Pedirle que liste los PRs abiertos y resuma uno.
5. **Herramientas.** Asistente elegido; servidor MCP de GitHub.
6. **Recursos.** modelcontextprotocol.io (introducción); repositorio `github/github-mcp-server`.
7. **Implementación.** Incorporar solo las pruebas que aporten casos nuevos; registrar en `docs/ia-uso.md` qué se generó, qué se corrigió y por qué.
8. **Evidencias.** `docs/ia-uso.md` y captura del asistente usando la herramienta MCP.
9. **Verificación.** El registro identifica al menos un defecto en el código generado, o justifica por qué no lo hubo; el token MCP no tiene permisos de escritura.

#### A-1.5 — CI obligatoria en CrediScore (Implementación · semana 4 · 1,5 h)

1. **Objetivo.** Hacer que ningún cambio llegue a `main` sin pasar la CI (RA2).
2. **Problema.** Un pipeline que no es obligatorio se ignora la primera vez que falla.
3. **Conceptos.** Reglas de rama (*rulesets*), checks requeridos, Dependabot.
4. **Instrucciones.** Tras L-04, en GitHub ir a *Settings → Rules → Rulesets → New branch ruleset* para `main`: exigir PR, exigir los checks `lint`, `test (3.12)`, `test (3.13)` y `secrets`, y bloquear *force push*. Activar *Secret scanning* y *Push protection* en *Settings → Code security*.
5. **Herramientas.** GitHub.
6. **Recursos.** Documentación de GitHub sobre rulesets y sobre Dependabot.
7. **Implementación.** Añadir `.github/dependabot.yml` (ver L-04) para actualizar acciones y dependencias de Python cada semana.
8. **Evidencias.** Captura del ruleset; PR de prueba con una prueba rota que muestra el botón de fusión bloqueado.
9. **Verificación.** Un `git push origin main` directo es rechazado.

### 6.4. Laboratorios técnicos

#### L-01 — Revisión de un servidor Linux y servicio con systemd (semana 1 · 2,5 h)

- **Objetivo.** Diagnosticar el estado de una máquina Linux en minutos y automatizar ese diagnóstico.
- **Escenario técnico.** Recibes una VM de la cooperativa y debes informar si está sana: carga, memoria, disco, puertos, servicios con fallo y accesos recientes.
- **Requisitos previos.** Temas 1.2 y 1.3.
- **Entorno.** Ubuntu 24.04 o WSL2. En WSL2, habilitar systemd: añadir `[boot]` y `systemd=true` en `/etc/wsl.conf` y ejecutar `wsl --shutdown` desde PowerShell.
- **Herramientas.** Bash, systemd, ShellCheck.

**Parte A — Exploración guiada.** Ejecutar cada comando y anotar en una línea qué responde:

```bash
uptime                                   # tiempo activo y carga media a 1, 5 y 15 minutos
free -h                                  # memoria total, usada y disponible
df -h -x tmpfs                           # uso de disco por sistema de archivos
ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6   # procesos que más memoria usan
sudo ss -tulpn                           # puertos en escucha y proceso dueño
systemctl --failed                       # servicios que fallaron
journalctl -p err -b --no-pager | tail -n 20          # errores del arranque actual
id && ls -l /etc/passwd /etc/shadow      # identidad y permisos de archivos sensibles
```

**Parte B — Usuarios y permisos.** Crear un grupo y un directorio de aplicación que solo ese grupo pueda leer:

```bash
sudo groupadd crediscore
sudo usermod -aG crediscore "$USER"
sudo mkdir -p /opt/crediscore && sudo chown root:crediscore /opt/crediscore
sudo chmod 750 /opt/crediscore           # rwx dueño, r-x grupo, nada otros
sudo useradd -m analista
sudo -u analista ls /opt/crediscore      # debe fallar: Permission denied
```

**Parte C — Un servicio gestionado por systemd.** Crear `/etc/systemd/system/demo-http.service`:

```ini
[Unit]
Description=Servidor HTTP de práctica
After=network.target

[Service]
User=analista
WorkingDirectory=/tmp
ExecStart=/usr/bin/python3 -m http.server 8081
Restart=on-failure
RestartSec=2

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload && sudo systemctl enable --now demo-http
systemctl status demo-http --no-pager    # Active: active (running)
curl -sI http://localhost:8081 | head -n1  # HTTP/1.0 200 OK
sudo kill -9 "$(systemctl show -p MainPID --value demo-http)"  # matar de forma abrupta
sleep 3 && systemctl status demo-http --no-pager   # systemd lo reinició (nuevo PID)
journalctl -u demo-http --since "5 min ago" --no-pager
sudo systemctl disable --now demo-http   # limpieza
```

Pregunta de análisis: con `sudo systemctl stop`, systemd envía `SIGTERM` y no reinicia el servicio; con `kill -9` el proceso muere sin limpiar y `Restart=on-failure` lo levanta. Explica la diferencia y relaciónala con cómo Kubernetes detiene un Pod (mes 2).

**Parte D — Automatizar el informe.** Crear `scripts/server_report.sh`:

```bash
#!/usr/bin/env bash
# server_report.sh — genera un informe Markdown del estado del servidor.
# Uso: THRESHOLD_DISK=80 ./scripts/server_report.sh > reporte.md
# Código de salida: 0 = sano, 2 = algún disco supera el umbral.
set -euo pipefail

THRESHOLD_DISK="${THRESHOLD_DISK:-80}"

section() { printf '\n## %s\n\n' "$1"; }
indent()  { sed 's/^/    /'; }   # sangría de 4 espacios = bloque de código Markdown

printf '# Informe de %s (%s)\n' "$(hostname)" "$(date -Iseconds)"
section "Tiempo activo y carga";   uptime | indent
section "Memoria";                 free -h | indent
section "Disco";                   df -h -x tmpfs -x devtmpfs | indent
section "Procesos con más memoria"; ps -eo pid,user,%mem,comm --sort=-%mem | head -n 6 | indent
section "Puertos en escucha";      ss -tuln | indent
section "Servicios con fallo";     { systemctl --failed --no-legend || true; } | indent

alerts=$(df -P -x tmpfs -x devtmpfs | awk -v t="$THRESHOLD_DISK" \
  'NR > 1 { gsub("%", "", $5); if ($5 + 0 > t) print $6 " al " $5 "%" }')

if [[ -n "$alerts" ]]; then
  printf '\n**ALERTA de disco:** %s\n' "$alerts"
  exit 2
fi
printf '\nEstado: OK\n'
```

- **Resultado esperado.** Un informe Markdown legible y un servicio que se recupera solo tras una caída.
- **Pruebas de validación.** `shellcheck scripts/server_report.sh` no imprime nada. `./scripts/server_report.sh > /tmp/r.md; echo $?` devuelve 0. `THRESHOLD_DISK=1 ./scripts/server_report.sh; echo $?` devuelve 2. Tras `kill -9`, el servicio muestra un PID distinto.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `System has not been booted with systemd` | WSL2 sin systemd | Habilitar systemd en `/etc/wsl.conf` y reiniciar WSL |
| `$'\r': command not found` | Finales de línea de Windows | `git config --global core.autocrlf input` y convertir con `dos2unix` |
| `ss` no muestra el proceso | Falta privilegio | Usar `sudo ss -tulpn` |
| `Permission denied` al ejecutar el script | Falta bit de ejecución | `chmod +x scripts/server_report.sh` |

- **Evidencias.** `docs/evidencias/semana-01/reporte.md`, salida de `systemctl status` antes y después del `kill -9`, respuesta a la pregunta de análisis.

#### L-02 — Flujos de trabajo con Git (semana 2 · 2,5 h)

- **Objetivo.** Dominar las operaciones que aparecen en la colaboración real: conflictos, rebase, reversión y recuperación.
- **Escenario técnico.** Dos desarrolladores modifican la misma línea de la política de aprobación de créditos.
- **Requisitos previos.** Tema 1.4.
- **Entorno.** Un repositorio de práctica fuera de CrediScore: `~/labs/l02-git`.
- **Herramientas.** Git, pre-commit.

**Paso 1 — Configuración inicial (una vez por máquina).**

```bash
git config --global user.name "Tu Nombre"
git config --global user.email "tu@correo"
git config --global init.defaultBranch main
git config --global core.editor nano    # evita quedar atrapado en vim
```

**Paso 2 — Ver el modelo de objetos.**

```bash
mkdir -p ~/labs/l02-git && cd ~/labs/l02-git && git init
echo "umbral_aprobacion=0.30" > politica.txt
git add politica.txt && git commit -m "feat: politica inicial"
git cat-file -p HEAD            # un commit apunta a un tree y a su autor
git cat-file -p 'HEAD^{tree}'   # el tree lista blobs con su hash
```

**Paso 3 — Conflicto en trunk-based development.**

```bash
git switch -c feat/umbral-conservador
sed -i 's/0.30/0.25/' politica.txt && git commit -am "feat: umbral conservador"
git switch main
git switch -c feat/umbral-flexible
sed -i 's/0.30/0.35/' politica.txt && git commit -am "feat: umbral flexible"
git switch main && git merge feat/umbral-conservador   # avance rápido (fast-forward)
git merge feat/umbral-flexible                         # CONFLICTO
# Editar politica.txt, dejar un solo valor, borrar los marcadores <<<<<<< ======= >>>>>>>
git add politica.txt && git commit                     # commit de fusión
git log --oneline --graph --all
```

Repetir el paso con `git rebase main` desde la segunda rama en lugar de `merge` y comparar los dos grafos.

**Paso 4 — Deshacer de forma segura.**

```bash
git revert HEAD            # crea un commit inverso: seguro en ramas compartidas
git reset --hard HEAD~2    # reescribe la historia: SOLO en ramas locales
git reflog                 # el registro de referencias permite recuperar lo "perdido"
git reset --hard HEAD@{1}  # volver al estado anterior al reset
```

**Paso 5 — Simular GitFlow.** Crear `develop`, una rama `release/1.0` y una `hotfix/1.0.1` sobre `main`, y fusionarlas como indica el modelo. Contar cuántas fusiones fueron necesarias para publicar un solo arreglo y anotar el número en el ADR-0001.

**Paso 6 — Conventional Commits obligatorios en CrediScore.** En el repositorio del proyecto, crear `.pre-commit-config.yaml`:

```yaml
# Hooks locales: se ejecutan antes de cada commit y validan el mensaje.
# Tras crear el archivo, "pre-commit autoupdate" fija cada rev a su última versión.
repos:
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.0.0   # reemplazado por autoupdate
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format
  - repo: https://github.com/gitleaks/gitleaks
    rev: v0.0.0
    hooks:
      - id: gitleaks
  - repo: https://github.com/shellcheck-py/shellcheck-py
    rev: v0.0.0
    hooks:
      - id: shellcheck
  - repo: https://github.com/compilerla/conventional-pre-commit
    rev: v0.0.0
    hooks:
      - id: conventional-pre-commit
        stages: [commit-msg]
```

```bash
uv run pre-commit autoupdate
uv run pre-commit install --hook-type pre-commit --hook-type commit-msg
git commit --allow-empty -m "cambios varios"                      # rechazado
git commit --allow-empty -m "chore: valida conventional commits"  # aceptado
```

- **Resultado esperado.** Capacidad de resolver conflictos con merge y con rebase, y de recuperar trabajo con `reflog`.
- **Pruebas de validación.** El grafo del paso 3 muestra un commit de fusión; tras el rebase, la historia es lineal. El hook rechaza el mensaje inválido con código de salida distinto de 0.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| El hook de mensaje no se ejecuta | Solo se instaló el hook `pre-commit` | Repetir `pre-commit install --hook-type commit-msg` |
| `You are in the middle of a rebase` | Rebase interrumpido por conflicto | Resolver y `git rebase --continue`, o `git rebase --abort` |
| `detached HEAD` | Se hizo checkout de un commit | `git switch -c rama-nueva` para conservar el trabajo |

- **Evidencias.** `docs/evidencias/semana-02/`: salida de `git log --graph` antes y después del rebase, salida del hook rechazando el mensaje, número de fusiones de GitFlow.

#### L-03 — Pruebas unitarias de reglas, API y entrenamiento (semana 3 · 2,5 h)

- **Objetivo.** Probar la lógica de negocio, la API y el pipeline de entrenamiento sin depender de la red ni del modelo real.
- **Escenario técnico.** El código de CrediScore de la sección 6.5 existe pero no tiene pruebas.
- **Requisitos previos.** Tema 1.5; código base del proyecto (sección 6.5, pasos 1 a 4).
- **Entorno.** Repositorio de CrediScore con `uv sync` ejecutado.
- **Herramientas.** pytest, pytest-cov, FastAPI `TestClient`.

**Paso 1 — Escribir primero las pruebas de reglas (TDD).** `tests/unit/test_scoring.py`:

```python
import pytest

from crediscore.scoring import Policy, decide, hard_rules

POLICY = Policy(approve_below=0.30, reject_above=0.60, max_amount=20_000, max_duration=72)


@pytest.mark.parametrize(
    ("prob", "expected"),
    [(0.10, "aprobado"), (0.2999, "aprobado"), (0.30, "revision"),
     (0.60, "revision"), (0.6001, "rechazado"), (0.95, "rechazado")],
)
def test_decide_por_umbral(prob, expected):
    assert decide(prob, [], POLICY) == expected


def test_regla_dura_rechaza_aunque_el_riesgo_sea_bajo():
    assert decide(0.05, ["monto fuera de rango"], POLICY) == "rechazado"


@pytest.mark.parametrize("prob", [-0.1, 1.1])
def test_probabilidad_invalida_lanza_error(prob):
    with pytest.raises(ValueError):
        decide(prob, [], POLICY)


@pytest.mark.parametrize(
    ("amount", "duration", "age", "reason"),
    [(25_000, 12, 30, "monto fuera de rango"),
     (5_000, 80, 30, "plazo fuera de rango"),
     (5_000, 12, 17, "solicitante menor de edad")],
)
def test_reglas_duras(amount, duration, age, reason):
    assert reason in hard_rules(amount, duration, age, POLICY)


def test_solicitud_valida_no_tiene_motivos():
    assert hard_rules(5_000, 24, 35, POLICY) == []
```

**Paso 2 — Probar la API con un modelo falso.** La API recibe el modelo por inyección de dependencias (`get_model`), así que la prueba lo reemplaza. `tests/unit/test_api.py`:

```python
import numpy as np
import pytest
from fastapi.testclient import TestClient

from crediscore.main import app, get_model

VALID = {
    "duration": 24, "credit_amount": 5000, "age": 35, "installment_commitment": 2,
    "checking_status": "no checking", "credit_history": "existing paid",
    "purpose": "radio/tv", "savings_status": "<100", "employment": "1<=X<4",
    "housing": "own",
}


class FakeModel:
    def __init__(self, p: float) -> None:
        self.p = p

    def predict_proba(self, X):
        return np.array([[1 - self.p, self.p]] * len(X))


@pytest.fixture
def client_with(request):
    app.dependency_overrides[get_model] = lambda: FakeModel(request.param)
    yield TestClient(app)
    app.dependency_overrides.clear()


def test_health():
    assert TestClient(app).get("/health").json() == {"status": "ok"}


@pytest.mark.parametrize("client_with", [0.1], indirect=True)
def test_predict_aprueba_riesgo_bajo(client_with):
    r = client_with.post("/predict", json=VALID)
    assert r.status_code == 200
    assert r.json()["decision"] == "aprobado"


@pytest.mark.parametrize("client_with", [0.1], indirect=True)
def test_predict_valida_esquema(client_with):
    r = client_with.post("/predict", json={**VALID, "duration": -5})
    assert r.status_code == 422   # Pydantic rechaza antes de llegar a la lógica
```

**Paso 3 — Probar el pipeline de entrenamiento con datos sintéticos.** `tests/unit/test_train.py` verifica que el pipeline se construye, entrena y es determinista, sin descargar el dataset:

```python
import numpy as np
import pandas as pd

from crediscore.ml.features import CATEGORICAL, NUMERIC
from crediscore.ml.train import build_pipeline


def synthetic(n: int = 200) -> tuple[pd.DataFrame, pd.Series]:
    rng = np.random.default_rng(0)
    X = pd.DataFrame({c: rng.integers(1, 60, n) for c in NUMERIC})
    for c in CATEGORICAL:
        X[c] = rng.choice(["a", "b", "c"], n)
    y = pd.Series((X["duration"] > 30).astype(int))
    return X, y


def test_pipeline_es_determinista():
    X, y = synthetic()
    p1 = build_pipeline().fit(X, y).predict_proba(X)
    p2 = build_pipeline().fit(X, y).predict_proba(X)
    assert np.allclose(p1, p2)


def test_pipeline_tolera_categorias_nuevas():
    X, y = synthetic()
    model = build_pipeline().fit(X, y)
    X_new = X.head(1).assign(purpose="categoria_nunca_vista")
    assert model.predict_proba(X_new).shape == (1, 2)
```

**Paso 4 — Ejecutar y medir.**

```bash
uv run pytest                      # usa addopts de pyproject: cobertura mínima 80 %
uv run pytest -k decide -v         # ejecutar un subconjunto por nombre
```

**Paso 5 — Comprobar que las pruebas detectan defectos (mutación manual).** Cambiar en `scoring.py` `prob_bad < policy.approve_below` por `<=`, ejecutar `uv run pytest` y confirmar que `test_decide_por_umbral[0.3-revision]` falla. Revertir el cambio. Si ninguna prueba falla, la prueba de umbral es insuficiente.

- **Resultado esperado.** Suite verde con cobertura ≥ 80 % del paquete `crediscore`.
- **Pruebas de validación.** `uv run pytest` termina con código 0 y la línea `Required test coverage of 80% reached`; la mutación del paso 5 hace fallar al menos una prueba.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `ModuleNotFoundError: crediscore` | El paquete no está instalado en el entorno | `uv sync` (instala el paquete del layout `src/` en modo editable) y ejecutar con `uv run` |
| `FAIL Required test coverage of 80% not reached` | Código sin probar, a menudo `train.main` | Probar más ramas o excluir el bloque `if __name__ == "__main__"` con `# pragma: no cover` |
| Las pruebas de la API usan el modelo real | Falta el override o no se limpia | Usar la fixture `client_with` y `dependency_overrides.clear()` |

- **Evidencias.** Salida de `pytest` con cobertura; nota del paso 5 indicando qué prueba falló con la mutación.

#### L-04 — Pipeline de integración continua con GitHub Actions (semana 4 · 2,5 h)

- **Objetivo.** Automatizar lint, pruebas y detección de secretos en cada PR, y verificar que el pipeline bloquea cambios defectuosos.
- **Escenario técnico.** CrediScore ya tiene pruebas; falta que se ejecuten sin depender de la disciplina personal.
- **Requisitos previos.** L-03 en verde; repositorio público en GitHub.
- **Entorno.** GitHub Actions con runners `ubuntu-24.04`.
- **Herramientas.** GitHub Actions, uv, Gitleaks, Dependabot, GitHub CLI.

**Paso 1 — Obtener los SHA de las acciones.** Las etiquetas como `v5` son mutables: en marzo de 2026 un atacante reescribió las etiquetas de `trivy-action`. Fijar por SHA impide que un cambio de etiqueta altere el pipeline.

```bash
# Devuelve el SHA del commit al que apunta hoy la etiqueta indicada
gh api repos/actions/checkout/commits/v5 --jq .sha
gh api repos/astral-sh/setup-uv/commits/v6 --jq .sha
gh api repos/actions/upload-artifact/commits/v4 --jq .sha
```

Revisar en la página de *releases* de cada acción cuál es la etiqueta mayor vigente y usarla en el comando. Copiar cada SHA en el workflow con la versión como comentario.

**Paso 2 — Crear `.github/workflows/ci.yml`.**

```yaml
name: ci

on:
  pull_request:            # cada PR hacia cualquier rama
  push:
    branches: [main]       # y cada fusión en main

permissions:
  contents: read           # mínimo privilegio para el GITHUB_TOKEN

concurrency:               # cancela ejecuciones viejas del mismo PR
  group: ci-${{ github.ref }}
  cancel-in-progress: true

jobs:
  lint:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>          # vX.Y.Z
      - uses: astral-sh/setup-uv@<SHA>        # vX.Y.Z
        with:
          enable-cache: true
      - run: uv sync --locked                 # falla si uv.lock no coincide con pyproject
      - run: uv run ruff check .
      - run: uv run ruff format --check .

  test:
    needs: lint                               # no gastar minutos si el lint falla
    runs-on: ubuntu-24.04
    strategy:
      matrix:
        python: ["3.12", "3.13"]
    steps:
      - uses: actions/checkout@<SHA>
      - uses: astral-sh/setup-uv@<SHA>
        with:
          python-version: ${{ matrix.python }}
          enable-cache: true
      - run: uv sync --locked
      - run: uv run pytest --junitxml=reports/junit.xml
      - uses: actions/upload-artifact@<SHA>
        if: always()                          # subir el reporte también si falla
        with:
          name: test-report-${{ matrix.python }}
          path: reports/

  secrets:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
        with:
          fetch-depth: 0                      # historial completo: busca en todos los commits
      - name: Gitleaks
        run: |
          docker run --rm -v "$PWD:/repo" ghcr.io/gitleaks/gitleaks:<versión-fijada> \
            git /repo --redact --exit-code 1
```

Por qué Gitleaks se ejecuta como imagen de contenedor y no como acción: la acción oficial exige licencia para repositorios de organizaciones, mientras que la CLI es libre. Fijar la etiqueta de la imagen a una versión concreta, nunca `latest`.

**Paso 3 — Crear `.github/dependabot.yml`.**

```yaml
version: 2
updates:
  - package-ecosystem: github-actions   # actualiza los SHA fijados
    directory: /
    schedule: { interval: weekly }
  - package-ecosystem: uv               # actualiza uv.lock
    directory: /
    schedule: { interval: weekly }
```

**Paso 4 — Romper el pipeline a propósito, tres veces, en una rama `test/ci-falla`.**

1. Error de lint: añadir `import os` sin usar en `main.py`. Esperado: falla `lint` y `test` no se ejecuta.
2. Prueba rota: cambiar un valor esperado en `test_scoring.py`. Esperado: falla `test` en ambas versiones de Python.
3. Secreto filtrado: añadir a un archivo la línea `token = "ghp_1a2B3c4D5e6F7g8H9i0J1k2L3m4N5o6P7q8R"` (token falso) y hacer commit con `--no-verify` para saltar el hook local. Esperado: si *Push protection* está activa, GitHub rechaza el push; si no, falla el job `secrets`. Limpiar con `git reset HEAD~1` antes de publicar nada más.

- **Resultado esperado.** Un pipeline de tres jobs (aprox. 1 a 2 minutos) que falla por la causa correcta en cada caso.
- **Pruebas de validación.** La pestaña *Actions* muestra los tres fallos inducidos y una ejecución verde final; `actionlint` (opcional, `docker run --rm -v "$PWD:/repo" -w /repo rhysd/actionlint:latest`) no reporta errores.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `uv sync --locked` falla | `uv.lock` desactualizado | Ejecutar `uv lock` localmente y commitear el archivo |
| El workflow no aparece en *Actions* | Ruta o extensión incorrecta | El archivo debe estar en `.github/workflows/` con extensión `.yml` |
| `Unable to resolve action` | SHA mal copiado | Repetir el paso 1; el SHA tiene 40 caracteres |
| Gitleaks reporta falsos positivos | Datos de prueba con forma de secreto | Añadir `.gitleaks.toml` con una regla `allowlist` por ruta, nunca desactivar el job |

- **Evidencias.** Enlaces a las cuatro ejecuciones (tres fallidas y una verde); captura del rechazo de push protection o del job `secrets` fallido.

### 6.5. Proyecto incremental — CrediScore v0.1 (hito P-M1)

| Campo | Contenido |
| --- | --- |
| Nombre | CrediScore |
| Problema que resuelve | Cooperativa ficticia "Crédito Andino": la evaluación manual de microcréditos es lenta, inconsistente y no deja rastro de qué criterio se aplicó. CrediScore devuelve una probabilidad de impago, una decisión y los motivos, con versión trazable del modelo y del código. |
| Arquitectura inicial | Un cliente HTTP llama a la API FastAPI. `/predict` valida la solicitud (Pydantic), aplica reglas duras de negocio y consulta un modelo scikit-learn cargado desde `models/model.joblib`. El modelo se entrena fuera de línea con `crediscore.ml.train` sobre el dataset público German Credit (OpenML `credit-g`). |
| Funcionalidades v0.1 | `GET /health`; `POST /predict` con probabilidad, decisión (`aprobado`, `revision`, `rechazado`) y motivos; documentación OpenAPI en `/docs`. |
| Tecnologías | Python 3.12, uv, FastAPI, Pydantic Settings, scikit-learn, pytest, Ruff, pre-commit, GitHub Actions (justificación en 5.2). |
| Prácticas DevOps | Trunk-based development, Conventional Commits, revisión por PR, configuración por variables de entorno, pruebas automatizadas, CI obligatoria, detección de secretos. |
| Consideración ética | Se excluyen a propósito las variables `personal_status` (mezcla sexo y estado civil) y `foreign_worker` (origen) del dataset, para no basar decisiones de crédito en atributos protegidos. La decisión se documenta en la *model card* del mes 4. |

**Qué se construye y por qué.** Una API pequeña pero real, con lógica de negocio separada del modelo. La separación permite probar las reglas sin el modelo, cambiar el modelo sin tocar las reglas y, en el mes 4, servir versiones distintas del modelo desde un registro.

**Cómo funciona.** La configuración se lee de variables de entorno con prefijo `CREDISCORE_` (principio de los *twelve-factor apps*), de modo que el mismo código corre en local, en un contenedor o en Kubernetes cambiando solo el entorno. El modelo se carga una vez y se inyecta con `Depends`, lo que permite reemplazarlo en las pruebas.

**Paso 1 — Estructura del repositorio al cierre del mes 1.**

```text
crediscore/
├── .github/
│   ├── workflows/ci.yml
│   ├── dependabot.yml
│   ├── CODEOWNERS
│   └── pull_request_template.md
├── src/crediscore/
│   ├── __init__.py
│   ├── config.py          # configuración por variables de entorno
│   ├── schemas.py         # contratos de entrada y salida
│   ├── scoring.py         # reglas de negocio puras
│   ├── main.py            # API FastAPI
│   └── ml/
│       ├── __init__.py
│       ├── features.py    # columnas usadas (y excluidas) por el modelo
│       └── train.py       # entrenamiento determinista
├── tests/unit/            # test_scoring.py, test_api.py, test_train.py
├── scripts/               # check_env.sh, server_report.sh
├── docs/
│   ├── 01-diagnostico.md
│   ├── adr/0001-estrategia-de-ramas.md
│   ├── ia-uso.md
│   └── evidencias/semana-01 … semana-04/
├── data/raw/              # ignorado por Git; se llena al entrenar
├── models/                # ignorado por Git; artefactos del entrenamiento
├── .pre-commit-config.yaml
├── .gitignore
├── Makefile
├── pyproject.toml
├── uv.lock
└── README.md
```

**Paso 2 — Inicializar el proyecto.**

```bash
mkdir crediscore && cd crediscore && git init
uv init --package --name crediscore --python 3.12   # crea pyproject.toml y src/crediscore
uv add fastapi "uvicorn[standard]" pydantic-settings scikit-learn pandas joblib
uv add --dev pytest pytest-cov httpx ruff pre-commit
printf '.venv/\n__pycache__/\n.env\ndata/raw/\nmodels/\nreports/\n.coverage\n' > .gitignore
gh repo create crediscore --public --source=. --push   # requiere gh auth login
```

Completar `pyproject.toml` con la configuración de herramientas:

```toml
[tool.pytest.ini_options]
testpaths = ["tests"]
addopts = "--cov=crediscore --cov-report=term-missing --cov-fail-under=80"

[tool.ruff]
line-length = 100

[tool.ruff.lint]
select = ["E", "F", "I", "B", "UP", "S"]   # S = reglas de seguridad (equivalentes a Bandit)

[tool.ruff.lint.per-file-ignores]
"tests/*" = ["S101"]                        # permitir assert en pruebas
```

**Paso 3 — Código de la aplicación.**

`src/crediscore/config.py`:

```python
from functools import lru_cache

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Configuración leída de variables CREDISCORE_* o de un archivo .env."""

    model_config = SettingsConfigDict(env_prefix="CREDISCORE_", env_file=".env")

    model_path: str = "models/model.joblib"
    approve_below: float = 0.30   # umbral de riesgo para aprobar
    reject_above: float = 0.60    # umbral de riesgo para rechazar
    max_amount: float = 20_000
    max_duration: int = 72        # meses


@lru_cache
def get_settings() -> Settings:
    return Settings()
```

`src/crediscore/ml/features.py`:

```python
NUMERIC = ["duration", "credit_amount", "age", "installment_commitment"]
CATEGORICAL = ["checking_status", "credit_history", "purpose",
               "savings_status", "employment", "housing"]
TARGET = "class"
# Excluidas a propósito: personal_status y foreign_worker (atributos protegidos).
```

`src/crediscore/schemas.py`:

```python
from pydantic import BaseModel, Field


class ApplicationIn(BaseModel):
    # Límites de esquema (datos imposibles); las reglas de negocio van en scoring.py
    duration: int = Field(gt=0, le=120)
    credit_amount: float = Field(gt=0)
    age: int = Field(ge=0, le=120)
    installment_commitment: int = Field(ge=1, le=4)
    checking_status: str
    credit_history: str
    purpose: str
    savings_status: str
    employment: str
    housing: str


class ScoreOut(BaseModel):
    prob_bad: float
    decision: str
    reasons: list[str]
```

`src/crediscore/scoring.py`:

```python
from dataclasses import dataclass


@dataclass(frozen=True)
class Policy:
    approve_below: float
    reject_above: float
    max_amount: float
    max_duration: int


def hard_rules(amount: float, duration: int, age: int, policy: Policy) -> list[str]:
    """Reglas que rechazan una solicitud sin importar el modelo."""
    reasons: list[str] = []
    if age < 18:
        reasons.append("solicitante menor de edad")
    if amount > policy.max_amount:
        reasons.append("monto fuera de rango")
    if duration > policy.max_duration:
        reasons.append("plazo fuera de rango")
    return reasons


def decide(prob_bad: float, reasons: list[str], policy: Policy) -> str:
    if not 0.0 <= prob_bad <= 1.0:
        raise ValueError("probabilidad fuera de [0, 1]")
    if reasons:
        return "rechazado"
    if prob_bad < policy.approve_below:
        return "aprobado"
    if prob_bad <= policy.reject_above:
        return "revision"
    return "rechazado"
```

`src/crediscore/main.py`:

```python
from functools import lru_cache

import joblib
import pandas as pd
from fastapi import Depends, FastAPI

from crediscore.config import Settings, get_settings
from crediscore.schemas import ApplicationIn, ScoreOut
from crediscore.scoring import Policy, decide, hard_rules

app = FastAPI(title="CrediScore", version="0.1.0")


@lru_cache
def _load(path: str):
    return joblib.load(path)   # solo se cargan modelos generados por nuestro pipeline


def get_model(settings: Settings = Depends(get_settings)):
    return _load(settings.model_path)


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}


@app.post("/predict", response_model=ScoreOut)
def predict(data: ApplicationIn, s: Settings = Depends(get_settings), model=Depends(get_model)):
    policy = Policy(s.approve_below, s.reject_above, s.max_amount, s.max_duration)
    reasons = hard_rules(data.credit_amount, data.duration, data.age, policy)
    prob = float(model.predict_proba(pd.DataFrame([data.model_dump()]))[0, 1])
    return ScoreOut(prob_bad=round(prob, 4), decision=decide(prob, reasons, policy), reasons=reasons)
```

`src/crediscore/ml/train.py`:

```python
"""Entrena el modelo base de CrediScore de forma determinista."""

import argparse
import hashlib
import json
from pathlib import Path

import joblib
import pandas as pd
from sklearn.compose import ColumnTransformer
from sklearn.datasets import fetch_openml
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import roc_auc_score
from sklearn.model_selection import train_test_split
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder, StandardScaler

from crediscore.ml.features import CATEGORICAL, NUMERIC, TARGET

SEED = 42


def load_data(path: Path) -> pd.DataFrame:
    if not path.exists():   # primera vez: descarga y guarda una copia local
        path.parent.mkdir(parents=True, exist_ok=True)
        fetch_openml("credit-g", version=1, as_frame=True).frame.to_csv(path, index=False)
    return pd.read_csv(path)   # siempre se lee el CSV: mismos tipos en cada ejecución


def build_pipeline() -> Pipeline:
    pre = ColumnTransformer([
        ("num", StandardScaler(), NUMERIC),
        ("cat", OneHotEncoder(handle_unknown="ignore"), CATEGORICAL),
    ])
    return Pipeline([("pre", pre),
                     ("clf", LogisticRegression(max_iter=1000, random_state=SEED))])


def main() -> None:  # pragma: no cover  (se valida con make train, no con pruebas unitarias)
    p = argparse.ArgumentParser()
    p.add_argument("--data", default="data/raw/credit-g.csv")
    p.add_argument("--out", default="models/model.joblib")
    args = p.parse_args()

    df = load_data(Path(args.data))
    X, y = df[NUMERIC + CATEGORICAL], (df[TARGET] == "bad").astype(int)
    X_tr, X_te, y_tr, y_te = train_test_split(
        X, y, test_size=0.2, stratify=y, random_state=SEED)
    model = build_pipeline().fit(X_tr, y_tr)
    auc = roc_auc_score(y_te, model.predict_proba(X_te)[:, 1])

    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    joblib.dump(model, out)
    meta = {"roc_auc": round(auc, 4),
            "data_sha256": hashlib.sha256(Path(args.data).read_bytes()).hexdigest()}
    (out.parent / "metrics.json").write_text(json.dumps(meta, indent=2))
    print(f"ROC-AUC en prueba: {auc:.4f}")


if __name__ == "__main__":
    main()
```

**Paso 4 — Un solo punto de entrada: `Makefile`.** La sintaxis `objetivo: ; comando` evita los errores de tabulación típicos de Make.

```make
.PHONY: install lint test train run
install: ; uv sync
lint:    ; uv run ruff check . && uv run ruff format --check .
test:    ; uv run pytest
train:   ; uv run python -m crediscore.ml.train
run:     ; uv run uvicorn crediscore.main:app --reload --port 8000
```

**Paso 5 — Ejecutar y verificar.**

```bash
make install && make train          # imprime el ROC-AUC y crea models/model.joblib
make run                            # en otra terminal:
curl -s localhost:8000/health       # {"status":"ok"}
curl -s -X POST localhost:8000/predict -H 'Content-Type: application/json' -d '{
  "duration": 24, "credit_amount": 5000, "age": 35, "installment_commitment": 2,
  "checking_status": "no checking", "credit_history": "existing paid",
  "purpose": "radio/tv", "savings_status": "<100", "employment": "1<=X<4", "housing": "own"
}' | jq
```

Anotar el ROC-AUC obtenido en `docs/01-diagnostico.md`: es la línea base que el pipeline de MLOps protegerá en el mes 4. Ejecutar `make train` dos veces y comprobar que `models/metrics.json` es idéntico (determinismo).

| Error posible | Diagnóstico | Solución |
| --- | --- | --- |
| `FileNotFoundError: models/model.joblib` al llamar `/predict` | No se entrenó o la ruta de `CREDISCORE_MODEL_PATH` no coincide | `make train`, o exportar la variable con la ruta correcta |
| `URLError` al entrenar | Sin acceso a openml.org | Reintentar; en último caso descargar el CSV desde la página del dataset en OpenML y guardarlo en `data/raw/credit-g.csv` |
| `422 Unprocessable Entity` | El JSON no cumple el esquema | Leer el campo `detail` de la respuesta: indica qué campo falla |
| Valores de categoría distintos a los del ejemplo | El dataset usa etiquetas exactas | Listarlas con `uv run python -c "import pandas as pd; print(pd.read_csv('data/raw/credit-g.csv')['purpose'].unique())"` |

**Actividades de implementación por semana.**

| Semana | Avance |
| --- | --- |
| 1 | Repositorio creado, `README.md` con propósito, `docs/01-diagnostico.md`, `scripts/` del L-01 |
| 2 | ADR-0001, plantilla de PR, `CODEOWNERS`, pre-commit con Conventional Commits; desde aquí, todo por PR |
| 3 | Código de la aplicación (pasos 2 a 5), pruebas del L-03, `docs/ia-uso.md` |
| 4 | `ci.yml`, `dependabot.yml`, ruleset de `main`, etiqueta `v0.1.0` |

**Entregables y criterios de aceptación del hito P-M1.**

- [ ] La etiqueta `v0.1.0` existe y apunta a un commit con la CI en verde.
- [ ] `make install && make test` en un clon limpio termina con código 0 y cobertura ≥ 80 %.
- [ ] `make train` dos veces seguidas produce el mismo `models/metrics.json`.
- [ ] Un push directo a `main` es rechazado; un PR con una prueba rota no puede fusionarse.
- [ ] El historial de `main` solo contiene mensajes que cumplen Conventional Commits (`git log --format=%s main`).
- [ ] Gitleaks no reporta hallazgos sobre el historial completo.
- [ ] Existen `docs/01-diagnostico.md`, el ADR-0001 y `docs/ia-uso.md`.

### 6.6. Evaluación y validación del mes 1

**Preguntas de comprensión conceptual** (responder por escrito en `docs/autoevaluacion/mes-1.md`, máximo 150 palabras cada una):

1. ¿Por qué aumentar la frecuencia de despliegue puede reducir la tasa de fallo de cambios?
2. ¿Qué diferencia hay entre una regla de esquema (Pydantic) y una regla de negocio (`hard_rules`)? Da un ejemplo de cada una en CrediScore.
3. ¿En qué situaciones GitFlow es preferible a trunk-based development?
4. ¿Por qué `git revert` es seguro en una rama compartida y `git reset --hard` no lo es?
5. ¿Qué garantiza y qué no garantiza una cobertura del 80 %?
6. ¿Qué riesgo concreto mitiga fijar una acción de GitHub por SHA en lugar de por etiqueta?
7. Un proceso recibe `SIGTERM`. ¿Qué debería hacer y por qué importa en un contenedor?
8. ¿Qué datos nunca deben entrar al contexto de un asistente de IA o de un servidor MCP?

**Ejercicios prácticos sin guía.**

1. Escribir `scripts/top_errors.sh` que reciba un archivo de log y muestre las cinco líneas de error más frecuentes (pista: `grep`, `sort`, `uniq -c`, `sort -rn`, `head`).
2. Añadir a CrediScore la regla "rechazar si `installment_commitment` es 4 y `duration` > 48" siguiendo TDD: primero la prueba roja, luego el código, luego el PR.

**Pruebas técnicas y verificación de automatizaciones.**

| Verificación | Comando o acción | Resultado esperado |
| --- | --- | --- |
| Scripts sin defectos | `shellcheck scripts/*.sh` | Sin salida |
| Calidad del código | `make lint` | Código 0 |
| Pruebas y cobertura | `make test` | Código 0; cobertura ≥ 80 % |
| Lockfile coherente | `uv sync --locked` | Código 0 |
| Workflow válido | `actionlint` | Sin errores |
| CI obligatoria | Push directo a `main` | Rechazado por el ruleset |
| Secretos | `docker run --rm -v "$PWD:/repo" ghcr.io/gitleaks/gitleaks:<versión> git /repo` | `no leaks found` |

**Revisión de código.** Revisar el propio PR más grande del mes con esta lista: ¿el PR hace una sola cosa?, ¿cada función nueva tiene prueba?, ¿hay valores mágicos que deberían ser configuración?, ¿los mensajes de error orientan al usuario?, ¿hay algún secreto, ruta absoluta o dato personal?

**Criterio de avance al mes 2.** Todas las casillas del hito P-M1 marcadas y al menos 6 de 8 preguntas respondidas citando una fuente o una evidencia del repositorio.

## Recursos de aprendizaje

Se priorizan documentación oficial y fuentes citadas por el sílabo; cada recurso está asociado a la actividad donde se usa. Los enlaces se revisaron en noviembre de 2026. Para cualquier herramienta, la referencia final es la documentación de la versión fijada en el proyecto.

### Mes 1

| Recurso | Tema | Actividad | Nivel |
| --- | --- | --- | --- |
| [DORA: software delivery performance metrics](https://dora.dev/guides/dora-metrics-four-keys/) | Métricas DORA | A-1.1, A-4.5 | Básico |
| [M. Fowler, *Continuous Integration*](https://martinfowler.com/articles/continuousIntegration.html) (ref. \[3\] del sílabo) | Principios de CI | A-1.1, L-04 | Básico |
| [W. Shotts, *The Linux Command Line* (libro gratuito)](https://linuxcommand.org/tlcl.php) | Terminal, permisos, procesos, Bash | L-01 | Básico |
| [ShellCheck](https://www.shellcheck.net/) | Calidad de scripts Bash | L-01, todos los scripts | Básico |
| [*Pro Git*, en español](https://git-scm.com/book/es/v2) | Modelo de objetos, ramas, rebase | L-02 | Básico–intermedio |
| [Trunk Based Development](https://trunkbaseddevelopment.com/) (ref. \[4\] del sílabo) | Flujos de trabajo | A-1.2 | Intermedio |
| [Conventional Commits 1.0.0, en español](https://www.conventionalcommits.org/es/v1.0.0/) | Mensajes de commit | L-02 | Básico |
| [Google Engineering Practices: Code Review](https://google.github.io/eng-practices/review/) | Revisión de pares | A-1.3 | Básico |
| [Documentación de pytest](https://docs.pytest.org/) | Pruebas unitarias, fixtures, parametrize | L-03 | Básico |
| [Tutorial de FastAPI, en español](https://fastapi.tiangolo.com/es/tutorial/) | API, dependencias, pruebas | Proyecto v0.1 | Básico |
| [Documentación de uv](https://docs.astral.sh/uv/) | Dependencias y lockfile | Proyecto v0.1 | Básico |
| [Model Context Protocol](https://modelcontextprotocol.io/) y [servidor MCP de GitHub](https://github.com/github/github-mcp-server) | Agentes y MCP | A-1.4 | Intermedio |
| [Documentación de GitHub Actions](https://docs.github.com/en/actions) y [*Secure use reference*](https://docs.github.com/en/actions/reference/security/secure-use) | Workflows, permisos, fijación por SHA | L-04, A-3.3 | Intermedio |

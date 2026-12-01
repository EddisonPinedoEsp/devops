# Programa autodidacta DevOps, DevSecOps y MLOps — 16 semanas

## 1. Introducción y propósito del programa

En 16 semanas de 6 horas (96 h en total), un único proyecto, **CrediScore**, pasa de ser un repositorio con pruebas unitarias a un servicio de *machine learning* desplegado con CI/CD, infraestructura como código, seguridad automatizada, observabilidad y un ciclo MLOps reproducible. El programa integra el sílabo IS4024 – DevOps (UTEC, 2026-2) con siete roadmaps de roadmap.sh: DevOps, Linux, Docker, Kubernetes, Terraform, Cloud Computing y MLOps.

La guía está escrita para estudiar sin docente. Cada semana define qué leer, qué laboratorio ejecutar, qué cambio entra al proyecto y qué evidencia demuestra que el trabajo está terminado. Ninguna herramienta aparece sin un problema concreto del proyecto que la justifique.

### Cómo usar esta guía cada semana

| Bloque | Horas | Qué se hace |
| --- | --- | --- |
| Estudio dirigido | 1,5 | Leer los contenidos de la semana y los recursos marcados como obligatorios. Responder las preguntas de comprensión. |
| Laboratorio | 2,5 | Ejecutar el laboratorio en un entorno controlado (rama o carpeta `labs/`). |
| Avance del proyecto | 1,5 | Llevar lo aprendido a CrediScore mediante un *pull request*. |
| Evidencia y autoevaluación | 0,5 | Guardar evidencias en `docs/evidencias/semana-NN/` y marcar la lista de verificación. |

Convenciones de identificadores: `A-m.n` es una actividad (mes *m*, número *n*); `L-nn` es un laboratorio; `P-Mn` es el hito del proyecto al cierre del mes *n*. Las tareas marcadas **\[Opcional\]** amplían el programa pero no son necesarias para aprobar ningún hito.

### Supuestos explícitos

Los datos que los documentos no especifican se resuelven con estos supuestos. Ninguno se atribuye al sílabo ni a los roadmaps.

| Id | Supuesto | Motivo |
| --- | --- | --- |
| S-1 | Los siete roadmaps de roadmap.sh se tratan conjuntamente como "el roadmap DevOps". | Son mapas de temas: no traen objetivos, plazos, riesgos ni resultados por etapa. Esos elementos se infieren en la sección 3 y se marcan como inferencia. |
| S-2 | El estudiante aprobó CS2023 Algoritmos y Estructuras de Datos y programa con soltura en Python. No se asume experiencia previa con Linux, Docker ni nube. | CS2023 es el prerrequisito del sílabo. Python es el lenguaje de FastAPI y MLflow (tema 6.14) y una de las opciones recomendadas por el roadmap DevOps. |
| S-3 | Equipo: laptop de 4 núcleos, 16 GB de RAM (8 GB como mínimo con los ajustes indicados en cada laboratorio) y 40 GB libres. Sistema: Linux, macOS o Windows 11 con WSL2. | Kubernetes local, Argo CD y Prometheus en simultáneo necesitan unos 6 a 8 GB de RAM libres. |
| S-4 | Solo se usan herramientas gratuitas y una cuenta de AWS con un tope de gasto de USD 10 en cuatro meses. Todo recurso de AWS se destruye al terminar cada laboratorio. Hay una ruta alternativa sin AWS. | Exigencia de viabilidad del encargo y riesgo real de facturación en la nube. |
| S-5 | El trabajo es individual. La sección 11 indica cómo repartir roles si se hace en grupo. | El sílabo plantea un proyecto grupal; un programa autodidacta debe poder completarse por una sola persona. |
| S-6 | Las versiones y condiciones de las herramientas se verificaron en noviembre de 2026. Todo archivo de configuración fija versiones explícitas. | Las herramientas DevOps cambian rápido y algunas se retiraron en 2025 y 2026 (ver sección 5). |
| S-7 | El orden de los temas difiere del sílabo cuando una dependencia técnica lo exige. Cada cambio se justifica en la sección 5. | El encargo pide respetar dependencias antes que el orden de presentación. |

## 2. Análisis del sílabo universitario

El sílabo de IS4024 – DevOps define 14 unidades temáticas, tres resultados de aprendizaje y un proyecto integrador DevOps + MLOps que vale el 40 % de la nota. Su núcleo es práctico: el 60 % de la evaluación es laboratorio y proyecto. No detalla laboratorios concretos, calendario por tema ni herramientas de seguridad específicas; esos vacíos se cubren en este programa como supuestos.

### 2.1. Datos generales

| Campo | Valor en el sílabo |
| --- | --- |
| Curso | IS4024 – DevOps, Malla 2024, 4 créditos, modalidad virtual, en español |
| Carreras | Obligatorio en Sistemas de Información (ciclo 7); electivo en Ciencia de Datos y Ciencia de la Computación |
| Prerrequisito | CS2023 Algoritmos y Estructuras de Datos |
| Metodología | Aprendizaje basado en problemas y proyectos; teoría tipo clase magistral participativa; laboratorios individuales; proyecto grupal planteado en las primeras semanas |

### 2.2. Competencias y resultados de aprendizaje

| Código | Enunciado (resumido) | Cómo se mide en este programa |
| --- | --- | --- |
| ABET-COM-01 | Analizar un problema computacional complejo y aplicar principios de computación para identificar soluciones. | Análisis de la situación inicial de CrediScore (semana 1), decisiones de arquitectura registradas como ADR y diagnóstico de fallas en cada laboratorio. |
| ABET-COM-02 | Diseñar, implementar y evaluar una solución computacional que satisfaga requerimientos. | Hitos P-M1 a P-M4 con criterios de aceptación verificables por pipeline. |
| RA1 | Elaborar una propuesta de implementación DevOps funcional a partir de evaluar la situación de TI y seleccionar herramientas. | Documento de propuesta y matriz de selección de herramientas (A-1.1, A-3.5) e informe final. |
| RA2 | Desplegar e integrar herramientas en flujos DevOps automatizados. | Pipelines CI/CD, IaC, GitOps y escaneos funcionando de extremo a extremo (P-M2 a P-M4). |
| RA3 | Evaluar alternativas DevOps para un problema de negocio e integrar las herramientas elegidas de forma fundamentada. | Comparativas obligatorias: GitFlow vs. trunk-based, GitHub Actions vs. GitLab CI vs. Azure DevOps, Terraform vs. CloudFormation vs. Ansible, y la defensa final. |

### 2.3. Unidades temáticas, conceptos y herramientas

| Unidad | Conceptos fundamentales | Herramientas que nombra el sílabo |
| --- | --- | --- |
| 6.1 Fundamentos y cultura | Definición y origen de DevOps; colaboración, automatización, medición, entrega continua; relación con ágil; contraste con prácticas tradicionales | Ninguna |
| 6.2 Git, Linux y scripting | Arquitectura de Git; GitFlow vs. trunk-based; Conventional Commits; navegación, administración y permisos; Bash con variables, condicionales y bucles | Git, Linux, Bash |
| 6.3 Prácticas ágiles de desarrollo | Asistentes de IA; pruebas unitarias; revisión de pares; agentes y MCP | GitHub Copilot, Gemini Code Assist, Cursor, Claude Code |
| 6.4 AWS para DevOps | IaaS/PaaS/SaaS; elasticidad, escalabilidad, disponibilidad; regiones y zonas; consola, CLI, Free Tier; mínimo privilegio | IAM, EC2, S3, Lambda, API Gateway, ECR, EKS |
| 6.5 Docker y Compose | Conceptos de contenedores; Dockerfile; redes y orquestación básica | Docker, Docker Hub, Docker Compose |
| 6.6 Kubernetes | Pods, Services, Deployments; ConfigMaps y Secrets; despliegue de aplicaciones | Kubernetes |
| 6.7 CI/CD con GitHub Actions | Principios de integración y entrega continua; workflows, jobs, steps, eventos | GitHub Actions |
| 6.8 CI/CD en Azure y GitLab | Comparación de plataformas; pipelines con *templates* y entornos controlados | Azure DevOps, GitLab |
| 6.9 Infraestructura como código | Concepto y beneficios de IaC; recursos, variables y outputs en HCL; CloudFormation en YAML; comparación con Ansible | Terraform, CloudFormation, Ansible |
| 6.10 DevSecOps (parte 1) | *Shift-left*; detección de secretos; SAST y SCA | No nombra herramientas |
| 6.11 DevSecOps (parte 2) | DAST; seguridad en contenedores; seguridad en IaC; métricas, logs y alertas | Prometheus, Grafana |
| 6.12 Gestión centralizada de vulnerabilidades | Importación automática y manual de hallazgos; deduplicación; priorización por severidad y contexto; dashboards | No nombra herramientas |
| 6.13 Fundamentos de MLOps | Relación MLOps–DevOps; fases del ciclo de vida del modelo | No nombra herramientas |
| 6.14 Despliegue de modelos con CI/CD | Entrenamiento, validación y gestión; servicio con FastAPI + Docker; testing y reproducibilidad; automatización en CI/CD; seguridad y monitoreo | MLflow, FastAPI, Docker |

### 2.4. Vacíos del sílabo y cómo se resuelven

| Vacío | Resolución en el programa |
| --- | --- |
| No nombra herramientas de seguridad (6.10–6.12). | Se eligen herramientas libres y maduras: Gitleaks, Semgrep, Bandit, pip-audit, Trivy, OWASP ZAP, Checkov y DefectDojo. Ver la justificación en la sección 5. |
| No define el framework de pruebas ni la aplicación del proyecto. | pytest y una API FastAPI, coherentes con el tema 6.14. |
| Incluye EKS, que no tiene capa gratuita. | EKS se estudia y se compara; el clúster práctico es local (kind). El despliegue en EKS queda como **\[Opcional\]** con su costo explícito. |
| Ubica DevSecOps y observabilidad al final. | Se mantienen como unidades en el mes 3 y 4, pero el escaneo de secretos se adelanta a la semana 4 (*shift-left*). |
| Logs: 6.11.3 menciona logs sin herramienta. | Loki + Grafana Alloy, porque se integran con Grafana sin otro visualizador. |

## 3. Análisis del roadmap DevOps

Los siete roadmaps describen más de 300 temas, muchos más de los que caben en 96 horas. Por eso el programa selecciona una herramienta por categoría y excluye de forma explícita lo que no aporta a los resultados de aprendizaje. Los roadmaps marcan el orden sugerido y distinguen opciones recomendadas de alternativas, pero no incluyen objetivos, plazos ni riesgos: esos tres elementos son inferencia de este programa (supuesto S-1).

### 3.1. Etapas, objetivos y resultados por roadmap

| Roadmap | Etapas que propone (en orden) | Objetivo inferido | Resultado esperado inferido |
| --- | --- | --- | --- |
| DevOps | Lenguaje de programación → sistema operativo → terminal y scripting → control de versiones y hosting → contenedores → servidores web y proxies → redes y protocolos → proveedores cloud y serverless → aprovisionamiento → gestión de configuración → CI/CD → gestión de secretos → monitoreo de infraestructura → gestión de logs → orquestación → monitoreo de aplicaciones → gestión de artefactos → GitOps → service mesh → patrones de diseño cloud | Formar un perfil capaz de automatizar el ciclo de construcción, entrega y operación | Pipeline automatizado sobre infraestructura reproducible y observable |
| Linux | Navegación → edición de archivos → shell (path, variables, ayuda, redirecciones, superusuario) → archivos y permisos → procesamiento de texto → revisión del servidor → procesos → usuarios → servicios con systemd → paquetes → discos → arranque y logs → redes → programación shell → troubleshooting → contenedores (ulimits, cgroups) | Operar y diagnosticar un servidor desde la terminal | Scripts Bash y diagnóstico de procesos, servicios, red y disco |
| Docker | Introducción → prerrequisitos (Linux, lenguajes, arquitectura) → tecnologías subyacentes (namespaces, cgroups, union filesystems) → instalación → persistencia → imágenes de terceros → construcción de imágenes → registries → ejecución (run, compose) → seguridad → CLI → experiencia de desarrollo → despliegue (PaaS, Kubernetes, Nomad, Swarm) | Empaquetar y ejecutar aplicaciones de forma portable y segura | Imágenes pequeñas, seguras y versionadas en un registry |
| Kubernetes | Introducción → contenedores → instalación local o gestionada → aplicaciones (Pods, ReplicaSets, Deployments, StatefulSets, Jobs) → servicios y red → configuración (ConfigMaps, Secrets) → recursos → seguridad (RBAC, red, Pod) → monitoreo y logs → autoescalado → scheduling → almacenamiento → patrones de despliegue (CI/CD, GitOps, Helm, canary, blue-green, rolling) → temas avanzados → operación de clústeres | Desplegar y operar aplicaciones contenedorizadas a escala | Aplicación con configuración externa, sondas, límites y despliegue progresivo |
| Terraform | Introducción e IaC → HCL → proveedores → recursos y meta-argumentos → variables, locals y outputs → formato y validación → despliegue (plan, apply, destroy) → estado (remoto, bloqueo, importación) → módulos → provisioners → data sources → workspaces → CI/CD → testing → escalado → seguridad (Trivy, KICS, Terrascan, Checkov) → HCP | Declarar y versionar infraestructura de forma segura | Infraestructura reproducible con estado remoto, módulos y validación en CI |
| Cloud Computing | Terminología → prerrequisitos (Linux, shell, versionado, redes, ciberseguridad, Python) → modelos de servicio y despliegue → infraestructura → cómputo y escalado → redes cloud → almacenamiento → serverless → DevOps y automatización → bases de datos → seguridad e identidad → costos y FinOps → servicios de IA/ML → microservicios y edge | Elegir y operar servicios cloud con criterios de seguridad y costo | Arquitectura cloud justificada, con mínimo privilegio y control de costos |
| MLOps | Fundamentos de programación → control de versiones → cloud → contenedores → fundamentos de ML → ingeniería de datos (pipelines, Airflow, Spark, Kafka, Flink) → principios y componentes de MLOps (versionado, CI/CD, orquestación, experiment tracking y registro de modelos, linaje de datos y feature stores, entrenamiento y serving, monitoreo, IaC) | Llevar modelos a producción de forma reproducible y monitoreada | Modelo versionado, servido, probado y monitoreado con CI/CD |

### 3.2. Prácticas, herramientas y procesos que deben automatizarse

| Práctica recomendada por los roadmaps | Herramienta elegida en el programa | Alternativas que muestran los roadmaps | Proceso automatizado |
| --- | --- | --- | --- |
| Scripting en terminal | Bash | PowerShell | Verificaciones de salud y arranque del entorno |
| Control de versiones y hosting | Git + GitHub | GitLab, Bitbucket | Revisión de cambios por *pull request* con checks obligatorios |
| Contenedores | Docker | LXC | Construcción de imágenes en CI |
| Registry de imágenes | GHCR y Amazon ECR | Docker Hub, GCR, ACR | Publicación etiquetada por commit y versión |
| Proveedor cloud | AWS | Azure, Google Cloud, DigitalOcean y otros | — |
| Aprovisionamiento | Terraform | CloudFormation, Pulumi, AWS CDK | `plan` en cada PR; `apply` manual con aprobación |
| Gestión de configuración | Ansible | Chef, Puppet | Configuración idempotente de la VM |
| CI/CD | GitHub Actions (+ GitLab CI para comparar) | Jenkins, CircleCI, TeamCity, Octopus | Build, pruebas, escaneos y despliegue |
| Gestión de secretos | GitHub Secrets + Kubernetes Secrets; Sealed Secrets **\[Opcional\]** | Vault, SOPS, gestores del proveedor | Inyección de secretos sin guardarlos en Git |
| Orquestación | Kubernetes (kind local) | EKS/GKE/AKS, ECS/Fargate, Docker Swarm | Despliegue declarativo |
| GitOps | Argo CD | FluxCD | Sincronización del clúster desde Git |
| Monitoreo | Prometheus + Grafana | Zabbix, Datadog, New Relic | Recolección de métricas y alertas |
| Logs | Loki + Grafana Alloy | Elastic Stack, Graylog, Splunk | Centralización de logs |
| Seguridad de IaC | Checkov | Trivy, KICS, Terrascan | Escaneo en cada PR que toca `infra/` |
| Experiment tracking y registro de modelos | MLflow | — | Registro de corridas y promoción de modelos |

### 3.3. Dependencias entre roadmaps

Los propios roadmaps declaran sus prerrequisitos y esa cadena fija el esqueleto del calendario:

1. **Linux** es prerrequisito explícito de Docker y de Cloud Computing.
2. **Docker** (contenedores) es la puerta de entrada declarada de Kubernetes.
3. **Cloud Computing** exige Linux, shell, control de versiones, redes, ciberseguridad básica y Python.
4. **Terraform** necesita un proveedor configurado y credenciales, por lo que va después de la unidad de AWS.
5. **MLOps** exige programación, Git, cloud y contenedores; por eso se formaliza en el último mes, cuando todas esas piezas existen en el proyecto.

### 3.4. Riesgos y consideraciones especiales (inferencia)

| Riesgo | Efecto si no se controla | Medida en el programa |
| --- | --- | --- |
| Sobrecarga de amplitud | Recorrer muchas herramientas sin dominar ninguna | Una herramienta por categoría; las alternativas solo se comparan |
| Costos en la nube | Factura inesperada (por ejemplo, el plano de control de EKS o un NAT Gateway olvidado) | Presupuesto de AWS con alarma en la semana 7, `terraform destroy` al cerrar cada laboratorio y Kubernetes local |
| Herramientas retiradas | Seguir tutoriales que usan componentes sin soporte | Ingress NGINX, Promtail y las imágenes gratuitas de Bitnami se evitan (detalle en la sección 5) |
| Ataques a la cadena de suministro del pipeline | Robo de secretos desde CI | Acciones de GitHub fijadas por SHA, permisos mínimos de `GITHUB_TOKEN` y Dependabot desde el mes 1 |
| Recursos locales insuficientes | Clúster local inestable | Ajustes de 8 GB en cada laboratorio pesado y apagado de componentes que no se usan |

### 3.5. Temas de los roadmaps que quedan fuera, y por qué

| Tema excluido | Motivo |
| --- | --- |
| Protocolos de correo (SMTP, IMAP, DMARC, SPF), FTP | No aportan a ningún resultado de aprendizaje del sílabo |
| Service mesh (Istio, Linkerd, Consul, Envoy) | Requiere microservicios múltiples; el proyecto tiene un servicio principal |
| Chef, Puppet, Pulumi, AWS CDK | Se cubre la categoría con Ansible y Terraform |
| Terragrunt, Sentinel, HCP Terraform, Infracost | Valor para organizaciones grandes; fuera del alcance de 96 h |
| Kubernetes avanzado (CRDs, controladores y schedulers propios, operación del plano de control, multiclúster) | Nivel de operador de plataforma, no de curso introductorio |
| Ingeniería de datos de gran escala (Spark, Kafka, Flink, Airflow, feature stores) | El dataset del proyecto cabe en memoria; se menciona solo como contexto |
| Linux de bajo nivel (arranque, LVM, swap, análisis de paquetes) | Se cubre lo necesario para operar contenedores y VMs |

## 4. Matriz de correspondencia entre ambos documentos

Las 14 unidades del sílabo tienen correspondencia con al menos un roadmap, salvo cuatro contenidos académicos (cultura y ágil, asistentes de IA y MCP, DAST y gestión centralizada de vulnerabilidades) que el programa cubre con fuentes externas. A la inversa, los roadmaps exigen redes, YAML y fundamentos de ML que el sílabo no menciona; se enseñan como conocimientos de apoyo en la semana donde se necesitan.

### 4.1. Matriz

| Contenido (sílabo) | Etapa del roadmap | Actividad propuesta | Resultado esperado | Semana |
| --- | --- | --- | --- | --- |
| 6.1 Fundamentos y cultura DevOps | DevOps: introducción (implícita) | A-1.1 Diagnóstico DevOps de CrediScore con CALMS y métricas DORA | Documento de situación inicial y metas medibles | 1 |
| 6.2.4 Comandos, administración y permisos | Linux: navegación, archivos, permisos, procesos, servicios | L-01 Revisión de un servidor Linux | Informe reproducible del estado de una máquina | 1 |
| 6.2.5 Bash | Linux: programación shell; DevOps: terminal y scripting | L-01 y L-02 `healthcheck.sh` y `bootstrap.sh` | Scripts con `set -euo pipefail`, validados con ShellCheck | 1–2 |
| 6.2.1–6.2.3 Git, flujos, Conventional Commits | DevOps: control de versiones y hosting | L-02 Laboratorio de flujos Git | Historial limpio, ramas protegidas, commits validados | 2 |
| 6.3.3 Revisión de pares | DevOps: hosting (PRs) | A-1.3 Revisión con plantilla y CODEOWNERS | PRs con checklist y aprobación | 2–16 |
| 6.3.2 Pruebas unitarias | Docker: experiencia de desarrollo (tests) | L-03 Pruebas de la lógica de scoring | Cobertura ≥ 80 % del paquete `crediscore` | 3 |
| 6.3.1 y 6.3.4 Asistentes de IA, agentes y MCP | Sin correspondencia | A-1.4 Pruebas generadas con IA y revisadas; servidor MCP de GitHub | Registro de uso de IA y defectos detectados en la revisión | 3 |
| 6.7 CI con GitHub Actions | DevOps: CI/CD; Terraform: CI/CD; Kubernetes: CI/CD | L-04 Pipeline de integración continua | Workflow que bloquea PRs con lint, pruebas o cobertura fallidas | 4 |
| 6.10.2 Detección de secretos (adelantada) | DevOps: gestión de secretos | L-04 Gitleaks en pre-commit y CI | Ningún secreto llega al repositorio | 4 |
| 6.5.1–6.5.2 Contenedores y Dockerfile | Docker: introducción, tecnologías subyacentes, construcción de imágenes, seguridad | L-05 Dockerfile multi-etapa | Imagen sin root, menor de 250 MB | 5 |
| 6.5.3–6.5.4 Redes, Compose, Docker Hub | Docker: persistencia, ejecución, registries | L-06 Entorno con Compose y publicación en GHCR | `docker compose up` levanta API y base de datos sanas | 6 |
| 6.4.1–6.4.2 Cloud y AWS | Cloud: terminología, modelos, regiones, costos | A-2.4 Cuenta AWS segura con presupuesto | MFA, presupuesto con alerta, CLI configurado | 7 |
| 6.4.3–6.4.4 IAM, EC2, S3, Lambda, API Gateway, ECR, EKS | Cloud: cómputo, almacenamiento, serverless, IAM; DevOps: proveedores, serverless | L-07 Imagen en ECR, servicio en EC2, función Lambda | Despliegue manual documentado (línea base de "trabajo manual") | 7 |
| 6.6 Kubernetes | Kubernetes: instalación local, aplicaciones, servicios, configuración, recursos | L-08 CrediScore en kind | Deployment con sondas y límites, rollback demostrado | 8 |
| 6.9.1–6.9.2 IaC y Terraform | Terraform: introducción a despliegue y estado | L-09 Estado remoto en S3 y recursos base | `plan` sin cambios tras `apply` (idempotencia) | 9 |
| 6.9.2–6.9.4 Módulos, CloudFormation, Ansible | Terraform: módulos, CI/CD; DevOps: aprovisionamiento y configuración | L-10 Entorno EC2 con Terraform + Ansible; plantilla CloudFormation | Entorno creado y destruido con dos comandos; tabla comparativa | 10 |
| 6.10 *Shift-left*, SAST y SCA | Terraform: seguridad; Docker: seguridad de imágenes | L-11 Pipeline de seguridad estática | Reportes SARIF en la pestaña de seguridad; gates por severidad | 11 |
| 6.11.1–6.11.2 DAST, contenedores, IaC | Docker: seguridad; Terraform: Checkov y Trivy | L-12 Escaneo de imagen, IaC y DAST | Hallazgos críticos corregidos o aceptados con justificación | 12 |
| 6.12 Gestión centralizada de vulnerabilidades | Sin correspondencia | L-12 DefectDojo con importación y deduplicación | Dashboard con hallazgos priorizados | 12 |
| 6.8 Azure DevOps y GitLab; entornos controlados | DevOps: CI/CD (GitLab CI) | L-13 Pipeline equivalente en GitLab con *templates* | Comparativa basada en dos pipelines reales | 13 |
| 6.7.1 Entrega continua; despliegue | Kubernetes: patrones de despliegue, GitOps; DevOps: GitOps | L-13 GitOps con Argo CD y Kustomize | Un merge a `main` actualiza staging sin intervención manual | 13 |
| 6.11.3 Observabilidad | DevOps: monitoreo de infraestructura y aplicación, logs; Kubernetes: monitoreo | L-14 Prometheus, Grafana, Loki y alertas | Dashboard RED y alerta probada con fallo inducido | 14 |
| 6.13 y 6.14.1, 6.14.3 Ciclo de vida, MLflow, testing y reproducibilidad | MLOps: principios, experiment tracking y registro de modelos | L-15 MLflow y pruebas de modelo | Modelo registrado con alias `champion` y pruebas de calidad | 15 |
| 6.14.2, 6.14.4–6.14.5 Servicio, CI/CD de modelos, seguridad y monitoreo | MLOps: CI/CD, entrenamiento y serving, monitoreo | L-16 Pipeline de ML con gate de calidad y monitoreo de deriva | Reentrenamiento reproducible y métricas del modelo en Grafana | 16 |

### 4.2. Contenidos académicos que el roadmap no contempla

| Contenido | Cómo se cubre |
| --- | --- |
| 6.1 Cultura DevOps, relación con ágil y contraste con prácticas tradicionales | Lecturas de DORA y del modelo CALMS; actividad A-1.1 |
| 6.2.2–6.2.3 GitFlow, trunk-based y Conventional Commits | Fuentes de referencia del sílabo (trunkbaseddevelopment.com) y la especificación de Conventional Commits |
| 6.3.1 y 6.3.4 Asistentes de IA, agentes y MCP | Documentación del Model Context Protocol y del servidor MCP de GitHub; actividad A-1.4 |
| 6.8 Azure DevOps | Comparación documental (los roadmaps no lo listan entre las herramientas de CI/CD) |
| 6.11.1 DAST | OWASP ZAP con la guía DevSecOps de OWASP citada en el sílabo |
| 6.12 Gestión centralizada de vulnerabilidades | DefectDojo |

### 4.3. Actividades del roadmap que requieren conocimientos adicionales

| Actividad | Conocimiento de apoyo | Dónde se enseña |
| --- | --- | --- |
| Redes de Docker, Services de Kubernetes, VPC y grupos de seguridad | TCP/IP, puertos, DNS, HTTP/HTTPS, TLS, SSH | Semana 1 (mínimo operativo) y semana 6 |
| Pipelines, manifiestos, Compose | Sintaxis YAML | Semana 4 |
| Terraform y Ansible sobre EC2 | Pares de claves SSH, CIDR y subredes | Semana 7 y 9 |
| Componentes de MLOps | Fundamentos de ML: partición entrenamiento/prueba, métricas de clasificación, sobreajuste | Semana 3 (modelo base) y semana 15 |
| Proxy inverso y balanceo | Concepto de reverse proxy | Semana 8 (Services) y semana 13 (Gateway API, lectura) |

### 4.4. Redundancias detectadas

Docker aparece en cinco roadmaps; CI/CD en cinco; monitoreo en tres; IaC en tres. El programa enseña cada tema una sola vez, en el punto de la cadena de dependencias donde se necesita, y después lo reutiliza: el Dockerfile de la semana 5 es el mismo que escanea Trivy en la semana 12, que despliega Argo CD en la semana 13 y que sirve el modelo en la semana 16.

### 4.5. Dependencias técnicas que deben resolverse antes de avanzar

| Antes de... | ...debe existir | Por qué |
| --- | --- | --- |
| Integración continua (S4) | Repositorio con ramas protegidas (S2) y pruebas automatizadas (S3) | Sin pruebas, la CI solo comprueba que el código compila |
| Compose y registry (S6) | Dockerfile funcional (S5) | Compose y GHCR consumen la imagen |
| ECR, EC2 y Lambda (S7) | Imagen publicable (S6) y conceptos de red | Se despliega la imagen ya construida |
| Kubernetes (S8) | Imagen en un registry o cargada en kind; configuración por variables de entorno (S3) | Kubernetes inyecta la configuración desde ConfigMaps y Secrets |
| Terraform (S9) | Credenciales de AWS con mínimo privilegio y presupuesto (S7) | Evita que una mala configuración genere costos |
| Estado remoto (S9) | Bucket de estado creado por una configuración *bootstrap* aparte | El backend no puede crear su propio bucket |
| Escaneos DevSecOps (S11–S12) | Pipeline CI (S4), imagen (S5), IaC (S9–S10) y aplicación en ejecución para DAST (S6) | Cada escáner necesita su artefacto |
| DefectDojo (S12) | Reportes en formatos que DefectDojo importa (SARIF o JSON) | La importación depende del parser |
| GitOps (S13) | Manifiestos de Kubernetes versionados (S8) e imagen etiquetada por commit (S6) | Argo CD sincroniza lo que está en Git |
| Observabilidad (S14) | Endpoint `/metrics` y logs en JSON en la aplicación | Prometheus y Loki no pueden recolectar lo que la app no expone |
| CI/CD de modelos (S16) | Script de entrenamiento determinista (S3) y MLflow con registro (S15) | El pipeline promueve versiones registradas, no archivos sueltos |

## 5. Arquitectura general del programa de cuatro meses

El programa avanza en cuatro etapas que siguen la cadena de dependencias de la sección 4.5: primero el código se vuelve verificable, después portable, luego reproducible y seguro, y al final se entrega, se observa y se reentrena de forma automática. Cada etapa cierra con un hito del proyecto que es requisito de la siguiente.

| Mes | Nombre | Pregunta que responde | Semanas | Unidades del sílabo | Hito |
| --- | --- | --- | --- | --- | --- |
| 1 | Fundamentos: cultura, Linux, Git, pruebas e integración continua | ¿Cómo sé que un cambio no rompe nada? | 1–4 | 6.1, 6.2, 6.3, 6.7 (+ 6.10.2 adelantado) | P-M1: CI obligatoria en cada PR |
| 2 | Contenedores, nube y orquestación | ¿Cómo ejecuto lo mismo en cualquier entorno? | 5–8 | 6.5, 6.4, 6.6 | P-M2: aplicación en Kubernetes local con rollback |
| 3 | Infraestructura como código y DevSecOps | ¿Cómo recreo el entorno y sé que es seguro? | 9–12 | 6.9, 6.10, 6.11.1–6.11.2, 6.12 | P-M3: infraestructura reproducible y pipeline con gates de seguridad |
| 4 | Entrega continua, observabilidad y MLOps | ¿Cómo entrego, observo y mejoro el modelo sin pasos manuales? | 13–16 | 6.8, 6.7.1, 6.11.3, 6.13, 6.14 | P-M4: flujo DevOps + MLOps de extremo a extremo |

&#91;embedded content: etapas del programa · 4 meses, 4 hitos\]

No se avanza al mes siguiente sin cumplir el hito: cada uno produce el artefacto del que depende la etapa posterior (sección 4.5).

### 5.1. Cambios de orden respecto del sílabo y su justificación

| Cambio | Justificación técnica |
| --- | --- |
| GitHub Actions (6.7) pasa a la semana 4, antes de Docker y AWS. | La CI solo depende de Git y de pruebas. Tenerla desde el mes 1 da retroalimentación automática a todo el trabajo posterior. |
| AWS (6.4) va después de Docker (6.5). | El laboratorio de AWS publica la imagen en ECR y la ejecuta en EC2; sin imagen no hay nada que desplegar. |
| La detección de secretos (6.10.2) se adelanta a la semana 4. | Un secreto filtrado en el historial de Git es costoso de remediar; el control debe existir antes de crear credenciales de AWS en la semana 7. |
| Azure DevOps y GitLab (6.8) pasan a la semana 13, junto a la entrega continua. | 6.8.2 trata pipelines con *templates* y entornos controlados, que son conceptos de entrega. Compararlos tiene sentido cuando ya existe un pipeline completo que replicar. |
| Observabilidad (6.11.3) pasa a la semana 14. | Se separa de DevSecOps para dedicarle una semana entera y para que alimente el monitoreo del modelo en la semana 16. |

### 5.2. Stack tecnológico y justificación

| Capa | Elección | Versión mínima | Justificación |
| --- | --- | --- | --- |
| Lenguaje | Python | 3.12 | Lenguaje de FastAPI, scikit-learn y MLflow (tema 6.14) |
| Dependencias | uv con `uv.lock` | — | Entornos reproducibles con archivo de bloqueo; un solo comando para instalar |
| API | FastAPI + Uvicorn | — | Exigida por 6.14.2; documentación OpenAPI automática que sirve de objetivo para DAST |
| Persistencia | PostgreSQL (imagen oficial `postgres`) con SQLAlchemy 2 | 17 | Base de datos real en Compose y Kubernetes; SQLite solo en pruebas unitarias |
| Pruebas y calidad | pytest, pytest-cov, Ruff, pre-commit | — | Estándar de facto en Python; Ruff reemplaza a varios linters con una sola herramienta |
| ML | scikit-learn, pandas, joblib | — | Suficiente para un clasificador tabular; sin GPU |
| MLOps | MLflow | 3.1 | Exigido por 6.14.1; tracking y registro de modelos con alias |
| Control de versiones | Git + GitHub (repositorio público) | — | Los repositorios públicos tienen minutos ilimitados en runners estándar de GitHub Actions |
| CI/CD | GitHub Actions; GitLab CI como comparación | — | 6.7 y 6.8; GitLab Free incluye 400 minutos de cómputo al mes, suficientes para un pipeline de comparación |
| Contenedores | Docker Engine o Docker Desktop, Compose v2 | — | 6.5; Compose v2 usa `docker compose` (sin guion) |
| Registries | GHCR (principal), Amazon ECR (laboratorio AWS) | — | GHCR es gratuito para paquetes públicos y se autentica con `GITHUB_TOKEN` |
| Orquestación | Kubernetes con kind; Kustomize (incluido en kubectl) | 1.35 | Clúster local gratuito; Kustomize evita añadir otra herramienta para entornos |
| Exposición de servicios | `kubectl port-forward` y NodePort; Gateway API como lectura | — | Ingress NGINX se retiró en marzo de 2026 y Kubernetes recomienda Gateway API |
| GitOps | Argo CD | — | Interfaz visual que muestra el estado de sincronización; fácil de verificar |
| Nube | AWS | — | Exigida por 6.4 |
| IaC | Terraform con backend S3 y `use_lockfile = true` | 1.11 | El bloqueo con DynamoDB está obsoleto en el backend S3 |
| Configuración | Ansible | — | Exigido por 6.9.4; sin agente, solo SSH |
| Seguridad | Gitleaks, Semgrep, Bandit, pip-audit, Trivy, Checkov, OWASP ZAP | — | Libres; cubren secretos, SAST, SCA, contenedores, IaC y DAST; todos exportan formatos que DefectDojo importa |
| Gestión de vulnerabilidades | DefectDojo (Docker Compose) | — | Exigido por 6.12: importación, deduplicación y dashboards |
| Observabilidad | Prometheus, Grafana, Loki, Grafana Alloy | — | Exigidos por 6.11.3; Alloy reemplaza a Promtail, que llegó a fin de vida el 2 de marzo de 2026 |

### 5.3. Componentes retirados o con cambios recientes

| Componente | Situación | Qué hace el programa |
| --- | --- | --- |
| Ingress NGINX | [Retirado en marzo de 2026](https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/): sin parches de seguridad | No se instala; se usa port-forward y se estudia Gateway API |
| Promtail | [Fin de vida el 2 de marzo de 2026](https://grafana.com/docs/loki/latest/send-data/promtail/) | Se usa Grafana Alloy |
| Imágenes y charts gratuitos de Bitnami | [Movidos a `bitnamilegacy` sin actualizaciones desde 2025](https://www.docker.com/blog/broadcoms-new-bitnami-restrictions-migrate-easily-with-docker/) | Solo imágenes oficiales (`postgres`, `python`) |
| Bloqueo de estado con DynamoDB en Terraform | [Obsoleto](https://developer.hashicorp.com/terraform/language/backend/s3) | `use_lockfile = true` |
| AWS Free Tier de 12 meses | [Sustituido desde el 15 de julio de 2025](https://aws.amazon.com/about-aws/whats-new/2025/07/aws-free-tier-credits-month-free-plan): USD 100 de créditos al registrarse, hasta USD 100 más por actividades; el plan gratuito vence a los 6 meses o al agotar créditos | Laboratorios de AWS concentrados en las semanas 7, 9 y 10, con presupuesto y destrucción inmediata |
| Azure Pipelines gratuito | Las organizaciones nuevas [deben solicitar](https://learn.microsoft.com/azure/devops/pipelines/licensing/concurrent-jobs) el paralelismo gratuito y la respuesta tarda días | Azure DevOps se estudia por comparación documental; ejecutarlo es **\[Opcional\]** |
| trivy-action y setup-trivy | [Comprometidos el 19 de marzo de 2026](https://github.com/aquasecurity/trivy/security/advisories/GHSA-69fq-xp46-6x23): 76 de 77 etiquetas apuntaron a malware que robaba credenciales | Toda acción de terceros se fija por SHA de commit; este incidente es un caso de estudio en la semana 11 |

### 5.4. Entorno de trabajo

Requisitos de hardware: ver supuesto S-3. Con 8 GB de RAM, no ejecutar a la vez DefectDojo, el stack de observabilidad y el clúster kind; cada laboratorio indica qué apagar.

Instalación base en Ubuntu 24.04 o WSL2 (en macOS, usar Homebrew con los mismos nombres de paquete):

```bash
# Utilidades de sistema: git, make, jq (JSON en terminal) y shellcheck (linter de Bash)
sudo apt update && sudo apt install -y git make curl jq unzip shellcheck

# uv: gestor de Python y dependencias (instala también Python 3.12)
curl -LsSf https://astral.sh/uv/install.sh | sh
uv python install 3.12

# Docker: seguir la guía oficial "Install Docker Engine on Ubuntu" o instalar Docker Desktop.
# Luego permitir usar docker sin sudo y abrir una nueva sesión:
sudo usermod -aG docker "$USER"
```

kind, kubectl, Terraform, AWS CLI v2 y Ansible se instalan en la semana que los introduce, siguiendo su guía oficial. Así se evita instalar herramientas antes de entender para qué sirven.

Verificación del entorno: el script siguiente queda en el repositorio como `scripts/check_env.sh` y su salida se guarda como evidencia cada vez que se añade una herramienta.

```bash
#!/usr/bin/env bash
# Imprime la versión de cada herramienta del programa; marca las que faltan.
set -euo pipefail

tools=(git make jq shellcheck uv docker kind kubectl terraform aws ansible)
for t in "${tools[@]}"; do
  if command -v "$t" >/dev/null 2>&1; then
    case "$t" in
      kubectl) v=$(kubectl version --client 2>/dev/null | head -n1) ;;
      terraform) v=$(terraform version | head -n1) ;;
      *) v=$("$t" --version 2>&1 | head -n1) ;;
    esac
    printf '%-10s OK   %s\n' "$t" "$v"
  else
    printf '%-10s FALTA (se instala en la semana que lo introduce)\n' "$t"
  fi
done
docker compose version >/dev/null 2>&1 && echo "compose    OK   $(docker compose version)"
```

Ruta sin AWS: si no es posible abrir una cuenta, las semanas 7, 9 y 10 se hacen con el proveedor `kreuzwerker/docker` de Terraform contra Docker local y con Ansible sobre un contenedor con SSH. Los conceptos se mantienen; se pierde la práctica de IAM, ECR y EC2, que se reemplaza por la lectura guiada de la documentación de AWS.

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

## 7. Mes 2 — Contenedores, nube y orquestación

Al terminar el mes 2, CrediScore y su base de datos se levantan con un solo comando, la CI publica una imagen etiquetada por commit en GHCR, existe un despliegue manual documentado en AWS y la aplicación corre en Kubernetes local con sondas, límites de recursos y rollback demostrado. Ese es el hito P-M2, equivalente a la entrega parcial P1 del sílabo.

### 7.1. Identificación de la etapa

| Campo | Contenido |
| --- | --- |
| Objetivo general | Empaquetar la aplicación en contenedores, orquestar sus dependencias, conocer los servicios esenciales de AWS y desplegar en Kubernetes. |
| Justificación | El mes 1 garantiza que el código es correcto; el mes 2 garantiza que se ejecuta igual en la laptop, en el runner de CI, en una VM de AWS y en un clúster. Sin imagen inmutable no hay IaC, GitOps ni escaneo de contenedores. |
| Competencias | ABET-COM-02, RA2 (despliegue e integración), RA3 (comparar EKS, ECS, EC2 y Lambda para el caso) |
| Conocimientos previos | Hito P-M1 cumplido; Linux (procesos, señales, puertos, permisos); YAML |
| Horas | 24 |

Resultados de aprendizaje medibles:

1. **RA-M2.1** Explica con evidencia propia (comandos ejecutados) qué aíslan los namespaces, qué limitan los cgroups y por qué un contenedor no es una VM.
2. **RA-M2.2** Construye una imagen multi-etapa que se ejecuta sin root, pesa menos de 250 MB y declara un healthcheck.
3. **RA-M2.3** Orquesta API y base de datos con Compose usando redes, volúmenes y dependencias por estado de salud.
4. **RA-M2.4** Configura una cuenta de AWS con MFA, presupuesto y permisos acotados; publica en ECR, ejecuta en EC2 y expone una función Lambda por API Gateway.
5. **RA-M2.5** Despliega en Kubernetes con Deployment, StatefulSet, Service, ConfigMap y Secret; ejecuta una actualización progresiva y un rollback.

### 7.2. Contenidos de aprendizaje

#### Tema 2.1 — Fundamentos de contenedores (sílabo 6.5.1)

- **Importancia.** Un contenedor empaqueta la aplicación con sus dependencias exactas: elimina "en mi máquina funciona" y es la unidad que despliegan Kubernetes, ECS y los pipelines.
- **Conceptos.** Contenedor como proceso aislado del host; namespaces (PID, red, montaje, usuario) para aislar; cgroups para limitar CPU y memoria; sistemas de archivos por capas (*union filesystems*); imagen frente a contenedor; estándar OCI; comparación con máquinas virtuales (kernel compartido frente a kernel propio) y con *bare metal*.
- **Herramientas.** Docker Engine, `docker inspect`, `lsns`.
- **Aplicación.** Entender por qué el proceso principal del contenedor debe atender `SIGTERM` y por qué un límite de memoria provoca un `OOMKilled`.

#### Tema 2.2 — Dockerfile y construcción de imágenes (sílabo 6.5.2)

- **Importancia.** El Dockerfile es la receta reproducible del artefacto que se despliega; su calidad determina tamaño, velocidad de build y superficie de ataque.
- **Conceptos.** Instrucciones (`FROM`, `COPY`, `RUN`, `ENV`, `USER`, `EXPOSE`, `HEALTHCHECK`, `CMD`); caché por capas y orden de instrucciones; construcción multi-etapa; `.dockerignore`; usuario no root con UID numérico; imágenes base `slim` frente a `alpine` (musl y ruedas de Python); forma *exec* de `CMD` para recibir señales.
- **Herramientas.** Docker BuildKit, `docker history`, `docker image ls`.
- **Aplicación.** Imagen de CrediScore con el modelo incluido: cada imagen es una combinación trazable de código y modelo.

#### Tema 2.3 — Redes, volúmenes y Docker Compose (sílabo 6.5.3–6.5.4)

- **Importancia.** Las aplicaciones reales tienen dependencias (base de datos, MLflow, observabilidad); Compose las declara en un archivo versionado.
- **Conceptos.** Redes *bridge* definidas por el usuario y DNS interno por nombre de servicio; publicación de puertos; volúmenes nombrados frente a *bind mounts*; contenedor efímero; `depends_on` con `condition: service_healthy`; variables y archivo `.env`; perfiles de Compose.
- **Herramientas.** Docker Compose v2.
- **Aplicación.** `compose.yaml` con `api` y `db` (PostgreSQL), base del entorno local de todo el programa.

#### Tema 2.4 — Registries y etiquetado de imágenes (sílabo 6.5.4)

- **Importancia.** Una imagen solo es desplegable si está en un registry y su etiqueta identifica sin ambigüedad qué contiene.
- **Conceptos.** Docker Hub, GHCR y ECR; etiquetas mutables (`latest`, `main`) frente a inmutables (`sha-<commit>`, `v0.2.0`); *digest* `sha256:`; autenticación con `GITHUB_TOKEN`; límites de descarga de Docker Hub.
- **Herramientas.** GHCR, `docker/metadata-action`, `docker/build-push-action`.
- **Aplicación.** Política de etiquetado de CrediScore: `sha-<7 caracteres>` en cada fusión a `main` y `vX.Y.Z` en cada etiqueta Git. Nunca se despliega `latest`.

#### Tema 2.5 — Fundamentos de cloud computing (sílabo 6.4.1–6.4.2)

- **Importancia.** Elegir servicio en la nube es elegir qué responsabilidades se delegan al proveedor y a qué costo.
- **Conceptos.** IaaS, PaaS, SaaS y FaaS; nube pública, privada e híbrida; elasticidad frente a escalabilidad; disponibilidad, SLA, regiones y zonas de disponibilidad; modelo de responsabilidad compartida; modelos de precio y control de costos (presupuestos, alertas, etiquetas); *vendor lock-in*.
- **Herramientas.** Consola de AWS, AWS CLI v2, AWS Budgets.
- **Aplicación.** Justificar en un ADR por qué CrediScore usa contenedores sobre EC2 para el laboratorio y no EKS.

#### Tema 2.6 — Servicios esenciales de AWS y mínimo privilegio (sílabo 6.4.3–6.4.4)

- **Importancia.** IAM mal configurado es la causa más frecuente de incidentes en la nube; los demás servicios dependen de él.
- **Conceptos.** IAM: usuarios, grupos, roles, políticas (efecto, acción, recurso, condición) y perfiles de instancia; MFA; EC2: AMI, tipos de instancia, grupos de seguridad, pares de claves, datos de usuario; S3: buckets, bloqueo de acceso público, versionado; ECR: repositorios y escaneo al subir; Lambda y API Gateway: funciones por eventos y endpoints HTTP; EKS: plano de control administrado y su costo por hora.
- **Herramientas.** AWS CLI v2, consola, IAM Access Analyzer (lectura).
- **Aplicación.** Un despliegue manual completo que en el mes 3 se reemplaza por Terraform y Ansible.

#### Tema 2.7 — Kubernetes: arquitectura y objetos de carga (sílabo 6.6.1)

- **Importancia.** Kubernetes mantiene el estado deseado: si un Pod muere, lo reemplaza; si se pide una nueva versión, la despliega sin cortar el servicio.
- **Conceptos.** Plano de control (API server, etcd, scheduler, controladores) y nodos (kubelet, runtime); modelo declarativo y bucle de reconciliación; Pod, ReplicaSet, Deployment, StatefulSet, Job; Service (`ClusterIP`, `NodePort`, `LoadBalancer`) y DNS interno; namespaces; Gateway API como sucesor de Ingress.
- **Herramientas.** kind, kubectl.
- **Aplicación.** Dos réplicas de la API detrás de un Service y PostgreSQL como StatefulSet.

#### Tema 2.8 — Configuración y despliegue de aplicaciones (sílabo 6.6.2–6.6.3)

- **Importancia.** Separar configuración de imagen permite promover la misma imagen entre entornos.
- **Conceptos.** ConfigMaps y Secrets (y por qué un Secret solo está codificado en base64, no cifrado); sondas de *readiness* y *liveness*; *requests* y *limits*; `securityContext`; estrategia `RollingUpdate`; historial y `rollout undo`; terminación ordenada (`SIGTERM` y `terminationGracePeriodSeconds`); Kustomize.
- **Herramientas.** kubectl, Kustomize integrado.
- **Aplicación.** Manifiestos en `k8s/base/`, que Argo CD sincronizará en el mes 4.

### 7.3. Actividades de aprendizaje autodidacta

#### A-2.1 — Qué es realmente un contenedor (Experimentación · semana 5 · 1 h)

1. **Objetivo.** Observar namespaces y cgroups en acción (RA-M2.1).
2. **Problema.** Sin entender el aislamiento, los errores de memoria, permisos y señales parecen aleatorios.
3. **Conceptos.** Namespaces, cgroups, PID 1, OOM killer.
4. **Instrucciones.** (a) `docker run -d --name demo --memory 64m python:3.12-slim sleep 600`. (b) `docker exec demo ps -ef`: el proceso `sleep` es PID 1 dentro del contenedor. (c) En el host, `ps -ef | grep "sleep 600"`: el mismo proceso tiene otro PID. (d) `docker exec demo python -c "b = bytearray(200 * 1024 * 1024)"` y luego `echo $?`: el proceso termina con `Killed` y código 137 (128 + 9, el `SIGKILL` del OOM killer) por exceder 64 MB; `docker stats --no-stream demo` muestra el límite. (e) `docker rm -f demo`.
5. **Herramientas.** Docker.
6. **Recursos.** Documentación de Docker, sección *What is a container?*; roadmap Docker, nodo *Underlying Technologies*.
7. **Implementación.** Redactar `docs/notas/contenedores.md` explicando cada observación con el concepto correspondiente.
8. **Evidencias.** Salidas de los comandos (b), (c) y (d).
9. **Verificación.** La nota explica por qué el PID difiere y qué mecanismo detuvo la asignación de memoria.

#### A-2.2 — Persistencia de solicitudes con PostgreSQL (Implementación · semana 6 · 1,5 h)

1. **Objetivo.** Dar a CrediScore estado persistente para que Compose y Kubernetes tengan una dependencia real que orquestar.
2. **Problema.** La cooperativa necesita consultar qué decisión se tomó para cada solicitud y con qué versión del modelo.
3. **Conceptos.** ORM, sesión por petición, sonda de *readiness* que comprueba dependencias.
4. **Instrucciones.** `uv add sqlalchemy "psycopg[binary]"`. Añadir a `Settings` los campos `database_url: str = "sqlite:///./crediscore.db"` y `model_version: str = "dev"`. Crear `db.py` y `models.py` y ampliar `main.py` como se muestra abajo.
5. **Herramientas.** SQLAlchemy 2, psycopg 3.
6. **Recursos.** Tutorial unificado de SQLAlchemy 2.0; documentación de FastAPI sobre dependencias con `yield` y eventos *lifespan*.
7. **Implementación.**

`src/crediscore/db.py`:

```python
from sqlalchemy import create_engine
from sqlalchemy.orm import DeclarativeBase, sessionmaker

from crediscore.config import get_settings


class Base(DeclarativeBase):
    pass


engine = create_engine(get_settings().database_url, pool_pre_ping=True)
SessionLocal = sessionmaker(bind=engine, expire_on_commit=False)


def get_session():
    with SessionLocal() as session:   # una sesión por petición, siempre cerrada
        yield session
```

`src/crediscore/models.py`:

```python
from datetime import UTC, datetime

from sqlalchemy import JSON, DateTime, String
from sqlalchemy.orm import Mapped, mapped_column

from crediscore.db import Base


class Application(Base):
    __tablename__ = "applications"

    id: Mapped[int] = mapped_column(primary_key=True)
    payload: Mapped[dict] = mapped_column(JSON)
    prob_bad: Mapped[float]
    decision: Mapped[str] = mapped_column(String(16))
    model_version: Mapped[str] = mapped_column(String(64))
    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True), default=lambda: datetime.now(UTC))
```

Cambios en `src/crediscore/main.py` (se muestran solo las partes nuevas):

```python
from contextlib import asynccontextmanager

from fastapi import HTTPException
from sqlalchemy import text
from sqlalchemy.orm import Session

from crediscore.db import Base, engine, get_session
from crediscore.models import Application


@asynccontextmanager
async def lifespan(_app):
    Base.metadata.create_all(engine)   # suficiente para el curso; en producción, migraciones (Alembic)
    yield


app = FastAPI(title="CrediScore", version="0.2.0", lifespan=lifespan)


@app.get("/ready")
def ready(session: Session = Depends(get_session)) -> dict[str, str]:
    session.execute(text("SELECT 1"))  # si la base no responde, lanza error y devuelve 500
    return {"status": "ready"}


@app.post("/applications", status_code=201)
def create_application(data: ApplicationIn, s: Settings = Depends(get_settings),
                       model=Depends(get_model), session: Session = Depends(get_session)):
    result = predict(data, s, model)
    row = Application(payload=data.model_dump(), prob_bad=result.prob_bad,
                      decision=result.decision, model_version=s.model_version)
    session.add(row)
    session.commit()
    return {"id": row.id, **result.model_dump()}


@app.get("/applications/{app_id}")
def get_application(app_id: int, session: Session = Depends(get_session)):
    row = session.get(Application, app_id)
    if row is None:
        raise HTTPException(status_code=404, detail="solicitud no encontrada")
    return {"id": row.id, "decision": row.decision, "prob_bad": row.prob_bad,
            "model_version": row.model_version, "created_at": row.created_at}
```

Prueba con SQLite en memoria (`tests/unit/test_applications.py`): reemplazar `get_session` por una sesión sobre `create_engine("sqlite://", poolclass=StaticPool, connect_args={"check_same_thread": False})`, crear las tablas con `Base.metadata.create_all` y verificar que `POST /applications` devuelve 201 y que `GET` del id devuelto recupera la misma decisión; y que un id inexistente devuelve 404.

8. **Evidencias.** PR con el código y las pruebas nuevas en verde.
9. **Verificación.** Cobertura se mantiene ≥ 80 %; `/ready` devuelve 500 si se apaga la base (se comprobará en L-06).

#### A-2.3 — Cuenta de AWS segura y con presupuesto (Implementación · semana 7 · 1 h)

1. **Objetivo.** Crear un entorno de nube sin riesgo de costos inesperados ni credenciales expuestas (RA-M2.4).
2. **Problema.** Las cuentas nuevas sin MFA ni alertas son el origen típico de facturas por minería de criptomonedas tras una filtración de claves.
3. **Conceptos.** Usuario raíz, MFA, presupuestos, mínimo privilegio, restricción por región.
4. **Instrucciones.** (a) Crear la cuenta eligiendo el plan gratuito (*Free plan*). (b) Activar MFA en el usuario raíz y dejar de usarlo. (c) En *Billing → Budgets*, crear un presupuesto mensual de USD 5 con alertas por correo al 50 %, 80 % y 100 %. (d) En IAM, crear el grupo `crediscore-labs` con las políticas administradas `AmazonEC2FullAccess`, `AmazonS3FullAccess`, `AmazonEC2ContainerRegistryFullAccess`, `AWSLambda_FullAccess` y `AmazonAPIGatewayAdministrator`, y la política en línea de restricción de región de abajo. (e) Crear el usuario `crediscore-cli` en ese grupo, con MFA y una clave de acceso para la CLI. (f) `aws configure` con región `us-east-1`.
5. **Herramientas.** Consola de AWS, AWS CLI v2.
6. **Recursos.** Guía de usuario de IAM (*Security best practices in IAM*); página de AWS Free Tier.
7. **Implementación.** Política en línea que deniega cualquier acción fuera de `us-east-1`, salvo servicios globales:

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Sid": "SoloUsEast1",
    "Effect": "Deny",
    "NotAction": ["iam:*", "sts:*", "budgets:*", "ce:*", "support:*"],
    "Resource": "*",
    "Condition": {"StringNotEquals": {"aws:RequestedRegion": "us-east-1"}}
  }]
}
```

Por qué `us-east-1`: es la región con más servicios y precios más bajos; la latencia desde Perú no importa en un laboratorio. Por qué un usuario IAM y no IAM Identity Center: Identity Center es la práctica recomendada para personas en organizaciones, pero exige configurar AWS Organizations y las cuentas que forman parte de una organización no reciben los beneficios del plan gratuito. La clave se guarda solo en `~/.aws/credentials`, Gitleaks y *push protection* impiden que llegue a Git y se elimina al final del programa.

8. **Evidencias.** Captura del presupuesto y de MFA activo (sin mostrar números de cuenta completos); salida de `aws sts get-caller-identity` con el ARN parcialmente oculto.
9. **Verificación.** `aws ec2 describe-instances --region sa-east-1` devuelve `AccessDenied` (la restricción de región funciona).

#### A-2.4 — Elegir dónde ejecutar contenedores en AWS (Investigación · semana 7 · 0,5 h)

1. **Objetivo.** Comparar EC2, ECS con Fargate, EKS y Lambda para CrediScore (RA3).
2. **Problema.** Cada opción traslada responsabilidades y costos de forma distinta.
3. **Conceptos.** Responsabilidad compartida, costo fijo frente a costo por uso, arranque en frío.
4. **Instrucciones.** Leer la página de precios de EKS y la de Lambda; construir una tabla con: quién gestiona el sistema operativo, quién escala, costo mínimo mensual, tiempo de arranque y encaje con una API con modelo cargado en memoria.
5. **Herramientas.** Calculadora de precios de AWS.
6. **Recursos.** Páginas oficiales de precios de Amazon EKS, AWS Fargate y AWS Lambda.
7. **Implementación.** `docs/adr/0002-computo-en-aws.md`.
8. **Evidencias.** ADR fusionado.
9. **Verificación.** El ADR cita el costo por hora del plano de control de EKS tomado de la página oficial y explica por qué el clúster del curso es local.

#### A-2.5 — Ciclo de vida de un Pod y fallos típicos (Experimentación · semana 8 · 0,5 h)

1. **Objetivo.** Reconocer y diagnosticar los estados de error más comunes de Kubernetes.
2. **Problema.** `ImagePullBackOff`, `CrashLoopBackOff` y `Pending` aparecen en el primer despliegue de casi todo el mundo.
3. **Conceptos.** Fases del Pod, eventos, reinicios, *backoff*.
4. **Instrucciones.** Con el clúster del L-08: (a) cambiar la imagen a una etiqueta inexistente; (b) poner `CREDISCORE_MODEL_PATH` a una ruta falsa; (c) pedir `requests.memory: 64Gi`. En cada caso diagnosticar con la secuencia `kubectl get pods`, `kubectl describe pod <pod>`, `kubectl logs <pod> --previous`, `kubectl get events --sort-by=.lastTimestamp`, y revertir.
5. **Herramientas.** kubectl.
6. **Recursos.** Documentación de Kubernetes, *Debug Running Pods* y *Pod Lifecycle*.
7. **Implementación.** `docs/runbooks/k8s-diagnostico.md` con una fila por síntoma: causa, comando que la revela y solución.
8. **Evidencias.** El runbook.
9. **Verificación.** Los tres síntomas están documentados con la línea exacta de `describe` o `logs` que revela la causa.

### 7.4. Laboratorios técnicos

#### L-05 — Dockerfile multi-etapa, seguro y pequeño (semana 5 · 2,5 h)

- **Objetivo.** Construir la imagen de CrediScore y medir el efecto de cada buena práctica en tamaño, tiempo de build y seguridad.
- **Escenario técnico.** La API debe ejecutarse idéntica en cualquier máquina con Docker, sin root y con el modelo incluido.
- **Requisitos previos.** Temas 2.1 y 2.2; `make train` ejecutado (existe `models/model.joblib`).
- **Entorno.** Docker Engine o Docker Desktop con BuildKit (activo por defecto en versiones actuales).
- **Herramientas.** Docker, `docker history`, `uv`.

**Paso 1 — Versión ingenua, para comparar.** Crear `labs/l05/Dockerfile.naive`:

```dockerfile
FROM python:3.12
WORKDIR /app
COPY . .
RUN pip install uv && uv sync
CMD uv run uvicorn crediscore.main:app --host 0.0.0.0
```

```bash
docker build -f labs/l05/Dockerfile.naive -t crediscore:naive .
docker image ls crediscore:naive      # anotar el tamaño
```

Problemas a identificar: copia todo el contexto (incluido `.git` y `.venv`), invalida la caché de dependencias con cualquier cambio de código, se ejecuta como root, incluye compiladores y herramientas de desarrollo y usa la forma *shell* de `CMD`, por lo que `uvicorn` no recibe `SIGTERM` directamente.

**Paso 2 — `.dockerignore`.** Reduce el contexto que se envía al daemon y evita copiar secretos:

```text
.git
.venv
.env
__pycache__/
data/
reports/
tests/
docs/
labs/
*.db
```

**Paso 3 — `Dockerfile` definitivo en la raíz.**

```dockerfile
# syntax=docker/dockerfile:1

# ---------- Etapa 1: dependencias y paquete ----------
FROM python:3.12-slim AS builder
# Binario de uv copiado desde su imagen oficial (fijar la versión, no usar latest)
COPY --from=ghcr.io/astral-sh/uv:<versión> /uv /bin/uv
ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy UV_PYTHON_DOWNLOADS=0
WORKDIR /app
# 1) Solo los archivos de dependencias: esta capa se reutiliza mientras no cambien
COPY pyproject.toml uv.lock ./
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked --no-dev --no-install-project
# 2) El código: cambia a menudo, por eso va después
COPY src ./src
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --locked --no-dev --no-editable

# ---------- Etapa 2: imagen de ejecución ----------
FROM python:3.12-slim AS runtime
RUN groupadd --system --gid 10001 app \
 && useradd --system --uid 10001 --gid app --home-dir /app --shell /usr/sbin/nologin app
WORKDIR /app
COPY --from=builder --chown=10001:10001 /app/.venv /app/.venv
COPY --chown=10001:10001 models/ /app/models/
ENV PATH="/app/.venv/bin:$PATH" \
    PYTHONUNBUFFERED=1 \
    CREDISCORE_MODEL_PATH=/app/models/model.joblib \
    CREDISCORE_DATABASE_URL=sqlite:////tmp/crediscore.db
# Por defecto SQLite en /tmp (escribible por el usuario 10001); Compose y Kubernetes lo sustituyen por PostgreSQL
# UID numérico: Kubernetes puede verificar runAsNonRoot sin resolver nombres
USER 10001:10001
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=3s --start-period=15s --retries=3 \
  CMD ["python", "-c", "import urllib.request,sys; sys.exit(0 if urllib.request.urlopen('http://127.0.0.1:8000/health', timeout=2).status == 200 else 1)"]
# Forma exec: uvicorn es PID 1 y recibe SIGTERM para cerrar ordenadamente
CMD ["uvicorn", "crediscore.main:app", "--host", "0.0.0.0", "--port", "8000"]
```

Cómo funciona: la etapa `builder` instala dependencias en un entorno virtual; la etapa `runtime` copia solo ese entorno y el modelo, sin uv, sin cachés y sin herramientas de compilación. `--no-editable` instala el paquete dentro del entorno, así que la carpeta `src/` no se necesita en la imagen final. El healthcheck usa Python porque la imagen `slim` no trae `curl`.

**Paso 4 — Construir, ejecutar y comparar.**

```bash
docker build -t crediscore:dev .
docker image ls crediscore              # comparar tamaño con la versión ingenua
docker history crediscore:dev           # ver el peso de cada capa
docker run -d --name cs -p 8000:8000 crediscore:dev
sleep 20 && docker ps --filter name=cs  # columna STATUS: (healthy)
curl -s localhost:8000/health
docker exec cs id                       # uid=10001(app): no es root
time docker stop cs                     # debe tardar ~1 s, no 10 s (recibe SIGTERM)
docker rm cs
```

**Paso 5 — Efecto de la caché.** Cambiar un comentario en `main.py` y reconstruir con `time docker build -t crediscore:dev .`. La capa de dependencias debe aparecer como `CACHED` y el build tardar unos segundos.

- **Resultado esperado.** Imagen funcional, sin root, con estado `healthy`, menor de 250 MB y con builds incrementales rápidos.
- **Pruebas de validación.** `docker image inspect crediscore:dev --format '{{.Config.User}}'` devuelve `10001:10001`; `docker image ls` muestra menos de 250 MB; `docker stop` tarda menos de 3 s; el estado del contenedor pasa a `healthy`.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `COPY failed: ... models/: not found` | No se entrenó antes de construir | `make train` y reconstruir |
| `uv sync --locked` falla en el build | `uv.lock` desactualizado | `uv lock` y commitear |
| El contenedor queda `unhealthy` | La app no arrancó o escucha en `127.0.0.1` | `docker logs cs`; revisar `--host 0.0.0.0` en `CMD` |
| `docker stop` tarda 10 s | `CMD` en forma *shell*: la señal llega a `sh`, no a uvicorn | Usar la forma JSON (exec) |
| `permission denied` al escribir archivos | El usuario 10001 no es dueño del destino | Escribir solo en `/tmp` o en volúmenes; no dar permisos de root |

- **Evidencias.** Tabla en `docs/evidencias/semana-05/imagen.md` con tamaño y tiempo de build de la versión ingenua y la definitiva; salida de `docker history`.

#### L-06 — Entorno con Compose y publicación automática en GHCR (semana 6 · 2,5 h)

- **Objetivo.** Levantar la API con PostgreSQL con un solo comando y publicar desde CI una imagen probada y etiquetada por commit.
- **Escenario técnico.** Con persistencia (A-2.2), la API ya no arranca sola; además el equipo necesita una imagen oficial por versión.
- **Requisitos previos.** L-05; A-2.2 fusionada.
- **Entorno.** Docker Compose v2; GitHub Actions.
- **Herramientas.** Docker Compose, GHCR, `docker/metadata-action`, `docker/build-push-action`.

**Paso 1 — `compose.yaml` en la raíz.**

```yaml
# El atributo "version" ya no se usa en Compose v2.
services:
  api:
    build: .
    image: crediscore:dev
    ports:
      - "8000:8000"
    environment:
      CREDISCORE_DATABASE_URL: "postgresql+psycopg://crediscore:${POSTGRES_PASSWORD:?Define POSTGRES_PASSWORD en .env}@db:5432/crediscore"
      CREDISCORE_MODEL_VERSION: "dev-local"
    depends_on:
      db:
        condition: service_healthy   # espera a que PostgreSQL acepte conexiones
    restart: unless-stopped

  db:
    image: postgres:17               # imagen oficial; la 18 cambió la ruta de datos
    environment:
      POSTGRES_USER: crediscore
      POSTGRES_PASSWORD: ${POSTGRES_PASSWORD:?Define POSTGRES_PASSWORD en .env}
      POSTGRES_DB: crediscore
    volumes:
      - pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U crediscore -d crediscore"]
      interval: 5s
      timeout: 3s
      retries: 10

volumes:
  pgdata:
```

Cómo funciona: Compose crea una red privada donde `api` resuelve el nombre `db` por DNS. El puerto de PostgreSQL no se publica al host: solo la API lo necesita. La sintaxis `${VAR:?mensaje}` hace fallar el arranque si falta la contraseña, en lugar de arrancar con un valor vacío.

**Paso 2 — Secretos locales fuera de Git.**

```bash
printf 'POSTGRES_PASSWORD=%s\n' "$(openssl rand -hex 16)" > .env   # .env ya está en .gitignore
printf 'POSTGRES_PASSWORD=cambia-esto\n' > .env.example            # este sí se versiona
```

**Paso 3 — Ejecutar y verificar.**

```bash
docker compose up -d --build
docker compose ps                       # ambos servicios "healthy" o "running"
curl -s localhost:8000/ready            # {"status":"ready"}
curl -s -X POST localhost:8000/applications -H 'Content-Type: application/json' \
  -d @docs/ejemplos/solicitud.json      # crear este archivo con el JSON de la semana 3
curl -s localhost:8000/applications/1 | jq
docker compose stop db && curl -s -o /dev/null -w '%{http_code}\n' localhost:8000/ready   # 500
docker compose start db
docker compose down && docker compose up -d   # los datos sobreviven: están en el volumen
curl -s localhost:8000/applications/1 | jq .decision
docker network ls && docker volume ls   # observar la red y el volumen que creó Compose
```

**Paso 4 — Workflow de imagen `.github/workflows/image.yml`.** Se ejecuta en cada fusión a `main` y en cada etiqueta `v*`. Entrena el modelo, construye la imagen, la prueba con una solicitud real y solo entonces la publica.

```yaml
name: image

on:
  push:
    branches: [main]
    tags: ["v*"]

permissions:
  contents: read
  packages: write          # necesario para publicar en GHCR

jobs:
  build-test-push:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - uses: astral-sh/setup-uv@<SHA>
        with: { enable-cache: true }
      - name: Entrenar modelo
        run: uv sync --locked && uv run python -m crediscore.ml.train

      - uses: docker/setup-buildx-action@<SHA>
      - uses: docker/login-action@<SHA>
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}
      - id: meta
        uses: docker/metadata-action@<SHA>
        with:
          images: ghcr.io/${{ github.repository }}
          tags: |
            type=sha,prefix=sha-
            type=semver,pattern={{version}}

      - name: Construir para prueba
        uses: docker/build-push-action@<SHA>
        with:
          context: .
          load: true                    # deja la imagen en el runner
          tags: crediscore:ci
          cache-from: type=gha
          cache-to: type=gha,mode=max
      - name: Prueba de humo
        run: |
          docker run -d --name cs -p 8000:8000 crediscore:ci
          for i in $(seq 1 20); do curl -fs localhost:8000/health && break; sleep 1; done
          curl -fs -X POST localhost:8000/predict -H 'Content-Type: application/json' \
            -d @docs/ejemplos/solicitud.json

      - name: Publicar
        uses: docker/build-push-action@<SHA>
        with:
          context: .
          push: true
          tags: ${{ steps.meta.outputs.tags }}
          labels: ${{ steps.meta.outputs.labels }}
          cache-from: type=gha          # reutiliza las capas: no reconstruye
```

La prueba de humo usa `/predict` y no `/applications` porque la imagen arranca con SQLite por defecto: verifica el artefacto, no la base de datos. Tras la primera publicación, en *Packages* de GitHub, cambiar la visibilidad del paquete a pública para que kind pueda descargarlo sin credenciales.

- **Resultado esperado.** Entorno local completo con un comando; imagen `ghcr.io/<usuario>/crediscore:sha-xxxxxxx` publicada tras cada fusión.
- **Pruebas de validación.** Los datos sobreviven a `docker compose down`; `/ready` devuelve 500 con la base detenida y 200 al reanudarla; `docker pull ghcr.io/<usuario>/crediscore:sha-<commit>` funciona desde otra máquina o tras borrar la imagen local.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `required variable POSTGRES_PASSWORD is missing` | Falta `.env` | Paso 2 |
| La API reinicia en bucle | Arrancó antes que la base o la URL es incorrecta | Revisar `depends_on` con `service_healthy` y `docker compose logs api` |
| `port is already allocated` | Otro proceso usa el 8000 | \`sudo ss -tlpn |
| `denied: installation not allowed to Create organization package` | Falta `packages: write` | Añadirlo en `permissions` |
| La contraseña cambiada no surte efecto | PostgreSQL solo la lee al inicializar el volumen | `docker compose down -v` (borra datos) y volver a levantar |

- **Evidencias.** Salida de `docker compose ps`; secuencia de códigos de `/ready`; enlace a la ejecución del workflow y al paquete en GHCR.

#### L-07 — AWS a mano: ECR, EC2, S3, Lambda y API Gateway (semana 7 · 3 h)

- **Objetivo.** Desplegar CrediScore en AWS sin automatización, para conocer cada servicio y medir el costo del trabajo manual que el mes 3 eliminará.
- **Escenario técnico.** La cooperativa quiere una demo accesible por Internet durante una tarde.
- **Requisitos previos.** A-2.3 completa (cuenta, presupuesto, usuario `crediscore-cli`); imagen del L-05.
- **Entorno.** AWS CLI v2 en la laptop; región `us-east-1`.
- **Herramientas.** AWS CLI, consola de AWS, Docker, SSH.

Regla del laboratorio: anotar en `docs/runbooks/despliegue-manual-aws.md` cada paso, el tiempo que tomó y lo que podría salir mal. Ese registro es la línea base de "trabajo manual" (*toil*) que se compara con Terraform en la semana 10.

**Paso 1 — Permiso acotado para crear roles del proyecto.** EC2 y Lambda necesitan roles IAM. En lugar de dar `IAMFullAccess`, añadir al grupo `crediscore-labs` una política que solo permite gestionar roles cuyo nombre empiece por `crediscore-`:

```json
{
  "Version": "2012-10-17",
  "Statement": [{
    "Sid": "RolesDelProyecto",
    "Effect": "Allow",
    "Action": [
      "iam:CreateRole", "iam:DeleteRole", "iam:GetRole", "iam:TagRole",
      "iam:AttachRolePolicy", "iam:DetachRolePolicy", "iam:ListAttachedRolePolicies",
      "iam:ListRolePolicies", "iam:ListInstanceProfilesForRole", "iam:PassRole",
      "iam:CreateInstanceProfile", "iam:DeleteInstanceProfile", "iam:GetInstanceProfile",
      "iam:AddRoleToInstanceProfile", "iam:RemoveRoleFromInstanceProfile", "iam:TagInstanceProfile"
    ],
    "Resource": [
      "arn:aws:iam::*:role/crediscore-*",
      "arn:aws:iam::*:instance-profile/crediscore-*"
    ]
  }]
}
```

**Paso 2 — Publicar la imagen en ECR.**

```bash
export AWS_REGION=us-east-1
ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
REGISTRY="$ACCOUNT.dkr.ecr.$AWS_REGION.amazonaws.com"
TAG="sha-$(git rev-parse --short HEAD)"

# Etiquetas inmutables: un tag publicado no puede sobrescribirse
aws ecr create-repository --repository-name crediscore \
  --image-tag-mutability IMMUTABLE --image-scanning-configuration scanOnPush=true

aws ecr get-login-password | docker login --username AWS --password-stdin "$REGISTRY"
# En Mac con Apple Silicon, construir para la arquitectura de la VM:
docker build --platform linux/amd64 -t "$REGISTRY/crediscore:$TAG" .
docker push "$REGISTRY/crediscore:$TAG"

# Resultado del escaneo básico de ECR (puede tardar un minuto)
aws ecr describe-image-scan-findings --repository-name crediscore \
  --image-id imageTag="$TAG" --query 'imageScanFindings.findingSeverityCounts'
```

**Paso 3 — Ejecutar en EC2, por consola (a propósito).**

1. Crear el rol `crediscore-ec2` para el servicio EC2 con la política `AmazonEC2ContainerRegistryReadOnly` (la VM descargará la imagen sin claves guardadas).
2. Crear un par de claves `crediscore` y guardar el `.pem` con `chmod 400`.
3. Lanzar una instancia Amazon Linux 2023 de un tipo marcado como *Free tier eligible*, con el perfil `crediscore-ec2`, un grupo de seguridad que permita el puerto 22 y el 8000 solo desde *My IP*, y estos datos de usuario:

```bash
#!/bin/bash
# Se ejecuta una vez, como root, en el primer arranque
dnf install -y docker
systemctl enable --now docker
usermod -aG docker ec2-user
```

4. Conectarse y desplegar:

```bash
ssh -i crediscore.pem ec2-user@<IP-pública>
# Dentro de la VM (AWS CLI viene instalado y usa el rol de la instancia):
REGISTRY=<cuenta>.dkr.ecr.us-east-1.amazonaws.com
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin "$REGISTRY"
docker run -d --name crediscore -p 8000:8000 --restart unless-stopped "$REGISTRY/crediscore:<TAG>"
exit
curl -s http://<IP-pública>:8000/health     # desde la laptop
```

**Paso 4 — S3 como almacén de artefactos.**

```bash
BUCKET="crediscore-labs-$ACCOUNT"            # los nombres de bucket son globales
aws s3api create-bucket --bucket "$BUCKET"   # en us-east-1 no se indica LocationConstraint
aws s3api put-public-access-block --bucket "$BUCKET" --public-access-block-configuration \
  BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
aws s3api put-bucket-versioning --bucket "$BUCKET" --versioning-configuration Status=Enabled
aws s3 cp models/metrics.json "s3://$BUCKET/modelos/$TAG/metrics.json"
```

**Paso 5 — Una función serverless expuesta por HTTP.** `labs/l07/lambda_function.py` devuelve la política vigente:

```python
import json
import os


def lambda_handler(event, context):
    body = {"servicio": "crediscore-politica",
            "aprobar_bajo": float(os.environ.get("APPROVE_BELOW", "0.30"))}
    return {"statusCode": 200, "headers": {"Content-Type": "application/json"},
            "body": json.dumps(body)}
```

```bash
aws iam create-role --role-name crediscore-lambda --assume-role-policy-document \
  '{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Principal":{"Service":"lambda.amazonaws.com"},"Action":"sts:AssumeRole"}]}'
aws iam attach-role-policy --role-name crediscore-lambda \
  --policy-arn arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole
sleep 10                                       # el rol tarda unos segundos en propagarse
cd labs/l07 && zip fn.zip lambda_function.py
aws lambda create-function --function-name crediscore-politica --runtime python3.12 \
  --handler lambda_function.lambda_handler --zip-file fileb://fn.zip \
  --role "arn:aws:iam::$ACCOUNT:role/crediscore-lambda"

# "Quick create": API HTTP con ruta y etapa por defecto apuntando a la función
API_ID=$(aws apigatewayv2 create-api --name crediscore-politica --protocol-type HTTP \
  --target "arn:aws:lambda:$AWS_REGION:$ACCOUNT:function:crediscore-politica" \
  --query ApiId --output text)
aws lambda add-permission --function-name crediscore-politica --statement-id apigw \
  --action lambda:InvokeFunction --principal apigateway.amazonaws.com \
  --source-arn "arn:aws:execute-api:$AWS_REGION:$ACCOUNT:$API_ID/*"
curl -s "https://$API_ID.execute-api.$AWS_REGION.amazonaws.com/"
```

**Paso 6 — Limpieza obligatoria y verificación.**

```bash
aws apigatewayv2 delete-api --api-id "$API_ID"
aws lambda delete-function --function-name crediscore-politica
# Terminar la instancia desde la consola y borrar su grupo de seguridad y el par de claves
aws ecr delete-repository --repository-name crediscore --force
aws s3 rm "s3://$BUCKET" --recursive && aws s3api delete-bucket --bucket "$BUCKET"
# (con versionado activo, borrar también las versiones desde la consola si delete-bucket falla)

# Verificación: todas deben devolver listas vacías
aws ec2 describe-instances --filters Name=instance-state-name,Values=running,pending \
  --query 'Reservations[].Instances[].InstanceId'
aws lambda list-functions --query 'Functions[].FunctionName'
aws apigatewayv2 get-apis --query 'Items[].Name'
```

Los roles `crediscore-ec2` y `crediscore-lambda` pueden conservarse (no generan costo) o borrarse; en la semana 10 Terraform creará los suyos.

- **Resultado esperado.** API accesible por la IP pública de la VM, función Lambda accesible por HTTPS y un runbook con pasos y tiempos. Costo aproximado: unos céntimos de los créditos, si se limpia el mismo día (la IPv4 pública y la instancia se cobran por hora).
- **Pruebas de validación.** `curl` a `/health` en la VM devuelve `{"status":"ok"}`; `curl` a la API HTTP devuelve el JSON de política; tras la limpieza, las tres consultas del paso 6 devuelven `[]`.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `exec format error` en la VM | Imagen ARM (Apple Silicon) en VM x86 | Construir con `--platform linux/amd64` |
| `no basic auth credentials` al hacer pull en EC2 | Falta el perfil de instancia o el login a ECR | Adjuntar `crediscore-ec2` y repetir `get-login-password` |
| `curl` desde la laptop no responde | Grupo de seguridad sin el puerto 8000 o IP cambiada | Revisar reglas de entrada; actualizar *My IP* |
| `The role defined for the function cannot be assumed by Lambda` | El rol aún no se propagó | Esperar 10 a 20 s y repetir |
| `AccessDenied` en `iam:PassRole` | El rol no empieza por `crediscore-` | Respetar el prefijo de nombres |

- **Evidencias.** Runbook con tiempos; salidas de `curl` (VM y Lambda); conteo de severidades del escaneo de ECR; salida vacía de las verificaciones de limpieza.

#### L-08 — CrediScore en Kubernetes con kind (semana 8 · 3 h)

- **Objetivo.** Desplegar API y base de datos en Kubernetes con configuración externa, sondas, límites y seguridad del Pod; ejecutar actualización progresiva y rollback.
- **Escenario técnico.** La cooperativa necesita que la API siga respondiendo si un proceso muere y que una versión defectuosa pueda revertirse en segundos.
- **Requisitos previos.** Temas 2.7 y 2.8; imagen pública en GHCR (L-06).
- **Entorno.** kind y kubectl instalados con sus guías oficiales. Con 8 GB de RAM, cerrar Compose (`docker compose down`) antes de empezar.
- **Herramientas.** kind, kubectl, Kustomize integrado.

**Paso 1 — Crear el clúster con un puerto mapeado al host.** `k8s/kind-config.yaml`:

```yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
name: crediscore
nodes:
  - role: control-plane
    extraPortMappings:
      - containerPort: 30080   # NodePort del Service de la API
        hostPort: 8080         # accesible como localhost:8080
```

```bash
kind create cluster --config k8s/kind-config.yaml
kubectl cluster-info --context kind-crediscore
kubectl get nodes -o wide                   # un nodo en estado Ready
```

**Paso 2 — Manifiestos base.** Estructura `k8s/base/`: `namespace.yaml`, `configmap.yaml`, `postgres.yaml`, `api.yaml`, `kustomization.yaml`.

`k8s/base/namespace.yaml` y `k8s/base/configmap.yaml`:

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: crediscore
---
apiVersion: v1
kind: ConfigMap
metadata:
  name: crediscore-config
data:                          # configuración no sensible: se versiona en Git
  CREDISCORE_APPROVE_BELOW: "0.30"
  CREDISCORE_REJECT_ABOVE: "0.60"
  CREDISCORE_MODEL_VERSION: "k8s-local"
```

`k8s/base/postgres.yaml`:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: crediscore-db
spec:
  clusterIP: None              # headless: DNS estable para el StatefulSet
  selector: { app: crediscore-db }
  ports: [{ port: 5432 }]
---
apiVersion: apps/v1
kind: StatefulSet
metadata:
  name: crediscore-db
spec:
  serviceName: crediscore-db
  replicas: 1
  selector: { matchLabels: { app: crediscore-db } }
  template:
    metadata: { labels: { app: crediscore-db } }
    spec:
      containers:
        - name: postgres
          image: postgres:17
          env:
            - { name: POSTGRES_USER, value: crediscore }
            - { name: POSTGRES_DB, value: crediscore }
            - { name: PGDATA, value: /var/lib/postgresql/data/pgdata }   # evita el lost+found del volumen
            - name: POSTGRES_PASSWORD
              valueFrom: { secretKeyRef: { name: crediscore-db, key: POSTGRES_PASSWORD } }
          ports: [{ containerPort: 5432 }]
          readinessProbe:
            exec: { command: ["pg_isready", "-U", "crediscore"] }
            periodSeconds: 5
          resources:
            requests: { cpu: 100m, memory: 256Mi }
            limits: { memory: 512Mi }
          volumeMounts: [{ name: data, mountPath: /var/lib/postgresql/data }]
  volumeClaimTemplates:        # un volumen persistente por réplica
    - metadata: { name: data }
      spec:
        accessModes: [ReadWriteOnce]
        resources: { requests: { storage: 1Gi } }
```

`k8s/base/api.yaml`:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: crediscore-api
  labels: { app: crediscore-api }
spec:
  replicas: 2
  revisionHistoryLimit: 5
  selector: { matchLabels: { app: crediscore-api } }
  strategy:
    type: RollingUpdate
    rollingUpdate: { maxUnavailable: 0, maxSurge: 1 }   # nunca menos de 2 Pods listos
  template:
    metadata: { labels: { app: crediscore-api } }
    spec:
      terminationGracePeriodSeconds: 20
      securityContext:
        runAsNonRoot: true
        seccompProfile: { type: RuntimeDefault }
      containers:
        - name: api
          image: crediscore            # Kustomize lo reemplaza por la imagen y etiqueta reales
          ports: [{ name: http, containerPort: 8000 }]
          envFrom:
            - configMapRef: { name: crediscore-config }
          env:
            - name: POSTGRES_PASSWORD
              valueFrom: { secretKeyRef: { name: crediscore-db, key: POSTGRES_PASSWORD } }
            - name: CREDISCORE_DATABASE_URL   # $(VAR) usa una variable definida antes en la lista
              value: postgresql+psycopg://crediscore:$(POSTGRES_PASSWORD)@crediscore-db:5432/crediscore
          readinessProbe:              # ¿puede recibir tráfico? (incluye la base de datos)
            httpGet: { path: /ready, port: http }
            periodSeconds: 5
          livenessProbe:               # ¿el proceso sigue vivo? (no depende de la base)
            httpGet: { path: /health, port: http }
            initialDelaySeconds: 10
            periodSeconds: 10
          resources:
            requests: { cpu: 100m, memory: 256Mi }
            limits: { memory: 512Mi }
          securityContext:
            allowPrivilegeEscalation: false
            readOnlyRootFilesystem: true
            capabilities: { drop: ["ALL"] }
          volumeMounts: [{ name: tmp, mountPath: /tmp }]
      volumes:
        - { name: tmp, emptyDir: {} }
---
apiVersion: v1
kind: Service
metadata:
  name: crediscore-api
spec:
  type: NodePort
  selector: { app: crediscore-api }
  ports: [{ port: 80, targetPort: http, nodePort: 30080 }]
```

`k8s/base/kustomization.yaml`:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: crediscore
resources: [namespace.yaml, configmap.yaml, postgres.yaml, api.yaml]
images:
  - name: crediscore
    newName: ghcr.io/<usuario>/crediscore
    newTag: sha-<commit>         # único lugar donde cambia la versión desplegada
```

Por qué la liveness no consulta la base: si la base cae y la liveness fallara, Kubernetes reiniciaría en bucle Pods sanos sin resolver nada. La readiness sí la consulta: el Pod deja de recibir tráfico hasta que la base vuelva.

**Paso 3 — El Secret se crea fuera de Git.**

```bash
kubectl create namespace crediscore
kubectl -n crediscore create secret generic crediscore-db \
  --from-literal=POSTGRES_PASSWORD="$(openssl rand -hex 16)"
# Un Secret de Kubernetes solo está en base64: compruébalo y nunca lo commitees
kubectl -n crediscore get secret crediscore-db -o jsonpath='{.data.POSTGRES_PASSWORD}' | base64 -d; echo
```

**Paso 4 — Desplegar y verificar.**

```bash
kubectl kustomize k8s/base | less          # ver el YAML final que se aplicará
kubectl apply -k k8s/base
kubectl -n crediscore get pods -w          # esperar 2 Pods api y 1 db en Ready (Ctrl+C)
curl -s localhost:8080/ready
curl -s -X POST localhost:8080/applications -H 'Content-Type: application/json' \
  -d @docs/ejemplos/solicitud.json
```

**Paso 5 — Autorreparación y persistencia.**

```bash
kubectl -n crediscore delete pod -l app=crediscore-api --wait=false
kubectl -n crediscore get pods -w          # el Deployment crea Pods nuevos
kubectl -n crediscore delete pod crediscore-db-0
kubectl -n crediscore get pvc              # el volumen sigue Bound
curl -s localhost:8080/applications/1 | jq .decision   # el dato sobrevivió
```

**Paso 6 — Actualización progresiva y rollback.** Publicar una versión nueva (cualquier cambio fusionado genera `sha-<nuevo>`), editar `newTag` en `kustomization.yaml` y aplicar:

```bash
kubectl apply -k k8s/base
kubectl -n crediscore annotate deployment/crediscore-api \
  kubernetes.io/change-cause="imagen sha-<nuevo>" --overwrite
kubectl -n crediscore rollout status deployment/crediscore-api
kubectl -n crediscore rollout history deployment/crediscore-api
# Simular una versión defectuosa: etiqueta inexistente
kubectl -n crediscore set image deployment/crediscore-api api=ghcr.io/<usuario>/crediscore:no-existe
kubectl -n crediscore get pods             # el Pod nuevo queda en ImagePullBackOff;
                                           # los 2 anteriores siguen sirviendo (maxUnavailable: 0)
kubectl -n crediscore rollout undo deployment/crediscore-api
kubectl -n crediscore rollout status deployment/crediscore-api
```

- **Resultado esperado.** API con 2 réplicas que sobrevive a la eliminación de Pods, datos persistentes y rollback sin pérdida de servicio.
- **Pruebas de validación.** Durante el paso 6, un bucle `while true; do curl -s -o /dev/null -w '%{http_code} ' localhost:8080/health; sleep 0.5; done` no muestra códigos distintos de 200; tras `rollout undo` la imagen vuelve a la anterior (`kubectl -n crediscore get deploy crediscore-api -o jsonpath='{..image}'`).

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `container has runAsNonRoot and image has non-numeric user` | La imagen declara `USER app` | Usar UID numérico (`USER 10001:10001`), como en L-05 |
| `ImagePullBackOff` | Paquete privado en GHCR o etiqueta inexistente | Hacer público el paquete o `kind load docker-image <imagen> --name crediscore` |
| `CrashLoopBackOff` en la API | URL de base incorrecta o modelo ausente | `kubectl logs <pod> --previous` |
| PVC en `Pending` | Sin clase de almacenamiento por defecto | kind trae `standard`; verificar con `kubectl get storageclass` |
| `localhost:8080` no responde | El clúster se creó sin `extraPortMappings` | Borrar y recrear el clúster con el archivo de configuración |
| `OOMKilled` en la API | Límite de memoria bajo para el modelo | Subir `limits.memory` y documentar el consumo real (`kubectl top` requiere metrics-server) |

- **Evidencias.** Salida de `kubectl get all -n crediscore`; historial de rollout; salida del bucle de `curl` durante el rollback; runbook A-2.5.

### 7.5. Proyecto incremental — CrediScore v0.2 (hito P-M2)

| Campo | Contenido |
| --- | --- |
| Ampliación respecto de v0.1 | Persistencia en PostgreSQL (`/applications`, `/ready`), imagen de contenedor, entorno Compose, publicación automática en GHCR, manifiestos de Kubernetes, despliegue manual documentado en AWS. |
| Arquitectura | Desarrollo: Compose con `api` + `db`. Integración: el workflow `image` entrena, construye, prueba y publica. Ejecución: kind con Deployment de 2 réplicas, StatefulSet de PostgreSQL con volumen persistente, ConfigMap y Secret. Nube: demo manual en EC2 desde ECR. |
| Prácticas DevOps nuevas | Artefacto inmutable etiquetado por commit; configuración separada de la imagen; prueba de humo antes de publicar; despliegue declarativo; rollback; registro del trabajo manual como deuda a automatizar. |
| Decisiones registradas | ADR-0002 (cómputo en AWS); ADR-0003 (política de etiquetado de imágenes: `sha-*` y `vX.Y.Z`, nunca `latest`). |

**Actividades de implementación por semana.**

| Semana | Avance |
| --- | --- |
| 5 | `Dockerfile`, `.dockerignore`, nota A-2.1 |
| 6 | Persistencia (A-2.2), `compose.yaml`, `.env.example`, workflow `image.yml`, ADR-0003 |
| 7 | Cuenta AWS segura (A-2.3), ADR-0002, runbook del despliegue manual |
| 8 | `k8s/kind-config.yaml`, `k8s/base/`, runbook de diagnóstico, etiqueta `v0.2.0` |

**Estructura añadida al repositorio.**

```text
crediscore/
├── .github/workflows/image.yml
├── Dockerfile
├── .dockerignore
├── compose.yaml
├── .env.example
├── src/crediscore/{db.py, models.py}
├── tests/unit/test_applications.py
├── k8s/
│   ├── kind-config.yaml
│   └── base/{namespace,configmap,postgres,api,kustomization}.yaml
├── labs/l05/, labs/l07/
└── docs/
    ├── adr/0002-computo-en-aws.md, adr/0003-etiquetado-de-imagenes.md
    ├── ejemplos/solicitud.json
    ├── notas/contenedores.md
    └── runbooks/{despliegue-manual-aws.md, k8s-diagnostico.md}
```

**Entregables y criterios de aceptación del hito P-M2.**

- [ ] La etiqueta `v0.2.0` generó la imagen `ghcr.io/<usuario>/crediscore:0.2.0` y la CI sigue en verde.
- [ ] En un clon limpio, `cp .env.example .env && docker compose up -d` deja la API respondiendo `/ready` con 200 en menos de 2 minutos.
- [ ] La imagen se ejecuta como UID 10001, pesa menos de 250 MB y reporta estado `healthy`.
- [ ] `kubectl apply -k k8s/base` sobre un clúster kind nuevo (más el Secret) deja 3 Pods en `Ready`.
- [ ] Un rollback con `kubectl rollout undo` no produce respuestas distintas de 200 en `/health`.
- [ ] El runbook manual de AWS registra pasos y tiempos, y las verificaciones de limpieza devuelven listas vacías.
- [ ] Ningún secreto (contraseñas, claves de AWS) aparece en el repositorio según Gitleaks.

### 7.6. Evaluación y validación del mes 2

**Preguntas de comprensión conceptual** (`docs/autoevaluacion/mes-2.md`):

1. ¿Qué recurso del kernel impide que un contenedor vea los procesos de otro y cuál limita su memoria?
2. ¿Por qué el orden `COPY pyproject.toml uv.lock` → `RUN uv sync` → `COPY src` acelera los builds?
3. ¿Qué problema concreto evita usar un UID numérico en la imagen?
4. ¿Por qué nunca se despliega la etiqueta `latest`? Relaciónalo con el rollback.
5. Explica la diferencia entre la sonda de *readiness* y la de *liveness* de CrediScore y qué pasaría si se intercambiaran.
6. ¿Por qué un Secret de Kubernetes no es suficiente para proteger un secreto si se guarda en Git?
7. Según el modelo de responsabilidad compartida, ¿quién parchea el sistema operativo en EC2, en Fargate y en Lambda?
8. ¿Qué hace la condición `aws:RequestedRegion` de la política de A-2.3 y qué riesgo mitiga?

**Ejercicios prácticos sin guía.**

1. Añadir a Compose un servicio `adminer` solo en un perfil `debug` (`docker compose --profile debug up`) y comprobar que no arranca por defecto.
2. Escribir un `PodDisruptionBudget` que garantice al menos una réplica de la API disponible y probarlo con `kubectl drain` sobre el nodo de kind (usar `--ignore-daemonsets --delete-emptydir-data`).

**Pruebas técnicas y validación de configuraciones.**

| Verificación | Comando | Resultado esperado |
| --- | --- | --- |
| Compose válido | `docker compose config -q` | Sin salida, código 0 |
| Usuario de la imagen | `docker image inspect crediscore:dev --format '{{.Config.User}}'` | `10001:10001` |
| Tamaño de la imagen | `docker image ls crediscore:dev --format '{{.Size}}'` | < 250 MB |
| Manifiestos válidos | `kubectl apply -k k8s/base --dry-run=server` | Sin errores |
| Seguridad del Pod | `kubectl -n crediscore get pod -l app=crediscore-api -o jsonpath='{..securityContext}'` | Incluye `runAsNonRoot`, `readOnlyRootFilesystem` y `drop: [ALL]` |
| Sin recursos en AWS | Consultas del paso 6 del L-07 | Listas vacías |
| Workflow de imagen | Pestaña *Actions* tras una fusión | `image` en verde con prueba de humo |

**Revisión de código.** Revisar `Dockerfile`, `compose.yaml` y `api.yaml` con estas preguntas: ¿hay alguna versión sin fijar (`latest`, sin etiqueta)?, ¿se publica algún puerto que no hace falta?, ¿algún contenedor corre como root?, ¿hay límites de memoria?, ¿la contraseña de la base aparece en texto plano en algún archivo versionado?

**Criterio de avance al mes 3.** Hito P-M2 completo y autoevaluación de los meses 1 y 2 (equivalente al examen parcial) con al menos 12 de 16 preguntas respondidas con evidencia.

## 8. Mes 3 — Infraestructura como código y DevSecOps

Al terminar el mes 3, el entorno de demostración en AWS se crea y se destruye con dos comandos (Terraform + Ansible), cada PR ejecuta escaneos de secretos, SAST, SCA, imagen, IaC y DAST con umbrales justificados, y DefectDojo centraliza, deduplica y prioriza los hallazgos. Ese es el hito P-M3.

### 8.1. Identificación de la etapa

| Campo | Contenido |
| --- | --- |
| Objetivo general | Declarar la infraestructura como código versionado y revisable, e integrar controles de seguridad automáticos en todo el ciclo. |
| Justificación | El runbook manual del L-07 demostró que desplegar a mano es lento y frágil. Con la infraestructura como código, el entorno se vuelve reproducible y auditable; con DevSecOps, la seguridad deja de ser una revisión final y pasa a cada PR. |
| Competencias | ABET-COM-01 (modelado de amenazas), ABET-COM-02, RA1 (selección fundamentada de herramientas de seguridad), RA2, RA3 (Terraform frente a CloudFormation frente a Ansible) |
| Conocimientos previos | Hito P-M2; cuenta de AWS de A-2.3; pipeline de CI e imagen |
| Horas | 24 |

Resultados de aprendizaje medibles:

1. **RA-M3.1** Explica IaC (declarativa frente a imperativa, idempotencia, estado y deriva) y la diferencia entre aprovisionar y configurar.
2. **RA-M3.2** Escribe configuraciones de Terraform con variables validadas, outputs, un módulo local y estado remoto con bloqueo, que pasan `fmt`, `validate` y TFLint.
3. **RA-M3.3** Compara Terraform, CloudFormation y Ansible a partir de implementaciones propias.
4. **RA-M3.4** Integra en CI detección de secretos, SAST, SCA, escaneo de imagen, escaneo de IaC y DAST con umbrales por severidad documentados.
5. **RA-M3.5** Centraliza hallazgos en DefectDojo, demuestra la deduplicación y prioriza por severidad y contexto.

### 8.2. Contenidos de aprendizaje

#### Tema 3.1 — Principios de infraestructura como código (sílabo 6.9.1)

- **Importancia.** Si la infraestructura no está en Git, no se puede revisar, versionar, probar ni recrear tras un desastre.
- **Conceptos.** Enfoque declarativo frente a imperativo; idempotencia; estado deseado y estado real; deriva (*drift*); infraestructura inmutable frente a mutable; aprovisionamiento (IaC) frente a configuración (*Configuration as Code*); beneficios: reproducibilidad, revisión por PR, menos errores manuales.
- **Herramientas.** Terraform, CloudFormation, Ansible.
- **Aplicación.** Convertir el runbook manual del L-07 en código.

#### Tema 3.2 — Terraform: recursos, variables, outputs y estado (sílabo 6.9.2)

- **Importancia.** Terraform es la herramienta de IaC multiproveedor más extendida y la que propone el sílabo.
- **Conceptos.** HCL; proveedores y su versión; recursos y fuentes de datos; variables con tipos y reglas de validación; `locals`; outputs (incluidos los sensibles); ciclo `init` → `plan` → `apply` → `destroy`; archivo de estado: qué contiene (a veces secretos), estado remoto en S3 y bloqueo con `use_lockfile`; meta-argumentos `count`, `for_each`, `depends_on` y `lifecycle`; `fmt`, `validate` y TFLint.
- **Herramientas.** Terraform ≥ 1.11, proveedor `hashicorp/aws` 6.x, TFLint.
- **Aplicación.** Estado remoto, repositorio ECR y bucket de artefactos de CrediScore.

#### Tema 3.3 — Módulos, entornos y Terraform en CI (sílabo 6.9.2)

- **Importancia.** Los módulos evitan copiar y pegar infraestructura; la CI evita que una configuración inválida llegue a `main`.
- **Conceptos.** Módulo raíz frente a módulo hijo; entradas y salidas; módulos publicados frente a locales; un directorio por entorno frente a *workspaces*; validación en CI sin credenciales (`init -backend=false`); `plan` en PR con OIDC como práctica avanzada.
- **Herramientas.** Terraform, GitHub Actions.
- **Aplicación.** Módulo `vm` reutilizable para el entorno `dev`.

#### Tema 3.4 — CloudFormation en YAML (sílabo 6.9.3)

- **Importancia.** Es el servicio de IaC nativo de AWS; conocerlo permite evaluar cuándo conviene frente a Terraform.
- **Conceptos.** Plantillas, *stacks*, parámetros, salidas, funciones intrínsecas (`!Ref`, `!Sub`, `!GetAtt`), *change sets*, detección de deriva, estado gestionado por AWS.
- **Herramientas.** AWS CLI (`aws cloudformation deploy`).
- **Aplicación.** El mismo bucket de artefactos en CloudFormation, para comparar.

#### Tema 3.5 — Ansible y gestión de configuración (sílabo 6.9.4)

- **Importancia.** Terraform crea la VM; algo debe instalar y configurar el software dentro de ella de forma repetible.
- **Conceptos.** Arquitectura sin agente (SSH); inventario; *playbooks*, tareas y módulos; idempotencia y `changed_when`; plantillas Jinja2; variables por grupo; Ansible Vault para secretos.
- **Herramientas.** Ansible (paquete `ansible`), Ansible Vault.
- **Aplicación.** Instalar Docker en la VM y desplegar CrediScore con Compose.

#### Tema 3.6 — Enfoque *shift-left* y cadena de suministro (sílabo 6.10.1)

- **Importancia.** Un defecto de seguridad detectado en el PR cuesta minutos; en producción, un incidente.
- **Conceptos.** Seguridad en cada fase del ciclo de vida (guía DevSecOps de OWASP, referencia \[5\] del sílabo); modelado de amenazas ligero con STRIDE; cadena de suministro de software: dependencias, acciones de CI, imágenes base; SBOM; fijación por SHA o *digest*; principio de mínimo privilegio en pipelines.
- **Herramientas.** GitHub Dependabot, *push protection*, *code scanning*.
- **Aplicación.** Modelo de amenazas de CrediScore y estudio del compromiso de `trivy-action` en marzo de 2026.

#### Tema 3.7 — Secretos, SAST y SCA (sílabo 6.10.2–6.10.3)

- **Importancia.** Son los controles más baratos y con mejor relación costo-beneficio: se ejecutan en segundos y no necesitan la aplicación en marcha.
- **Conceptos.** Detección de secretos en el historial; análisis estático (SAST) basado en reglas y sus falsos positivos; análisis de composición de software (SCA): CVE, avisos, versiones con corrección; formato SARIF; umbrales (*gates*) por severidad; supresiones justificadas.
- **Herramientas.** Gitleaks, Semgrep, Bandit, pip-audit, Trivy (modo `fs`).
- **Aplicación.** Workflow `security.yml` que publica resultados en la pestaña *Security* de GitHub.

#### Tema 3.8 — DAST, seguridad de contenedores y de IaC (sílabo 6.11.1–6.11.2)

- **Importancia.** Algunas fallas solo existen en ejecución (cabeceras, configuración del servidor) o en la infraestructura (puertos abiertos, discos sin cifrar).
- **Conceptos.** DAST pasivo (*baseline*) frente a activo; escaneo dirigido por OpenAPI; vulnerabilidades de la imagen base y de paquetes del sistema; SBOM en CycloneDX; políticas de IaC (cifrado, IMDSv2, acceso público); excepciones con justificación y fecha.
- **Herramientas.** OWASP ZAP, Trivy (modo `image`), Checkov.
- **Aplicación.** Escaneo de la imagen antes de publicarla, de `infra/` y `k8s/` en cada PR, y de la API en ejecución.

#### Tema 3.9 — Gestión centralizada de vulnerabilidades (sílabo 6.12)

- **Importancia.** Siete escáneres generan cientos de hallazgos repetidos; sin centralizar, nadie sabe qué corregir primero.
- **Conceptos.** Modelo de DefectDojo (tipo de producto → producto → *engagement* → test → hallazgo); importación frente a reimportación; deduplicación por *hash*; severidad (CVSS) frente a contexto (exposición a Internet, explotabilidad, si el código vulnerable se usa); SLA por severidad; aceptación de riesgo con vencimiento; métricas y dashboards.
- **Herramientas.** DefectDojo (Docker Compose), su API v2.
- **Aplicación.** Importación automática de los reportes del pipeline y tablero de decisión.

### 8.3. Actividades de aprendizaje autodidacta

#### A-3.1 — Estado, deriva e idempotencia (Experimentación · semana 9 · 0,5 h)

1. **Objetivo.** Observar cómo Terraform detecta y corrige cambios manuales (RA-M3.1).
2. **Problema.** Un cambio hecho "rápido" en la consola deja la infraestructura distinta de lo que dice el código.
3. **Conceptos.** Estado, deriva, `plan -refresh-only`.
4. **Instrucciones.** Tras el L-09: (a) en la consola, suspender el versionado del bucket de artefactos; (b) `terraform plan -refresh-only` muestra la diferencia sin proponer cambios; (c) `terraform plan` propone restaurarlo; (d) `terraform apply` lo corrige; (e) un segundo `terraform plan` dice `No changes`.
5. **Herramientas.** Terraform, consola de AWS.
6. **Recursos.** Documentación de Terraform: *Manage resource drift* (tutorial) y comando `plan`.
7. **Implementación.** Sección "Deriva" en `docs/notas/iac.md`.
8. **Evidencias.** Salidas de los pasos (b) a (e).
9. **Verificación.** La nota explica la diferencia entre `-refresh-only` y un `plan` normal.

#### A-3.2 — Modelo de amenazas de CrediScore (Investigación · semana 11 · 1 h)

1. **Objetivo.** Identificar amenazas antes de elegir herramientas (ABET-COM-01).
2. **Problema.** Sin un modelo de amenazas, los escáneres se eligen por moda y no por riesgo.
3. **Conceptos.** STRIDE (suplantación, manipulación, repudio, divulgación, denegación de servicio, elevación de privilegios); límites de confianza; flujo de datos.
4. **Instrucciones.** Dibujar el flujo: cliente → API → base de datos; desarrollador → GitHub → Actions → GHCR → kind/EC2. Marcar los límites de confianza. Para cada elemento, una amenaza STRIDE, su control actual y el control que falta.
5. **Herramientas.** Diagrama en Markdown (Mermaid) o en papel fotografiado.
6. **Recursos.** OWASP DevSecOps Guideline (referencia \[5\]); OWASP Threat Modeling Cheat Sheet.
7. **Implementación.** `docs/security/modelo-amenazas.md`.
8. **Evidencias.** El documento con al menos 8 amenazas.
9. **Verificación.** Cada control faltante se asigna a un laboratorio (L-11, L-12, L-14) o se acepta con justificación.

#### A-3.3 — Caso de estudio: el compromiso de `trivy-action` (Investigación · semana 11 · 0,5 h)

1. **Objetivo.** Entender un ataque real a la cadena de suministro de CI/CD.
2. **Problema.** El propio escáner de seguridad fue el vector: el 19 de marzo de 2026 un atacante reescribió 76 de 77 etiquetas de `aquasecurity/trivy-action` para robar secretos de los runners.
3. **Conceptos.** Etiquetas mutables, fijación por SHA, rotación de credenciales, permisos del `GITHUB_TOKEN`.
4. **Instrucciones.** Leer el aviso oficial GHSA-69fq-xp46-6x23. Responder: ¿qué workflows estaban expuestos?, ¿por qué fijar por SHA protegía?, ¿qué secretos de CrediScore habrían quedado expuestos?, ¿qué controles del L-04 lo mitigan?
5. **Herramientas.** Navegador.
6. **Recursos.** Aviso de seguridad de Aqua Security en GitHub (GHSA-69fq-xp46-6x23).
7. **Implementación.** `docs/security/caso-trivy-2026.md` y revisión de que todos los workflows usan SHA y `permissions` mínimos.
8. **Evidencias.** Documento y resultado de `grep -rn "uses:" .github/workflows | grep -v "@[0-9a-f]\{40\}"` vacío.
9. **Verificación.** Ninguna acción de terceros referenciada por etiqueta.

#### A-3.4 — Política de gestión de vulnerabilidades (Investigación · semana 12 · 0,5 h)

1. **Objetivo.** Definir umbrales, plazos y excepciones antes de configurar los *gates* (RA1).
2. **Problema.** Un *gate* sin política se desactiva el primer día que bloquea una entrega.
3. **Conceptos.** Severidad CVSS, EPSS, SLA de remediación, aceptación de riesgo con vencimiento.
4. **Instrucciones.** Definir: qué severidades bloquean el PR (propuesta: `CRITICAL` y `HIGH` con corrección disponible), plazos de corrección por severidad (propuesta para el curso: crítica 7 días, alta 30, media 90) y quién aprueba excepciones.
5. **Herramientas.** Editor.
6. **Recursos.** Documentación de DefectDojo sobre SLA y aceptación de riesgos.
7. **Implementación.** `docs/security/politica-vulnerabilidades.md`, que los workflows del L-11 y L-12 implementan.
8. **Evidencias.** Documento fusionado.
9. **Verificación.** Cada umbral de la política aparece como parámetro en un workflow (`--severity`, `--exit-code`).

#### A-3.5 — Matriz de selección de herramientas de seguridad (Investigación · semana 11 · 0,5 h)

1. **Objetivo.** Justificar la elección de cada escáner (RA1, RA3).
2. **Problema.** El sílabo no nombra herramientas para 6.10–6.12.
3. **Conceptos.** Cobertura, licencia, formato de salida, integración con DefectDojo, mantenimiento del proyecto.
4. **Instrucciones.** Para cada categoría (secretos, SAST, SCA, contenedor, IaC, DAST, gestión) comparar la herramienta elegida con al menos una alternativa de los roadmaps (por ejemplo, Checkov frente a KICS y Terrascan; ZAP frente a herramientas comerciales).
5. **Herramientas.** Repositorios de cada proyecto (actividad reciente, licencia).
6. **Recursos.** Roadmap Terraform (nodo *Security*); lista de parsers de DefectDojo.
7. **Implementación.** `docs/adr/0004-herramientas-de-seguridad.md`.
8. **Evidencias.** ADR fusionado.
9. **Verificación.** Cada fila indica el formato que DefectDojo importará.

### 8.4. Laboratorios técnicos

#### L-09 — Terraform con estado remoto y recursos base (semana 9 · 3 h)

- **Objetivo.** Crear con Terraform el backend de estado y los recursos persistentes de CrediScore, y comprobar idempotencia y deriva.
- **Escenario técnico.** El repositorio ECR y el bucket que en el L-07 se crearon a mano pasan a estar declarados en código.
- **Requisitos previos.** Temas 3.1 y 3.2; credenciales de `crediscore-cli`.
- **Entorno.** Terraform ≥ 1.11 y TFLint instalados con sus guías oficiales; región `us-east-1`.
- **Herramientas.** Terraform, TFLint, AWS CLI.

**Estructura.**

```text
infra/terraform/
├── bootstrap/            # crea el bucket del estado (estado local, se ejecuta una vez)
│   └── main.tf
├── modules/
│   └── vm/               # semana 10
└── envs/
    └── dev/
        ├── backend.tf
        ├── providers.tf
        ├── variables.tf
        ├── main.tf
        └── outputs.tf
```

Por qué un *bootstrap* aparte: el backend S3 necesita que el bucket exista antes de `terraform init`; una configuración no puede crear el bucket donde ella misma guarda su estado.

**Paso 1 — `infra/terraform/bootstrap/main.tf`.**

```hcl
terraform {
  required_version = ">= 1.11"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = { Project = "crediscore", ManagedBy = "terraform" }
  }
}

data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "state" {
  bucket = "crediscore-tfstate-${data.aws_caller_identity.current.account_id}"
}

resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.state.id
  versioning_configuration {
    status = "Enabled"        # permite recuperar un estado dañado
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.state.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"  # el estado puede contener datos sensibles
    }
  }
}

resource "aws_s3_bucket_public_access_block" "state" {
  bucket                  = aws_s3_bucket.state.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

output "state_bucket" {
  value = aws_s3_bucket.state.bucket
}
```

```bash
cd infra/terraform/bootstrap
terraform init && terraform apply     # revisar el plan y escribir "yes"
```

El estado local del bootstrap (`terraform.tfstate`) no se commitea: añadir `*.tfstate*` y `.terraform/` a `.gitignore`. El archivo `.terraform.lock.hcl` sí se commitea: fija las versiones exactas de los proveedores.

**Paso 2 — Entorno `dev` con estado remoto.** `envs/dev/backend.tf` y `providers.tf`:

```hcl
terraform {
  backend "s3" {
    bucket       = "crediscore-tfstate-<ACCOUNT_ID>"   # salida del bootstrap
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true    # bloqueo nativo en S3; DynamoDB está obsoleto
  }
}
```

```hcl
terraform {
  required_version = ">= 1.11"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = { Project = "crediscore", Environment = var.environment, ManagedBy = "terraform" }
  }
}

data "aws_caller_identity" "current" {}
```

`envs/dev/variables.tf` (las validaciones convierten errores de configuración en mensajes claros antes de tocar AWS):

```hcl
variable "region" {
  type    = string
  default = "us-east-1"
  validation {
    condition     = var.region == "us-east-1"
    error_message = "La política IAM del curso solo permite us-east-1."
  }
}

variable "environment" {
  type    = string
  default = "dev"
  validation {
    condition     = contains(["dev", "demo"], var.environment)
    error_message = "environment debe ser dev o demo."
  }
}

variable "allowed_cidr" {
  type        = string
  description = "IP pública propia en formato /32 con acceso a SSH y a la API (semana 10)."
  validation {
    condition     = can(cidrhost(var.allowed_cidr, 0)) && endswith(var.allowed_cidr, "/32")
    error_message = "Use una sola IP en formato x.x.x.x/32; nunca 0.0.0.0/0."
  }
}
```

`envs/dev/main.tf`:

```hcl
locals {
  name = "crediscore-${var.environment}"
}

resource "aws_ecr_repository" "app" {
  name                 = local.name
  image_tag_mutability = "IMMUTABLE"
  force_delete         = true   # laboratorio: permite destroy aunque haya imágenes
  image_scanning_configuration {
    scan_on_push = true
  }
}

resource "aws_s3_bucket" "artifacts" {
  bucket        = "${local.name}-artifacts-${data.aws_caller_identity.current.account_id}"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "artifacts" {
  bucket                  = aws_s3_bucket.artifacts.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
```

`envs/dev/outputs.tf`:

```hcl
output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

output "artifacts_bucket" {
  value = aws_s3_bucket.artifacts.bucket
}
```

**Paso 3 — Ciclo completo.**

```bash
cd infra/terraform/envs/dev
export TF_VAR_allowed_cidr="$(curl -s https://checkip.amazonaws.com)/32"   # tu IP, sin guardarla en Git
terraform fmt -recursive ../..        # formato canónico
terraform init                        # descarga el proveedor y configura el backend
terraform validate
tflint --init && tflint               # reglas adicionales (tipos, nombres, deprecaciones)
terraform plan -out=tfplan            # guardar el plan: se aplica exactamente lo revisado
terraform apply tfplan
terraform plan                        # debe decir: No changes (idempotencia)
terraform output
aws s3 ls "s3://crediscore-tfstate-<ACCOUNT_ID>/dev/"   # el estado vive en S3
```

**Paso 4 — Probar el bloqueo.** Abrir dos terminales en `envs/dev` y ejecutar `terraform apply` en ambas casi a la vez. La segunda debe fallar con `Error acquiring the state lock`. Mientras dura el bloqueo, `aws s3 ls` muestra un archivo `.tflock` junto al estado.

**Paso 5 — Deriva.** Ejecutar la actividad A-3.1.

**Paso 6 — Destruir.** `terraform destroy` en `envs/dev`. El bucket del bootstrap se conserva hasta el final del programa (cuesta fracciones de céntimo al mes).

- **Resultado esperado.** Recursos creados desde código, estado remoto cifrado y bloqueado, idempotencia demostrada.
- **Pruebas de validación.** El segundo `plan` dice `No changes`; el apply concurrente falla por bloqueo; `terraform validate` y `tflint` sin errores; tras `destroy`, `aws ecr describe-repositories` no lista `crediscore-dev`.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `Error: Failed to get existing workspaces: S3 bucket does not exist` | Nombre de bucket mal copiado en `backend.tf` | Copiar la salida exacta del bootstrap |
| `BucketAlreadyExists` | Nombre de bucket global ya usado | El sufijo con el número de cuenta lo evita; no quitarlo |
| Bloqueo huérfano tras cortar un apply | El proceso murió sin liberar el `.tflock` | `terraform force-unlock <ID>` solo si nadie más está aplicando |
| `AccessDenied` en `s3:PutObject` del `.tflock` | Faltan permisos sobre el archivo de bloqueo | El grupo tiene `AmazonS3FullAccess`; revisar que se usa el perfil correcto (`aws sts get-caller-identity`) |
| `Invalid value for variable` | Validación de `allowed_cidr` | Exportar `TF_VAR_allowed_cidr` con `/32` |

- **Evidencias.** Salidas de `plan` (con cambios y sin cambios), error de bloqueo, salida de `tflint`, nota de deriva.

#### L-10 — Módulo de VM, Ansible, CloudFormation y comparativa (semana 10 · 3 h)

- **Objetivo.** Recrear con código el despliegue manual del L-07, configurar la VM con Ansible, repetir un recurso en CloudFormation y comparar las tres herramientas.
- **Escenario técnico.** La demo para la cooperativa debe poder levantarse antes de una reunión y destruirse después, sin pasos manuales.
- **Requisitos previos.** L-09; temas 3.3 a 3.5; imagen pública en GHCR.
- **Entorno.** Terraform, Ansible (`uv tool install ansible-core` o `pipx install ansible`), AWS CLI.
- **Herramientas.** Terraform, Ansible, Ansible Vault, CloudFormation, GitHub Actions.

**Paso 1 — Permiso para CloudFormation.** Añadir al grupo `crediscore-labs` la política administrada `AWSCloudFormationFullAccess`.

**Paso 2 — Módulo `infra/terraform/modules/vm/main.tf`.** La VM usa Ubuntu 24.04 porque su repositorio incluye Docker y el plugin de Compose; descarga la imagen pública de GHCR, así que no necesita credenciales de AWS.

```hcl
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]   # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  description = "Acceso a ${var.name} solo desde la IP autorizada"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH para Ansible"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_cidr]
  }
  ingress {
    description = "API CrediScore"
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = [var.allowed_cidr]
  }
  egress {
    description = "Salida para paquetes e imágenes"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_key_pair" "this" {
  key_name   = var.name
  public_key = file(var.public_key_path)
}

resource "aws_instance" "this" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.this.key_name
  vpc_security_group_ids = [aws_security_group.this.id]

  metadata_options {
    http_tokens = "required"     # IMDSv2: evita robo de credenciales por SSRF
  }
  root_block_device {
    encrypted   = true
    volume_size = 20
  }
  tags = { Name = var.name }
}
```

`modules/vm/variables.tf` declara `name`, `allowed_cidr`, `public_key_path` e `instance_type` (por defecto `"t3.micro"`; verificar en la consola que el tipo está marcado como elegible para el plan gratuito). `modules/vm/outputs.tf` expone `public_ip = aws_instance.this.public_ip`.

Usar el módulo desde `envs/dev/main.tf`:

```hcl
module "vm" {
  source          = "../../modules/vm"
  name            = local.name
  allowed_cidr    = var.allowed_cidr
  public_key_path = pathexpand("~/.ssh/crediscore.pub")
}

output "vm_public_ip" {
  value = module.vm.public_ip
}
```

**Paso 3 — Ansible.** Estructura:

```text
infra/ansible/
├── ansible.cfg
├── deploy.yml
├── templates/compose.deploy.yaml.j2
└── group_vars/crediscore/vault.yml   # cifrado con ansible-vault
```

`infra/ansible/deploy.yml`:

```yaml
- name: Desplegar CrediScore con Docker Compose
  hosts: crediscore
  become: true
  vars:
    app_dir: /opt/crediscore
    image: "ghcr.io/{{ github_user }}/crediscore:{{ image_tag }}"
  tasks:
    - name: Instalar Docker y el plugin de Compose
      ansible.builtin.apt:
        name: [docker.io, docker-compose-v2]
        state: present
        update_cache: true
        cache_valid_time: 3600

    - name: Docker activo y habilitado
      ansible.builtin.service:
        name: docker
        state: started
        enabled: true

    - name: Directorio de la aplicación
      ansible.builtin.file:
        path: "{{ app_dir }}"
        state: directory
        mode: "0750"

    - name: Archivo compose de despliegue
      ansible.builtin.template:
        src: compose.deploy.yaml.j2
        dest: "{{ app_dir }}/compose.yaml"
        mode: "0640"

    - name: Secreto de la base de datos
      ansible.builtin.copy:
        content: "POSTGRES_PASSWORD={{ vault_postgres_password }}\n"
        dest: "{{ app_dir }}/.env"
        mode: "0600"
      no_log: true                     # no imprimir el secreto en la salida

    - name: Levantar los servicios
      ansible.builtin.command: docker compose up -d --pull missing
      args:
        chdir: "{{ app_dir }}"
      register: up
      changed_when: "'Started' in up.stderr or 'Recreated' in up.stderr"

    - name: Esperar a que la API esté lista
      ansible.builtin.uri:
        url: http://localhost:8000/ready
      register: ready
      retries: 20
      delay: 3
      until: ready.status == 200
```

`templates/compose.deploy.yaml.j2` es el `compose.yaml` del L-06 con dos cambios: `image: {{ image }}` en lugar de `build: .`, y sin la variable `CREDISCORE_MODEL_VERSION: dev-local` (usa `{{ image_tag }}`).

```bash
cd infra/ansible
ansible-vault create group_vars/crediscore/vault.yml   # escribir: vault_postgres_password: <valor-largo>
printf '[defaults]\ninventory = inventory.ini\nhost_key_checking = False\n' > ansible.cfg
```

`host_key_checking = False` se acepta solo porque la VM es efímera y nueva en cada demo; en servidores persistentes debe validarse la huella SSH.

**Paso 4 — Dos comandos: `scripts/demo_up.sh` y `scripts/demo_down.sh`.**

```bash
#!/usr/bin/env bash
# demo_up.sh — crea la VM con Terraform y despliega con Ansible.
# Uso: IMAGE_TAG=sha-abc1234 GITHUB_USER=usuario ./scripts/demo_up.sh
set -euo pipefail
: "${IMAGE_TAG:?Indica IMAGE_TAG}" "${GITHUB_USER:?Indica GITHUB_USER}"
TF_DIR=infra/terraform/envs/dev
export TF_VAR_allowed_cidr="$(curl -s https://checkip.amazonaws.com)/32"

terraform -chdir="$TF_DIR" init -input=false
terraform -chdir="$TF_DIR" apply -auto-approve -input=false
IP=$(terraform -chdir="$TF_DIR" output -raw vm_public_ip)

printf '[crediscore]\n%s ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/crediscore\n' "$IP" \
  > infra/ansible/inventory.ini
until nc -z "$IP" 22; do sleep 3; done          # esperar a que SSH responda
(cd infra/ansible && ansible-playbook deploy.yml --ask-vault-pass \
  -e "image_tag=$IMAGE_TAG github_user=$GITHUB_USER")
echo "Demo lista: http://$IP:8000/docs"
```

`demo_down.sh` ejecuta `terraform -chdir=infra/terraform/envs/dev destroy -auto-approve` con la misma variable `TF_VAR_allowed_cidr`. `inventory.ini` se añade a `.gitignore`. Generar antes la clave: `ssh-keygen -t ed25519 -f ~/.ssh/crediscore -N ""`.

**Paso 5 — Idempotencia de Ansible.** Ejecutar el playbook dos veces seguidas. La segunda ejecución debe terminar con `changed=0` en el resumen `PLAY RECAP`.

**Paso 6 — El mismo bucket en CloudFormation.** `infra/cloudformation/artefactos.yaml`:

```yaml
AWSTemplateFormatVersion: "2010-09-09"
Description: Bucket de artefactos de CrediScore (comparación con Terraform)
Parameters:
  Environment:
    Type: String
    AllowedValues: [dev, demo]
    Default: dev
Resources:
  ArtifactsBucket:
    Type: AWS::S3::Bucket
    Properties:
      BucketName: !Sub "crediscore-${Environment}-cfn-${AWS::AccountId}"
      VersioningConfiguration:
        Status: Enabled
      PublicAccessBlockConfiguration:
        BlockPublicAcls: true
        BlockPublicPolicy: true
        IgnorePublicAcls: true
        RestrictPublicBuckets: true
Outputs:
  BucketName:
    Value: !Ref ArtifactsBucket
```

```bash
aws cloudformation validate-template --template-body file://infra/cloudformation/artefactos.yaml
aws cloudformation deploy --stack-name crediscore-cfn \
  --template-file infra/cloudformation/artefactos.yaml --parameter-overrides Environment=dev
aws cloudformation describe-stacks --stack-name crediscore-cfn --query 'Stacks[0].Outputs'
# Deriva: suspender el versionado en la consola y luego
aws cloudformation detect-stack-drift --stack-name crediscore-cfn
aws cloudformation describe-stack-resource-drifts --stack-name crediscore-cfn
aws cloudformation delete-stack --stack-name crediscore-cfn
```

**Paso 7 — Validación de IaC en CI: `.github/workflows/iac.yml`.** No necesita credenciales de AWS: valida sintaxis y buenas prácticas. El escaneo de seguridad con Checkov se añade en el L-12.

```yaml
name: iac
on:
  pull_request:
    paths: ["infra/**"]
permissions:
  contents: read
jobs:
  terraform:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - uses: hashicorp/setup-terraform@<SHA>
        with: { terraform_version: "<versión fijada>" }
      - run: terraform fmt -check -recursive infra/terraform
      - name: Validar cada entorno sin backend
        run: |
          for d in infra/terraform/envs/*/; do
            terraform -chdir="$d" init -backend=false -input=false
            terraform -chdir="$d" validate
          done
      - uses: terraform-linters/setup-tflint@<SHA>
      - run: tflint --init && tflint --recursive --chdir=infra/terraform
  ansible:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - run: pipx install ansible-lint && ansible-lint infra/ansible/deploy.yml
```

**\[Opcional\]** `terraform plan` en cada PR con credenciales temporales por OIDC (un rol IAM que confía en `token.actions.githubusercontent.com` restringido a este repositorio), sin claves de AWS guardadas en GitHub.

**Paso 8 — Comparativa (RA3).** Completar en `docs/adr/0005-iac.md` una tabla con: lenguaje, dónde vive el estado, soporte multiproveedor, cómo detecta deriva, idempotencia, curva de aprendizaje, tiempo real que tomó cada implementación y caso de uso ideal. Comparar el tiempo de `demo_up.sh` con el registrado en el runbook manual del L-07.

- **Resultado esperado.** Demo creada y destruida con dos comandos; playbook idempotente; stack de CloudFormation desplegado y borrado; workflow `iac` en verde.
- **Pruebas de validación.** `curl http://<IP>:8000/ready` devuelve 200 tras `demo_up.sh`; segundo `ansible-playbook` con `changed=0`; `demo_down.sh` deja `terraform state list` vacío; `detect-stack-drift` informa `DRIFTED` tras el cambio manual.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `UNREACHABLE! ... Permission denied (publickey)` | Clave o usuario incorrectos | Usuario `ubuntu` y la clave privada que corresponde a la pública del módulo |
| El playbook falla en `apt` con bloqueo | `unattended-upgrades` corre en el primer arranque | Reintentar a los dos minutos o añadir `lock_timeout: 300` a la tarea |
| `changed` en cada ejecución | `changed_when` no refleja la salida real | Revisar `up.stderr` con `-v` y ajustar la condición |
| `No changes` no aparece tras `apply` | Un atributo calculado cambia en cada plan | Revisar el diff; usar `lifecycle { ignore_changes = [...] }` solo con justificación |
| La IP cambió y ya no hay acceso | IP dinámica del proveedor de Internet | Repetir `demo_up.sh`: actualiza el grupo de seguridad |

- **Evidencias.** Tiempo de `demo_up.sh` frente al tiempo manual; `PLAY RECAP` de las dos ejecuciones; salida de deriva de CloudFormation; ADR-0005.

#### L-11 — Pipeline de seguridad estática: secretos, SAST y SCA (semana 11 · 2,5 h)

- **Objetivo.** Ejecutar en cada PR análisis estático y de dependencias con umbrales de la política A-3.4, y publicar los resultados en la pestaña *Security* de GitHub.
- **Escenario técnico.** El modelo de amenazas (A-3.2) identificó inyección, dependencias vulnerables y secretos como riesgos principales.
- **Requisitos previos.** Temas 3.6 y 3.7; A-3.2 y A-3.4.
- **Entorno.** GitHub Actions (el *code scanning* es gratuito en repositorios públicos); Docker local para reproducir.
- **Herramientas.** Semgrep, Bandit, pip-audit, Trivy, Gitleaks.

**Paso 1 — Un objetivo con fallas conocidas, para calibrar.** Los escáneres deben probarse contra código que sí tiene defectos. Crear `labs/l11/vulnerable_app.py` (nunca se importa desde `crediscore`):

```python
"""Código deliberadamente inseguro para calibrar SAST. NO usar."""
import hashlib
import sqlite3
import subprocess

import yaml

DB_PASSWORD = "admin123"                                  # secreto en el código


def buscar_cliente(nombre: str):
    conn = sqlite3.connect("clientes.db")
    return conn.execute(f"SELECT * FROM clientes WHERE nombre = '{nombre}'")  # inyección SQL


def ping(host: str):
    return subprocess.run(f"ping -c 1 {host}", shell=True)      # inyección de comandos


def cargar_config(texto: str):
    return yaml.load(texto, Loader=yaml.Loader)                   # deserialización insegura


def huella(dato: str) -> str:
    return hashlib.md5(dato.encode()).hexdigest()                 # hash débil
```

Y `labs/l11/requirements-vulnerable.txt` con una dependencia antigua con CVE conocidos: `requests==2.19.1`.

```bash
# Reproducir localmente cada herramienta contra el laboratorio
docker run --rm -v "$PWD:/src" semgrep/semgrep:<versión> semgrep scan --config p/python /src/labs/l11
uvx bandit -r labs/l11
uvx pip-audit -r labs/l11/requirements-vulnerable.txt
```

Anotar qué detectó cada herramienta y qué se le escapó. Comparar Bandit con Semgrep: ambas deben señalar `shell=True` y `yaml.load`. Esa coincidencia se usará para demostrar la deduplicación en el L-12.

**Paso 2 — Workflow `.github/workflows/security.yml`.** Los escáneres corren como contenedores con versión fijada (y, para Trivy, con *digest*, por el incidente de marzo de 2026). Cada job guarda su reporte como artefacto para importarlo en DefectDojo.

```yaml
name: security
on:
  pull_request:
  push:
    branches: [main]
  schedule:
    - cron: "0 6 * * 1"        # lunes 06:00 UTC: detecta CVE nuevos sin cambios de código
permissions:
  contents: read
  security-events: write       # subir SARIF a code scanning

jobs:
  sast:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - name: Semgrep
        run: |
          mkdir -p reports
          docker run --rm -v "$PWD:/src" -w /src semgrep/semgrep:<versión> \
            semgrep scan --config p/python --config p/owasp-top-ten \
            --exclude labs --sarif --output reports/semgrep.sarif --error
      - name: Bandit
        if: always()
        run: |
          uvx --from "bandit[sarif]" bandit -r src -f sarif -o reports/bandit.sarif \
            --severity-level medium --confidence-level medium
      - uses: github/codeql-action/upload-sarif@<SHA>
        if: always()
        with: { sarif_file: reports/semgrep.sarif, category: semgrep }
      - uses: github/codeql-action/upload-sarif@<SHA>
        if: always()
        with: { sarif_file: reports/bandit.sarif, category: bandit }
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with: { name: security-sast, path: reports/ }

  sca:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - uses: astral-sh/setup-uv@<SHA>
      - name: pip-audit sobre las dependencias de producción
        run: |
          mkdir -p reports
          uv export --no-dev --no-hashes --format requirements-txt > reports/requirements.txt
          uvx pip-audit -r reports/requirements.txt --format json -o reports/pip-audit.json
      - name: Trivy (sistema de archivos)
        if: always()
        run: |
          docker run --rm -v "$PWD:/src" aquasec/trivy:<versión>@sha256:<digest> \
            fs --scanners vuln --severity HIGH,CRITICAL --ignore-unfixed \
            --format sarif --output /src/reports/trivy-fs.sarif --exit-code 1 /src
      - uses: github/codeql-action/upload-sarif@<SHA>
        if: always()
        with: { sarif_file: reports/trivy-fs.sarif, category: trivy-fs }
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with: { name: security-sca, path: reports/ }

  secrets:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
        with: { fetch-depth: 0 }
      - run: |
          mkdir -p reports
          docker run --rm -v "$PWD:/repo" ghcr.io/gitleaks/gitleaks:<versión> git /repo \
            --redact --report-format sarif --report-path /repo/reports/gitleaks.sarif --exit-code 1
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with: { name: security-secrets, path: reports/ }
```

El job `secrets` del `ci.yml` del mes 1 se elimina para no duplicarlo. Obtener el *digest* de Trivy con `docker pull aquasec/trivy:<versión>` seguido de `docker inspect --format '{{index .RepoDigests 0}}' aquasec/trivy:<versión>`, y verificar en las *release notes* oficiales que esa versión no figura entre las comprometidas.

**Paso 3 — Comprobar los *gates*.** En una rama, copiar temporalmente `labs/l11/vulnerable_app.py` a `src/crediscore/` y abrir un PR: el job `sast` debe fallar y los hallazgos deben aparecer como anotaciones en el diff. Cerrar el PR sin fusionar.

**Paso 4 — Gestionar un falso positivo.** Si Semgrep o Bandit marcan algo que no es explotable (por ejemplo, `--host 0.0.0.0` dentro de un contenedor), suprimirlo en la línea con un comentario que explique el motivo (`# nosemgrep: <id-de-regla> -- escucha en todas las interfaces dentro del contenedor`) y registrarlo en `docs/security/excepciones.md` con fecha de revisión. Nunca se desactiva una regla de forma global para silenciar un caso.

- **Resultado esperado.** Tres jobs de seguridad en cada PR y cada lunes; hallazgos visibles en *Security → Code scanning*.
- **Pruebas de validación.** El PR del paso 3 falla en `sast`; `pip-audit` detecta los CVE de `requests==2.19.1` en la prueba local; la rama `main` queda sin hallazgos de severidad alta o crítica abiertos.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `Resource not accessible by integration` al subir SARIF | Falta `security-events: write` | Añadir el permiso en el workflow |
| Semgrep analiza `labs/` y falla | Falta la exclusión | `--exclude labs` |
| pip-audit no encuentra paquetes | El requirements incluye la ruta local del proyecto | `uv export --no-emit-project` (o eliminar la línea `-e .`) |
| Trivy tarda varios minutos | Descarga de la base de vulnerabilidades en cada ejecución | Aceptable; opcionalmente cachear `~/.cache/trivy` con `actions/cache` |

- **Evidencias.** Tabla "herramienta → qué detectó en `labs/l11`"; enlace al PR bloqueado; captura de *Code scanning*; `docs/security/excepciones.md`.

#### L-12 — Imagen, IaC, DAST y gestión centralizada con DefectDojo (semana 12 · 3 h)

- **Objetivo.** Completar la cobertura de seguridad (contenedor, infraestructura y ejecución) y centralizar los hallazgos para decidir qué corregir primero.
- **Escenario técnico.** La cooperativa pide un tablero que muestre el riesgo de seguridad de CrediScore y su evolución.
- **Requisitos previos.** L-11; tema 3.8 y 3.9; A-3.4.
- **Entorno.** GitHub Actions; DefectDojo en Docker Compose local (requiere unos 4 GB de RAM libres: apagar kind y el stack de Compose de CrediScore mientras se usa).
- **Herramientas.** Trivy, Checkov, OWASP ZAP, DefectDojo.

**Paso 1 — Escanear la imagen antes de publicarla.** En `image.yml`, entre "Prueba de humo" y "Publicar":

```yaml
      - name: Trivy (imagen) y SBOM
        run: |
          mkdir -p reports
          TRIVY="aquasec/trivy:<versión>@sha256:<digest>"
          # Gate: bloquea si hay vulnerabilidades altas o críticas con corrección disponible
          docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v "$PWD/reports:/out" $TRIVY \
            image --severity HIGH,CRITICAL --ignore-unfixed --exit-code 1 \
            --format json --output /out/trivy-image.json crediscore:ci
          # SBOM en CycloneDX: inventario de todo lo que contiene la imagen
          docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v "$PWD/reports:/out" $TRIVY \
            image --format cyclonedx --output /out/sbom.cdx.json crediscore:ci
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with: { name: security-image, path: reports/ }
```

Si el gate bloquea por paquetes del sistema operativo, la solución habitual es reconstruir con la imagen base actualizada (`docker build --pull`); si no hay corrección, `--ignore-unfixed` ya los excluye del gate y quedan en el reporte para su seguimiento.

**Paso 2 — Escanear la infraestructura y los manifiestos.** Añadir a `iac.yml` (y quitar el filtro `paths` para que también analice `k8s/` y el `Dockerfile`):

```yaml
  checkov:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - run: |
          mkdir -p reports
          docker run --rm -v "$PWD:/src" -w /src bridgecrew/checkov:<versión> \
            -d infra -d k8s --file Dockerfile \
            --framework terraform cloudformation kubernetes dockerfile \
            --output cli --output json --output-file-path console,reports/
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with: { name: security-iac, path: reports/ }
```

Revisar cada control fallido: corregirlo o suprimirlo junto al recurso con justificación. Ejemplo de supresión aceptable en el bucket de artefactos:

```hcl
resource "aws_s3_bucket" "artifacts" {
  #checkov:skip=CKV_AWS_144:Laboratorio de una región; la replicación entre regiones no aplica
  #checkov:skip=CKV_AWS_18:Sin logs de acceso para no generar costos; revisar en producción
  bucket        = "${local.name}-artifacts-${data.aws_caller_identity.current.account_id}"
  force_destroy = true
}
```

Los controles de IMDSv2 (`CKV_AWS_79`) y cifrado de discos (`CKV_AWS_8`) ya pasan gracias al módulo del L-10: comprobarlo en el reporte.

**Paso 3 — DAST con OWASP ZAP sobre la API en ejecución.** Nuevo workflow `.github/workflows/dast.yml`, que corre en cada fusión a `main` y bajo demanda (es más lento que el análisis estático):

```yaml
name: dast
on:
  push:
    branches: [main]
  workflow_dispatch:
permissions:
  contents: read
jobs:
  zap:
    runs-on: ubuntu-24.04
    steps:
      - uses: actions/checkout@<SHA>
      - uses: astral-sh/setup-uv@<SHA>
      - name: Levantar CrediScore
        run: |
          uv sync --locked && uv run python -m crediscore.ml.train
          echo "POSTGRES_PASSWORD=$(openssl rand -hex 16)" > .env
          docker compose up -d --build --wait
      - name: Escaneo de API dirigido por OpenAPI
        run: |
          mkdir -p reports && chmod 777 reports
          docker run --rm --network host -v "$PWD/reports:/zap/wrk:rw" \
            ghcr.io/zaproxy/zaproxy:stable zap-api-scan.py \
            -t http://localhost:8000/openapi.json -f openapi \
            -r zap.html -x zap.xml -I
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with: { name: security-dast, path: reports/ }
```

`-I` hace que las advertencias no fallen el job durante la primera iteración; tras corregir los hallazgos, quitarlo para convertir el escaneo en *gate*. Hallazgo típico: faltan cabeceras de seguridad. Corrección en `main.py`:

```python
@app.middleware("http")
async def security_headers(request, call_next):
    response = await call_next(request)
    response.headers["X-Content-Type-Options"] = "nosniff"
    response.headers["X-Frame-Options"] = "DENY"
    response.headers["Cache-Control"] = "no-store"
    if not request.url.path.startswith(("/docs", "/redoc")):   # Swagger UI carga recursos externos
        response.headers["Content-Security-Policy"] = "default-src 'none'; frame-ancestors 'none'"
    return response
```

Añadir una prueba en `test_api.py` que verifique estas cabeceras en `/health`.

**Paso 4 — Levantar DefectDojo.**

```bash
git clone https://github.com/DefectDojo/django-DefectDojo ~/labs/defectdojo
cd ~/labs/defectdojo
git checkout <última-etiqueta-estable>          # ver la página de releases del repositorio
./docker/docker-compose-check.sh                 # verifica versiones de Docker y Compose
docker compose build && docker compose up -d
docker compose logs initializer | grep "Admin password:"   # puede tardar unos 3 minutos
# Entrar en http://localhost:8080 como admin; crear un token en "API v2 Key"
```

**Paso 5 — Importación automática con reimportación.** `scripts/import_findings.sh`:

```bash
#!/usr/bin/env bash
# import_findings.sh — reimporta en DefectDojo los reportes descargados del pipeline.
# Uso: DD_URL=http://localhost:8080 DD_TOKEN=... ./scripts/import_findings.sh reports/security
set -euo pipefail
: "${DD_URL:?Define DD_URL}" "${DD_TOKEN:?Define DD_TOKEN}"
DIR="${1:-reports/security}"

reimport() {   # $1 = archivo, $2 = tipo de escaneo de DefectDojo, $3 = título del test
  local f
  f=$(find "$DIR" -name "$1" -print -quit)
  if [[ -z "$f" ]]; then echo "omitido: $1"; return; fi
  curl -fsS -X POST "$DD_URL/api/v2/reimport-scan/" \
    -H "Authorization: Token $DD_TOKEN" \
    -F "file=@$f" -F "scan_type=$2" -F "test_title=$3" \
    -F "product_type_name=Cooperativa" -F "product_name=CrediScore" \
    -F "engagement_name=Pipeline main" -F "auto_create_context=true" \
    -F "close_old_findings=true" -F "minimum_severity=Low" > /dev/null
  echo "importado: $1 como $2"
}

reimport semgrep.sarif     "SARIF"          "Semgrep"
reimport bandit.sarif      "SARIF"          "Bandit"
reimport gitleaks.sarif    "SARIF"          "Gitleaks"
reimport trivy-fs.sarif    "SARIF"          "Trivy fs"
reimport pip-audit.json    "pip-audit Scan" "pip-audit"
reimport trivy-image.json  "Trivy Scan"     "Trivy imagen"
reimport results_json.json "Checkov Scan"   "Checkov"
reimport zap.xml           "ZAP Scan"       "ZAP"
```

```bash
gh run download --repo <usuario>/crediscore --dir reports/security   # artefactos de la última ejecución
DD_URL=http://localhost:8080 DD_TOKEN=<token> ./scripts/import_findings.sh reports/security
```

Antes de la primera importación, confirmar los nombres exactos de `scan_type` en la lista de *parsers* de la documentación de DefectDojo y el nombre del archivo JSON que generó Checkov dentro del artefacto.

**Paso 6 — Deduplicar, priorizar y decidir.**

1. Importar también, una sola vez y en un *engagement* aparte llamado "Calibración", los reportes de Semgrep y Bandit de `labs/l11` (generados localmente con `--sarif`). Observar en *Findings* cómo DefectDojo marca como duplicados los hallazgos que ambas herramientas reportan sobre la misma línea, y anotar cuántos hallazgos brutos se redujeron.
2. Ejecutar dos veces seguidas el script del paso 5: el número de hallazgos activos no debe cambiar (la reimportación no duplica).
3. Corregir un hallazgo real en el código, dejar que el pipeline corra y reimportar: DefectDojo debe cerrarlo automáticamente (`close_old_findings`).
4. Configurar en el producto los SLA de la política A-3.4.
5. Para cada hallazgo de severidad alta, decidir y registrar: corregir, mitigar o aceptar el riesgo con fecha de vencimiento (usando el contexto: ¿está expuesto a Internet?, ¿el paquete vulnerable se usa en tiempo de ejecución?, ¿hay corrección?).
6. Exportar o capturar el panel de métricas del producto.

- **Resultado esperado.** Imagen, IaC y API escaneadas; hallazgos centralizados, deduplicados y con decisión.
- **Pruebas de validación.** `image.yml` falla si se fuerza una imagen base antigua con CVE críticos corregibles (prueba: `FROM python:3.12-slim` sustituido temporalmente por una etiqueta de más de un año); Checkov sin controles fallidos sin justificar; el reporte de ZAP no muestra advertencias de cabeceras tras la corrección; dos reimportaciones seguidas mantienen el mismo conteo.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| ZAP no alcanza la API | El contenedor de ZAP no comparte la red del runner | `--network host` y `docker compose up --wait` antes del escaneo |
| `Permission denied` al escribir el reporte de ZAP | El usuario de ZAP no puede escribir en el volumen | `chmod 777 reports` antes de montarlo |
| DefectDojo responde 400 `Invalid scan_type` | Nombre de *parser* distinto | Copiar el nombre exacto de la documentación de *parsers* |
| DefectDojo se queda sin memoria | Demasiados servicios a la vez | Detener kind y el Compose de CrediScore |
| Checkov falla por decenas de controles | Primera ejecución sobre código nunca escaneado | Priorizar: corregir los de cifrado y exposición; justificar los de costo |

- **Evidencias.** SBOM como artefacto; reporte de Checkov; reporte HTML de ZAP antes y después de la corrección; capturas de DefectDojo (deduplicación, panel, un hallazgo cerrado automáticamente y una aceptación de riesgo).

### 8.5. Proyecto incremental — CrediScore v0.3 (hito P-M3)

| Campo | Contenido |
| --- | --- |
| Ampliación respecto de v0.2 | Infraestructura en Terraform (bootstrap, entorno `dev`, módulo `vm`), configuración con Ansible, plantilla de CloudFormation de comparación, workflows `iac`, `security` y `dast`, escaneo de imagen con SBOM, cabeceras de seguridad, DefectDojo con importación por script. |
| Arquitectura del pipeline | PR → `ci` (lint, pruebas) + `security` (Semgrep, Bandit, pip-audit, Trivy fs, Gitleaks) + `iac` (fmt, validate, TFLint, ansible-lint, Checkov). Fusión a `main` → `image` (entrenar, construir, prueba de humo, Trivy imagen, SBOM, publicar) + `dast` (ZAP). Reportes → DefectDojo. |
| Prácticas DevOps nuevas | Infraestructura reproducible y revisable; estado remoto con bloqueo; configuración idempotente; seguridad *shift-left*; *gates* basados en política; SBOM; gestión de vulnerabilidades con SLA. |
| Decisiones registradas | ADR-0004 (herramientas de seguridad), ADR-0005 (IaC), política de vulnerabilidades, modelo de amenazas, caso de estudio Trivy, registro de excepciones. |

**Actividades de implementación por semana.**

| Semana | Avance |
| --- | --- |
| 9 | `infra/terraform/bootstrap`, `envs/dev` con ECR y bucket; nota de deriva |
| 10 | Módulo `vm`, `infra/ansible`, `scripts/demo_up.sh` y `demo_down.sh`, CloudFormation, `iac.yml`, ADR-0005 |
| 11 | Modelo de amenazas, ADR-0004, caso Trivy, `security.yml`, excepciones |
| 12 | Trivy imagen y SBOM en `image.yml`, Checkov, `dast.yml`, cabeceras, DefectDojo, política de vulnerabilidades, etiqueta `v0.3.0` |

**Entregables y criterios de aceptación del hito P-M3.**

- [ ] `scripts/demo_up.sh` deja la API respondiendo en la IP pública y `scripts/demo_down.sh` deja `terraform state list` vacío; el tiempo total queda registrado frente al del runbook manual.
- [ ] Un segundo `terraform plan` tras `apply` dice `No changes`; un segundo `ansible-playbook` termina con `changed=0`.
- [ ] Todos los workflows referencian acciones por SHA y declaran `permissions` mínimos.
- [ ] Un PR con `labs/l11/vulnerable_app.py` dentro de `src/` es bloqueado por el job `sast`.
- [ ] `main` no tiene hallazgos abiertos de severidad alta o crítica sin decisión registrada en DefectDojo.
- [ ] Cada imagen publicada tiene un SBOM CycloneDX como artefacto del workflow.
- [ ] Checkov no reporta controles fallidos sin supresión justificada.
- [ ] DefectDojo muestra la deduplicación del engagement de calibración y al menos un hallazgo cerrado automáticamente por reimportación.

### 8.6. Evaluación y validación del mes 3

**Preguntas de comprensión conceptual** (`docs/autoevaluacion/mes-3.md`):

1. ¿Por qué el archivo de estado de Terraform debe tratarse como un dato sensible?
2. ¿Qué problema resuelve el bloqueo de estado y qué pasaría sin él en un equipo de tres personas?
3. ¿Qué tarea de CrediScore corresponde a Terraform y cuál a Ansible? ¿Podría hacerse todo con una sola herramienta? ¿A qué costo?
4. ¿En qué situación elegirías CloudFormation en lugar de Terraform?
5. Explica la diferencia entre SAST, SCA y DAST con un defecto de CrediScore que solo detectaría cada uno.
6. ¿Por qué `--ignore-unfixed` es razonable en un *gate* y qué riesgo introduce?
7. ¿Qué información de contexto cambiaría la prioridad de una vulnerabilidad crítica en una dependencia de desarrollo?
8. ¿Qué hace DefectDojo al reimportar un reporte en el que un hallazgo anterior ya no aparece?

**Ejercicios prácticos sin guía.**

1. Convertir `allowed_cidr` en una lista (`list(string)`) que acepte hasta tres IPs `/32`, con validación, y usar `for_each` o expresiones de lista en el grupo de seguridad.
2. Escribir una regla Semgrep propia (archivo YAML local) que prohíba `print(` en `src/crediscore/` y exigir logs estructurados; ejecutarla en el workflow junto a los *rulesets* públicos.

**Pruebas técnicas y validación de configuraciones.**

| Verificación | Comando | Resultado esperado |
| --- | --- | --- |
| Formato de Terraform | `terraform fmt -check -recursive infra/terraform` | Código 0 |
| Validez sin backend | `terraform -chdir=infra/terraform/envs/dev init -backend=false && terraform -chdir=infra/terraform/envs/dev validate` | `Success!` |
| Linter | `tflint --recursive --chdir=infra/terraform` | Sin problemas |
| Ansible | `ansible-lint infra/ansible/deploy.yml` | Sin errores |
| CloudFormation | `aws cloudformation validate-template --template-body file://infra/cloudformation/artefactos.yaml` | Devuelve parámetros, sin error |
| Acciones fijadas | `grep -rn "uses:" .github/workflows \| grep -v "@[0-9a-f]\{40\}"` | Sin salida |
| Sin recursos huérfanos | `terraform -chdir=infra/terraform/envs/dev state list` tras `demo_down.sh` | Sin salida |
| Gates activos | Pestaña *Actions* | `security`, `iac`, `image` y `dast` en verde en `main` |

**Revisión de código.** Revisar la carpeta `infra/` con estas preguntas: ¿hay algún `0.0.0.0/0` de entrada?, ¿las versiones de Terraform y del proveedor están acotadas?, ¿algún secreto aparece en `.tf`, `.tfvars` o en el playbook sin Vault?, ¿cada supresión de Checkov tiene motivo?, ¿el playbook es idempotente?

**Criterio de avance al mes 4.** Hito P-M3 completo y las ocho preguntas respondidas con referencia a evidencias del repositorio o de DefectDojo.

## 9. Mes 4 — Entrega continua, observabilidad y MLOps

Al terminar el mes 4, una fusión a `main` entrena el modelo con trazabilidad en MLflow, lo somete a pruebas de calidad, construye y escanea la imagen y la despliega en *staging* mediante Argo CD sin intervención manual; la promoción a producción requiere aprobación. Prometheus, Grafana y Loki muestran métricas, logs y alertas probadas, incluidas las del comportamiento del modelo. Ese es el hito P-M4, equivalente a la entrega final P2 del sílabo.

### 9.1. Identificación de la etapa

| Campo | Contenido |
| --- | --- |
| Objetivo general | Cerrar el ciclo DevOps y MLOps: entrega continua con entornos controlados, observabilidad del servicio y del modelo, y reentrenamiento reproducible con *gates* de calidad. |
| Justificación | Los meses 1 a 3 produjeron artefactos verificados e infraestructura segura; falta llevarlos a ejecución sin pasos manuales y obtener retroalimentación de producción, que es el tercer "camino" de DevOps. En ML, además, el modelo se degrada aunque el código no cambie. |
| Competencias | ABET-COM-02, RA2, RA3 (GitHub Actions frente a GitLab CI frente a Azure DevOps; estrategias de despliegue) |
| Conocimientos previos | Hito P-M3; Kubernetes (L-08); métricas de clasificación (ROC-AUC, matriz de confusión) |
| Horas | 24 |

Resultados de aprendizaje medibles:

1. **RA-M4.1** Distingue integración continua, entrega continua y despliegue continuo, y elige una estrategia de despliegue justificada para CrediScore.
2. **RA-M4.2** Implementa GitOps con Argo CD: la CI actualiza la versión en un repositorio de configuración y el clúster se sincroniza; producción exige aprobación.
3. **RA-M4.3** Replica el pipeline en GitLab CI con *templates* y entornos, y lo compara con GitHub Actions y Azure Pipelines.
4. **RA-M4.4** Instrumenta métricas RED, logs estructurados y alertas; define SLO y verifica las alertas con fallos inducidos.
5. **RA-M4.5** Gestiona el ciclo de vida del modelo con MLflow (experimentos, registro, alias) y garantiza su reproducibilidad.
6. **RA-M4.6** Automatiza entrenamiento, pruebas de modelo, empaquetado y despliegue, y monitorea la deriva de datos y de predicciones.

### 9.2. Contenidos de aprendizaje

#### Tema 4.1 — Entrega continua y estrategias de despliegue (sílabo 6.7.1)

- **Importancia.** La entrega continua hace que desplegar sea un evento rutinario y reversible, no un proyecto con fecha.
- **Conceptos.** CI frente a entrega continua (siempre desplegable, despliegue con decisión humana) frente a despliegue continuo (sin decisión humana); promoción del mismo artefacto entre entornos; estrategias *rolling*, *blue-green* y *canary*; *feature flags*; rollback; medición de las métricas DORA a partir del pipeline.
- **Herramientas.** GitHub Environments (aprobadores requeridos), Argo CD.
- **Aplicación.** Despliegue continuo a *staging* y entrega continua (con aprobación) a producción.

#### Tema 4.2 — Pipelines con *templates* y entornos controlados; GitLab y Azure DevOps (sílabo 6.8)

- **Importancia.** Las organizaciones usan distintas plataformas; los conceptos (etapas, artefactos, plantillas, entornos con aprobación) son transferibles.
- **Conceptos.** GitLab CI: `stages`, jobs, `include`, `extends`, `rules`, `needs`, artefactos, `environment`, jobs manuales y entornos protegidos. Azure Pipelines: `stages`, `jobs`, `steps`, plantillas, `environments` con aprobaciones y *checks*. GitHub Actions: workflows reutilizables, *composite actions*, Environments. Diferencias de modelo de ejecución y de costo de los runners gratuitos.
- **Herramientas.** GitLab.com (plan Free), documentación de Azure Pipelines.
- **Aplicación.** Pipeline equivalente de CrediScore en GitLab.

#### Tema 4.3 — GitOps con Argo CD y Kustomize

- **Importancia.** GitOps convierte Git en la única forma de cambiar el clúster: todo cambio queda auditado y es reversible con `git revert`.
- **Conceptos.** Modelo *pull* (el clúster tira de Git) frente a *push* (la CI empuja al clúster); repositorio de aplicación frente a repositorio de configuración; *Application* de Argo CD; sincronización automática, `prune` y `selfHeal`; *overlays* de Kustomize por entorno.
- **Herramientas.** Argo CD, Kustomize, `yq`.
- **Aplicación.** El clúster kind local se sincroniza desde GitHub sin abrir ningún puerto: ventaja directa del modelo *pull*.

#### Tema 4.4 — Monitoreo y observabilidad (sílabo 6.11.3)

- **Importancia.** Sin observabilidad, la primera noticia de una falla es la queja de un usuario.
- **Conceptos.** Métricas, logs y trazas; métodos RED (tasa, errores, duración) y USE; modelo de datos de Prometheus (series, etiquetas, cardinalidad), *scraping* y PromQL (`rate`, `sum by`, `histogram_quantile`); paneles de Grafana como código (*provisioning*); logs estructurados en JSON y consultas LogQL; reglas de alerta y Alertmanager; SLI, SLO y presupuesto de error; OpenTelemetry como estándar de instrumentación.
- **Herramientas.** prometheus-client, Prometheus, Alertmanager, Grafana, Loki, Grafana Alloy.
- **Aplicación.** Panel RED de CrediScore, alertas de disponibilidad, errores y latencia, y métricas de negocio del modelo.

#### Tema 4.5 — Fundamentos de MLOps y ciclo de vida del modelo (sílabo 6.13)

- **Importancia.** En ML se versionan tres cosas (código, datos y modelo) y el sistema puede fallar sin errores visibles: el modelo simplemente se equivoca más.
- **Conceptos.** Relación MLOps–DevOps (CI, CD y entrenamiento continuo); fases: definición del problema, datos, entrenamiento, evaluación, despliegue, monitoreo y reentrenamiento; niveles de madurez 0, 1 y 2 según Google Cloud; *model cards*; riesgos éticos en *scoring* crediticio.
- **Herramientas.** MLflow.
- **Aplicación.** Llevar CrediScore del nivel 0 (entrenamiento manual del mes 1) al nivel 1 (pipeline de entrenamiento automatizado).

#### Tema 4.6 — MLflow: seguimiento, registro y reproducibilidad (sílabo 6.14.1 y 6.14.3)

- **Importancia.** Sin registro de experimentos, nadie puede responder qué datos, parámetros y código produjeron el modelo en producción.
- **Conceptos.** Experimentos y *runs*; parámetros, métricas, artefactos y etiquetas; firma del modelo y ejemplo de entrada; registro de modelos, versiones y alias (`champion`, `challenger`); reproducibilidad: semilla, *hash* de datos, archivo de bloqueo, commit de Git y *digest* de la imagen.
- **Herramientas.** MLflow 3 (servidor de tracking con SQLite y artefactos locales).
- **Aplicación.** Cada entrenamiento de CrediScore queda registrado y el modelo servido apunta a una versión concreta.

#### Tema 4.7 — Pruebas de modelos y datos (sílabo 6.14.3)

- **Importancia.** Las pruebas unitarias no detectan que un modelo empeoró o que los datos cambiaron de formato.
- **Conceptos.** Validación de datos (esquema, nulos, rangos); *gate* de calidad mínima y de no regresión frente al modelo vigente; pruebas direccionales y de invariancia; métricas de equidad por grupo como señal, no como *gate* automático; determinismo.
- **Herramientas.** pytest, scikit-learn.
- **Aplicación.** Suite `tests/model/` que el pipeline ejecuta antes de construir la imagen.

#### Tema 4.8 — Despliegue, CI/CD, seguridad y monitoreo de modelos (sílabo 6.14.2, 6.14.4 y 6.14.5)

- **Importancia.** El modelo es un artefacto más del pipeline, con riesgos propios: carga de archivos serializados, deriva de datos y decisiones que afectan a personas.
- **Conceptos.** Servir el modelo con FastAPI dentro de la imagen; metadatos de versión expuestos por la API; integridad del artefacto (los archivos *pickle*/joblib ejecutan código al cargarse: solo cargar artefactos propios y verificados por *hash*); deriva de datos (PSI) y de predicciones; monitoreo con etiquetas retrasadas; criterios de reentrenamiento.
- **Herramientas.** FastAPI, Docker, GitHub Actions, Prometheus, Grafana.
- **Aplicación.** Pipeline de ML con *gate*, endpoint `/model-info`, verificación de *hash* al cargar, alerta de distribución de decisiones y reporte de deriva.

### 9.3. Actividades de aprendizaje autodidacta

#### A-4.1 — Estrategia de despliegue para CrediScore (Investigación · semana 13 · 0,5 h)

1. **Objetivo.** Elegir y justificar cómo se libera una versión nueva (RA-M4.1).
2. **Problema.** Un modelo nuevo puede aprobar o rechazar más créditos que el anterior; liberarlo a todos de golpe es arriesgado.
3. **Conceptos.** *Rolling*, *blue-green*, *canary*, *shadow*, *feature flags*.
4. **Instrucciones.** Comparar las cuatro estrategias por: costo de recursos, velocidad de rollback, exposición al riesgo y complejidad en kind. Considerar el despliegue en sombra (el modelo nuevo predice en paralelo sin decidir) para cambios de modelo.
5. **Herramientas.** Editor.
6. **Recursos.** Documentación de Kubernetes sobre Deployments; roadmap Kubernetes, nodo *Deployment Patterns*.
7. **Implementación.** `docs/adr/0006-estrategia-de-despliegue.md`.
8. **Evidencias.** ADR fusionado.
9. **Verificación.** El ADR distingue la estrategia para cambios de código de la estrategia para cambios de modelo.

#### A-4.2 — Comparativa de plataformas de CI/CD (Investigación · semana 13 · 0,5 h)

1. **Objetivo.** Evaluar GitHub Actions, GitLab CI y Azure Pipelines con evidencia propia (RA3).
2. **Problema.** La elección de plataforma condiciona costos y portabilidad durante años.
3. **Conceptos.** Runners alojados y propios, plantillas, entornos con aprobación, registry integrado, cuotas gratuitas.
4. **Instrucciones.** Tras el L-13, construir una tabla con: sintaxis, mecanismo de plantillas, entornos y aprobaciones, registry integrado, cuota gratuita vigente (verificada en la página oficial) y tiempo real de ejecución del pipeline equivalente.
5. **Herramientas.** Los dos pipelines del L-13; el YAML de Azure de referencia.
6. **Recursos.** Documentación de GitLab CI/CD; documentación de Azure Pipelines (YAML, templates, environments).
7. **Implementación.** `docs/adr/0007-plataforma-ci-cd.md`.
8. **Evidencias.** ADR con enlaces a las ejecuciones en GitHub y GitLab.
9. **Verificación.** Cada afirmación de cuota cita la página oficial y su fecha de consulta.

#### A-4.3 — SLO de CrediScore (Investigación · semana 14 · 0,5 h)

1. **Objetivo.** Definir objetivos de servicio medibles antes de configurar alertas (RA-M4.4).
2. **Problema.** Alertar por cualquier error genera ruido; alertar sin objetivo no dice cuándo actuar.
3. **Conceptos.** SLI, SLO, presupuesto de error, alertas basadas en síntomas.
4. **Instrucciones.** Definir dos SLI (disponibilidad: proporción de respuestas no 5xx; latencia: proporción de peticiones a `/predict` bajo un umbral) y proponer un SLO para cada uno con su ventana. Los valores son una decisión de diseño: justificarlos con la línea base medida en el L-14.
5. **Herramientas.** Editor, Prometheus.
6. **Recursos.** Google SRE Book, capítulo *Service Level Objectives*.
7. **Implementación.** `docs/operacion/slo.md`; las alertas del L-14 derivan de estos valores.
8. **Evidencias.** Documento con consultas PromQL de cada SLI.
9. **Verificación.** Cada alerta del L-14 referencia un SLO.

#### A-4.4 — *Model card* de CrediScore (Implementación · semana 16 · 0,5 h)

1. **Objetivo.** Documentar uso previsto, datos, métricas, limitaciones y consideraciones éticas del modelo.
2. **Problema.** Un modelo de crédito sin documentación puede usarse fuera de su propósito o discriminar sin que nadie lo note.
3. **Conceptos.** *Model cards*; datos de entrenamiento y su antigüedad; métricas por grupo; uso fuera de alcance.
4. **Instrucciones.** Leer el artículo original de *model cards* y completar las secciones con datos del run de MLflow del modelo `champion`.
5. **Herramientas.** MLflow UI.
6. **Recursos.** Mitchell et al., *Model Cards for Model Reporting* (arXiv 1810.03993); página del dataset credit-g en OpenML.
7. **Implementación.** `docs/model-card.md`, incluida la exclusión de `personal_status` y `foreign_worker` y el resultado de la métrica de equidad por edad del L-15.
8. **Evidencias.** Documento fusionado.
9. **Verificación.** Indica explícitamente que el dataset es histórico y de otro país, por lo que el modelo no es apto para decisiones reales.

#### A-4.5 — Medición final de métricas DORA (Investigación · semana 16 · 0,5 h)

1. **Objetivo.** Cerrar el ciclo iniciado en A-1.1 midiendo el desempeño de entrega real.
2. **Problema.** Sin medición, no se sabe si el programa mejoró algo.
3. **Conceptos.** Las cuatro métricas DORA y sus fuentes de datos.
4. **Instrucciones.** Con la GitHub CLI, obtener: despliegues a *staging* en las semanas 13 a 16 (commits del bot en el repositorio GitOps), tiempo desde la apertura de un PR hasta su despliegue (mediana de los últimos 10), proporción de despliegues seguidos de un `revert` o rollback, y tiempo de recuperación del fallo inducido en el L-14.
5. **Herramientas.** `gh`, `jq`.
6. **Recursos.** Guía de métricas de dora.dev.
7. **Implementación.** `scripts/dora.sh` y la tabla "antes / después" en el informe final.
8. **Evidencias.** Salida del script.
9. **Verificación.** Cada métrica indica su fuente y el periodo medido.

### 9.4. Laboratorios técnicos

#### L-13 — GitOps con Argo CD, entornos con aprobación y pipeline equivalente en GitLab (semana 13 · 3 h)

- **Objetivo.** Automatizar el despliegue a *staging*, exigir aprobación para producción y replicar el pipeline en GitLab con *templates*.
- **Escenario técnico.** Cada fusión a `main` debe llegar a *staging* en minutos; producción solo con aprobación explícita y siempre con un artefacto ya probado en *staging*.
- **Requisitos previos.** L-08 (clúster kind), `image.yml` publicando `sha-*`; temas 4.1 a 4.3.
- **Entorno.** kind con 6 GB de RAM libres; GitHub; cuenta gratuita en GitLab.com.
- **Herramientas.** Argo CD, Kustomize, `yq`, GitHub Environments, GitLab CI.

Por qué un repositorio de configuración separado (`crediscore-gitops`): las reglas de rama de `crediscore` exigen PR y checks, de modo que la CI no puede escribir en `main`; además, separar código y configuración evita que un cambio de réplicas dispare el pipeline de build. Es la práctica recomendada por la documentación de Argo CD.

**Paso 1 — Repositorio de configuración.** Crear el repositorio público `crediscore-gitops` con esta estructura (la base se copia de `k8s/base` sin `namespace.yaml` ni la línea `namespace:` de su `kustomization.yaml`):

```text
crediscore-gitops/
├── base/                     # configmap.yaml, postgres.yaml, api.yaml, kustomization.yaml
├── overlays/
│   ├── staging/kustomization.yaml
│   └── production/kustomization.yaml
└── argocd/
    ├── staging.yaml
    └── production.yaml
```

`overlays/staging/kustomization.yaml`:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: crediscore-staging
resources: [../../base]
images:
  - name: crediscore
    newName: ghcr.io/<usuario>/crediscore
    newTag: sha-0000000          # lo actualiza la CI en cada fusión a main
```

`overlays/production/kustomization.yaml` (sin NodePort, para no chocar con *staging* en el mismo clúster):

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
namespace: crediscore-prod
resources: [../../base]
images:
  - name: crediscore
    newName: ghcr.io/<usuario>/crediscore
    newTag: sha-0000000          # solo cambia mediante el workflow "promote" aprobado
patches:
  - target: { kind: Service, name: crediscore-api }
    patch: |-
      - op: replace
        path: /spec/type
        value: ClusterIP
      - op: remove
        path: /spec/ports/0/nodePort
```

`argocd/staging.yaml` (sincronización automática):

```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: crediscore-staging
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://github.com/<usuario>/crediscore-gitops.git
    targetRevision: main
    path: overlays/staging
  destination:
    server: https://kubernetes.default.svc
    namespace: crediscore-staging
  syncPolicy:
    automated:
      prune: true       # borra del clúster lo que se borró de Git
      selfHeal: true    # revierte cambios manuales hechos con kubectl
    syncOptions: [CreateNamespace=true]
```

`argocd/production.yaml` es igual con `name: crediscore-prod`, `path: overlays/production`, `namespace: crediscore-prod` y **sin** el bloque `automated`: la sincronización de producción se dispara a mano desde la interfaz de Argo CD tras revisar el diff.

**Paso 2 — Instalar Argo CD en kind.**

```bash
kind delete cluster --name crediscore && kind create cluster --config k8s/kind-config.yaml
kubectl create namespace argocd
# Fijar una versión estable concreta (ver releases de argoproj/argo-cd) en lugar de "stable"
kubectl apply -n argocd --server-side --force-conflicts \
  -f https://raw.githubusercontent.com/argoproj/argo-cd/<versión>/manifests/install.yaml
kubectl -n argocd rollout status deploy/argocd-server
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo
kubectl -n argocd port-forward svc/argocd-server 8443:443   # https://localhost:8443, usuario admin
```

**Paso 3 — Secretos por entorno y aplicaciones.**

```bash
for ns in crediscore-staging crediscore-prod; do
  kubectl create namespace "$ns"
  kubectl -n "$ns" create secret generic crediscore-db \
    --from-literal=POSTGRES_PASSWORD="$(openssl rand -hex 16)"
done
kubectl apply -f argocd/staging.yaml -f argocd/production.yaml   # desde el repo crediscore-gitops
```

Los Secrets se crean fuera de Git a propósito. **\[Opcional\]** Sealed Secrets permite versionarlos cifrados.

**Paso 4 — Entornos en GitHub.** En `crediscore`, *Settings → Environments*: crear `staging` (sin reglas) y `production` con *Required reviewers* (uno mismo, o un compañero si se trabaja en grupo). Crear un token de acceso de grano fino con permiso *Contents: Read and write* **solo** sobre `crediscore-gitops`, con vencimiento de 90 días, y guardarlo como secreto `GITOPS_TOKEN` del repositorio.

**Paso 5 — Despliegue continuo a *staging*.** Añadir al final de `image.yml`:

```yaml
  promote-staging:
    needs: build-test-push
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-24.04
    environment: staging
    steps:
      - uses: actions/checkout@<SHA>
        with:
          repository: <usuario>/crediscore-gitops
          token: ${{ secrets.GITOPS_TOKEN }}
      - name: Actualizar la versión de staging
        run: |
          TAG="sha-${GITHUB_SHA::7}"     # mismo formato que docker/metadata-action
          yq -i ".images[0].newTag = \"$TAG\"" overlays/staging/kustomization.yaml
          git config user.name "crediscore-bot"
          git config user.email "crediscore-bot@users.noreply.github.com"
          git commit -am "deploy(staging): $TAG" && git push
```

**Paso 6 — Entrega continua a producción con aprobación.** `.github/workflows/promote.yml`:

```yaml
name: promote
on:
  workflow_dispatch:
    inputs:
      tag:
        description: "Etiqueta ya validada en staging (sha-xxxxxxx)"
        required: true
permissions:
  contents: read
jobs:
  production:
    runs-on: ubuntu-24.04
    environment: production          # el job espera la aprobación configurada
    steps:
      - name: Validar la entrada y que la imagen exista
        env:
          TAG: ${{ inputs.tag }}       # nunca interpolar entradas directamente en run:
        run: |
          [[ "$TAG" =~ ^sha-[0-9a-f]{7}$ ]] || { echo "Etiqueta inválida"; exit 1; }
          docker manifest inspect "ghcr.io/${{ github.repository }}:$TAG" > /dev/null
      - uses: actions/checkout@<SHA>
        with:
          repository: <usuario>/crediscore-gitops
          token: ${{ secrets.GITOPS_TOKEN }}
      - name: Actualizar la versión de producción
        env:
          TAG: ${{ inputs.tag }}
        run: |
          yq -i ".images[0].newTag = \"$TAG\"" overlays/production/kustomization.yaml
          git config user.name "crediscore-bot"
          git config user.email "crediscore-bot@users.noreply.github.com"
          git commit -am "deploy(production): $TAG" && git push
```

Por qué la entrada pasa por `env`: `${{ inputs.tag }}` dentro de `run:` se sustituye como texto antes de ejecutar Bash, así que una entrada maliciosa podría inyectar comandos. La validación con expresión regular añade una segunda barrera.

**Paso 7 — Recorrer el flujo completo.**

1. Fusionar un cambio visible (por ejemplo, `version="0.4.0"` en `FastAPI(...)`).
2. Observar: `ci` y `security` en el PR; tras la fusión, `image` (con escaneo) y `promote-staging`; un commit nuevo en `crediscore-gitops`.
3. En Argo CD, `crediscore-staging` pasa a `OutOfSync` y luego a `Synced/Healthy` (Argo CD consulta Git cada pocos minutos; el botón *Refresh* fuerza la consulta).
4. Ejecutar `scripts/smoke_test.sh http://localhost:8080` (pruebas de `/health`, `/ready` y `/predict`; el script devuelve código distinto de 0 ante cualquier fallo).
5. Lanzar `promote` con la misma etiqueta, aprobarlo y sincronizar `crediscore-prod` en Argo CD.
6. *Self-heal*: `kubectl -n crediscore-staging scale deploy crediscore-api --replicas=5` y observar cómo Argo CD lo devuelve a 2.
7. Rollback por Git: `git revert` del último commit del bot en `crediscore-gitops` y observar la vuelta a la versión anterior.

**Paso 8 — El mismo pipeline en GitLab CI.** Crear un proyecto vacío en GitLab.com, añadirlo como segundo remoto (`git remote add gitlab git@gitlab.com:<usuario>/crediscore.git`) y empujar `main`. GitLab Free incluye 400 minutos de cómputo al mes en sus runners; este pipeline consume unos pocos minutos por ejecución.

`ci-templates/python.yml` (plantilla reutilizable):

```yaml
.uv-job:
  image: ghcr.io/astral-sh/uv:<versión>-python3.12-bookworm-slim
  variables:
    UV_CACHE_DIR: .uv-cache
  cache:
    key:
      files: [uv.lock]
    paths: [.uv-cache]
  before_script:
    - uv sync --locked
```

`.gitlab-ci.yml`:

```yaml
include:
  - local: ci-templates/python.yml

stages: [lint, test, train, package, deploy]

lint:
  extends: .uv-job
  stage: lint
  script:
    - uv run ruff check .
    - uv run ruff format --check .

test:
  extends: .uv-job
  stage: test
  script:
    - uv run pytest --junitxml=report.xml
  artifacts:
    when: always
    reports:
      junit: report.xml            # GitLab muestra las pruebas en el merge request

train:
  extends: .uv-job
  stage: train
  script:
    - uv run python -m crediscore.ml.train
  artifacts:
    paths: [models/]               # pasa el modelo al job siguiente
    expire_in: 1 day

build-image:
  stage: package
  image: docker:<versión>
  services: ["docker:<versión>-dind"]
  needs: [train]
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
  script:
    - echo "$CI_REGISTRY_PASSWORD" | docker login -u "$CI_REGISTRY_USER" --password-stdin "$CI_REGISTRY"
    - docker build -t "$CI_REGISTRY_IMAGE:sha-$CI_COMMIT_SHORT_SHA" .
    - docker push "$CI_REGISTRY_IMAGE:sha-$CI_COMMIT_SHORT_SHA"

deploy-staging:
  stage: deploy
  image: alpine:<versión>
  needs: [build-image]
  environment:
    name: staging
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
      when: manual                 # despliegue con decisión humana
  script:
    - echo "Aquí se actualizaría el repositorio GitOps con sha-$CI_COMMIT_SHORT_SHA"
```

Observar en *Build → Pipelines* el grafo de etapas, el reporte JUnit y el job manual; en *Operate → Environments*, el historial de despliegues de `staging`. Nota: los entornos protegidos (aprobación obligatoria) son una función de los planes de pago de GitLab; en Free se usa el job manual.

**Paso 9 — Referencia de Azure Pipelines (lectura comparada, no se ejecuta).** Las organizaciones nuevas de Azure DevOps deben solicitar el paralelismo gratuito y la aprobación tarda días, por lo que el programa lo estudia sobre este YAML equivalente:

```yaml
# azure-pipelines.yml — referencia para comparar
trigger: [main]
stages:
  - stage: CI
    jobs:
      - job: test
        pool: { vmImage: ubuntu-latest }
        steps:
          - template: ci-templates/azure-uv-steps.yml   # equivalente a extends/include
          - script: uv run pytest
  - stage: DeployStaging
    dependsOn: CI
    jobs:
      - deployment: staging
        environment: crediscore-staging   # aprobaciones y checks se configuran en el environment
        strategy:
          runOnce:
            deploy:
              steps:
                - script: echo "Actualizar el repositorio GitOps"
```

- **Resultado esperado.** Una fusión llega sola a *staging*; producción solo tras aprobación; el clúster se autocorrige y se revierte con Git; GitLab ejecuta el pipeline equivalente.
- **Pruebas de validación.** Tiempo desde la fusión hasta `Synced/Healthy` en *staging* medido y anotado; el workflow `promote` queda en espera hasta aprobarlo; el escalado manual se revierte solo; el pipeline de GitLab termina en verde con el job manual pendiente.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `Permission denied` al hacer push al repositorio GitOps | Token sin permiso de escritura o sobre otro repositorio | Regenerar el token con *Contents: Read and write* sobre `crediscore-gitops` |
| Argo CD muestra `ComparisonError` | Ruta o `kustomization.yaml` inválidos | `kubectl kustomize overlays/staging` localmente para ver el error |
| Pods de producción en `CreateContainerConfigError` | Falta el Secret en `crediscore-prod` | Paso 3 |
| `provided port is already allocated` | Dos Services con el mismo NodePort | El parche de producción lo convierte en ClusterIP |
| Argo CD tarda en detectar el cambio | Consulta periódica de Git | Botón *Refresh* o esperar el ciclo de reconciliación |
| El job `build-image` de GitLab falla al conectar con Docker | Servicio `dind` no disponible | Revisar que `services` y la versión de `image` coinciden |

- **Evidencias.** Captura de Argo CD con ambas aplicaciones `Synced/Healthy`; historial de commits del bot; ejecución de `promote` con la aprobación registrada; enlace al pipeline de GitLab; salida de `smoke_test.sh`.

#### L-14 — Métricas, logs, paneles y alertas (semana 14 · 3 h)

- **Objetivo.** Instrumentar CrediScore y construir un stack de observabilidad que detecte caídas, errores y lentitud, verificado con fallos inducidos.
- **Escenario técnico.** La cooperativa necesita saber, antes que los usuarios, si la API está caída, falla o responde lento, y cómo se distribuyen las decisiones del modelo.
- **Requisitos previos.** Tema 4.4; A-4.3 en borrador; Compose del L-06.
- **Entorno.** Docker Compose. Se usa Compose y no Kubernetes para ver cada archivo de configuración sin capas intermedias y para caber en 8 GB de RAM. **\[Opcional\]** El equivalente en kind es el chart `kube-prometheus-stack` con un `ServiceMonitor`.
- **Herramientas.** prometheus-client, Prometheus, Alertmanager, Grafana, Loki, Grafana Alloy.

**Paso 1 — Instrumentar la aplicación.** `uv add prometheus-client` y crear `src/crediscore/observability.py`:

```python
import json
import logging

from prometheus_client import Counter, Histogram

# Métricas RED del servicio
REQUESTS = Counter("http_requests_total", "Peticiones HTTP", ["method", "path", "status"])
LATENCY = Histogram("http_request_duration_seconds", "Duración de las peticiones", ["method", "path"])

# Métricas de negocio y del modelo (se usan también para monitorear deriva en el L-16)
PREDICTIONS = Counter("crediscore_predictions_total", "Decisiones emitidas",
                      ["decision", "model_version"])
PROB_BAD = Histogram("crediscore_prob_bad", "Probabilidad de impago predicha",
                     buckets=[i / 10 for i in range(1, 11)])


class JsonFormatter(logging.Formatter):
    """Un objeto JSON por línea: Loki y jq pueden filtrar por campo."""

    def format(self, record: logging.LogRecord) -> str:
        data = {"ts": self.formatTime(record), "level": record.levelname,
                "logger": record.name, "msg": record.getMessage()}
        data.update(getattr(record, "fields", {}))
        return json.dumps(data, ensure_ascii=False)


def setup_logging() -> None:
    handler = logging.StreamHandler()
    handler.setFormatter(JsonFormatter())
    root = logging.getLogger()
    root.handlers = [handler]
    root.setLevel(logging.INFO)
```

Cambios en `main.py`:

```python
import logging
import time

from prometheus_client import make_asgi_app

from crediscore.observability import LATENCY, PREDICTIONS, PROB_BAD, REQUESTS, setup_logging

setup_logging()
logger = logging.getLogger("crediscore")
app.mount("/metrics", make_asgi_app())       # endpoint que Prometheus consulta


@app.middleware("http")
async def metrics_and_logs(request, call_next):
    start = time.perf_counter()
    status = 500                             # si la app lanza una excepción, cuenta como 500
    try:
        response = await call_next(request)
        status = response.status_code
        return response
    finally:
        route = request.scope.get("route")
        path = route.path if route else "otra"   # plantilla de ruta: evita etiquetas con IDs (cardinalidad)
        elapsed = time.perf_counter() - start
        REQUESTS.labels(request.method, path, str(status)).inc()
        LATENCY.labels(request.method, path).observe(elapsed)
        logger.info("request", extra={"fields": {"method": request.method, "path": path,
                                                 "status": status,
                                                 "duration_ms": round(elapsed * 1000, 1)}})
```

Y dentro de `predict`, justo antes del `return`: `PREDICTIONS.labels(decision, s.model_version).inc()` y `PROB_BAD.observe(prob)`. Añadir una prueba unitaria que llame a `/predict` y verifique que `/metrics` contiene `crediscore_predictions_total`.

**Paso 2 — Configuración del stack.**

```text
observability/
├── prometheus/
│   ├── prometheus.yml
│   └── alerts.yml
├── alertmanager/alertmanager.yml
├── alloy/config.alloy
└── grafana/
    ├── provisioning/datasources/datasources.yml
    ├── provisioning/dashboards/dashboards.yml
    └── dashboards/crediscore.json     # exportado desde Grafana en el paso 5
```

`observability/prometheus/prometheus.yml`:

```yaml
global:
  scrape_interval: 15s
  evaluation_interval: 15s
rule_files: [/etc/prometheus/alerts.yml]
alerting:
  alertmanagers:
    - static_configs: [{ targets: ["alertmanager:9093"] }]
scrape_configs:
  - job_name: crediscore
    static_configs: [{ targets: ["api:8000"] }]   # nombre del servicio en Compose
```

`observability/prometheus/alerts.yml` (los umbrales son propuestas: ajustarlos a los SLO de A-4.3):

```yaml
groups:
  - name: crediscore
    rules:
      - alert: CrediScoreCaido
        expr: up{job="crediscore"} == 0
        for: 1m
        labels: { severity: critical }
        annotations:
          summary: "Prometheus no puede consultar la API desde hace 1 minuto"
      - alert: TasaDeErroresAlta
        expr: |
          sum(rate(http_requests_total{job="crediscore",status=~"5.."}[5m]))
            / sum(rate(http_requests_total{job="crediscore"}[5m])) > 0.05
        for: 2m
        labels: { severity: warning }
        annotations:
          summary: "Más del 5 % de respuestas 5xx (SLO de disponibilidad en riesgo)"
      - alert: LatenciaAlta
        expr: |
          histogram_quantile(0.95, sum by (le) (
            rate(http_request_duration_seconds_bucket{job="crediscore",path="/predict"}[5m]))) > 0.5
        for: 5m
        labels: { severity: warning }
        annotations:
          summary: "El percentil 95 de /predict supera 500 ms"
```

`observability/alertmanager/alertmanager.yml` (sin canal externo: las alertas se ven en la interfaz de Alertmanager; conectar correo o Slack es **\[Opcional\]**):

```yaml
route:
  receiver: registro
  group_by: [alertname]
receivers:
  - name: registro
```

`observability/alloy/config.alloy` (Alloy lee los logs de los contenedores y los envía a Loki):

```text
discovery.docker "contenedores" {
  host = "unix:///var/run/docker.sock"
}

discovery.relabel "contenedores" {
  targets = []
  rule {
    source_labels = ["__meta_docker_container_name"]
    regex         = "/(.*)"
    target_label  = "container"
  }
}

loki.source.docker "contenedores" {
  host          = "unix:///var/run/docker.sock"
  targets       = discovery.docker.contenedores.targets
  relabel_rules = discovery.relabel.contenedores.rules
  forward_to    = [loki.write.local.receiver]
}

loki.write "local" {
  endpoint {
    url = "http://loki:3100/loki/api/v1/push"
  }
}
```

`observability/grafana/provisioning/datasources/datasources.yml`:

```yaml
apiVersion: 1
datasources:
  - { name: Prometheus, type: prometheus, url: "http://prometheus:9090", isDefault: true }
  - { name: Loki, type: loki, url: "http://loki:3100" }
```

`observability/grafana/provisioning/dashboards/dashboards.yml`:

```yaml
apiVersion: 1
providers:
  - name: crediscore
    type: file
    options: { path: /var/lib/grafana/dashboards }
```

**Paso 3 — `compose.observability.yaml`.** Se combina con el `compose.yaml` del proyecto. Fijar en cada imagen una versión concreta.

```yaml
services:
  prometheus:
    image: prom/prometheus:<versión>
    volumes:
      - ./observability/prometheus:/etc/prometheus:ro
    ports: ["9090:9090"]
  alertmanager:
    image: prom/alertmanager:<versión>
    command: ["--config.file=/etc/alertmanager/alertmanager.yml"]
    volumes:
      - ./observability/alertmanager:/etc/alertmanager:ro
    ports: ["9093:9093"]
  loki:
    image: grafana/loki:<versión>
    command: ["-config.file=/etc/loki/local-config.yaml"]   # configuración incluida en la imagen
    ports: ["3100:3100"]
  alloy:
    image: grafana/alloy:<versión>
    command: ["run", "--server.http.listen-addr=0.0.0.0:12345", "/etc/alloy/config.alloy"]
    volumes:
      - ./observability/alloy/config.alloy:/etc/alloy/config.alloy:ro
      - /var/run/docker.sock:/var/run/docker.sock:ro
    ports: ["12345:12345"]
  grafana:
    image: grafana/grafana:<versión>
    environment:
      GF_SECURITY_ADMIN_PASSWORD: ${GRAFANA_PASSWORD:?Define GRAFANA_PASSWORD en .env}
    volumes:
      - ./observability/grafana/provisioning:/etc/grafana/provisioning:ro
      - ./observability/grafana/dashboards:/var/lib/grafana/dashboards:ro
    ports: ["3000:3000"]
```

```bash
echo "GRAFANA_PASSWORD=$(openssl rand -hex 12)" >> .env
docker compose -f compose.yaml -f compose.observability.yaml up -d --build
# Prometheus:   http://localhost:9090/targets  -> crediscore UP
# Alertmanager: http://localhost:9093
# Grafana:      http://localhost:3000 (admin / contraseña de .env)
# Alloy:        http://localhost:12345 (grafo de componentes)
```

Montar el socket de Docker en Alloy le da control sobre el daemon: se acepta en un entorno local de aprendizaje y se monta en solo lectura; en producción se usa el agente del orquestador.

**Paso 4 — Generar tráfico realista.** `scripts/load.sh`:

```bash
#!/usr/bin/env bash
# load.sh — envía N solicitudes a la API (10 % inválidas) para alimentar métricas y logs.
set -euo pipefail
URL="${1:-http://localhost:8000}"
N="${2:-300}"
for i in $(seq 1 "$N"); do
  if (( i % 10 == 0 )); then body='{"duration": -1}'; else body=@docs/ejemplos/solicitud.json; fi
  curl -s -o /dev/null -X POST "$URL/applications" -H 'Content-Type: application/json' -d "$body" &
  (( i % 20 == 0 )) && wait      # 20 peticiones concurrentes como máximo
done
wait
```

**Paso 5 — Panel RED en Grafana (como código).** Crear un panel por consulta y exportar el dashboard (*Share → Export → Save to file*) a `observability/grafana/dashboards/crediscore.json`:

| Panel | Consulta |
| --- | --- |
| Tasa (peticiones/s) | `sum by (path) (rate(http_requests_total{job="crediscore"}[1m]))` |
| Errores (proporción 5xx) | `sum(rate(http_requests_total{status=~"5.."}[5m])) / sum(rate(http_requests_total[5m]))` |
| Duración p95 por ruta | `histogram_quantile(0.95, sum by (le, path) (rate(http_request_duration_seconds_bucket[5m])))` |
| Decisiones por tipo | `sum by (decision) (rate(crediscore_predictions_total[5m]))` |
| Distribución del riesgo | `sum by (le) (rate(crediscore_prob_bad_bucket[15m]))` (visualización *heatmap* o barras) |
| Logs de error (Loki) | `{container=~".*api.*"} \| json \| status >= 500` |

**Paso 6 — Inducir fallos y verificar alertas.**

1. **Errores:** ejecutar `scripts/load.sh` en bucle y detener la base (`docker compose stop db`). `/applications` empieza a devolver 500; tras unos 2 minutos, `TasaDeErroresAlta` pasa a *Firing* en Prometheus (`/alerts`) y aparece en Alertmanager. En Loki, filtrar los logs con `status >= 500` y encontrar la causa. Reanudar la base y anotar el tiempo de recuperación (dato para A-4.5).
2. **Caída:** `docker compose stop api`. `CrediScoreCaido` debe dispararse en aproximadamente 1 minuto.
3. **Latencia:** añadir temporalmente `time.sleep(0.8)` en `predict`, reconstruir, generar carga y observar `LatenciaAlta`. Revertir.

- **Resultado esperado.** Panel RED con datos reales, logs consultables por campo y tres alertas verificadas.
- **Pruebas de validación.** `docker run --rm --entrypoint promtool -v "$PWD/observability/prometheus:/p" prom/prometheus:<versión> check rules /p/alerts.yml` sin errores; target `crediscore` en estado `UP`; cada alerta alcanzó *Firing* y volvió a *Inactive* tras la recuperación; el dashboard se carga solo al recrear Grafana (provisioning).

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| Target `crediscore` en `DOWN` | Nombre de servicio o puerto incorrecto | Desde Prometheus el host es `api:8000`, no `localhost` |
| `/metrics` devuelve 404 o redirige | Montaje con barra final | Consultar `http://localhost:8000/metrics/`; ajustar `metrics_path` si hace falta |
| No llegan logs a Loki | Alloy sin acceso al socket | Revisar el volumen del socket y los logs de `alloy` |
| Miles de series en Prometheus | Etiqueta `path` con IDs (`/applications/123`) | Usar la plantilla de ruta (`route.path`), como en el paso 1 |
| La alerta nunca se dispara | `for:` mayor que la duración del fallo | Mantener el fallo más tiempo que el valor de `for` |

- **Evidencias.** Capturas del panel durante cada fallo; capturas de las alertas en Alertmanager; consulta de Loki que muestra la causa del error; `docs/operacion/slo.md` con la línea base medida.

#### L-15 — Experimentos, registro de modelos y pruebas de calidad con MLflow (semana 15 · 3 h)

- **Objetivo.** Registrar cada entrenamiento con sus datos, parámetros, métricas y código; promover un modelo mediante alias; y definir las pruebas que un modelo debe pasar antes de servirse.
- **Escenario técnico.** La cooperativa pregunta qué modelo decidió una solicitud de hace un mes y con qué datos se entrenó. Hoy no hay respuesta.
- **Requisitos previos.** Temas 4.5 a 4.7; `train.py` del mes 1.
- **Entorno.** Docker Compose (servicio `mlflow` en un perfil); Python con el grupo de dependencias `ml`.
- **Herramientas.** MLflow 3, scikit-learn, pytest.

**Paso 1 — Servidor de MLflow en Compose.** Añadir a `compose.yaml` (el perfil evita que arranque si no se pide):

```yaml
  mlflow:
    image: ghcr.io/mlflow/mlflow:<versión>
    profiles: [mlops]
    command: >
      mlflow server --host 0.0.0.0 --port 5000
      --backend-store-uri sqlite:////mlflow/mlflow.db
      --artifacts-destination /mlflow/artifacts
    volumes:
      - mlflow-data:/mlflow
    ports: ["5000:5000"]
```

(y `mlflow-data:` en la sección `volumes`). Levantar con `docker compose --profile mlops up -d mlflow` y abrir `http://localhost:5000`.

**Paso 2 — Dependencias fuera de la imagen de producción.** `uv add --group ml mlflow`. El grupo `ml` no se instala en el Dockerfile (`uv sync --no-dev` solo incluye las dependencias principales), así la imagen de la API no crece con el servidor de MLflow.

**Paso 3 — Pipeline de entrenamiento con seguimiento.** `src/crediscore/ml/pipeline.py`:

```python
"""Entrena, registra en MLflow y exporta el modelo con sus metadatos."""

import argparse
import hashlib
import json
import subprocess
from pathlib import Path

import joblib
import mlflow
from mlflow.models import infer_signature
from sklearn.metrics import roc_auc_score
from sklearn.model_selection import train_test_split

from crediscore.ml.drift import build_reference
from crediscore.ml.features import CATEGORICAL, NUMERIC, TARGET
from crediscore.ml.train import SEED, build_pipeline, load_data

MODEL_NAME = "crediscore"
APPROVE_BELOW = 0.30   # mismo umbral que la política de la API


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def git_commit() -> str:
    try:
        return subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
    except (OSError, subprocess.CalledProcessError):
        return "desconocido"


def main() -> None:  # pragma: no cover  (se valida con las pruebas de modelo)
    p = argparse.ArgumentParser()
    p.add_argument("--data", default="data/raw/credit-g.csv")
    p.add_argument("--out", default="models")
    p.add_argument("--C", type=float, default=1.0, help="regularización inversa")
    p.add_argument("--register", action="store_true", help="registrar en el Model Registry")
    args = p.parse_args()

    data_path, out = Path(args.data), Path(args.out)
    df = load_data(data_path)
    X, y = df[NUMERIC + CATEGORICAL], (df[TARGET] == "bad").astype(int)
    X_tr, X_te, y_tr, y_te = train_test_split(
        X, y, test_size=0.2, stratify=y, random_state=SEED)

    mlflow.set_experiment("crediscore")
    with mlflow.start_run() as run:
        model = build_pipeline().set_params(clf__C=args.C).fit(X_tr, y_tr)
        proba = model.predict_proba(X_te)[:, 1]
        auc = roc_auc_score(y_te, proba)
        approval = float((proba < APPROVE_BELOW).mean())

        mlflow.log_params({"seed": SEED, "C": args.C, "test_size": 0.2,
                           "features": ",".join(NUMERIC + CATEGORICAL)})
        mlflow.log_metrics({"roc_auc": auc, "approval_rate": approval})
        mlflow.set_tags({"git_commit": git_commit(), "data_sha256": sha256(data_path)})
        info = mlflow.sklearn.log_model(
            model, name="model", signature=infer_signature(X_te, proba),
            input_example=X_te.head(3),
            registered_model_name=MODEL_NAME if args.register else None)

        out.mkdir(parents=True, exist_ok=True)
        joblib.dump(model, out / "model.joblib")
        (out / "reference.json").write_text(json.dumps(build_reference(X_tr)))
        X_te.assign(target=y_te).to_csv(out / "test_set.csv", index=False)
        meta = {
            "run_id": run.info.run_id,
            "model_version": str(info.registered_model_version or run.info.run_id[:8]),
            "roc_auc": round(auc, 4),
            "approval_rate": round(approval, 4),
            "data_sha256": sha256(data_path),
            "model_sha256": sha256(out / "model.joblib"),
            "git_commit": git_commit(),
        }
        (out / "metadata.json").write_text(json.dumps(meta, indent=2))
        mlflow.log_artifact(str(out / "metadata.json"))
        print(json.dumps(meta, indent=2))


if __name__ == "__main__":
    main()
```

El módulo `crediscore.ml.drift` (con `build_reference`) se crea en el L-16; para esta semana basta con una versión mínima que devuelva `{}`.

**Paso 4 — Experimentar y comparar.**

```bash
export MLFLOW_TRACKING_URI=http://localhost:5000
uv sync --group ml
for C in 0.01 0.1 1 10; do uv run python -m crediscore.ml.pipeline --C "$C" --register; done
```

En la interfaz de MLflow, seleccionar las cuatro ejecuciones y usar *Compare*: graficar `roc_auc` frente a `C` y revisar `approval_rate`. Elegir la mejor y asignarle el alias `champion`:

```bash
uv run python - <<'EOF'
from mlflow import MlflowClient
client = MlflowClient()
version = "<versión elegida>"
client.set_registered_model_alias("crediscore", "champion", version)
print(client.get_model_version_by_alias("crediscore", "champion").run_id)
EOF
```

Comprobar que el modelo se puede cargar por alias, sin conocer el número de versión: `mlflow.sklearn.load_model("models:/crediscore@champion")`.

**Paso 5 — Línea base versionada.** Crear `config/model-baseline.json` con `roc_auc`, `approval_rate` y `data_sha256` del `champion`, y fusionarlo por PR. Este archivo es el contrato contra el que se compara cualquier modelo nuevo en CI (la base de MLflow local no es accesible desde GitHub Actions).

**Paso 6 — Pruebas de modelo.** `tests/model/test_model.py` (fuera de la suite unitaria; se ejecuta con `uv run pytest tests/model --no-cov`). Cambiar en `pyproject.toml` `testpaths = ["tests/unit"]` para que `make test` no las incluya.

```python
import hashlib
import json
import os
import warnings
from pathlib import Path

import joblib
import pandas as pd
import pytest
from sklearn.metrics import roc_auc_score

from crediscore.ml.features import CATEGORICAL, NUMERIC, TARGET

MODELS = Path("models")
BASELINE = json.loads(Path("config/model-baseline.json").read_text())
META = json.loads((MODELS / "metadata.json").read_text())
MIN_AUC = float(os.environ.get("CREDISCORE_MIN_AUC", "0.70"))   # piso absoluto (ajustar a la línea base)
MAX_DROP = 0.02                                                  # regresión tolerada frente al champion
FEATURES = NUMERIC + CATEGORICAL


@pytest.fixture(scope="module")
def model():
    return joblib.load(MODELS / "model.joblib")


@pytest.fixture(scope="module")
def test_set():
    return pd.read_csv(MODELS / "test_set.csv")


def test_datos_cumplen_el_esquema():
    df = pd.read_csv("data/raw/credit-g.csv")
    assert set(FEATURES + [TARGET]) <= set(df.columns)
    assert df[FEATURES].notna().all().all()
    assert df["age"].between(18, 100).all()
    assert set(df[TARGET].unique()) == {"good", "bad"}


def test_datos_son_los_versionados():
    # Cambiar los datos es una decisión explícita: exige actualizar la línea base por PR
    assert META["data_sha256"] == BASELINE["data_sha256"]


def test_calidad_minima(model, test_set):
    auc = roc_auc_score(test_set["target"], model.predict_proba(test_set[FEATURES])[:, 1])
    assert auc >= MIN_AUC, f"ROC-AUC {auc:.3f} por debajo del piso {MIN_AUC}"


def test_sin_regresion_frente_al_champion():
    assert META["roc_auc"] >= BASELINE["roc_auc"] - MAX_DROP


def test_direccional_plazo_mas_largo_no_reduce_el_riesgo(model, test_set):
    X = test_set[FEATURES].head(100)
    p1 = model.predict_proba(X)[:, 1]
    p2 = model.predict_proba(X.assign(duration=X["duration"] + 24))[:, 1]
    assert (p2 >= p1 - 1e-9).mean() >= 0.95   # expectativa de dominio: investigar si falla


def test_integridad_del_artefacto():
    digest = hashlib.sha256((MODELS / "model.joblib").read_bytes()).hexdigest()
    assert digest == META["model_sha256"]


def test_equidad_por_edad_se_reporta(model, test_set):
    # Señal para revisión humana, no gate automático: el umbral 0,8 es la regla de los cuatro quintos
    approved = model.predict_proba(test_set[FEATURES])[:, 1] < 0.30
    young = test_set["age"] < 25
    ratio = approved[young].mean() / max(approved[~young].mean(), 1e-9)
    (MODELS / "fairness.json").write_text(json.dumps({"approval_ratio_menores_25": round(ratio, 3)}))
    if ratio < 0.8:
        warnings.warn(f"Tasa de aprobación de menores de 25 = {ratio:.2f} de la del resto", stacklevel=1)
    assert 0.0 <= ratio
```

**Paso 7 — Reproducibilidad.** Ejecutar el pipeline dos veces con el mismo `C` y comprobar en MLflow que `roc_auc` y `data_sha256` coinciden. Anotar los cinco elementos que garantizan la reproducibilidad en CrediScore: semilla fija, *hash* de datos, `uv.lock`, commit de Git (etiqueta del run) y *digest* de la imagen.

- **Resultado esperado.** Cuatro ejecuciones comparables, un modelo con alias `champion`, línea base versionada y una suite de pruebas de modelo en verde.
- **Pruebas de validación.** `uv run pytest tests/model --no-cov -v` pasa; con `CREDISCORE_MIN_AUC=0.99` la prueba de calidad falla (el gate funciona); `load_model("models:/crediscore@champion")` devuelve un modelo que predice.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `Connection refused` a `localhost:5000` | Servidor de MLflow no levantado | `docker compose --profile mlops up -d mlflow` |
| El servidor rechaza peticiones por el encabezado *Host* | Las versiones recientes validan los hosts permitidos | Revisar `mlflow server --help` de la versión fijada y declarar los hosts permitidos |
| `RESOURCE_DOES_NOT_EXIST` al usar el alias | El alias no se asignó o el nombre del modelo difiere | `client.search_model_versions("name='crediscore'")` |
| Los artefactos no se suben | Ruta de artefactos inaccesible | Usar `--artifacts-destination` (el servidor actúa como proxy de artefactos) |
| `test_datos_son_los_versionados` falla | Se descargó una versión distinta del CSV | Restaurar el archivo original o actualizar la línea base de forma explícita |

- **Evidencias.** Captura de la comparación de ejecuciones; versión con alias `champion`; `config/model-baseline.json`; salida de las pruebas de modelo; `models/fairness.json` y su interpretación.

#### L-16 — CI/CD del modelo, servicio con metadatos y monitoreo de deriva (semana 16 · 2,5 h)

- **Objetivo.** Que cada fusión reentrene el modelo de forma reproducible, lo bloquee si no pasa las pruebas, lo sirva con su versión verificable y monitoree su comportamiento.
- **Escenario técnico.** Llega una campaña de créditos para jóvenes con montos más altos: la población de solicitantes cambia y el modelo puede volverse poco fiable sin que nada falle técnicamente.
- **Requisitos previos.** L-14 y L-15.
- **Entorno.** GitHub Actions; Compose con observabilidad.
- **Herramientas.** MLflow, GitHub Actions, FastAPI, Prometheus, Grafana.

**Paso 1 — El pipeline de ML dentro de `image.yml`.** Sustituir el paso "Entrenar modelo" por:

```yaml
      - name: Pipeline de ML (entrenar, registrar, probar)
        env:
          MLFLOW_TRACKING_URI: sqlite:///mlflow.db   # registro efímero dentro del runner
        run: |
          uv sync --locked --group ml
          uv run python -m crediscore.ml.pipeline --register
          uv run pytest tests/model --no-cov -v       # gate: si falla, no hay imagen
      - uses: actions/upload-artifact@<SHA>
        if: always()
        with:
          name: ml-run
          path: |
            models/metadata.json
            models/fairness.json
            mlflow.db
            mlruns/
```

Así se alcanza el nivel 1 de madurez de MLOps: el entrenamiento es un paso automatizado, probado y trazable del pipeline. El registro compartido entre ejecuciones vive en el servidor local del L-15; un servidor de MLflow alojado (por ejemplo, en AWS) sería el siguiente paso **\[Opcional\]**, con costo. Añadir `models/test_set.csv` a `.dockerignore` para no incluirlo en la imagen.

**Paso 2 — Servir con integridad y metadatos.** En `main.py`, sustituir `_load` y añadir `/model-info`:

```python
import hashlib
import json
from pathlib import Path


@lru_cache
def _load(path: str):
    p = Path(path)
    meta = json.loads(p.with_name("metadata.json").read_text())
    if hashlib.sha256(p.read_bytes()).hexdigest() != meta["model_sha256"]:
        # joblib/pickle ejecuta código al cargar: nunca cargar un artefacto alterado
        raise RuntimeError("El modelo no coincide con el hash registrado; no se carga")
    return joblib.load(p)


@app.get("/model-info")
def model_info(s: Settings = Depends(get_settings)) -> dict:
    meta = json.loads(Path(s.model_path).with_name("metadata.json").read_text())
    return {k: meta[k] for k in ("model_version", "run_id", "roc_auc", "git_commit")}
```

En la prueba unitaria de la API, el modelo falso evita la verificación porque se inyecta por `get_model`; añadir una prueba que construya un `metadata.json` con un *hash* incorrecto en `tmp_path` y verifique que `_load` lanza `RuntimeError` (llamar a `_load.cache_clear()` antes). Usar `meta["model_version"]` como valor por defecto de `model_version` para que las métricas y la tabla `applications` registren la versión real.

**Paso 3 — Deriva de datos con PSI.** `src/crediscore/ml/drift.py`:

```python
"""Índice de estabilidad poblacional (PSI) por variable."""

import json
from pathlib import Path

import numpy as np
import pandas as pd

from crediscore.ml.features import CATEGORICAL, NUMERIC

EPS = 1e-6


def _bin_counts(values: pd.Series, edges: list[float]) -> np.ndarray:
    idx = np.searchsorted(np.asarray(edges[1:-1]), values.to_numpy(), side="right")
    return np.bincount(idx, minlength=len(edges) - 1)


def build_reference(X: pd.DataFrame, bins: int = 10) -> dict:
    ref = {}
    for c in NUMERIC:
        edges = np.unique(np.quantile(X[c], np.linspace(0, 1, bins + 1))).tolist()
        counts = _bin_counts(X[c], edges)
        ref[c] = {"type": "num", "edges": edges, "p": (counts / counts.sum()).tolist()}
    for c in CATEGORICAL:
        ref[c] = {"type": "cat", "p": X[c].value_counts(normalize=True).to_dict()}
    return ref


def psi(expected, actual) -> float:
    e = np.clip(np.asarray(expected, dtype=float), EPS, None)
    a = np.clip(np.asarray(actual, dtype=float), EPS, None)
    return float(np.sum((a - e) * np.log(a / e)))


def feature_psi(ref: dict, current: pd.DataFrame) -> dict[str, float]:
    scores = {}
    for c, r in ref.items():
        if r["type"] == "num":
            counts = _bin_counts(current[c], r["edges"])
            scores[c] = psi(r["p"], counts / max(counts.sum(), 1))
        else:   # categorías nuevas no presentes en la referencia se ignoran (limitación conocida)
            cur = current[c].value_counts(normalize=True)
            cats = list(r["p"])
            scores[c] = psi([r["p"][k] for k in cats], [cur.get(k, 0.0) for k in cats])
    return scores


def main() -> None:  # pragma: no cover
    from sqlalchemy import select

    from crediscore.config import get_settings
    from crediscore.db import SessionLocal
    from crediscore.models import Application

    ref = json.loads(Path(get_settings().model_path).with_name("reference.json").read_text())
    with SessionLocal() as session:
        rows = session.scalars(select(Application.payload)).all()
    if len(rows) < 100:
        print(f"Solo {len(rows)} solicitudes: muestra insuficiente para medir deriva")
        return
    scores = feature_psi(ref, pd.DataFrame(rows))
    for feature, value in sorted(scores.items(), key=lambda kv: -kv[1]):
        level = "estable" if value < 0.1 else "moderada" if value < 0.2 else "SIGNIFICATIVA"
        print(f"{feature:25s} {value:7.3f}  {level}")
    raise SystemExit(1 if max(scores.values()) > 0.2 else 0)


if __name__ == "__main__":
    main()
```

Añadir `tests/unit/test_drift.py`: el PSI de una muestra contra sí misma es aproximadamente 0, y el de una muestra con `credit_amount` multiplicado por 3 supera 0,2.

**Paso 4 — Alerta sobre las predicciones.** Las etiquetas reales (si el cliente pagó) llegan meses después; mientras tanto, la distribución de decisiones es la señal más rápida. Añadir a `alerts.yml`, reemplazando `<tasa>` por `approval_rate` de `config/model-baseline.json`:

```yaml
      - alert: DistribucionDeDecisionesAnomala
        expr: |
          abs(
            sum(rate(crediscore_predictions_total{decision="aprobado"}[30m]))
              / sum(rate(crediscore_predictions_total[30m]))
            - <tasa>
          ) > 0.15
        for: 10m
        labels: { severity: warning }
        annotations:
          summary: "La tasa de aprobación se aleja más de 15 puntos de la del entrenamiento"
```

**Paso 5 — Simular la campaña y decidir.** `scripts/simulate_drift.py` toma filas reales de `models/test_set.csv`, multiplica `credit_amount` por 2,5, resta 10 años a `age` (mínimo 18) y suma 12 meses a `duration`, y envía 400 solicitudes a `POST /applications`. Luego:

```bash
docker compose -f compose.yaml -f compose.observability.yaml up -d --build
uv run python scripts/simulate_drift.py --url http://localhost:8000 --n 400
docker compose exec api python -m crediscore.ml.drift; echo "código: $?"   # 1 = deriva significativa
```

Observar en Grafana el cambio del panel "Decisiones por tipo" y, si se mantiene la carga, la alerta `DistribucionDeDecisionesAnomala`. Redactar `docs/runbooks/deriva.md`: qué variables derivaron, si la causa es un cambio real de población o un error de datos, y la decisión (mantener, ajustar umbrales o reentrenar cuando existan etiquetas de la nueva población). Reentrenar con los mismos datos históricos no corrige una deriva: lo importante es reconocerla y no seguir decidiendo a ciegas.

- **Resultado esperado.** Ninguna imagen se publica si el modelo no pasa sus pruebas; la API expone la versión exacta del modelo y se niega a cargar un artefacto alterado; la deriva simulada se detecta por dos vías (PSI y métricas en vivo).
- **Pruebas de validación.** Un PR que fuerce `CREDISCORE_MIN_AUC=0.99` en el workflow hace fallar `image`; `curl localhost:8000/model-info` devuelve el `run_id` que aparece en el artefacto `ml-run`; modificar un byte de `model.joblib` dentro del contenedor y reiniciarlo produce el error de integridad; el reporte de deriva devuelve código 1 tras la simulación.

| Problema común | Causa probable | Solución |
| --- | --- | --- |
| `ModuleNotFoundError: mlflow` en CI | Falta `--group ml` | `uv sync --locked --group ml` |
| El job tarda mucho | Instalación de MLflow | Mantener `enable-cache: true` en `setup-uv` |
| `/model-info` devuelve 500 | `metadata.json` no está en la imagen | Verificar que `models/` se copia completo y que `.dockerignore` solo excluye `test_set.csv` |
| PSI infinito o enorme | Proporción cero en algún intervalo | El recorte con `EPS` lo evita; revisar que se usa `psi()` |
| La alerta de decisiones no se dispara | Poco tráfico en 30 minutos | Mantener la simulación o reducir temporalmente la ventana para la prueba |

- **Evidencias.** Ejecución de `image` bloqueada por el gate y otra en verde; artefacto `ml-run`; salida de `/model-info`; salida del reporte de deriva; captura de Grafana durante la simulación; `docs/runbooks/deriva.md`.

### 9.5. Proyecto incremental — CrediScore v1.0 (hito P-M4, entrega final)

| Campo | Contenido |
| --- | --- |
| Ampliación respecto de v0.3 | Repositorio GitOps con *overlays* de *staging* y producción; Argo CD; despliegue continuo a *staging* y promoción aprobada a producción; pipeline equivalente en GitLab; instrumentación, paneles y alertas; MLflow con registro y alias; pruebas de modelo como *gate*; servicio con verificación de integridad y `/model-info`; monitoreo de deriva. |
| Prácticas DevOps nuevas | Entrega y despliegue continuos; GitOps; entornos con aprobación; observabilidad basada en SLO; entrenamiento continuo con *gates*; monitoreo del modelo; medición DORA. |
| Decisiones registradas | ADR-0006 (estrategia de despliegue), ADR-0007 (plataforma de CI/CD), SLO, *model card*, runbook de deriva. |

**Ajustes de coherencia al introducir el pipeline de ML.** Desde el L-16, todo lugar que entrenaba con `crediscore.ml.train` debe usar `crediscore.ml.pipeline` (con `uv sync --group ml` y `MLFLOW_TRACKING_URI=sqlite:///mlflow.db`), porque la API exige `metadata.json` para cargar el modelo: el paso de entrenamiento de `dast.yml`, el job `train` de `.gitlab-ci.yml` y el objetivo `make train` del `Makefile`.

**Script de prueba de humo `scripts/smoke_test.sh`** (usado tras cada despliegue):

```bash
#!/usr/bin/env bash
# smoke_test.sh — verifica un despliegue de CrediScore. Uso: ./scripts/smoke_test.sh http://localhost:8080
set -euo pipefail
URL="${1:?Indica la URL base}"

check() {   # $1 = descripción, resto = comando
  local desc="$1"; shift
  if "$@" > /dev/null; then echo "OK    $desc"; else echo "FALLO $desc"; exit 1; fi
}

check "health"      curl -fsS "$URL/health"
check "ready (BD)"  curl -fsS "$URL/ready"
check "model-info"  curl -fsS "$URL/model-info"
check "predict"     curl -fsS -X POST "$URL/predict" -H 'Content-Type: application/json' \
                      -d @docs/ejemplos/solicitud.json
check "cabeceras de seguridad" bash -c "curl -fsSI '$URL/health' | grep -qi 'x-content-type-options: nosniff'"
echo "Versión desplegada: $(curl -fsS "$URL/model-info" | jq -r .model_version)"
```

**Actividades de implementación por semana.**

| Semana | Avance |
| --- | --- |
| 13 | Repositorio `crediscore-gitops`, Argo CD, `promote-staging` en `image.yml`, `promote.yml`, entornos de GitHub, pipeline de GitLab, ADR-0006 y ADR-0007, `smoke_test.sh` |
| 14 | `observability.py`, `/metrics`, logs JSON, `compose.observability.yaml`, alertas, dashboard exportado, `docs/operacion/slo.md` |
| 15 | Servicio `mlflow`, `pipeline.py`, experimentos, alias `champion`, `config/model-baseline.json`, `tests/model/` |
| 16 | Pipeline de ML en `image.yml`, integridad y `/model-info`, `drift.py`, alerta de decisiones, simulación y runbook de deriva, *model card*, medición DORA, informe final, etiqueta `v1.0.0` |

**Entregables y criterios de aceptación del hito P-M4.**

- [ ] Una fusión a `main` produce, sin pasos manuales, una imagen escaneada con SBOM, un modelo que pasó sus pruebas y un despliegue `Synced/Healthy` en *staging*; el tiempo total queda medido.
- [ ] La promoción a producción solo ocurre tras una aprobación registrada en GitHub y sincroniza la misma etiqueta probada en *staging*.
- [ ] Un `git revert` en `crediscore-gitops` revierte el despliegue; un cambio manual con `kubectl` es corregido por Argo CD.
- [ ] El pipeline de GitLab ejecuta lint, pruebas, entrenamiento y construcción de la imagen con plantillas.
- [ ] Las alertas `CrediScoreCaido`, `TasaDeErroresAlta`, `LatenciaAlta` y `DistribucionDeDecisionesAnomala` se dispararon al menos una vez con fallos inducidos y se resolvieron.
- [ ] `curl /model-info` identifica el run de MLflow del modelo servido; un artefacto alterado no se carga.
- [ ] `uv run pytest tests/model --no-cov` pasa y bloquea la imagen cuando el umbral no se cumple.
- [ ] Existen la *model card*, el runbook de deriva, los SLO y la tabla DORA "antes / después".
- [ ] El informe técnico final (sección 13) está completo y la etiqueta `v1.0.0` apunta a un commit con todos los workflows en verde.

### 9.6. Evaluación y validación del mes 4

**Preguntas de comprensión conceptual** (`docs/autoevaluacion/mes-4.md`):

1. ¿Por qué CrediScore usa despliegue continuo a *staging* y entrega continua a producción, y no despliegue continuo a ambos?
2. ¿Qué ventaja concreta tiene el modelo *pull* de GitOps para un clúster detrás de NAT, como kind en una laptop?
3. Compara el mecanismo de plantillas de GitLab (`include` + `extends`) con los workflows reutilizables de GitHub y los *templates* de Azure.
4. ¿Por qué la etiqueta `path` de las métricas usa la plantilla de ruta y no la URL real?
5. Explica la diferencia entre una alerta basada en síntomas (tasa de errores) y una basada en causas (CPU alta). ¿Cuál prefiere un SLO?
6. ¿Qué tres elementos se versionan en MLOps y cómo los versiona CrediScore?
7. ¿Por qué la métrica de equidad por edad es una señal y no un *gate* automático?
8. ¿Por qué un PSI alto no se corrige reentrenando con los mismos datos históricos?

**Ejercicios prácticos sin guía.**

1. Implementar un despliegue en sombra: un segundo Deployment con el modelo `challenger` que recibe una copia de las solicitudes (por ejemplo, la API principal llama al *challenger* en segundo plano) y registra su decisión sin devolverla; comparar ambas tasas de aprobación en Grafana.
2. Convertir los dos pasos repetidos de checkout y `setup-uv` de los workflows en una *composite action* local (`.github/actions/setup/action.yml`).

**Pruebas técnicas y verificación de automatizaciones.**

| Verificación | Comando o acción | Resultado esperado |
| --- | --- | --- |
| Overlays válidos | `kubectl kustomize overlays/staging` y `overlays/production` | YAML sin errores; producción con `ClusterIP` |
| Sincronización | Interfaz de Argo CD | Ambas aplicaciones `Synced/Healthy` |
| Despliegue verificado | `./scripts/smoke_test.sh http://localhost:8080` | Todas las líneas `OK` |
| Reglas de alerta | `promtool check rules observability/prometheus/alerts.yml` | `SUCCESS` |
| Targets | `http://localhost:9090/targets` | `crediscore` en `UP` |
| Pruebas de modelo | `uv run pytest tests/model --no-cov` | Todas pasan (con avisos de equidad documentados) |
| Versión servida | `curl -s localhost:8080/model-info \| jq .run_id` | Coincide con el artefacto `ml-run` del workflow |
| Deriva | `docker compose exec api python -m crediscore.ml.drift` | Código 0 sin simulación, 1 con simulación |

**Revisión de código.** Revisar `image.yml`, `promote.yml` y `pipeline.py`: ¿alguna entrada de usuario se interpola en `run:`?, ¿el token de GitOps tiene el mínimo alcance?, ¿la imagen depende de un modelo que no pasó sus pruebas?, ¿los metadatos permiten reconstruir el modelo (datos, commit, parámetros)?

**Criterio de finalización.** Ver sección 15.

## 10. Cronograma semanal de los cuatro meses

Cada semana introduce como máximo dos herramientas nuevas, sigue la secuencia comprensión → experimentación → implementación → validación y termina con un entregable verificable. Las semanas de mayor carga (7, 8, 12 y 13) tienen 3 h de laboratorio y reducen el estudio dirigido a 1 h; si una semana se desborda, lo marcado como **\[Opcional\]** es lo primero que se pospone.

| Semana | Objetivo | Contenidos | Actividades | Laboratorio | Avance del proyecto | Entregable |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Entender DevOps y operar Linux desde la terminal | 1.1 Cultura; 1.2 Linux; 1.3 Bash | A-1.1 Diagnóstico | L-01 Servidor Linux y systemd | Repositorio creado, README, scripts | `docs/01-diagnostico.md`, `server_report.sh` |
| 2 | Colaborar con Git y revisión de pares | 1.4 Git y flujos | A-1.2 ADR de ramas; A-1.3 Plantilla de PR | L-02 Flujos Git | Pre-commit con Conventional Commits; todo por PR | ADR-0001, plantilla de PR |
| 3 | Escribir código probado con apoyo de IA revisada | 1.5 Pruebas; 1.6 IA y MCP | A-1.4 IA y MCP | L-03 Pruebas unitarias | API `/health` y `/predict`, modelo base | Código + pruebas (cobertura ≥ 80 %), `docs/ia-uso.md` |
| 4 | Validar cada cambio automáticamente | 1.7 CI con GitHub Actions | A-1.5 CI obligatoria | L-04 Pipeline de CI | `ci.yml`, Dependabot, ruleset | **Hito P-M1**, etiqueta `v0.1.0` |
| 5 | Empaquetar la aplicación en contenedores | 2.1 Contenedores; 2.2 Dockerfile | A-2.1 Qué es un contenedor | L-05 Dockerfile multi-etapa | `Dockerfile`, `.dockerignore` | Imagen < 250 MB sin root |
| 6 | Orquestar dependencias y publicar imágenes | 2.3 Compose; 2.4 Registries | A-2.2 Persistencia con PostgreSQL | L-06 Compose y GHCR | `/applications`, `/ready`, `compose.yaml`, `image.yml` | Imagen `sha-*` en GHCR |
| 7 | Conocer la nube y sus riesgos | 2.5 Cloud; 2.6 AWS e IAM | A-2.3 Cuenta segura; A-2.4 Cómputo en AWS | L-07 ECR, EC2, S3, Lambda | Runbook manual con tiempos | ADR-0002, runbook, limpieza verificada |
| 8 | Desplegar en Kubernetes | 2.7 Arquitectura K8s; 2.8 Configuración | A-2.5 Fallos de Pods | L-08 CrediScore en kind | `k8s/base/` | **Hito P-M2** (= P1 del sílabo), `v0.2.0`; autoevaluación parcial |
| 9 | Declarar infraestructura como código | 3.1 IaC; 3.2 Terraform | A-3.1 Deriva | L-09 Terraform y estado remoto | `infra/terraform/bootstrap` y `envs/dev` | Plan sin cambios tras apply |
| 10 | Reutilizar y configurar infraestructura | 3.3 Módulos; 3.4 CloudFormation; 3.5 Ansible | (comparativa dentro del L-10) | L-10 Módulo VM, Ansible, CFN | `demo_up.sh` / `demo_down.sh`, `iac.yml` | ADR-0005, demo en dos comandos |
| 11 | Detectar fallas antes de fusionar | 3.6 *Shift-left*; 3.7 Secretos, SAST, SCA | A-3.2 Amenazas; A-3.3 Caso Trivy; A-3.5 Herramientas | L-11 Seguridad estática | `security.yml` con SARIF | ADR-0004, modelo de amenazas |
| 12 | Cubrir imagen, IaC y ejecución; centralizar hallazgos | 3.8 DAST, contenedores, IaC; 3.9 Gestión de vulnerabilidades | A-3.4 Política de vulnerabilidades | L-12 Trivy, Checkov, ZAP, DefectDojo | SBOM, `dast.yml`, cabeceras, importación | **Hito P-M3**, `v0.3.0` |
| 13 | Entregar sin pasos manuales | 4.1 Entrega continua; 4.2 GitLab y Azure; 4.3 GitOps | A-4.1 Estrategia; A-4.2 Plataformas | L-13 Argo CD, entornos, GitLab | Repo GitOps, `promote.yml`, `.gitlab-ci.yml` | ADR-0006, ADR-0007 |
| 14 | Saber qué pasa en ejecución | 4.4 Observabilidad | A-4.3 SLO | L-14 Métricas, logs y alertas | `/metrics`, logs JSON, dashboard, alertas | SLO y alertas verificadas |
| 15 | Gestionar el ciclo de vida del modelo | 4.5 MLOps; 4.6 MLflow; 4.7 Pruebas de modelo | — | L-15 MLflow y pruebas | `pipeline.py`, `tests/model/`, línea base | Modelo `champion` registrado |
| 16 | Automatizar y monitorear el modelo; cerrar el programa | 4.8 CI/CD y monitoreo de modelos | A-4.4 *Model card*; A-4.5 DORA | L-16 CI/CD de ML y deriva | Pipeline de ML, `/model-info`, `drift.py` | **Hito P-M4** (= P2), `v1.0.0`, informe final; autoevaluación final |

Correspondencia con las evaluaciones del sílabo: la entrega parcial P1 (semana 7) se alinea con P-M2 en la semana 8 porque el despliegue en Kubernetes es la primera integración completa; la evaluación continua EC2 (semana 15) corresponde a la verificación de L-09 a L-15; el examen final y P2 (semana 16) corresponden a la autoevaluación integral y a P-M4.

## 11. Descripción técnica del proyecto integrador

CrediScore v1.0 es una API FastAPI de evaluación de riesgo crediticio cuyo ciclo completo, desde el commit hasta el monitoreo del modelo en ejecución, está automatizado y verificado. Un mismo proyecto atraviesa las 16 semanas: cada mes añade una capa sin reescribir la anterior.

&#91;embedded content: flujo de CrediScore v1.0 · de commit a retroalimentación\]

Las filas siguen el orden del flujo: integración (meses 1 y 3), construcción del artefacto (meses 2 a 4), entrega con GitOps (mes 4) y operación (mes 4). Los reportes de los escaneos de PR e imagen se importan además en DefectDojo (mes 3).

### 11.1. Flujo DevOps de extremo a extremo

Las doce prácticas que pide el encargo quedan conectadas así en el proyecto final:

| # | Práctica | Implementación en CrediScore | Semana |
| --- | --- | --- | --- |
| 1 | Planificación y gestión del código | Diagnóstico DORA, ADR por decisión, plantilla de PR | 1–2 |
| 2 | Desarrollo colaborativo | Trunk-based, revisión por PR, `CODEOWNERS`, IA con revisión | 2–3 |
| 3 | Control de versiones | Git + GitHub, Conventional Commits, etiquetas semánticas, rulesets | 2, 4 |
| 4 | Automatización de pruebas | pytest unitario (≥ 80 %), pruebas de modelo, prueba de humo, DAST | 3, 6, 12, 15 |
| 5 | Integración continua | `ci.yml` y `security.yml` en cada PR | 4, 11 |
| 6 | Construcción de artefactos | Imagen inmutable `sha-*`, modelo con metadatos, SBOM | 6, 12, 16 |
| 7 | Contenedorización | Dockerfile multi-etapa sin root, Compose | 5–6 |
| 8 | Gestión de configuraciones | Variables de entorno, ConfigMaps y Secrets, Kustomize, Terraform, Ansible | 3, 8–10, 13 |
| 9 | Entrega y despliegue | Argo CD con *staging* automático y producción aprobada | 13 |
| 10 | Seguridad automatizada | Gitleaks, Semgrep, Bandit, pip-audit, Trivy, Checkov, ZAP, DefectDojo | 4, 11–12 |
| 11 | Monitoreo y observabilidad | Prometheus, Grafana, Loki, alertas basadas en SLO, métricas del modelo | 14, 16 |
| 12 | Retroalimentación y mejora continua | Métricas DORA, runbooks, detección de deriva, decisiones de reentrenamiento | 16 |

### 11.2. Componentes y tecnologías

| Componente | Tecnología | Responsabilidad |
| --- | --- | --- |
| API | FastAPI, Uvicorn, Pydantic | Validar solicitudes, aplicar reglas, predecir, exponer `/metrics` y `/model-info` |
| Reglas de negocio | Python puro (`scoring.py`) | Rechazos duros y umbrales de decisión configurables |
| Modelo | scikit-learn (regresión logística en un `Pipeline`) | Probabilidad de impago a partir de 10 variables, sin atributos protegidos |
| Persistencia | PostgreSQL 17, SQLAlchemy 2 | Historial de solicitudes con la versión de modelo usada |
| Entrenamiento | `pipeline.py` + MLflow 3 | Entrenamiento determinista, tracking, registro, alias, metadatos y referencia de deriva |
| Imagen | Docker, GHCR | Artefacto inmutable con código y modelo verificados |
| Orquestación | Kubernetes (kind), Kustomize | *Staging* y producción con sondas, límites y seguridad del Pod |
| Entrega | GitHub Actions, Argo CD, repositorio GitOps | Despliegue continuo a *staging*, promoción aprobada a producción |
| Nube | AWS (ECR, S3, EC2), Terraform, Ansible, CloudFormation | Entorno de demostración efímero y reproducible |
| Seguridad | Siete escáneres + DefectDojo | Detección en cada etapa y gestión centralizada |
| Observabilidad | Prometheus, Alertmanager, Grafana, Loki, Alloy | Métricas RED, logs, alertas, monitoreo del modelo |

### 11.3. Estructura final del repositorio

```text
crediscore/                                  crediscore-gitops/
├── .github/                                 ├── base/
│   ├── workflows/                           ├── overlays/{staging,production}/
│   │   ├── ci.yml        # lint + pruebas   └── argocd/{staging,production}.yaml
│   │   ├── security.yml  # SAST, SCA, secretos
│   │   ├── iac.yml       # Terraform, Ansible, Checkov
│   │   ├── image.yml     # ML + imagen + escaneo + SBOM + staging
│   │   ├── dast.yml      # ZAP
│   │   └── promote.yml   # producción con aprobación
│   ├── dependabot.yml, CODEOWNERS, pull_request_template.md
├── .gitlab-ci.yml, ci-templates/python.yml
├── src/crediscore/
│   ├── main.py, config.py, schemas.py, scoring.py
│   ├── db.py, models.py, observability.py
│   └── ml/{features.py, train.py, pipeline.py, drift.py}
├── tests/
│   ├── unit/       # reglas, API, persistencia, entrenamiento, deriva, cabeceras, métricas
│   └── model/      # calidad, regresión, direccional, integridad, equidad
├── config/model-baseline.json
├── Dockerfile, .dockerignore, compose.yaml, compose.observability.yaml, .env.example
├── k8s/{kind-config.yaml, base/}
├── infra/
│   ├── terraform/{bootstrap/, modules/vm/, envs/dev/}
│   ├── ansible/{deploy.yml, templates/, group_vars/}
│   └── cloudformation/artefactos.yaml
├── observability/{prometheus/, alertmanager/, alloy/, grafana/}
├── scripts/        # check_env, server_report, demo_up/down, import_findings, load,
│                   # smoke_test, simulate_drift.py, dora
├── labs/           # l05, l07, l11 (material de laboratorio, fuera de los gates)
├── docs/
│   ├── 01-diagnostico.md, ia-uso.md, model-card.md, informe-final.md
│   ├── adr/0001 … 0007
│   ├── security/{modelo-amenazas, politica-vulnerabilidades, excepciones, caso-trivy-2026}.md
│   ├── operacion/slo.md
│   ├── runbooks/{despliegue-manual-aws, k8s-diagnostico, deriva}.md
│   ├── notas/, ejemplos/solicitud.json
│   ├── autoevaluacion/mes-1.md … mes-4.md
│   └── evidencias/semana-01/ … semana-16/
├── Makefile, pyproject.toml, uv.lock, .pre-commit-config.yaml
└── README.md
```

### 11.4. Convenciones que mantienen la coherencia

| Convención | Regla |
| --- | --- |
| Configuración | Toda variable de la aplicación empieza por `CREDISCORE_` y tiene valor por defecto seguro |
| Versiones | Imágenes `sha-<7>` y `vX.Y.Z`; nunca `latest`; acciones por SHA; Terraform y proveedor acotados; `uv.lock` versionado |
| Secretos | Solo en `.env` local, GitHub Secrets, Ansible Vault o Kubernetes Secrets creados a mano; nunca en Git |
| Nombres en AWS | Prefijo `crediscore-`; región `us-east-1`; etiquetas `Project` y `ManagedBy` |
| Evidencias | `docs/evidencias/semana-NN/`, una nota por laboratorio con comandos, salidas y conclusiones |
| Decisiones | Un ADR por decisión con alternativas y consecuencias aceptadas |

### 11.5. Adaptación a trabajo en grupo

El sílabo plantea el proyecto en grupo. Con tres o cuatro personas, se sugiere repartir la propiedad por área manteniendo un único repositorio y la regla de que cada PR lo aprueba alguien que no lo escribió:

| Rol | Responsabilidad principal | Archivos en `CODEOWNERS` |
| --- | --- | --- |
| Aplicación y pruebas | API, reglas, pruebas unitarias | `src/crediscore/`, `tests/unit/` |
| Plataforma | Docker, Kubernetes, GitOps, Terraform, Ansible | `Dockerfile`, `k8s/`, `infra/`, repositorio GitOps |
| Seguridad y observabilidad | Workflows de seguridad, DefectDojo, stack de observabilidad | `.github/workflows/security.yml`, `observability/`, `docs/security/` |
| ML | Pipeline de entrenamiento, MLflow, pruebas de modelo, deriva | `src/crediscore/ml/`, `tests/model/`, `config/` |

Todos ejecutan todos los laboratorios de forma individual (el sílabo los define como individuales); la división afecta solo a la propiedad del proyecto común.

## 12. Estrategia de evaluación y autoevaluación

La evaluación se apoya en evidencias que una máquina puede comprobar: un comando con código de salida 0, un workflow en verde, un plan de Terraform sin cambios, una alerta que se disparó. Las preguntas conceptuales completan lo que el pipeline no puede medir: si el estudiante entiende por qué funciona lo que construyó.

### 12.1. Instrumentos

| Instrumento | Qué mide | Frecuencia | Evidencia | Criterio de logro |
| --- | --- | --- | --- | --- |
| Pruebas de validación de laboratorio | Que el laboratorio produce el resultado esperado | Cada laboratorio | Salidas en `docs/evidencias/semana-NN/` | Todas las pruebas de la sección "Pruebas de validación" pasan |
| Verificación de automatizaciones | Que los workflows bloquean lo que deben bloquear | Semanas 4, 11, 12, 16 | Ejecuciones fallidas inducidas y verdes posteriores | Cada *gate* falla por la causa correcta y pasa tras la corrección |
| Validación de configuraciones | Sintaxis y buenas prácticas de YAML, HCL, Dockerfile y manifiestos | Cada PR | `actionlint`, `docker compose config`, `terraform validate`, TFLint, Checkov, `promtool`, `kubectl --dry-run=server` | Sin errores |
| Revisión de código | Calidad, seguridad y claridad de los cambios | Cada PR; revisión guiada al cierre de cada mes | PR con plantilla completa; lista de verificación mensual | Ningún punto de la lista sin resolver o justificar |
| Preguntas de comprensión | Comprensión de conceptos y decisiones | Cierre de cada mes | `docs/autoevaluacion/mes-N.md` | Al menos 6 de 8 respuestas con referencia a una fuente o evidencia |
| Ejercicios sin guía | Transferencia a un problema nuevo | Cierre de cada mes | PR o script nuevo | Funciona y tiene prueba o validación |
| Criterios de aceptación del hito | Avance verificable del proyecto | Semanas 4, 8, 12, 16 | Casillas de P-M1 a P-M4 | Todas marcadas con su evidencia enlazada |
| Defensa técnica | Capacidad de explicar y diagnosticar en vivo | Semana 16 | Grabación o sesión con un compañero | Ver 12.4 |

### 12.2. Rúbrica común para laboratorios

| Nivel | Descripción |
| --- | --- |
| 4 — Dominio | Todas las pruebas de validación pasan; la evidencia incluye un problema encontrado, su diagnóstico y su solución; el resultado está integrado en CrediScore. |
| 3 — Logrado | Todas las pruebas de validación pasan y las evidencias están completas. |
| 2 — En proceso | El resultado principal funciona, pero falta al menos una prueba de validación o evidencia. |
| 1 — Inicial | El laboratorio no produce el resultado esperado. Repetirlo antes de avanzar si es dependencia de la semana siguiente (sección 4.5). |

### 12.3. Rutina semanal de autoevaluación (15 minutos)

1. ¿Qué entregable de la semana puedo demostrar con un comando?
2. ¿Qué prueba de validación falló la primera vez y qué aprendí al diagnosticarla?
3. ¿Qué concepto no podría explicar sin mirar mis notas?
4. ¿Qué quedó pendiente y en qué semana lo recupero?

Las respuestas se añaden al final de `docs/evidencias/semana-NN/README.md`.

### 12.4. Defensa técnica final

Una sesión de 30 minutos (grabada o con un compañero que haga de evaluador) con tres partes:

| Parte | Duración | Qué se demuestra |
| --- | --- | --- |
| Recorrido del flujo | 10 min | Un cambio pequeño pasa de PR a *staging* y producción, con los paneles de Grafana y Argo CD visibles |
| Diagnóstico en vivo | 10 min | El evaluador provoca un fallo sin avisar (detiene la base, publica una etiqueta inexistente, introduce una vulnerabilidad o altera el modelo) y el estudiante lo detecta y lo corrige |
| Preguntas de decisión | 10 min | Justificación de tres ADR elegidos por el evaluador y de una excepción de seguridad |

Criterio de logro: el fallo inducido se detecta con las herramientas del proyecto (alerta, log, Argo CD, DefectDojo o pruebas de modelo) y se corrige en menos de 10 minutos; cada decisión se defiende con al menos una alternativa descartada y su motivo.

### 12.5. Correspondencia con el sistema de evaluación del sílabo

Si el estudiante desea una calificación orientativa con los pesos del sílabo: teoría 40 % (autoevaluación de los meses 1 y 2 como parcial, 15 %; autoevaluación integral como final, 25 %) y laboratorio 60 % (rúbrica de L-01 a L-08, 10 %; rúbrica de L-09 a L-15, 10 %; hito P-M2, 10 %; hito P-M4 y defensa, 30 %). Es una equivalencia aproximada, no una calificación oficial del curso.

## 13. Entregables y evidencias

Al finalizar el programa existen dos repositorios públicos (`crediscore` y `crediscore-gitops`), un proyecto espejo en GitLab, una instancia local de DefectDojo con el historial de hallazgos y un informe técnico final. Cada entregable tiene un criterio de aceptación comprobable.

### 13.1. Entregables y criterios de aceptación

| Entregable | Descripción | Ubicación | Criterio de aceptación |
| --- | --- | --- | --- |
| Repositorio de código fuente | Aplicación, pruebas, configuración e historial completo | `github.com/<usuario>/crediscore` | Historial con Conventional Commits; `main` protegida; etiquetas `v0.1.0` a `v1.0.0` |
| Documentación técnica | README, ADR, runbooks, SLO, *model card*, políticas | `docs/` | Un clon nuevo permite levantar el entorno local siguiendo solo el README |
| Diagramas de arquitectura | Arquitectura de la aplicación y del pipeline; flujo de datos del modelo de amenazas | `docs/arquitectura/` (Mermaid en Markdown) | Coinciden con lo implementado en `v1.0.0` |
| Archivos de configuración | Dockerfile, Compose, manifiestos, overlays, observabilidad | Raíz, `k8s/`, `observability/`, repositorio GitOps | Pasan las validaciones de la sección 12.1 |
| Scripts de automatización | Entorno, informes, demo, importación, carga, humo, deriva, DORA | `scripts/` | ShellCheck sin advertencias; cada script documenta uso y códigos de salida |
| Pruebas automatizadas | Unitarias, de modelo, de humo y DAST | `tests/`, `scripts/smoke_test.sh`, `dast.yml` | Cobertura ≥ 80 %; las pruebas de modelo bloquean la imagen |
| Pipelines CI/CD | Seis workflows de GitHub y el pipeline de GitLab | `.github/workflows/`, `.gitlab-ci.yml` | Todos en verde en `v1.0.0`; acciones fijadas por SHA |
| Imágenes de contenedores | Imagen versionada con SBOM | GHCR | Cada imagen `sha-*` tiene SBOM y pasó el escaneo de Trivy |
| Configuraciones de infraestructura | Terraform, Ansible, CloudFormation | `infra/` | `demo_up.sh` y `demo_down.sh` funcionan; Checkov sin fallos sin justificar |
| Evidencias de despliegue | Kubernetes, Argo CD, EC2 | `docs/evidencias/` | Capturas con fecha y salida de `smoke_test.sh` por entorno |
| Registros de ejecución | Logs de workflows, artefactos `ml-run`, reportes de seguridad | GitHub Actions (artefactos) y `docs/evidencias/` | Enlaces a las ejecuciones citadas en el informe |
| Métricas de monitoreo | Dashboard, reglas de alerta, capturas de fallos inducidos | `observability/`, `docs/evidencias/semana-14/` y `semana-16/` | Dashboard cargado por *provisioning*; cuatro alertas verificadas |
| Gestión de vulnerabilidades | Producto CrediScore en DefectDojo | Exportación o capturas en `docs/security/` | Deduplicación, SLA y decisiones registradas |
| Informe técnico final | Síntesis del programa y del proyecto | `docs/informe-final.md` | Estructura de 13.2 completa |

### 13.2. Estructura del informe técnico final

1. Resumen ejecutivo (una página): problema, solución y resultados medidos.
2. Situación inicial y metas (A-1.1) frente a resultados DORA (A-4.5).
3. Arquitectura de la aplicación y del pipeline, con diagramas.
4. Decisiones técnicas: resumen de los ADR y alternativas descartadas.
5. Seguridad: modelo de amenazas, controles, hallazgos relevantes y excepciones.
6. Operación: SLO, alertas, resultados de los fallos inducidos.
7. MLOps: ciclo de vida, pruebas de modelo, *model card*, deriva.
8. Costos: gasto real en AWS frente al presupuesto.
9. Limitaciones y trabajo futuro (por ejemplo, MLflow alojado, EKS, Sealed Secrets, despliegue *canary*).
10. Lecciones aprendidas: tres errores reales y cómo se diagnosticaron.

### 13.3. Convención de evidencias

Cada carpeta `docs/evidencias/semana-NN/` contiene un `README.md` con: objetivo de la semana, comandos ejecutados (copiados de la terminal), salidas relevantes recortadas, capturas con nombre descriptivo (`l08-rollback-curl.png`), enlaces a ejecuciones de workflows y la rutina de autoevaluación de 12.3. Nunca se incluyen secretos, números de cuenta completos ni IPs personales sin ocultar.

## 14. Recursos de aprendizaje

Se priorizan documentación oficial y fuentes citadas por el sílabo; cada recurso está asociado a la actividad donde se usa. Los enlaces se revisaron en noviembre de 2026. Para cualquier herramienta, la referencia final es la documentación de la versión fijada en el proyecto.

### 14.1. Mes 1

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

### 14.2. Mes 2

| Recurso | Tema | Actividad | Nivel |
| --- | --- | --- | --- |
| [Docker: Get started](https://docs.docker.com/get-started/) | Conceptos de contenedores | A-2.1, L-05 | Básico |
| [Docker: Building best practices](https://docs.docker.com/build/building/best-practices/) | Dockerfile, caché, multi-etapa | L-05 | Intermedio |
| [uv: uso con Docker](https://docs.astral.sh/uv/guides/integration/docker/) | Imágenes de Python con uv | L-05 | Intermedio |
| [Documentación de Docker Compose](https://docs.docker.com/compose/) | Servicios, redes, volúmenes, perfiles | L-06, L-14 | Básico |
| [AWS Cloud Practitioner Essentials (curso gratuito)](https://aws.amazon.com/training/course-descriptions/cloud-practitioner-essentials/) | Fundamentos de nube y de AWS | Tema 2.5 | Básico |
| [AWS Free Tier](https://aws.amazon.com/free/) | Plan gratuito y créditos | A-2.3 | Básico |
| [IAM: *Security best practices*](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html) | Mínimo privilegio, MFA | A-2.3, L-07 | Intermedio |
| [kind: Quick Start](https://kind.sigs.k8s.io/docs/user/quick-start/) | Clúster local | L-08 | Básico |
| [Kubernetes Basics (tutorial oficial)](https://kubernetes.io/docs/tutorials/kubernetes-basics/) | Pods, Deployments, Services | Tema 2.7 | Básico |
| [Kubernetes: Debug Running Pods](https://kubernetes.io/docs/tasks/debug/debug-application/debug-running-pod/) | Diagnóstico | A-2.5 | Intermedio |
| [Ingress NGINX Retirement (blog de Kubernetes)](https://kubernetes.io/blog/2025/11/11/ingress-nginx-retirement/) y [Gateway API](https://gateway-api.sigs.k8s.io/) | Exposición de servicios | Tema 2.7 | Básico |

### 14.3. Mes 3

| Recurso | Tema | Actividad | Nivel |
| --- | --- | --- | --- |
| [Terraform: Get Started – AWS](https://developer.hashicorp.com/terraform/tutorials/aws-get-started) | Ciclo init/plan/apply | L-09 | Básico |
| [Terraform: backend S3](https://developer.hashicorp.com/terraform/language/backend/s3) | Estado remoto y `use_lockfile` | L-09 | Intermedio |
| [TFLint](https://github.com/terraform-linters/tflint) | Linter de Terraform | L-09, L-10 | Básico |
| [AWS CloudFormation User Guide](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/Welcome.html) | Plantillas, stacks, deriva | L-10 | Básico |
| [Ansible: Getting started](https://docs.ansible.com/ansible/latest/getting_started/index.html) | Inventario, playbooks, Vault | L-10 | Básico |
| [OWASP DevSecOps Guideline](https://owasp.org/www-project-devsecops-guideline/latest/) (ref. \[5\] del sílabo) | *Shift-left*, controles por fase | Tema 3.6, A-3.2 | Intermedio |
| [OWASP Threat Modeling Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Threat_Modeling_Cheat_Sheet.html) | STRIDE y modelado | A-3.2 | Intermedio |
| [Aviso GHSA-69fq-xp46-6x23 (Trivy)](https://github.com/aquasecurity/trivy/security/advisories/GHSA-69fq-xp46-6x23) | Ataque a la cadena de suministro | A-3.3 | Intermedio |
| [Semgrep](https://semgrep.dev/docs/), [Bandit](https://bandit.readthedocs.io/), [pip-audit](https://github.com/pypa/pip-audit), [Gitleaks](https://github.com/gitleaks/gitleaks) | Secretos, SAST, SCA | L-11 | Intermedio |
| [Trivy](https://trivy.dev/), [Checkov](https://www.checkov.io/), [ZAP: API Scan](https://www.zaproxy.org/docs/docker/api-scan/) | Contenedores, IaC, DAST | L-12 | Intermedio |
| [Documentación de DefectDojo](https://docs.defectdojo.com/) y [lista de *parsers*](https://docs.defectdojo.com/en/connecting_your_tools/parsers/) | Gestión de vulnerabilidades | L-12 | Intermedio |

### 14.4. Mes 4

| Recurso | Tema | Actividad | Nivel |
| --- | --- | --- | --- |
| [Argo CD: Getting Started](https://argo-cd.readthedocs.io/en/stable/getting_started/) | Instalación y aplicaciones | L-13 | Básico |
| [Argo CD: Best Practices](https://argo-cd.readthedocs.io/en/stable/user-guide/best_practices/) | Repositorio de configuración separado | L-13 | Intermedio |
| [Kustomize en la documentación de Kubernetes](https://kubernetes.io/docs/tasks/manage-kubernetes-objects/kustomization/) | Bases y overlays | L-08, L-13 | Básico |
| [Documentación de GitLab CI/CD](https://docs.gitlab.com/ci/) | Stages, include, extends, environments | L-13, A-4.2 | Intermedio |
| [Documentación de Azure Pipelines](https://learn.microsoft.com/azure/devops/pipelines/) | YAML, templates, environments | L-13, A-4.2 | Intermedio |
| [Prometheus: Getting started](https://prometheus.io/docs/prometheus/latest/getting_started/) | Scraping, PromQL, reglas | L-14 | Básico |
| [Grafana](https://grafana.com/docs/grafana/latest/), [Loki](https://grafana.com/docs/loki/latest/), [Alloy](https://grafana.com/docs/alloy/latest/) | Paneles, logs, recolección | L-14 | Intermedio |
| [Google SRE Book: *Service Level Objectives*](https://sre.google/sre-book/service-level-objectives/) | SLI, SLO, presupuesto de error | A-4.3 | Intermedio |
| [Google Cloud: *MLOps: Continuous delivery and automation pipelines in machine learning*](https://docs.cloud.google.com/architecture/mlops-continuous-delivery-and-automation-pipelines-in-machine-learning?hl=es) | Niveles de madurez MLOps | Tema 4.5 | Intermedio |
| [Documentación de MLflow (ML clásico)](https://mlflow.org/docs/latest/ml/) y [*Model Registry Workflows*](https://mlflow.org/docs/latest/ml/model-registry/workflow) | Tracking, registro, alias | L-15 | Intermedio |
| [Made With ML](https://madewithml.com/) | Pruebas de datos y modelos, MLOps aplicado | Tema 4.7 | Intermedio |
| [Mitchell et al., *Model Cards for Model Reporting*](https://arxiv.org/abs/1810.03993) | Documentación de modelos | A-4.4 | Básico |
| [Dataset credit-g en OpenML](https://www.openml.org/d/31) | Datos del proyecto | Proyecto, A-4.4 | Básico |
| [MLOps Zoomcamp (DataTalksClub, curso gratuito)](https://github.com/DataTalksClub/mlops-zoomcamp) | Ampliación de MLOps | **\[Opcional\]** | Intermedio |

Como mapa de referencia general se pueden consultar los roadmaps de [roadmap.sh](https://roadmap.sh/) que dieron origen al programa.

## 15. Criterios de finalización y competencias alcanzadas

El programa se considera completado cuando se cumplen las cinco condiciones siguientes. Todas se verifican con evidencias del repositorio, no con declaraciones.

- [ ] Los cuatro hitos (P-M1 a P-M4) tienen todas sus casillas marcadas con la evidencia enlazada.
- [ ] Los 16 laboratorios alcanzan al menos el nivel 3 de la rúbrica (12.2).
- [ ] Al menos 24 de las 32 preguntas de comprensión están respondidas con referencia a una fuente o evidencia.
- [ ] La defensa técnica (12.4) se superó: el fallo inducido se detectó y corrigió en menos de 10 minutos.
- [ ] El informe técnico final está completo y la cuenta de AWS no tiene recursos activos del programa (o la clave de `crediscore-cli` fue eliminada).

### 15.1. Competencias alcanzadas y su evidencia

| Competencia o resultado | Qué puede hacer el estudiante al terminar | Evidencia principal |
| --- | --- | --- |
| ABET-COM-01 | Analizar una situación de TI, modelar amenazas y diagnosticar fallos en sistemas distribuidos | Diagnóstico inicial, modelo de amenazas, runbooks, diagnóstico en vivo de la defensa |
| ABET-COM-02 | Diseñar, implementar y evaluar un sistema con CI/CD, IaC, seguridad, observabilidad y MLOps | CrediScore `v1.0.0` y los criterios de P-M4 |
| RA1 | Elaborar una propuesta DevOps fundamentada a partir de la situación inicial | Diagnóstico DORA, ADR-0004 y política de vulnerabilidades |
| RA2 | Desplegar e integrar herramientas en flujos automatizados | Seis workflows, GitOps con Argo CD, `demo_up.sh`, pipeline de ML |
| RA3 | Evaluar alternativas y justificar su integración | ADR-0001, 0002, 0005, 0006 y 0007 con comparativas basadas en implementaciones reales |

Al cerrar el programa, el estudiante puede tomar una aplicación sin automatización y llevarla, de forma incremental y verificable, a un flujo en el que cada cambio se prueba, se escanea, se empaqueta, se despliega con control, se observa en ejecución y, si incluye un modelo, se reentrena y monitorea con criterios explícitos.

---

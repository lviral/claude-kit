# claude-kit

Slash commands genéricos de Claude Code para auditar cualquier micro-SaaS
antes de salir a producción. Stack-agnósticos: cada comando detecta primero
qué usa el proyecto (Next.js, .NET, Node, Supabase, etc.) y adapta el audit.

## Instalación en cualquier proyecto

Desde la raíz del proyecto:

```bash
curl -fsSL https://raw.githubusercontent.com/TU_USUARIO/claude-kit/main/install.sh | bash
```

Eso crea `.claude/commands/` con los 5 comandos. Los que ya existan no se
sobreescriben, así que podés personalizar por proyecto sin miedo a perderlo
al reinstalar.

Alternativa sin script:

```bash
git clone https://github.com/TU_USUARIO/claude-kit /tmp/claude-kit \
  && mkdir -p .claude/commands \
  && cp -n /tmp/claude-kit/commands/*.md .claude/commands/
```

## Comandos

| Comando | Qué hace | Cuándo correrlo |
|---|---|---|
| `/security-audit` | Secrets, RLS/SQL injection, auth en endpoints, webhooks de pago, dependencias vulnerables | Antes de cada deploy |
| `/prod-audit` | Env vars, manejo de errores, idempotencia, performance, higiene | Antes del primer deploy y cambios grandes |
| `/legal-audit` | Términos, privacidad, disclaimers del output, claims peligrosos, regulación local | Pre-launch y al cambiar el output |
| `/cost-audit` | Endpoints que cuestan plata sin protección, eficiencia de LLM, margen por transacción | Pre-launch (obligatorio si hay LLM) |
| `/pre-ship` | Orquesta todo lo anterior + build + tests + flujo de pago + rollback | El día del launch |

## Flujo recomendado

```
/cost-audit → /security-audit → /prod-audit → /legal-audit → /pre-ship → deploy
```

## Consejos

- Corré los audits en una **conversación nueva** de Claude Code, no al final
  de una sesión larga de features. Contexto fresco = audit más honesto.
- Los comandos son la base genérica. Si un proyecto necesita algo específico
  (ej. verificar artículos de una ley concreta), editá la copia local en
  `.claude/commands/` de ese proyecto — el instalador no la va a pisar.
- Después de cada audit que encuentre algo bueno, eso es contenido:
  "corrí mi cost-audit y encontré que un bot me podía quemar $X/día" es un post.

## Estructura

```
claude-kit/
├── README.md
├── install.sh
└── commands/
    ├── security-audit.md
    ├── prod-audit.md
    ├── legal-audit.md
    ├── cost-audit.md
    └── pre-ship.md
```

# sg-vul-app-audit-log-service

Audit log service: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-security`
- Version: 1.9.3

## Build

```
docker build -t audit-log-service .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

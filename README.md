# DeployerPHP 🚀

**Sistema de deploy automático desde Git a producción con un solo comando.**

`git push production main` y ya está desplegado. Con rollback automático si algo falla.

## 🚀 Características

- ⚡ **Un comando** — `git push production main` depliega automáticamente
- 🔄 **Rollback automático** — si los tests fallan, vuelve atrás solo
- 🔐 **Seguro** — despliega desde Git, no desde FTP/SCP
- 📦 **Multi-entorno** — dev → staging → producción
- 🐳 **Docker ready** — despliega contenedores también
- 📊 **Notificaciones** — Telegram al deployar

## ⚡ Uso rápido

```bash
# Configurar remote
git remote add production ssh://user@server/path/project.git

# Desplegar (un comando)
git push production main

# Rollback
deployer rollback --steps=1
```

## 🎯 ¿Para quién?

Para developers que quieren deploys rápidos, seguros y repetibles sin pagar por GitHub Actions ni servicios externos.

## 📦 Requisitos

- Git
- PHP 8.0+ (opcional, el core es bash)
- Linux server con SSH

## 📄 Licencia

MIT

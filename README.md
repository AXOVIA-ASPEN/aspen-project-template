# Aspen Project Template 🌲

Standard starter template for AXOVIA-ASPEN projects. Includes:

- Multi-language Makefile (Node, Python, Go)
- Pre-configured linting & formatting (pre-commit)
- GitHub Actions CI/CD
- Project dashboard integration (config.json)
- GitHub Pages ready

## 🚀 Quick Start

1. Create new repo from this template
2. Edit `config.json` with your Trello board ID and project details
3. Enable GitHub Pages (Settings &gt; Pages &gt; Deploy from branch: gh-pages)
4. Install pre-commit: `pre-commit install`
5. `make dev` to start

## 📋 Make Commands

| Command | Description |
|---------|-------------|
| `make help` | Show all commands |
| `make dev` | Start dev server (auto-detect) |
| `make lint` | Run linters |
| `make test` | Run tests |
| `make format` | Format code |
| `make build` | Build production |
| `make clean` | Clean artifacts |
| `make dashboard` | Trigger dashboard update |

## 🔧 Customization

- Add language-specific files (package.json, pyproject.toml, go.mod)
- Update `.pre-commit-config.yaml` for hooks
- Configure `.github/workflows/` for tests/deploys
- Edit `config.json` for dashboard

## 📊 Dashboard

Your project dashboard will auto-update every 15 minutes via GitHub Actions.
Live at: `https://axovia-aspen.github.io/YOUR-REPO/`

---
*ASPEN - AI Assistant for Silverline Software &amp; Axovia AI*
*Author: Stephen Boyett*

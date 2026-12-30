# Aprendendo GitHub Actions

Este projeto usa [`.github/workflows/primeiro-workflow.yml`](.github/workflows/primeiro-workflow.yml) para praticar jobs paralelos e dependências:

```text
lint (Ruff + Bandit) ─┐
                      ├─> build ─> publicar
testes (pytest) ──────┘
```

O job `lint` usa Ruff para verificar código e formatação e Bandit para procurar padrões de risco no diretório `app/`. O job `testes` usa pytest para executar os testes em `tests/`. Os dois podem começar em paralelo. `build` só executa se ambos passarem e, neste exercício, apenas compila o código Python. `publicar` apenas imprime uma mensagem; não faz deploy.

O workflow executa em `push`, `pull_request` e manualmente pela aba **Actions**. O script [`scripts/disparar-workflow.sh`](scripts/disparar-workflow.sh) também faz o disparo manual quando `GITHUB_TOKEN` está configurado.

Cada job tem seu próprio runner. Por isso, os jobs que precisam do código fazem checkout do repositório e configuram Python separadamente.

## Executar localmente

Instale as ferramentas em um ambiente virtual e rode:

```bash
python -m pip install ruff bandit pytest
ruff check .
ruff format --check .
bandit -r app
python -m pytest -q
```

Para praticar, altere `app/saudacao.py` e observe qual job falha na aba **Actions**. Depois corrija o código e envie outro commit.

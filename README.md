# Aprendendo GitHub Actions

O arquivo [`.github/workflows/primeiro-workflow.yml`](.github/workflows/primeiro-workflow.yml) é um exercício inicial. O GitHub executa esse workflow quando você envia um commit (`push`) ou clica em **Run workflow** na aba **Actions** (`workflow_dispatch`).

## Leia o workflow de cima para baixo

- `name`: nome exibido na aba **Actions**.
- `on`: eventos que iniciam a execução.
- `jobs`: grupos de tarefas do workflow.
- `saudacao`: identificador deste job.
- `runs-on: ubuntu-latest`: máquina virtual que executa o job.
- `steps`: comandos executados em ordem dentro do job.
- `run`: comando de terminal executado no runner.

## Primeiro teste

1. Crie um repositório vazio chamado `actions` no GitHub, sem gerar README ou outros arquivos por lá.
2. Execute os comandos abaixo nesta pasta, substituindo `SEU_USUARIO` pelo seu nome de usuário no GitHub:

   ```bash
   git remote add origin https://github.com/SEU_USUARIO/actions.git
   git add .
   git commit -m "Meu primeiro workflow"
   git push -u origin main
   ```

   Se você criar o repositório com outro nome, ajuste a URL do remoto.
3. Abra a aba **Actions** do repositório no GitHub e escolha **Primeiro workflow**.
4. Abra a execução e o job **saudacao**. Expanda os dois steps para ler a saída.
5. Clique em **Run workflow** para executar manualmente. O botão aparece quando o workflow está na branch padrão do repositório.

## Experimento

Troque a mensagem do primeiro `echo`, faça um novo commit e envie com `git push`. Compare as duas execuções na aba **Actions**. Depois, adicione um terceiro step com `run: pwd` para descobrir o diretório de trabalho do runner.

Próximo assunto: usar `actions/checkout` para acessar os arquivos do projeto e rodar testes automaticamente.

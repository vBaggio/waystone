<p align="center"><img src="assets/banner.png" alt="Waystone: desenvolvimento spec-driven, com pouca bagagem"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Plugin do Claude Code" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Plugin do Antigravity" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="Licença MIT" src="https://img.shields.io/badge/licen%C3%A7a-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center"><a href="README.md">en</a> | pt-br</p>

**A alternativa leve e flexível aos frameworks tradicionais de desenvolvimento spec-driven (SDD).**

O Waystone é um plugin para devs solo e equipes pequenas que estão construindo um MVP, tirando uma startup do papel ou fazendo um produto crescer.

Ele aproveita o que o SDD tem de melhor, sem o peso que costuma vir junto. Você decide o que construir, aprova uma spec de uma página antes de qualquer código e escolhe o quanto quer acompanhar. O agente implementa e testa, e outro faz o review.

[Por que usar](#por-que-usar) · [Quick start](#quick-start) · [Como funciona](#como-funciona) · [Comandos](#comandos) · [Review](#review) · [O que entra no repo](#o-que-entra-no-repo)

## Por que usar

Muitos frameworks de SDD são pensados para projetos maiores ou para quem prefere deixar as decisões técnicas com o agente. Em um produto que ainda está ganhando escala, eles costumam pesar. Você pede uma funcionalidade simples, o agente abre vários subagentes, gera uma pilha de arquivos Markdown e gasta boa parte dos tokens antes de chegar ao código.

O Waystone fica só com as etapas que ajudam nessa fase, e você configura o resto do seu jeito.

- **Você fica no controle.** A stack, a arquitetura e a autonomia do agente são escolhas suas. Mesmo sozinho, ele não adota uma tecnologia nova nem muda o escopo do produto sem a sua aprovação.
- **O contexto fica enxuto.** A spec cabe em uma página, e cada agente lê só o que a tarefa pede.
- **Nada se perde entre sessões.** Decisões e andamento ficam no repo, então dá para usar `/clear` ou trocar de ferramenta e continuar.

## Quick start

Instale pelo terminal. O comando encontra o Claude Code e o Antigravity na sua máquina, e também serve para atualizar.

```bash
npx vbaggio/waystone
```

Abra a ferramenta na pasta do projeto, novo ou existente, e rode o setup.

```text
/waystone:setup
```

Leve o resultado para a branch principal, porque as features partem dela. Depois, comece a primeira.

```text
/waystone:brainstorm <o que você quer construir>
```

No fim de cada etapa, o agente diz qual é o próximo comando. No Antigravity, os comandos aparecem sem o prefixo, então `/waystone:spec` é `/spec`. O suporte a ele ainda é experimental.

<details>
<summary>Instalar sem npx</summary>

**Claude Code**

Em uma sessão:

```text
/plugin marketplace add vbaggio/waystone
/plugin install waystone@waystone
```

Ou no terminal:

```bash
claude plugin marketplace add vbaggio/waystone
claude plugin install waystone@waystone
```

**Antigravity**

Com o [CLI do Antigravity](https://antigravity.google/docs/cli/install):

```bash
agy plugin install https://github.com/vbaggio/waystone
```

</details>

## Veja na prática

Um exemplo resumido, em um app de agendamento.

```text
Você:     /waystone:brainstorm quero que o cliente possa cancelar um horário

Waystone: Até quando ele pode cancelar? Sugiro até 24 horas antes, para dar
          tempo de outra pessoa ocupar a vaga.

Você:     Pode ser. Reembolso fica para depois.

Waystone: Certo, anotei as duas decisões. Podemos escrever a spec?

Você:     /waystone:spec

Waystone: A spec ficou com 4 critérios e 2 tarefas. Incluí um caso que não
          conversamos. Se o horário já foi cancelado, o app avisa e não
          cancela de novo. Você aprova?

Você:     Aprovado.

Você:     /waystone:implement

Waystone: As 2 tarefas estão prontas, e os testes passaram. O review encontrou
          um erro de fuso horário, que já corrigi. Testei o cancelamento no app
          e funcionou. Não ficou nada em aberto. Posso fechar a feature ou
          você quer validar antes?

Você:     Pode fechar.
```

## Como funciona

O `setup` roda uma vez por projeto. Depois, o trabalho é dividido em features, como uma tela, uma integração ou uma melhoria técnica. Cada uma tem a própria branch e uma spec com até cinco tarefas, e passa por quatro etapas:

| Etapa | O que o agente faz | O que você faz |
| --- | --- | --- |
| 1. `brainstorm` | pergunta, pesquisa e recomenda | decide o que entra e o que fica de fora |
| 2. `spec` | escreve a spec de uma página | aprova ou pede mudanças |
| 3. `implement` | escreve o código e os testes | responde às dúvidas que surgirem |
| 4. `review` | confere, corrige e mostra o que foi feito | fecha a feature ou valida antes |

Esse é o modo copilot, que é o padrão. No autonomous, o agente faz as duas últimas etapas sem parar e mostra tudo no fim.

Cada feature tem um arquivo só. Ele começa como rascunho, vira a spec e termina com um resumo para quem fizer a próxima.

Correções pequenas não precisam de spec. Peça a correção, e o agente cria uma branch, corrige, testa, passa por um review e pede a sua aprovação.

### Trabalhando em equipe

Nenhum arquivo registra onde o trabalho está. O agente lê isso da branch e do status no arquivo da feature, então duas pessoas em duas features não sobrescrevem uma à outra. Cada arquivo diz quem é o responsável, e você pode perguntar ao agente quais features estão abertas e com quem. Os outros só veem uma feature depois do push da branch: ative **Share drafts** no setup para enviá-la desde o rascunho.

### Nomes de branches

As features são numeradas como `f1`, `f2` e assim por diante, como na branch `f1-login`. Se você usa o Jira ou outra ferramenta, escolha no setup o código da tarefa, como em `PROJ-123-login`, ou defina um padrão próprio, como `feature/{id}-{name}`. O agente pede o código ao abrir uma feature e o coloca nos commits e pull requests. Ele não se conecta à ferramenta.

## Comandos

### `/waystone:setup`

Lê o projeto, pergunta o que não encontrou e grava a configuração, depois que você aprova a lista de arquivos. Ele também consulta a documentação da sua stack e recomenda uma arquitetura, com pastas, camadas e nomes de arquivos. Você pode aceitar, ajustar ou indicar um repo de que gosta.

No final, um agente separado procura o que ficou sem definição, e você resolve na hora ou deixa em aberto com um prazo.

Use `/waystone:setup custom` para passar por todas as opções, ou diga o que quer mudar, como em `/waystone:setup adicione uma lente de acessibilidade`. Se o projeto usa uma versão anterior à 0.6, rode o setup de novo para migrar os arquivos.

### `/waystone:kickoff`

Define para quem é o produto, o que entra no MVP, as principais decisões técnicas e as próximas features. O setup chama o kickoff quando isso não está claro, e você pode rodar de novo se a direção mudar.

Se o projeto já tem documentação, ele confere com o código e mostra o que está desatualizado ou em conflito. O que já está bom pode continuar onde está. Nas decisões difíceis de desfazer, ele consulta um council, em que dois ou três agentes opinam separadamente, e você decide.

### `/waystone:brainstorm`

Abre uma feature e conversa com você sobre o problema e o escopo, com poucas perguntas por vez e sempre com uma recomendação. As decisões são gravadas durante a conversa, então dá para parar e continuar depois.

### `/waystone:spec`

Escreve a spec com o objetivo, os critérios de aceite e as tarefas. Cada critério diz como vai ser provado. O código só começa depois da sua aprovação.

### `/waystone:implement`

Um agente implementa cada tarefa com testes, a sessão principal confere e faz um commit por tarefa. Tarefas independentes, como backend e frontend, rodam em paralelo com até 3 agentes, e você pode mudar esse limite para até 5.

No modo copilot, que é o padrão, o agente para e pergunta quando aparece uma decisão que a spec não previu. Com `/waystone:implement autonomous`, ele decide, anota, fecha a feature sem parar e mostra tudo no fim. Nos dois modos, a aprovação da spec continua sendo sua.

### `/waystone:review`

Roda todas as verificações, faz o review da feature inteira, testa o resultado e mostra um panorama do que foi feito e do que ficou para decidir. No modo copilot, ele pergunta se pode fechar a feature ou se você quer validar antes. No autonomous, ele fecha sozinho e só para se sobrar algo grave. Fechar faz o push, o pull request ou o merge, conforme o que você autorizou no setup.

## Review

Quem faz o review é um agente que não escreveu o código. Ele olha comportamento, bugs, segurança, arquitetura e qualidade do código. Há lentes prontas para React e UI, e você pode criar uma para o que importa no seu projeto, como em `/waystone:setup adicione uma lente de performance`. Para dar mais atenção a algo em uma feature só, diga na spec ou no comando, como em `/waystone:review olhe com atenção a velocidade da importação`.

Tarefas em áreas sensíveis, como login e pagamentos, passam por um review a mais antes do commit.

O que bloqueia é corrigido na hora. Problemas pequenos e objetivos são corrigidos juntos no fim da feature. O que tem custo ou trade-off vai para você decidir, com uma recomendação. No modo autonomous, fica anotado em `docs/debts.md`. É uma rodada só. Apenas correções em áreas sensíveis voltam ao reviewer, uma vez.

No setup, você também escolhe o rigor, que é o quanto o review cobra da arquitetura que você aprovou.

| Rigor | O que bloqueia | Quando usar |
| --- | --- | --- |
| `strict` | qualquer regra de arquitetura | o produto vai crescer ou você já tem um padrão definido |
| `guided` | pastas, camadas e dependências | na maioria dos projetos |
| `free` | nenhuma regra de arquitetura | protótipos e experimentos |

## O que entra no repo

```text
.waystone/         como os agentes trabalham
  config.md        modo, rigor, áreas sensíveis, comandos e regras de Git
  lenses/          lentes extras de review
docs/              o que é do projeto
  product.md       para quem é e o que entra no MVP
  roadmap.md       as próximas features
  decisions.md     o que foi decidido e o que está em aberto
  debts.md         o que ficou para depois
  rules/           arquitetura e convenções do código
  topics/          decisões de assuntos que passam por várias features
  features/        um arquivo por feature
AGENTS.md          instruções curtas, lidas pelas duas ferramentas
CLAUDE.md          importa o AGENTS.md
```

É tudo Markdown, e você pode editar à mão. Os prompts do plugin são em inglês, mas as conversas e os documentos seguem o idioma que você escolher.

## Requisitos

Você precisa do [Claude Code](https://code.claude.com/docs/en/overview) ou do [Antigravity](https://antigravity.google), e do [Git](https://git-scm.com). O `npx` vem com o [Node.js](https://nodejs.org) 18 ou mais novo.

<details>
<summary>Ferramentas opcionais</summary>

O [jq](https://jqlang.org) ativa uma proteção que impede o agente de fazer push direto na `main` e em outras branches protegidas. Ela evita acidentes, mas não substitui o branch protection do GitHub ou do GitLab.

O [GitHub CLI](https://cli.github.com) permite que o agente abra pull requests e faça o merge.

</details>

<details>
<summary>Atualizar ou desinstalar</summary>

Para atualizar, rode `npx vbaggio/waystone` de novo. Para desinstalar, use o comando da sua ferramenta. Os arquivos do seu repo não são apagados.

```bash
claude plugin uninstall waystone@waystone
agy plugin uninstall waystone
```

</details>

## Feedback

Achou um problema ou tem uma ideia? [Abra uma issue](https://github.com/vbaggio/waystone/issues).

## Licença

[MIT](LICENSE)

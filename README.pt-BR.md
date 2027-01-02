<p align="center"><img src="assets/banner.png" alt="Waystone: desenvolvimento spec-driven, com pouca bagagem"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Plugin do Claude Code" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Plugin do Antigravity" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="Licença MIT" src="https://img.shields.io/badge/licen%C3%A7a-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center"><a href="README.md">en</a> | pt-br</p>

**A alternativa leve e flexível aos frameworks tradicionais de desenvolvimento spec-driven (SDD).**

O Waystone é para devs, solo ou em times pequenos, que querem construir um MVP ou escalar um projeto pequeno com o Claude Code ou o Antigravity. Ele pega o que o SDD tem de melhor, que é definir bem o que vai ser construído antes de escrever código, e deixa de fora as cerimônias dos frameworks grandes.

Você aprova uma spec de uma página, um agente implementa e testa, outro faz o review e, no fim, você valida.

## Por que o Waystone?

Já tentou usar um framework de SDD e viu o agente abrir uma dúzia de subagentes, encher o repo de arquivos Markdown e queimar os seus tokens antes da primeira linha de código? O Waystone foi feito para resolver isso em projetos menores.

- Nada é implementado sem a sua aprovação, e um bloco só fecha depois que você valida o resultado.
- Cada bloco tem um arquivo só, com uma spec de uma página e até cinco tarefas.
- As specs são curtas e cada agente lê só o que a tarefa pede, o que ajuda a economizar tokens e contexto.
- As decisões e o andamento ficam no repo. Você pode usar `/clear`, trocar de máquina ou passar de uma ferramenta para a outra e continuar o trabalho.
- A stack, a arquitetura do código e o quanto o agente decide sozinho são escolhas suas.

Se o seu projeto depende da aprovação de vários departamentos, um processo mais pesado vai servir melhor.

[Quick start](#quick-start) · [Como funciona](#como-funciona) · [Comandos](#comandos) · [Review](#review) · [O que entra no repo](#o-que-entra-no-repo) · [Requisitos](#requisitos)

## Veja na prática

Um exemplo resumido, em uma biblioteca que divide contas entre amigos.

```text
Você:     /waystone:brainstorm dividir a conta por peso
Waystone: Quem fica com os centavos que sobram? Sugiro os maiores restos
          e, no empate, quem vem primeiro.
Você:     Concordo. Porcentagem fica de fora.
Waystone: Gravado em docs/blocks/b1-split-by-weight.md. Pronto para a spec.

Você:     /waystone:spec
Waystone: 9 critérios, cada um com a sua prova. 1 tarefa, sensível porque mexe com dinheiro.
          Acrescentei um ponto: total acima do limite seguro de inteiros é recusado.
          Você aprova?
Você:     Aprovado.

Você:     /waystone:implement autonomous
Waystone: Tarefa 1 feita e testada. Outro agente fez o review e aprovou antes do commit.

Waystone: O B1 está pronto para você validar. 9 de 9 testes passam.
          Veja o que rodar e o que deve aparecer.
Você:     Pode fechar.
```

## Quick start

Instale pelo terminal. O comando encontra o Claude Code e o Antigravity na sua máquina, e também serve para atualizar.

```bash
npx vbaggio/waystone
```

Abra a ferramenta na pasta do projeto, novo ou existente, e rode o setup.

```text
/waystone:setup
```

Leve o resultado para a branch principal, porque os blocos partem dela. Depois, comece o primeiro.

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

## Como funciona

```text
uma vez por projeto    setup  (chama o kickoff se a direção não estiver clara)

a cada bloco           brainstorm  →  spec  →  implement  →  review
você                   decide         aprova                 valida e fecha
```

Um bloco é uma parte do trabalho com branch própria, como uma tela ou uma integração. O arquivo dele começa como rascunho, vira a spec e termina com um resumo para quem fizer o próximo.

Correções pequenas não precisam de spec. Peça a correção, e o agente cria uma branch, corrige, testa e passa por um review.

## Comandos

### `/waystone:setup`

Lê o projeto, pergunta só o que não encontrou e grava a configuração. Ele também consulta a documentação da sua stack e recomenda uma arquitetura, com pastas, camadas e nomes de arquivos. Você pode aceitar, ajustar ou indicar um repo de que gosta.

No final, um agente separado procura o que ficou sem definição, e você resolve na hora ou deixa em aberto com um prazo.

Use `/waystone:setup custom` para passar por todas as opções, ou diga o que quer mudar, como em `/waystone:setup adicione uma lente de acessibilidade`. Se o projeto usa uma versão anterior à 0.4, rode o setup de novo para migrar os arquivos.

### `/waystone:kickoff`

Define para quem é o produto, o que entra no MVP, as principais decisões técnicas e os próximos blocos. O setup chama o kickoff quando isso não está claro, e você pode rodar de novo se a direção mudar.

Se o projeto já tem documentação, ele confere com o código e mostra o que está desatualizado ou em conflito. O que já está bom pode continuar onde está. Para decisões difíceis de desfazer, você pode pedir um council, em que dois ou três agentes opinam separadamente antes de você decidir.

### `/waystone:brainstorm`

Abre um bloco e conversa com você sobre o problema e o escopo, com poucas perguntas por vez e sempre com uma recomendação. As decisões são gravadas durante a conversa, então dá para parar e continuar depois.

### `/waystone:spec`

Escreve a spec com o objetivo, os critérios de aceite e as tarefas. Cada critério diz como vai ser provado. O código só começa depois da sua aprovação.

### `/waystone:implement`

Um agente implementa cada tarefa com testes, a sessão principal confere e faz um commit por tarefa. Tarefas independentes, como backend e frontend, rodam em paralelo com até 3 agentes, e você pode mudar esse limite para até 5.

No modo copilot, que é o padrão, o agente para e pergunta quando aparece uma decisão que a spec não previu. Com `/waystone:implement autonomous`, ele decide, anota e mostra no fim. Nos dois modos, a aprovação da spec e a validação do bloco continuam sendo suas.

### `/waystone:review`

Roda todas as verificações, faz o review do bloco inteiro e deixa o app rodando com dados de teste e um roteiro para você validar. Quando você responde "pode fechar", ele faz o push, o pull request ou o merge, conforme o que você autorizou no setup.

## Review

Quem faz o review é um agente que não escreveu o código. Ele olha comportamento, bugs, segurança, arquitetura e qualidade do código. Há também lentes prontas para React e UI, e você pode criar outras.

Tarefas em áreas sensíveis, como login e pagamentos, passam por um review a mais antes do commit.

O que bloqueia é corrigido na hora. Problemas pequenos e objetivos são corrigidos juntos no fim do bloco. O que tem custo ou trade-off vai para você decidir, com uma recomendação. É uma rodada só, para o review não virar um ciclo sem fim.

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
  state.md         onde o trabalho está agora
  lenses/          lentes extras de review
docs/              o que é do projeto
  product.md       para quem é e o que entra no MVP
  roadmap.md       os próximos blocos
  decisions.md     o que foi decidido e o que está em aberto
  debts.md         o que ficou para depois
  rules/           arquitetura e convenções do código
  topics/          decisões de assuntos que passam por vários blocos
  blocks/          um arquivo por bloco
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

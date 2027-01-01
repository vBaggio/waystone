<p align="center"><img src="assets/banner.png" alt="Waystone: desenvolvimento spec-driven, com pouca bagagem"></p>

<p align="center">
  <a href="https://code.claude.com/docs/en/plugins"><img alt="Plugin do Claude Code" src="https://img.shields.io/badge/Claude_Code-plugin-1fa0a0?style=flat-square"></a>
  <a href="https://antigravity.google/docs/plugins"><img alt="Plugin do Antigravity" src="https://img.shields.io/badge/Antigravity-plugin-3f7fd0?style=flat-square"></a>
  <a href="LICENSE"><img alt="Licença MIT" src="https://img.shields.io/badge/licen%C3%A7a-MIT-5b4a86?style=flat-square"></a>
</p>

<p align="center"><a href="README.md">en</a> | pt-br</p>

**A alternativa leve e flexível aos frameworks tradicionais de desenvolvimento spec-driven (SDD).**

O Waystone é para engenheiros de software, sozinhos ou em times pequenos, que querem construir um MVP ou escalar um projeto pequeno com o Claude Code ou o Antigravity. Você fica com o que faz o SDD funcionar, que é combinar o que será feito antes de existir código, sem a pilha de documentos e os papéis fixos que costumam vir junto.

Você aprova uma spec de uma página, agentes implementam com testes, outro agente faz o review e você valida o resultado. A stack, as convenções e o quanto o agente decide sozinho ficam por sua conta.

```text
→ leve: uma página por spec, até cinco tarefas
→ flexível: a sua stack, as suas convenções, as suas regras de review
→ persistente: decisões e andamento ficam no repo
→ proporcional: review extra só onde o erro custa mais caro
→ seu: você aprova o que é feito e o que vai para o ar
```

## Por que o Waystone?

Agentes de IA esquecem o que você decidiu ontem, preenchem lacunas com palpites e dão por pronto o que não está. A maioria das soluções para isso acrescenta cerimônia. O Waystone acrescenta o mínimo que funciona:

- **Use `/clear` sem medo.** Decisões, andamento e débitos técnicos ficam no repo, em Markdown comum. Uma sessão nova, outra máquina ou um colega continua de onde você parou.
- **Specs que você vai ler.** Uma página e até cinco tarefas, e cada critério diz como será provado.
- **Pronto quer dizer provado.** A sessão principal roda os testes por conta própria, e um reviewer que não escreveu o código confere o bloco.
- **Review que termina.** Uma rodada, e só o que bloqueia é corrigido. Login, pagamentos e as outras áreas que você marcar como sensíveis ganham um review extra antes do commit.
- **Acompanhe de perto ou deixe rodar.** O modo copilot pergunta pelo caminho. O autonomous decide, registra cada escolha e traz o resultado.
- **Um council para as decisões difíceis.** Quando a decisão é cara de desfazer, agentes independentes a discutem de pontos de vista diferentes, e você decide.
- **Leve no contexto.** O plugin acrescenta cerca de 400 tokens à sessão. O resto só carrega quando você roda um comando.

O seu projeto precisa da aprovação de vários departamentos? Um processo mais pesado vai atender melhor.

**Ir para:** [Quick start](#quick-start) · [Como funciona](#como-funciona) · [Comandos](#comandos) · [O que entra no repo](#o-que-entra-no-repo) · [Modos](#copilot-ou-autonomous) · [Review](#review) · [Requisitos](#requisitos)

## Veja na prática

Um exemplo resumido, em uma biblioteca que divide contas entre amigos:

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

**1. Instale.** No terminal:

```bash
npx vbaggio/waystone
```

Ele encontra o Claude Code e o Antigravity na sua máquina e instala o plugin com os comandos de cada um. Rode de novo para atualizar. O suporte ao Antigravity é experimental.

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

Se os comandos não aparecerem, abra uma sessão nova. O Antigravity mostra os comandos sem o prefixo: `/waystone:spec` é `/spec`.

**2. Prepare o projeto.** Abra a sua ferramenta na pasta do projeto, novo ou existente, e rode:

```text
/waystone:setup
```

Ele confere se o projeto tem uma direção clara. Se ainda for só uma ideia, ou se os documentos estiverem rasos ou desatualizados, ele oferece resolver isso com você primeiro. Depois grava a configuração.

Faça o commit do resultado na branch principal. Os blocos partem dela.

**3. Faça o primeiro bloco.**

```text
/waystone:brainstorm <o que você quer construir>
```

Cada comando diz qual é o próximo. Você pode usar `/clear` entre as etapas, porque o que importa já está no repo.

## Como funciona

```text
uma vez por projeto    setup  (chama o kickoff se a direção não estiver clara)

a cada bloco           brainstorm  →  spec  →  implement  →  review
você                   decide         aprova                 valida e fecha
```

O trabalho é dividido em blocos, e cada um cabe em uma spec de uma página, com até cinco tarefas. Ele tem a própria branch e o próprio arquivo, que começa como draft, vira a spec e termina com um resumo para o bloco seguinte.

Correções pequenas pulam o brainstorm e a spec: peça a correção, e ela ganha uma branch, um teste e um review.

## Comandos

### `/waystone:setup [standard | custom | assunto]`

Comece por aqui, em projeto novo ou existente. Registra como o seu projeto funciona, para os outros comandos seguirem. Ele lê o repo primeiro e pergunta só o que não encontrou.

- **Direção primeiro:** se os documentos não dizem para quem é o produto, o que está no escopo, as principais decisões de arquitetura e o que vem depois, ele mostra o que falta e oferece o `kickoff`. Você pode seguir sem ele.
- **`standard`** usa escolhas prontas, tiradas de um produto real feito por um engenheiro só. Pergunta quem aprova, o idioma, as áreas sensíveis e as regras que o produto nunca pode quebrar.
- **`custom`** passa por todas as escolhas com você.
- **Um assunto** muda uma parte depois: `/waystone:setup adicione uma lente de acessibilidade`.
- **Grava:** `.waystone/config.md`, convenções de código, lentes de review e um trecho curto no `AGENTS.md`. Mostra a lista antes de gravar.

### `/waystone:kickoff [ideia]`

Define para onde o projeto vai: para quem é, o que entra no MVP, a arquitetura e um roadmap curto. O `setup` o chama quando precisa, e você pode rodar direto quando a direção mudar.

- **Projeto novo:** parte da sua ideia e a desenvolve com você.
- **Projeto existente:** confere os documentos contra o código, mostra o que está bom, raso, desatualizado ou em conflito e propõe como preencher as lacunas. Você escolhe se os documentos bons ficam como estão ou vão para o formato do Waystone, e nada muda sem a sua aprovação.
- **Council:** nas decisões caras de desfazer, dois ou três agentes opinam separadamente, cada um de um ponto de vista. Você vê onde eles discordam e decide.
- **Grava:** contexto do produto, decisões e roadmap, em `docs/`.
- **Para:** à espera da sua aprovação do resumo final.

### `/waystone:brainstorm [ideia]`

Abre um bloco. Conversa sobre o problema e o escopo, com poucas perguntas por vez e uma recomendação em cada.

- **Grava:** um draft com cada decisão, na hora. Se você parar no meio, rode de novo, e ele continua do draft.
- **Para:** quando os dois concordam com o que entra e o que fica de fora.

### `/waystone:spec`

Transforma o draft em uma spec de uma página: objetivo, critérios de aceite e tarefas. Todo critério diz como será provado.

- **Grava:** o arquivo do bloco, na branch dele.
- **Para:** à espera da sua aprovação, sempre. Nenhum código é escrito antes.

### `/waystone:implement [copilot | autonomous]`

Implementa a spec aprovada. Um agente escreve cada tarefa com os testes, a sessão principal confere o resultado, e cada tarefa vira um commit.

- **Tarefas sensíveis** passam por um review independente antes do commit.
- **Modo:** o argumento troca o modo deste bloco. Veja [Copilot ou autonomous](#copilot-ou-autonomous).
- **Retomar:** rode de novo depois de uma interrupção, e ele continua das tarefas em aberto.

### `/waystone:review`

Fecha o bloco. Roda todas as verificações, faz um review do bloco inteiro, corrige o que bloqueia e prepara a sua validação.

- **Você recebe:** o app rodando com dados descartáveis, ou os comandos para rodar, mais um roteiro e as decisões que o agente tomou sozinho.
- **Para:** à espera da sua validação, sempre.
- **"Pode fechar"** faz então o que você autorizou no setup: push, pull request ou merge com o CI verde.

## O que entra no repo

```text
.waystone/
  config.md        quem aprova, áreas sensíveis, comandos, regras de Git, caminhos
  rules/           as suas convenções de código, um arquivo por área
  lenses/          lentes extras de review, se você escolheu alguma
AGENTS.md          um trecho curto sobre o workflow
CLAUDE.md          uma linha que importa o AGENTS.md
docs/
  state.md         onde o projeto está agora, em até 10 linhas
  decisions.md     decisões do projeto todo
  debts.md         o que ficou para depois
  blocks/          um arquivo por bloco
  topics/          decisões de assuntos com mais blocos pela frente
  product.md       contexto do produto, se você usou o kickoff
  roadmap.md       roadmap, se você usou o kickoff
```

É tudo Markdown comum, e você pode editar à mão. As duas ferramentas leem os mesmos arquivos, então um bloco começado em uma pode continuar na outra. O setup usa outros caminhos se os seus documentos já têm lugar.

Os prompts são em inglês. As conversas e os documentos do projeto seguem o idioma que você escolher.

## Copilot ou autonomous

| | Copilot | Autonomous |
| --- | --- | --- |
| Decisão que a spec não resolve | pergunta a você | decide e registra na spec |
| Primeiro módulo ou tela de cada tipo | para à espera da sua aprovação | segue e mostra no fim |
| Tecnologia nova, escopo do produto, direção visual | pergunta a você | deixa para você e segue por outro caminho |
| Risco sério, como perda de dados | para | para |

Isto não muda em nenhum dos dois:

- Você aprova a spec e valida o resultado.
- Tarefas em áreas sensíveis passam por review antes do commit.
- O review tem uma rodada e corrige só o que bloqueia. Você escolhe o que fazer com o resto.

## Review

O reviewer é outro agente, que não escreveu o código. Ele olha por lentes:

- **Sempre ligadas:** comportamento, bugs, segurança e código.
- **Opcionais:** React e UI vêm prontas para adaptar. A lente de UI abre o app no browser e confere estados, teclado, tamanhos e textos.
- **Suas:** peça uma com `/waystone:setup adicione uma lente de <assunto>`.

## Requisitos

- [Claude Code](https://code.claude.com/docs/en/overview) ou [Antigravity](https://antigravity.google)
- [Git](https://git-scm.com)

<details>
<summary>Ferramentas opcionais</summary>

- **[Node.js](https://nodejs.org)** 18 ou mais novo, para instalar com `npx`.
- **[jq](https://jqlang.org)** liga o push guard, um hook que impede o agente de fazer push direto na `main` ou em outra branch protegida. Sem ele, todo o resto funciona igual. O guard evita acidentes, então mantenha o branch protection ativo no GitHub, GitLab ou onde o repo estiver. Ele só age em projetos com `.waystone/config.md`.
- **[GitHub CLI](https://cli.github.com)** permite que o agente abra pull requests e faça o merge deles no GitHub.

</details>

## Atualizar e desinstalar

| | Claude Code | Antigravity |
| --- | --- | --- |
| Atualizar | `npx vbaggio/waystone`, ou `claude plugin marketplace update waystone` e depois `claude plugin update waystone@waystone` | `npx vbaggio/waystone`, ou `agy plugin install https://github.com/vbaggio/waystone` |
| Desinstalar | `claude plugin uninstall waystone@waystone` | `agy plugin uninstall waystone` |

Desinstalar mantém os arquivos no seu repo.

## Feedback

Achou um problema ou tem uma ideia? [Abra uma issue](https://github.com/vbaggio/waystone/issues).

## Licença

[MIT](LICENSE)

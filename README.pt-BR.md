<p align="center"><img src="assets/banner.png" alt="Waystone: desenvolvimento guiado por spec, sem peso"></p>

<p align="center"><a href="README.md">English</a> | Português</p>

Waystone é um fluxo de trabalho leve, guiado por specs, para o Claude Code. Foi feito para engenheiros de software que criam os próprios produtos, sozinhos ou em equipes pequenas. Você combina uma spec curta, o agente implementa e você aprova o resultado. A stack, as convenções e as regras de revisão quem define é você.

Ele serve do primeiro MVP até o crescimento que vem depois. As decisões e o andamento ficam no repositório, então uma sessão nova continua de onde a anterior parou. Se o seu projeto precisa da aprovação de vários departamentos, um processo mais pesado vai atender melhor.

## Instalação

```
/plugin marketplace add vBaggio/waystone
/plugin install waystone@waystone
```

Você precisa do Git e, para o bloqueio de push, do `jq`.

Os comandos e textos internos são em inglês. As conversas e os documentos do projeto saem no idioma que você escolher.

## Por onde começar

**Projeto novo:** rode `/waystone:chart` e depois `/waystone:setup`. O `chart` conversa sobre a direção, o escopo do MVP, a arquitetura e um roadmap curto, e registra tudo conforme você decide. Nas decisões caras de desfazer, ele chama um conselho: dois ou três agentes que opinam separadamente, cada um de um ponto de vista. Você vê onde eles discordam e decide.

**Projeto que já tem código:** rode `/waystone:setup`. Ele aprende a stack e as convenções pelo repositório.

Depois, abra o primeiro bloco com `/waystone:brainstorm`.

## Como funciona um bloco

O trabalho é dividido em blocos pequenos, que cabem em uma spec de uma página.

| Comando | O que acontece | Você |
| --- | --- | --- |
| `/waystone:brainstorm` | Conversa sobre o problema e o escopo, e grava cada decisão em um rascunho | decide |
| `/waystone:spec` | Escreve uma página: critérios com prova e até cinco tarefas | aprova |
| `/waystone:implement` | Agentes fazem cada tarefa com testes, em um commit por tarefa | responde às dúvidas ou deixa rodar |
| `/waystone:review` | Roda as verificações, revisa uma vez e sobe o app com um roteiro de teste | valida e fecha |

Correções pequenas pulam as duas primeiras etapas.

## Setup

O `/waystone:setup` tem dois caminhos. O padrão usa escolhas tiradas de um produto real, feito por um engenheiro só, e pergunta apenas o que não dá para adivinhar, como quem aprova e quais áreas são sensíveis. O personalizado passa por todas as escolhas com você.

Os dois escrevem as regras do projeto:

- `.claude/waystone.md`: quem aprova, áreas sensíveis, comandos, regras de Git e caminhos
- `.claude/rules/`: as convenções de código que você confirmou
- `.claude/lenses/`: lentes extras de revisão, como React ou tela
- `CLAUDE.md` e alguns documentos curtos: estado, decisões e débitos

Rode de novo para mudar um assunto só, por exemplo `/waystone:setup adicione uma lente de acessibilidade`.

## Copiloto ou autônomo

No modo copiloto, o agente para nas decisões em aberto e no primeiro módulo ou tela de cada tipo. No autônomo, ele decide, registra cada escolha na spec e traz tudo no fim. O setup define o padrão, e você troca por bloco com `/waystone:implement autonomous`.

Isto não muda em nenhum dos dois:

- Você aprova a spec e valida o resultado.
- Tarefas em áreas sensíveis são revisadas antes do commit.
- A revisão tem uma rodada e corrige só o que bloqueia.
- O agente para antes do que não dá para desfazer.

## Bloqueio de push

Nos projetos com `.claude/waystone.md`, um hook impede que o agente faça push direto na `main` ou em outra branch protegida. Ele evita acidentes. Para proteção de verdade, ative a proteção de branch no seu servidor Git.

## Licença

[MIT](LICENSE)

# 🔁 ARA 5246 · Organizador · Feiras de Troca

[![CI](https://github.com/allyxzs/ara5246/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5246/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5246/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5246/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5246/)

## Sobre
Agent local-first e trilíngue para **Feiras de Troca** no papel de **Organizador**. Organize convidados, confirmações, mesas e responsabilidades.

- 🔁 Primeiros passos em feiras de troca
- 🔁 Rotina de feiras de troca
- 🔁 Erros comuns em feiras de troca
- 🔁 Revisão de feiras de troca

## Print
![ARA 5246 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5246 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: orientações gerais, sem substituir normas e serviços oficiais.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5246.cr` with specs in `spec/ara5246_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```

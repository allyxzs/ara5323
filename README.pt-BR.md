# 🌙 ARA 5323 · Guia · Sono e Descanso

[![CI](https://github.com/allyxzs/ara5323/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5323/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5323/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5323/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5323/)

## Sobre
Agent local-first e trilíngue para **Sono e Descanso** no papel de **Guia**. Registre momentos e monte a retrospectiva.

- 🌙 Fundamentos de sono e descanso
- 🌙 Plano semanal de sono e descanso
- 🌙 Checklist de sono e descanso
- 🌙 Notas de sono e descanso

## Print
![ARA 5323 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5323 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Conteúdo educativo de bem-estar: não faz diagnóstico e não substitui terapia nem acompanhamento profissional. Em crise, procure ajuda profissional ou de emergência.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5323.cr` with specs in `spec/ara5323_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```

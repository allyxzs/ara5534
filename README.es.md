# 🌧️ ARA 5534 · Curador · Agua de Lluvia

[![CI](https://github.com/allyxzs/ara5534/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5534/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5534/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5534/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5534/)

## Acerca de
Agente local-first y trilingüe para **Agua de Lluvia** en el rol de **Curador**. Explora tradiciones, etiqueta e ideas económicas.

- 🌧️ Metas de agua de lluvia
- 🌧️ Kit de agua de lluvia
- 🌧️ Calendario de agua de lluvia
- 🌧️ Favoritos de agua de lluvia

## Captura
![ARA 5534 screenshot](docs/screenshot.png)

## Demostración
![ARA 5534 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5534.cr` with specs in `spec/ara5534_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```

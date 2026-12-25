# 🐱 ARA 4108 · Cronista · Gatos

[![CI](https://github.com/allyxzs/ara4108/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4108/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4108/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4108/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4108/)

## Acerca de
Agente de cuidado de mascotas local-first y trilingüe para **Gatos** en el rol de **Cronista**. Registra momentos y arma la retrospectiva.

- 🐱 Rutina del arenero
- 🐱 Rascador
- 🐱 Juego de caza
- 🐱 Percha en la ventana

## Captura
![ARA 4108 screenshot](docs/screenshot.png)

## Demostración
![ARA 4108 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos de la mascota y del tutor quedan en tu navegador (localStorage), sin cuentas y sin rastreo. El contenido de salud es educativo y no reemplaza al veterinario.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara4108.cr` with specs in `spec/ara4108_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```

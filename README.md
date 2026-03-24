# Exemplo simples de DEV e PROD no Flutter

Este projeto foi feito para aula: curto, rapido e didatico.

A ideia central e esta:

- o app e o mesmo
- a interface e a mesma
- o que muda e a configuracao de ambiente

## Arquivos principais

- `lib/main_dev.dart`: sobe o app em DEV
- `lib/main_prod.dart`: sobe o app em PROD
- `lib/config/app_config.dart`: concentra o que muda entre os ambientes
- `lib/main_common.dart`: ponto unico de bootstrap

## Como rodar

```bash
flutter run -t lib/main_dev.dart
```

```bash
flutter run -t lib/main_prod.dart
```

Se quiser o comportamento padrao de `flutter run`, o arquivo `lib/main.dart` aponta para `DEV`.

## O que a aula mostra

No exemplo, DEV e PROD mudam:

- `firebaseProjectId`
- `apiBaseUrl`
- uso de emulador
- analytics
- destino dos dados

## Como isso vira Firebase de verdade

Em um projeto real, voce manteria a mesma ideia, mas trocaria tambem:

- `google-services.json` por ambiente
- `GoogleService-Info.plist` por ambiente
- `firebase_options.dart` por ambiente
- possivelmente `applicationId`/`bundleId` diferentes

Para uma aula rapida, este projeto foca no conceito primeiro: separar ambiente evita teste em dado real e deixa a publicacao mais segura.

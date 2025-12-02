# Sheet Music Viewer

Um aplicativo mobile multiplataforma (iOS & Android) para compartilhamento e visualização de partituras musicais em formato PDF.

## Objetivo

Este projeto visa fornecer um ponto de partida robusto e bem estruturado para o desenvolvimento de um aplicativo de visualização de partituras. A estrutura segue as melhores práticas da indústria para garantir escalabilidade, manutenibilidade e colaboração em equipe.

## Tecnologias

- **Framework:** Flutter
- **Linguagem:** Dart

## Estrutura do Repositório

```
/
├── android/            # Código específico da plataforma Android
├── assets/             # Recursos estáticos (imagens, fontes, etc.)
├── config/             # Arquivos de configuração de ambiente
│   └── .env.example    # Exemplo de variáveis de ambiente
├── docs/               # Documentação do projeto
├── ios/                # Código específico da plataforma iOS
├── lib/                # Código-fonte principal do aplicativo (Dart)
│   ├── app/            # Widgets principais, navegação e temas
│   ├── core/           # Lógica de negócios, serviços, modelos
│   ├── features/       # Módulos de funcionalidades (ex: visualizador de PDF)
│   └── shared/         # Widgets e utilitários compartilhados
├── scripts/            # Scripts de automação (build, deploy, etc.)
├── test/               # Testes automatizados
├── .gitignore          # Arquivos e pastas a serem ignorados pelo Git
├── CONTRIBUTING.md     # Diretrizes para contribuição
├── pubspec.yaml        # Gerenciador de dependências do Flutter
└── README.md           # Este arquivo
```

## Setup & Instalação

1.  **Clone o repositório:**
    ```bash
    git clone <URL_DO_REPOSITORIO>
    cd sheet_music_viewer
    ```

2.  **Instale o Flutter SDK:**
    Siga as instruções em [flutter.dev](https://flutter.dev/docs/get-started/install).

3.  **Instale as dependências:**
    ```bash
    flutter pub get
    ```

4.  **Configure o ambiente:**
    Copie o arquivo de exemplo de ambiente.
    ```bash
    cp config/.env.example config/.env
    ```
    Preencha as variáveis necessárias em `config/.env`.

## Build & Deploy

### Android

- **Build (Debug APK):**
  ```bash
  flutter build apk --debug
  ```

- **Build (Release APK):**
  ```bash
  flutter build apk --release
  ```

- **Build (Release App Bundle):**
  ```bash
  flutter build appbundle --release
  ```

### iOS

- **Build (Debug):**
  ```bash
  flutter build ios --debug
  ```

- **Build (Release):**
  ```bash
  flutter build ios --release
  ```

- **Deploy:**
  Abra o projeto no Xcode para arquivar e distribuir para a App Store.
  ```bash
  open ios/Runner.xcworkspace
  ```

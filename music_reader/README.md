# Music Reader

Um aplicativo mobile multiplataforma (iOS & Android) para armazenamento e visualização de partituras musicais em formato PDF.

## Objetivo

Este projeto é um aplicativo funcional de visualização de partituras. A estrutura segue as melhores práticas para garantir escalabilidade e manutenibilidade.

## Como Usar

1.  **Criar Pastas:** Na tela inicial, toque no botão `+` para criar uma nova pasta para organizar suas partituras.
2.  **Adicionar Partituras:** Toque em uma pasta para abri-la. Dentro da pasta, toque no botão `+` para selecionar um arquivo PDF do seu dispositivo e adicioná-lo.
3.  **Visualizar Partituras:** Toque em uma partitura na lista para abri-la no visualizador em tela cheia.
4.  **Navegação:**
    *   **Avançar Página:** Dê um único toque na tela.
    *   **Voltar Página:** Dê um toque duplo na tela.

## Tecnologias

- **Framework:** Flutter
- **Linguagem:** Dart

## Estrutura do Repositório

```
/
├── android/            # Código específico da plataforma Android
├── ios/                # Código específico da plataforma iOS
├── lib/                # Código-fonte principal do aplicativo (Dart)
│   ├── app/            # Widgets principais, navegação e temas
│   ├── core/           # Lógica de negócios, serviços, modelos
│   ├── features/       # Módulos de funcionalidades (ex: visualizador de PDF)
│   └── shared/         # Widgets e utilitários compartilhados
├── test/               # Testes automatizados
├── .gitignore          # Arquivos e pastas a serem ignorados pelo Git
├── pubspec.yaml        # Gerenciador de dependências do Flutter
└── README.md           # Este arquivo
```

## Setup & Instalação

1.  **Clone o repositório:**
    ```bash
    git clone <URL_DO_REPOSITORIO>
    cd music_reader
    ```

2.  **Instale o Flutter SDK:**
    Siga as instruções em [flutter.dev](https://flutter.dev/docs/get-started/install).

3.  **Instale as dependências:**
    ```bash
    flutter pub get
    ```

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

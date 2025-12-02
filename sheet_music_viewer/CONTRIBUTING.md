# Diretrizes de Contribuição

Agradecemos o seu interesse em contribuir para o projeto Sheet Music Viewer! Para garantir um processo de colaboração tranquilo e eficaz, por favor, siga estas diretrizes.

## Como Contribuir

1.  **Faça um Fork do Repositório:**
    Comece criando um fork do repositório principal para a sua conta do GitHub.

2.  **Crie um Branch:**
    Crie um branch descritivo para a sua contribuição.
    ```bash
    git checkout -b feature/sua-feature-incrivel
    ```
    ou
    ```bash
    git checkout -b fix/correcao-de-bug
    ```

3.  **Desenvolva e Faça Commits:**
    - Mantenha seus commits atômicos e com mensagens claras.
    - Siga o padrão de estilo de código do Flutter (`flutter format .`).
    - Adicione testes para novas funcionalidades.

4.  **Abra um Pull Request (PR):**
    - Envie seu PR para o branch `main` do repositório principal.
    - Forneça uma descrição clara das alterações no PR.
    - Se o PR resolver uma issue existente, mencione-a na descrição (ex: `Closes #123`).

## Padrão de Commits

Utilizamos o padrão "Conventional Commits". A estrutura é a seguinte:

```
<tipo>(<escopo>): <descrição>

[corpo opcional]

[rodapé opcional]
```

- **Tipos:** `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`.
- **Exemplo:** `feat(viewer): adiciona suporte a zoom in/out`

## Relatório de Bugs

- Use a seção **Issues** do GitHub para relatar bugs.
- Forneça o máximo de detalhes possível: passos para reproduzir, comportamento esperado, comportamento atual e capturas de tela, se aplicável.

Obrigado por sua contribuição!

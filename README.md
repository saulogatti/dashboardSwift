# Dashboard

Projeto pessoal e privado para aprender e aprofundar conhecimentos em SwiftUI por meio da construção de uma dashboard de projetos inspirada no GitHub Projects.

## Propósito

Desenvolver a aplicação de forma incremental, praticando a criação de interfaces, navegação, modelagem de dados e gerenciamento de estado em SwiftUI. Cada etapa deve ajudar a compreender as decisões de implementação e a organização do código.

## Experiência planejada

O fluxo principal terá duas telas:

1. **Lista de projetos:** apresenta os projetos disponíveis e permite escolher qual abrir.
2. **Quadro do projeto:** apresenta as tarefas do projeto selecionado em colunas, como “A fazer”, “Em andamento” e “Concluído”.

Cada projeto terá seu próprio quadro e suas próprias tarefas.

## Escopo pessoal

A aplicação será utilizada pelo próprio autor. Todos os dados utilizados serão pessoais, e a futura integração com o GitHub utilizará sua própria conta. O projeto não prevê dados de terceiros nem suporte a múltiplos usuários nesta fase.

Credenciais e tokens de acesso deverão permanecer fora do código e do repositório.

## Evolução planejada

- Começar com dados locais de exemplo para desenvolver e compreender a interface.
- Implementar a lista de projetos e a navegação para o quadro selecionado.
- Construir as colunas e os cartões de tarefas.
- Adicionar criação de tarefas e mudança de status gradualmente.
- Explorar persistência local e outras interações conforme o aprendizado avançar.
- Integrar com o GitHub em uma etapa futura.

Esta lista descreve a direção do projeto, não funcionalidades já concluídas. Os detalhes da integração com o GitHub serão definidos posteriormente.

## Princípios de desenvolvimento

- Avançar em etapas pequenas e funcionais.
- Priorizar o entendimento do código e das APIs utilizadas.
- Seguir os padrões existentes no projeto.
- Separar a lógica de negócio da apresentação.
- Preferir async/await para operações assíncronas.
- Validar alterações de código com a compilação no Xcode e testes quando apropriado.

## Tecnologias

- Swift
- SwiftUI
- Xcode

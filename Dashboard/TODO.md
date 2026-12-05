O que eu preciso fazer:

1. Defina o modelo de projeto.
Comece com ProjectModel: identificador, nome e descrição. Pense: quais dados pertencem ao projeto e quais pertencem às tarefas?

2. Mostre alguns projetos locais.
Crie três exemplos e exiba usando List e ForEach. Aqui você pratica Identifiable e entende como o SwiftUI transforma dados em interface.

3. Extraia a apresentação de um projeto.
Crie uma ProjectRow que recebe um projeto e mostra nome e descrição. Ela pode receber o modelo como let, pois só precisa exibi-lo.

4. Faça a navegação para o quadro.
Explore NavigationStack e NavigationLink. Primeiro, a tela de destino pode mostrar apenas o nome do projeto selecionado.

5. Monte um quadro estático.
Experimente ScrollView(.horizontal), HStack e uma VStack para cada coluna. Comece com três colunas e cartões simples.

6. Transforme as tarefas em dados.
Crie um modelo de tarefa e um enum para os status. Depois, faça cada coluna mostrar as tarefas do status correspondente.

7. Adicione interação aos poucos.
Primeiro criar tarefa; depois mudar seu status por um menu. Deixe arrastar cartões e persistência para quando esse fluxo estiver funcionando.

- Integrar dados com CoreData e sincronismo com Cloud


EstudoApp/
├── App/
│   └── EstudoApp.swift           # Configuração do ModelContainer (SwiftData)
├── Core/
│   ├── Network/
│   │   └── APIClient.swift       # Cliente HTTP genérico com async/await
│   └── Persistence/
│       └── PersistenceController.swift # Setup do SwiftData / CoreData
├── Domain/                       # O coração do app (independente de banco ou API)
│   ├── Entities/                 # Structs puras usadas nas Views (ex: Item.swift)
│   └── Repositories/             # Protocolos (ex: ItemRepositoryProtocol.swift)
├── Data/                         # Implementações reais dos dados
│   ├── DTOs/                     # Modelos de resposta da API (Decodable)
│   ├── SwiftDataModels/          # Classes @Model do SwiftData
│   └── Repositories/             # Lógica que une API + Banco (ex: ItemRepository.swift)
└── Features/
    └── ItemList/
        ├── ItemListViewModel.swift
        └── ItemListView.swift

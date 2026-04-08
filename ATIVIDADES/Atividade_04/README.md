# To-Do List - Flutter com Riverpod

## 📋 Descrição da Aplicação

Um aplicativo moderno e responsivo de gerenciamento de tarefas (To-Do List) desenvolvido com **Flutter** e **Riverpod**. O aplicativo permite que o usuário crie, visualize, marque como concluída e remova tarefas de forma intuitiva e eficiente.

O aplicativo foi desenvolvido com foco em:
- **Gestão de Estado Profissional**: Utiliza Riverpod para gerenciamento reativo
- **Organização do Código**: Separação clara entre modelos, provedores e widgets
- **Interface Responsiva**: Layout adaptável com feedback visual claro
- **Boas Práticas**: Código limpo e reutilizável

---

## 🎯 Funcionalidades Implementadas

✅ **Funcionalidades Principais:**
- Adicionar novas tarefas com título e descrição
- Visualizar lista completa de tarefas
- Marcar tarefas como concluídas/pendentes
- Remover tarefas por deslize
- Editar tarefas existentes
- Limpar todas as tarefas concluídas de uma vez

✅ **Funcionalidades Extras:**
- Visualizar detalhes da tarefa em modal
- Estatísticas em tempo real (Total, Pendentes, Concluídas)
- Validação de campos vazios
- Feedback visual com SnackBars
- Tema Material Design 3
- Data de criação para cada tarefa
- Animações de transição suaves

---

## 🏗️ Estrutura do Projeto

O projeto utiliza uma arquitetura bem organizada e escalável:

### 📁 Organização de Arquivos

```
lib/
├── main.dart                      # Entrada da aplicação
├── models/
│   └── task_model.dart            # Modelo de dados da tarefa
├── providers/
│   └── task_provider.dart         # Gerenciamento de estado com Riverpod
└── widgets/
    ├── task_input.dart            # Widget para entrada de tarefas
    └── task_item.dart             # Widget para cada item de tarefa
```

---

## 🔧 Gestão de Estado com Riverpod

### Arquitetura de Providers

#### **taskListProvider** (StateNotifierProvider)
- Gerencia a lista completa de tarefas
- Contém a lógica de negócio (CRUD)
- Notifica widgets consumidores sobre mudanças

```dart
final taskListProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  return TaskNotifier();
});
```

#### **Provedores Derivados**
- `completedTasksProvider`: Filtra tarefas concluídas
- `pendingTasksProvider`: Filtra tarefas pendentes
- `taskCountProvider`: Conta total de tarefas
- `completedCountProvider`: Conta tarefas concluídas

### TaskNotifier
Classe responsável por gerenciar operações nas tarefas:
- `addTask()`: Adicionar nova tarefa
- `toggleTask()`: Marcar/desmarcar como concluída
- `removeTask()`: Remover tarefa
- `editTask()`: Editar título e descrição
- `clearCompletedTasks()`: Limpar todas as concluídas

---

## 📱 Componentes da Interface

### **Modelo de Dados (Task)**
```dart
class Task {
  final String id;              // ID único (UUID)
  final String title;           // Título da tarefa
  final String description;     // Descrição (opcional)
  final bool isCompleted;       // Status de conclusão
  final DateTime createdAt;     // Data de criação
}
```

### **TaskInput Widget**
- Campo para título (obrigatório)
- Campo para descrição (opcional)
- Botão para adicionar tarefa
- Validação e feedback

### **TaskItem Widget**
- Display da tarefa com status visual
- Checkbox interativo para marcar conclusão
- Ícone de deslize para remover
- Modal para visualizar detalhes completos
- Indicação visual de tarefas concluídas

---

## 🎨 Interface Visual

### Componentes Visuais
- **AppBar**: Título com estatísticas visuais
- **Card de Estatísticas**: Mostra Total, Pendentes e Concluídas em tempo real
- **Campo de Entrada**: Campos de título e descrição com validação
- **Lista com ListView.builder**: Renderização eficiente de muitas tarefas
- **Dismissible Cards**: Remover tarefas deslizando para a esquerda
- **Estado Vazio**: Mensagem amigável quando não há tarefas
- **FAB**: Botão para limpar tarefas concluídas (quando aplicável)

### Visual da Tarefa
```
┌─────────────────────────────────────┐
│ ◯ Título da Tarefa         ✓ ou ○  │
│   Descrição da tarefa               │
│   (visual claro quando concluída)   │
└─────────────────────────────────────┘
```

---

## 🚀 Como Executar

### Pré-requisitos
- [Flutter SDK](https://flutter.dev/docs/get-started/install) instalado
- Dart SDK (incluído no Flutter)
- Emulador ou dispositivo físico conectado

### Passos para Execução

1. **Navegue até o diretório do projeto:**
   ```bash
   cd Atividade_04
   ```

2. **Obtenha as dependências:**
   ```bash
   flutter pub get
   ```

3. **Execute o aplicativo:**
   ```bash
   flutter run
   ```

4. **Build para Release:**
   ```bash
   flutter run --release
   ```

---

## 📖 Exemplos de Uso

### Adicionar uma Tarefa
1. Digite "Comprar leite" no campo de título
2. (Opcional) Adicione descrição "Não esquecer de comprar na padaria"
3. Toque em "Adicionar Tarefa"
4. A tarefa aparece na lista com status pendente

### Marcar como Concluída
1. Toque no ícone de círculo à direita da tarefa
2. O ícone muda para verde e a tarefa recebe um traço
3. A tarefa é contada em "Concluídas"

### Remover uma Tarefa
1. Deslize a tarefa para a esquerda
2. Um ícone de lixeira aparecerá
3. A tarefa é removida da lista

### Visualizar Detalhes
1. Toque no corpo da tarefa (não no ícone)
2. Um modal aparece mostrando todos os detalhes
3. Closemodal deslizando para baixo

---

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Uso |
|-----------|-----|
| **Flutter** | Framework principal |
| **Riverpod** | Gerenciamento de estado reativo |
| **flutter_riverpod** | Integração com Flutter |
| **uuid** | Gerador de IDs únicos |
| **Material Design 3** | Design system |

---

## 📝 Padrões de Desenvolvimento

### StateNotifier Pattern
- Separação clara entre lógica e UI
- Imutabilidade dos estados
- Operações declarativas

### Provider Pattern
- Derivação de estado (filtered providers)
- Sem gerenciamento manual de listeners
- Caching automático

### Widget Hierarchy
```
MyApp
└── ProviderScope (Riverpod)
    └── TodoListScreen
        ├── AppBar
        ├── StatCard (x3)
        ├── TaskInput
        ├── ListView.builder
        │   └── TaskItem (x N)
        └── FAB
```

---

## 🎓 Conceitos Aprendidos

### Riverpod
✓ StateNotifierProvider para gerenciar estado mutável  
✓ Provider para estado derivado  
✓ ProviderScope para integração com Flutter  
✓ Reatividade automática com ConsumerWidget  
✓ Boas práticas de gerenciamento de estado  

### Flutter
✓ ConsumerWidget para consumir providers  
✓ ListView.builder para listas eficientes  
✓ Dismissible para ações de deslize  
✓ Modal BottomSheet para detalhes  
✓ Material Design 3 com Material3: true  

### Padrões
✓ MVVM com Riverpod (Model-View-ViewModel)  
✓ Separação de responsabilidades  
✓ Imutabilidade de dados  
✓ Composição de widgets reutilizáveis  

---

## 🔒 Tratamento de Erros

- ✓ Validação de campos vazios
- ✓ Mensagens de erro com SnackBar
- ✓ Tratamento de operações inválidas
- ✓ Confirmação de exclusão

---

## 🚀 Possíveis Melhorias Futuras

- Persistência com SQLite ou Hive
- Sincronização com backend
- Categorias/Tags para tarefas
- Prioridades (Alta, Média, Baixa)
- Datas de vencimento
- Notificações push
- Temas claro/escuro
- Busca e filtros avançados
- Histórico de alterações
- Backup na nuvem

---

## 👥 Autor

Desenvolvido por Bruno Guimaraes como educacional em Flutter com Riverpod.

**Data de Conclusão**: Abril de 2026

---

# Calculadora Simples - Flutter

## 📋 Descrição da Aplicação

Uma calculadora simples, intuitiva e responsiva desenvolvida utilizando o framework **Flutter**. O aplicativo oferece uma interface gráfica limpa e funcional com suporte às operações matemáticas básicas: adição, subtração, multiplicação e divisão.

A calculadora foi desenvolvida com foco em:
- **Componentes Reutilizáveis**: Widgets bem estruturados e independentes
- **Interface Responsiva**: Layout adaptável a diferentes tamanhos de tela
- **Bom UX**: Feedback visual claro e design intuitivo

---

## 🎯 Funcionalidades Implementadas

✅ **Operações Matemáticas Básicas:**
- Adição (+)
- Subtração (-)
- Multiplicação (×)
- Divisão (÷)

✅ **Funcionalidades Extras:**
- Inserção de números de 0 a 9
- Entrada de números decimais (.)
- Limpeza completa (AC)
- Apagar último dígito (⌫)
- Cálculo do resultado (=)
- Exibição do histórico da operação
- Tratamento de erros (divisão por zero)

---

## ✨ Melhorias de UI/UX Premium

### 🎨 Display Avançado
- **Gradiente Premium**: Display com efeito gradient linear sofisticado
- **Animações Fluidas**: Efeito de escala ao atualizar o resultado
- **Responsividade Dinâmica**: Tamanho da fonte se adapta ao comprimento do número
- **Visual Aprimorado**: Sombras em profundidade, bordas com opacidade e efeito glass
- **Divisor Visual**: Separação elegante entre operação e resultado
- **Scroll Horizontal**: Números longos rolam automaticamente

### 🔘 Botões Interativos
- **Animações de Pressão**: Botões escalam e mudam opacidade ao toque
- **Feedback Tátil**: Response imediato visual ao interagir
- **Gradientes Coloridos**: Cada tipo de botão tem gradiente único:
  - **Números**: Cinza moderno
  - **Operações**: Laranja gradiente
  - **Especiais**: Vermelho (AC), Âmbar (DEL), Verde (=)
- **Sombras 3D**: Efeito profundidade com sombras duplas
- **Ripple Effect**: Efeito Material Design ao tocar

### 📱 Responsividade
- **Adaptação por Orientação**: Layout se ajusta em modo portrait e landscape
- **Escalamento Automático**: Texto e espaçamentos se adaptam ao tamanho da tela
- **Proporcionalidade**: Todas as dimensões usam porcentagens relativas

---

## 🏗️ Estrutura de Componentes

O projeto utiliza widgets reutilizáveis e bem organizados:

### 📁 Arquivos Principais

```
lib/
├── main.dart                 # Arquivo principal com CalculatorScreen
├── widgets/
│   ├── numeric_button.dart   # Widget para botões numéricos
│   ├── operation_button.dart # Widget para botões de operação
│   ├── special_button.dart   # Widget para botões especiais (AC, DEL, =)
│   └── display.dart          # Widget para exibição do resultado
```

### 🔧 Widgets Reutilizáveis

#### **NumericButton**
- **Propósito**: Renderiza botões para números (0-9) e ponto decimal
- **Props**:
  - `label`: Texto exibido no botão
  - `onPressed`: Callback ao clicar
  - `backgroundColor`: Cor de fundo (opcional)
  - `textColor`: Cor do texto (opcional)

#### **OperationButton**
- **Propósito**: Renderiza botões para operações (+, -, ×, ÷)
- **Props**:
  - `operation`: Símbolo da operação
  - `onPressed`: Callback ao clicar
  - `isHighlighted`: Destaca o botão se selecionado

#### **SpecialButton**
- **Propósito**: Renderiza botões especiais com design diferenciado (AC, DEL, =)
- **Props**:
  - `label`: Texto exibido no botão
  - `onPressed`: Callback ao clicar
  - `type`: Tipo de botão (clear, delete, equals) que determina a cor
  - `secondaryLabel`: Rótulo secundário (opcional)

#### **Display**
- **Propósito**: Exibe o número sendo digitado e o resultado
- **Props**:
  - `displayText`: Operação em andamento
  - `resultText`: Resultado ou número atual

---

## 🎨 Layout

O layout foi implementado utilizando widgets essenciais do Flutter com efeitos premium:

- **Column**: Organiza os elementos verticalmente (display no topo, botões abaixo)
- **Row**: Organiza os botões horizontalmente em linhas
- **Expanded**: Faz os botões ocuparem espaço disponível igualmente
- **Container com Gradiente**: Estiliza com gradientes lineares sofisticados
- **BoxShadow Dupla**: Sombras externas e internas para profundidade 3D
- **ScaleTransition & FadeTransition**: Animações fluidas ao interagir
- **Material & InkWell**: Efeito Ripple Material Design
- **BackdropFilter**: Efeito glass morphism no display

### Estrutura Visual

```
┌─────────────────────────────────┐
│    AppBar com Título (Dark)     │
├─────────────────────────────────┤
│   DISPLAY (Glass Morphism)      │
│   Operação | Resultado animado  │
├─────────────────────────────────┤
│  AC (×0.9)  |  ⌫(×0.9)  |  ÷   │
├─────────────────────────┤
│  7     |  8   |  9  | × │
├─────────────────────────┤
│  4     |  5   |  6  | - │
├─────────────────────────┤
│  1     |  2   |  3  | + │
├─────────────────────────┤
│  0 (largo) | .  |  =    │
└─────────────────────────┘
```

---

## 🚀 Como Executar

### Pré-requisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) instalado e configurado
- Android Studio, Xcode, ou outro emulador configurado
- Dart SDK (incluído no Flutter)

### Passos para Execução

1. **Navegue até o diretório do projeto:**
   ```bash
   cd Atividade_03
   ```

2. **Obtenha as dependências:**
   ```bash
   flutter pub get
   ```

3. **Execute o aplicativo:**
   ```bash
   flutter run
   ```

4. **Para executar em um dispositivo ou emulador específico:**
   ```bash
   flutter run -d <device_id>
   ```

   Para listar dispositivos disponíveis:
   ```bash
   flutter devices
   ```

---

## 📱 Exemplos de Uso

### Operação Simples de Adição
1. Toque em `5`
2. Toque em `+`
3. Toque em `3`
4. Toque em `=`
5. Resultado: `8`

### Operação com Decimais
1. Toque em `10`
2. Toque em `÷`
3. Toque em `3`
4. Toque em `=`
5. Resultado: `3.3333`

### Corrigir um Número
1. Toque em `12345`
2. Toque em `⌫` (apagar) 3 vezes
3. Resultado: `12`

### Limpar Tudo
- Toque em `AC` para limpar toda a operação

---

## 🛠️ Dependências

O projeto usa as dependências padrão do Flutter:

- **flutter**: Framework principal
- **cupertino_icons**: Ícones iOS (padrão do Flutter)

Não há dependências externas adicionais, mantendo o projeto simples e leve.

---

## 📝 Notas de Implementação

### Funcionalidades Core
- **Formatação de Números**: Resultados decimais são exibidos com até 4 casas decimais
- **Números Inteiros**: Quando o resultado é inteiro, é exibido sem casas decimais
- **Validação de Divisão por Zero**: O aplicativo verifica e exibe uma mensagem de erro
- **Estado da Aplicação**: O estado é gerenciado usando `StatefulWidget` com `setState`

### Melhorias Premium
- **Animações com SingleTickerProviderStateMixin**: Cada botão tem suas próprias animações suaves
- **ScaleTransition & FadeTransition**: Feedback visual ao pressionar botões
- **Gradientes**: Display e botões usam `LinearGradient` para visual premium
- **Sombras em Profundidade**: Duplas sombras (externa e interna) para efeito 3D
- **Responsividade Dinâmica**: 
  - Tamanho da fonte do display se ajusta ao comprimento do número
  - Espaçamentos baseados em porcentagem do tamanho da tela
  - Adaptação automática para modo landscape
- **Glass Morphism**: Display usa `BackdropFilter` para efeito glass elegante
- **Material Design**: Implementação de `InkWell` com ripple effect
- **Separador Visual**: Linha divisória com gradiente entre operação e resultado

---

## 🎓 Funcionalidades Aprendidas

### Básicas
✓ Criação de widgets reutilizáveis com parâmetros customizáveis  
✓ Gerenciamento de estado com `StatefulWidget`  
✓ Layouts responsivos com `Row`, `Column` e `Expanded`  
✓ Manipulação de strings para análise de expressões  
✓ Tratamento de erros em operações matemáticas  

### Avançadas (Premium UI/UX)
✓ **Animações**: `SingleTickerProviderStateMixin`, `AnimationController`, `Tween`  
✓ **Transições**: `ScaleTransition`, `FadeTransition`, `CurvedAnimation`  
✓ **Gradientes**: `LinearGradient` para botões e displays  
✓ **Sombras 3D**: `BoxShadow` com múltiplas camadas (externa e interna)  
✓ **Glass Morphism**: `BackdropFilter` com `ImageFilter.blur`  
✓ **Material Design**: `InkWell` com ripple effect  
✓ **Responsividade Dinâmica**: Cálculo de tamanhos baseado em `MediaQuery`  
✓ **ShaderMask**: Efeito gradiente em texto  
✓ **Bordas com Opacidade**: `Border.all` com `Colors.withOpacity`  

---

## 👥 Autor

Desenvolvido como atividade educacional em Flutter.

**Data de Conclusão**: Abril de 2026

---

## 📄 Licença

Este projeto é de código aberto e está disponível para uso educacional.

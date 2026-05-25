# 📱 SchoolNotify - App de Notificações Escolares para Pais

Um aplicativo Flutter profissional para que pais recebam e acompanhem notificações da escola de seus filhos.

## ✨ Funcionalidades Principais

### 🔐 Autenticação
- **Login**: Faça login com email e senha
- **Cadastro**: Crie uma nova conta com validações completas
- **Segurança**: Senhas protegidas e controle de acesso

### 📢 Notificações
- **Receber notificações**: Receba atualizações em tempo real da escola
- **Categorias**: Notificações organizadas por categorias:
  - 📚 Acadêmicas
  - 👤 Comportamento
  - 🎉 Eventos
  - 🏥 Saúde
  - ℹ️ Geral
- **Prioridades**: 
  - 🔵 Baixa
  - 🟠 Média
  - 🔴 Alta
  - 🔴 Urgente
- **Detalhes**: Visualize informações completas de cada notificação
- **Marcar como lido**: Controle quais notificações já foram visualizadas
- **Múltiplos filhos**: Selecione e acompanhe notificações de cada filho

### 👤 Perfil
- **Editar Perfil**: Atualize seu nome, telefone e dados pessoais
- **Visualizar Filhos**: Veja todos os filhos cadastrados
- **Histórico**: Acesse informações sobre sua conta

### ⚙️ Configurações
- **Notificações**: Ative/desative notificações
- **Canais**: Escolha entre App, Email e SMS
- **Frequência**: Configure a frequência de notificações
- **Privacidade**: Acesse políticas de privacidade
- **Segurança**: Altere sua senha

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                          # Ponto de entrada do aplicativo
├── models/
│   ├── user.dart                     # Modelo de Pai/Responsável
│   ├── notification.dart             # Modelo de Notificação
│   └── school.dart                   # Modelos de Escola e Professor
├── screens/
│   ├── login_screen.dart             # Tela de Login
│   ├── signup_screen.dart            # Tela de Cadastro
│   ├── home_screen.dart              # Tela Principal (Notificações)
│   ├── notification_detail_screen.dart# Detalhes da Notificação
│   ├── profile_screen.dart           # Tela de Perfil
│   └── settings_screen.dart          # Tela de Configurações
├── services/
│   ├── auth_service.dart             # Serviço de Autenticação
│   └── notification_service.dart     # Serviço de Notificações
└── widgets/
    └── notification_card.dart        # Widget de Card de Notificação
```

## 🔄 Fluxo da Aplicação

```
Login/Signup
    ↓
Home (Notificações)
    ↓
├── Ver Notificações
├── Acessar Perfil
└── Acessar Configurações
    ↓
Ver Detalhes da Notificação
```

## 🎯 Modelos de Dados

### Parent (Pai/Responsável)
```dart
Parent {
  id: String
  name: String
  email: String
  phone: String
  password: String
  childrenIds: List<String>
  profileImageUrl: String
  createdAt: DateTime
}
```

### SchoolNotification
```dart
SchoolNotification {
  id: String
  childId: String
  title: String
  message: String
  description: String?
  priority: NotificationPriority
  category: NotificationCategory
  createdAt: DateTime
  readAt: DateTime?
  senderName: String
  senderRole: String
  attachmentUrl: String?
}
```

### Child
```dart
Child {
  id: String
  name: String
  grade: int
  classroom: String
  schoolId: String
  profileImageUrl: String
}
```

## 🚀 Como Executar

### Pré-requisitos
- Flutter SDK instalado
- Android Studio ou Xcode configurado
- Um device ou emulador disponível

### Passos

1. **Instale as dependências:**
```bash
flutter pub get
```

2. **Execute o app:**
```bash
flutter run
```

3. **Dados de Teste:**
   - Email: qualquer email válido
   - Senha: qualquer senha (mínimo 6 caracteres)

## 🎨 Design

- **Cores Principais**: Azul (`Colors.blue.shade700`)
- **Material Design 3**: Implementado com Material3
- **Responsivo**: Adaptado para diferentes tamanhos de tela
- **UX Intuitivo**: Navegação clara e intuitiva

## 🔧 Serviços

### AuthService (Singleton)
Gerencia autenticação e perfil do usuário:
- `login(email, password)`: Login
- `signup(...)`: Cadastro
- `logout()`: Sair
- `updateProfile(...)`: Atualizar perfil
- `currentUser`: Usuário logado
- `isAuthenticated`: Verifica autenticação

### NotificationService (Singleton)
Gerencia notificações:
- `getNotifications(childId)`: Listar notificações
- `getUnreadNotifications(childId)`: Notificações não lidas
- `getNotificationById(id)`: Obter notificação específica
- `markAsRead(id)`: Marcar como lido
- `deleteNotification(id)`: Deletar notificação
- `getUnreadCount(childId)`: Contar não lidas
- `getTotalUnreadCount(childrenIds)`: Total de não lidas

## 📱 Telas

### 1. **Login**
- Campo de email
- Campo de senha
- Botão "Esqueci minha senha"
- Link para cadastro

### 2. **Signup**
- Campo de nome completo
- Campo de email
- Campo de telefone
- Campo de senha
- Confirmação de senha
- Aceitar termos de uso

### 3. **Home (Notificações)**
- Saudação personalizada
- Seletor de filhos
- Lista de notificações com:
  - Ícone de categoria
  - Título
  - Preview da mensagem
  - Badge de prioridade
  - Hora de envio
  - Indicador de lido/não-lido
- Contador de notificações não lidas

### 4. **Detalhes da Notificação**
- Informações do remetente
- Hora de envio e leitura
- Status de leitura
- Nível de prioridade
- Categoria
- Mensagem completa
- Descrição detalhada
- Opção de deletar

### 5. **Perfil**
- Avatar do usuário
- Edição de nome
- Edição de telefone
- Email (apenas leitura)
- Informações de filhos cadastrados
- Data de criação da conta

### 6. **Configurações**
- Ativar/desativar notificações
- Canais de notificação (App, Email, SMS)
- Frequência de notificações
- Alterar senha
- Política de privacidade
- Versão do app
- Ajuda e suporte

## 🎯 Próximas Melhorias Sugeridas

1. **Backend Real**: Integrar com API Firebase ou Node.js
2. **Push Notifications**: Implementar push notifications com FCM
3. **Persistência**: Usar SQLite ou Hive para cache local
4. **Imagens**: Implementar upload e armazenamento de imagens
5. **Autenticação Social**: Google e Apple Sign-in
6. **Agendamento**: Agendar notificações
7. **Histórico**: Pesquisar e filtrar notificações antigas
8. **Chat**: Comunicação direta com professores
9. **Relatórios**: Gráficos de desempenho dos filhos
10. **Temas**: Modo claro/escuro

## 📝 Notas Importantes

- Os dados são simulados em memória (sem persistência)
- Para produção, integre com um backend real
- Implemente autenticação segura (JWT, OAuth, etc)
- Configure push notifications para alertas em tempo real
- Adicione validações mais robustas

## 🤝 Contribuição

Este é um template base. Sinta-se livre para:
- Adicionar novas funcionalidades
- Melhorar o design
- Integrar com APIs reais
- Otimizar o código

## 📄 Licença

Código exemplo para fins educacionais.

---

**Desenvolvido com ❤️ usando Flutter**

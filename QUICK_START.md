# 🚀 Guia Rápido - SchoolNotify

## 📋 Requisitos
- Flutter SDK (>= 3.12.0)
- Dart (>= 3.12.0)
- Android SDK ou Xcode (para compilar)
- Um emulador ou device físico

## 🎯 Primeiro Uso

### 1. Instale as dependências
```bash
cd parent_app-main
flutter pub get
```

### 2. Inicie o app
```bash
flutter run
```

Para especificar um device:
```bash
flutter run -d <device_id>
```

## 📱 Fluxo de Teste

### Tela de Login
1. **Email**: Pode ser qualquer email (ex: `pai@escola.com`)
2. **Senha**: Mínimo 6 caracteres
3. Clique em "Entrar"

### Tela de Cadastro
1. Clique em "Cadastre-se" no login
2. Preencha todos os campos:
   - Nome completo
   - Email válido
   - Telefone
   - Senha (mín. 6 caracteres)
   - Confirmação de senha
3. Marque a checkbox de termos de uso
4. Clique em "Criar Conta"

### Tela de Notificações (Home)
- **Notificações pré-carregadas**: Você verá 4 notificações de exemplo
- **Seletor de filhos**: Se tiver mais de um filho, selecione qual acompanhar
- **Contador de não-lidas**: Badge no menu superior direito
- **Clique em uma notificação**: Ver detalhes completos

### Tela de Perfil
- Visualize suas informações pessoais
- Clique em "Editar" para modificar nome e telefone
- Veja informações sobre seus filhos cadastrados

### Tela de Configurações
- **Ativar/desativar notificações**
- **Escolher canais**: App, Email, SMS
- **Frequência**: Em tempo real, a cada hora, diariamente
- **Segurança e privacidade**
- **Informações do app**

## 🧪 Dados de Teste Pré-carregados

### Notificações de Exemplo:
1. **Boletim de Desempenho** (Alta prioridade)
   - Categoria: Acadêmica
   - Status: Não lida
   - Remetente: Profa. Maria

2. **Aviso de Pagamento** (Urgente)
   - Categoria: Geral
   - Status: Lida
   - Remetente: Coordenação

3. **Comportamento em Sala** (Média prioridade)
   - Categoria: Comportamento
   - Status: Não lida
   - Remetente: Prof. Carlos

4. **Festa Junina 2026** (Baixa prioridade)
   - Categoria: Evento
   - Status: Não lida
   - Remetente: Equipe de Eventos

## 🔧 Estrutura de Pastas

```
lib/
├── main.dart ..................... Arquivo principal
├── models/ ....................... Modelos de dados
│   ├── user.dart
│   ├── notification.dart
│   └── school.dart
├── screens/ ...................... Telas principais
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── notification_detail_screen.dart
│   ├── profile_screen.dart
│   └── settings_screen.dart
├── services/ ..................... Lógica de negócio
│   ├── auth_service.dart (Singleton)
│   └── notification_service.dart (Singleton)
└── widgets/ ...................... Componentes reutilizáveis
    └── notification_card.dart
```

## 🎨 Cores e Temas

- **Cor Principal**: Azul (`Colors.blue.shade700`)
- **Cor Secundária**: Branco
- **Design**: Material Design 3
- **Responsividade**: Adaptado para todos os tamanhos

## 💾 Dados Persistentes

⚠️ **IMPORTANTE**: Os dados são armazenados apenas em memória.
- Ao sair do app, todos os dados são perdidos
- Para produção, integre com um backend real

## 🔐 Autenticação

- **Sem senha real**: Sistema simulado
- **Para produção**: Implemente autenticação com:
  - Firebase Authentication
  - JWT com backend Node.js/Python
  - OAuth (Google, Apple, etc)

## 📡 Push Notifications

- **Atualmente**: Apenas simulado
- **Para produção**: Configure:
  - Firebase Cloud Messaging (FCM)
  - OneSignal
  - Push notifications nativas

## ✨ Próximos Passos

1. **Backend**: Crie uma API com Node.js/Python/Java
2. **Banco de dados**: MongoDB, PostgreSQL ou Firebase
3. **Autenticação real**: Firebase ou JWT
4. **Push Notifications**: FCM ou OneSignal
5. **Upload de imagens**: Firebase Storage ou S3
6. **Persistência local**: SQLite ou Hive
7. **Testes**: Unit tests e Widget tests

## 🐛 Troubleshooting

### "flutter: command not found"
- Instale o Flutter SDK: https://flutter.dev/docs/get-started/install

### App não inicia
- Limpe o cache: `flutter clean`
- Obtenha dependências: `flutter pub get`
- Recompile: `flutter run`

### Erro na compilação Android
- Atualize as ferramentas: `flutter upgrade`
- Configure o Android SDK corretamente

### Erro na compilação iOS
- Instale o CocoaPods: `sudo gem install cocoapods`
- Limpe: `cd ios && rm -rf Pods && rm Podfile.lock`

## 📚 Recursos Úteis

- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- [Dart Language](https://dart.dev/)
- [Firebase for Flutter](https://firebase.flutter.dev/)

## 🤝 Suporte

Para dúvidas ou problemas:
1. Verifique a documentação em `APP_DOCUMENTATION.md`
2. Consulte os comentários no código
3. Explore a estrutura de pastas

---

**Desenvolvido com ❤️ usando Flutter**

Aproveite! 🎉

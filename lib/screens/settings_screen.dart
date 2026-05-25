import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  String _notificationFrequency = 'realtime';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: ListView(
        children: [
          // Notificações
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Notificações',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Ativar Notificações'),
                  subtitle: const Text('Receba notificações da escola'),
                  value: _notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _notificationsEnabled = value;
                    });
                  },
                ),
                if (_notificationsEnabled) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Canais de Notificação',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    title: const Text('Notificações no App'),
                    value: true,
                    onChanged: null,
                  ),
                  CheckboxListTile(
                    title: const Text('Email'),
                    value: _emailNotifications,
                    onChanged: (value) {
                      setState(() {
                        _emailNotifications = value ?? false;
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: const Text('SMS'),
                    value: _smsNotifications,
                    onChanged: (value) {
                      setState(() {
                        _smsNotifications = value ?? false;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Frequência de Notificações',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildNotificationFrequencyOption('realtime', 'Em Tempo Real'),
                  _buildNotificationFrequencyOption('hourly', 'A Cada Hora'),
                  _buildNotificationFrequencyOption('daily', 'Diariamente'),
                ],
              ],
            ),
          ),
          const Divider(height: 32),

          // Privacidade e Segurança
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Privacidade e Segurança',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.lock),
                  title: const Text('Alterar Senha'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    // TODO: Implementar tela de alteração de senha
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: const Text('Política de Privacidade'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    // TODO: Abrir política de privacidade
                  },
                ),
              ],
            ),
          ),
          const Divider(height: 32),

          // Sobre
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sobre',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('Versão do App'),
                  subtitle: const Text('1.0.0'),
                ),
                ListTile(
                  leading: const Icon(Icons.help),
                  title: const Text('Ajuda e Suporte'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () {
                    // TODO: Abrir página de ajuda
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationFrequencyOption(String value, String label) {
    return InkWell(
      onTap: () {
        setState(() {
          _notificationFrequency = value;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: _notificationFrequency,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _notificationFrequency = newValue;
                  });
                }
              },
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}

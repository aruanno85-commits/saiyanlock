import 'package:flutter/material.dart';
import '../services/dns_focus_service.dart';

class FocusScreen extends StatelessWidget {
  final bool focusEnabled;
  final String dnsStatus;
  final ValueChanged<bool> onToggleFocus;
  final ValueChanged<String> onSetDnsStatus;

  const FocusScreen({
    super.key,
    required this.focusEnabled,
    required this.dnsStatus,
    required this.onToggleFocus,
    required this.onSetDnsStatus,
  });

  @override
  Widget build(BuildContext context) {
    final dnsService = DnsFocusService();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF131722),
          child: SwitchListTile(
            title: const Text(
              'Modalità Focus attiva',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            subtitle: const Text(
              'Segna lo stato di concentrazione e riduce le distrazioni',
            ),
            value: focusEnabled,
            onChanged: onToggleFocus,
          ),
        ),
        const SizedBox(height: 14),
        Card(
          color: const Color(0xFF131722),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DNS PRIVATO ANDROID',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFF97316),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Stato attuale: $dnsStatus',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Su Android puoi impostare un DNS privato (es. dns.adguard-dns.com) in Impostazioni > Rete e Internet > DNS privato.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        final opened = await dnsService.openPrivateDnsSettings();
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              opened
                                  ? 'Impostazioni DNS aperte.'
                                  : 'Apri Impostazioni > DNS privato dal telefono.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.settings),
                      label: const Text('Apri impostazioni DNS'),
                    ),
                    OutlinedButton(
                      onPressed: () => onSetDnsStatus('configurato'),
                      child: const Text('Segna configurato'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

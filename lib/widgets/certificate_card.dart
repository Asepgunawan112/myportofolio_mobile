import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/screens/certificate_form.dart';
import 'package:myportofolio_mobile/screens/certificate_list_screen.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';

class CertificateItemCard extends StatelessWidget {
  const CertificateItemCard(this.item, {super.key});

  final ItemHomepage item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: item.color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () async {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text("Kamu telah menekan tombol ${item.name}!"),
              ),
            );
          if (item.name == 'Add Certificate') {
            if (!await ensureLoggedIn(context) || !context.mounted) return;
            final created = await Navigator.push<bool>(
              context,
              MaterialPageRoute(
                builder: (context) => const CertificateFormPage(),
              ),
            );
            if (!context.mounted || created != true) return;
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CertificateListScreen(),
              ),
            );
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(content: Text('Certificate saved.')),
              );
          } else if (item.name == 'Certificate') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CertificateListScreen(),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30),
                const SizedBox(height: 6),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

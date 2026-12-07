import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;

import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';

/// Pro paywall: weekly / monthly / yearly / lifetime from RevenueCat.
class PaywallPage extends StatefulWidget {
  const PaywallPage({super.key, required this.store, required this.s});
  final Store store;
  final S s;
  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  Offerings? _o;
  bool _busy = false;
  S get s => widget.s;

  @override
  void initState() {
    super.initState();
    Money.offerings().then((o) {
      if (mounted) setState(() => _o = o);
    });
  }

  String _label(Package p) => switch (p.packageType) {
    PackageType.weekly => s.t('weekly'),
    PackageType.monthly => s.t('monthly'),
    PackageType.annual => s.t('yearly'),
    PackageType.lifetime => s.t('lifetime'),
    _ => p.storeProduct.title,
  };

  void _snack(String k) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(s.t(k))));

  Future<void> _buy(Package p) async {
    setState(() => _busy = true);
    final r = await Money.buy(widget.store, p);
    if (!mounted) return;
    setState(() => _busy = false);
    if (r == 1) {
      _snack('pro_thanks');
      Navigator.of(context).pop();
    } else if (r < 0) {
      _snack('pro_failed');
    }
  }

  Future<void> _restore() async {
    setState(() => _busy = true);
    final ok = await Money.restore(widget.store);
    if (!mounted) return;
    setState(() => _busy = false);
    _snack(ok ? 'pro_restored' : 'pro_none');
    if (ok) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final order = [
      PackageType.weekly,
      PackageType.monthly,
      PackageType.annual,
      PackageType.lifetime,
    ];
    final pk = [...?_o?.current?.availablePackages]
      ..sort(
        (a, b) => order
            .indexOf(a.packageType)
            .compareTo(order.indexOf(b.packageType)),
      );
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(s.t('pro_title'))),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Icon(Icons.workspace_premium, size: 64),
            const SizedBox(height: 12),
            Text(s.t('pro_sub'), textAlign: TextAlign.center),
            const SizedBox(height: 20),
            if (pk.isEmpty)
              Text(s.t('pro_none_yet'), textAlign: TextAlign.center),
            for (final p in pk)
              Card(
                child: ListTile(
                  title: Text(_label(p)),
                  trailing: Text(p.storeProduct.priceString),
                  onTap: _busy ? null : () => _buy(p),
                ),
              ),
            TextButton(
              onPressed: _busy ? null : _restore,
              child: Text(s.t('pro_restore')),
            ),
          ],
        ),
      ),
    );
  }
}

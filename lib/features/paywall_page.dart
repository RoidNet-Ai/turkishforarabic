import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;

import '../core/money.dart';
import '../core/num_format.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'common.dart';
import 'widgets.dart';

/// Pro paywall: Free vs Pro table and weekly / monthly / yearly / lifetime
/// plans from RevenueCat. With [discount] it shows the real discounted
/// offering instead (only ever opened when that offering exists).
class PaywallPage extends StatefulWidget {
  const PaywallPage({
    super.key,
    required this.store,
    required this.s,
    this.discount = false,
    this.previewOffering,
  });
  final Store store;
  final S s;
  final bool discount;

  /// Test hook: renders these plans instead of asking the store.
  final Offering? previewOffering;
  @override
  State<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends State<PaywallPage> {
  Offering? _o;
  bool _loading = true, _busy = false;
  Package? _sel;
  S get s => widget.s;

  static const _order = [
    PackageType.weekly,
    PackageType.monthly,
    PackageType.annual,
    PackageType.lifetime,
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    Offering? o;
    if (widget.previewOffering != null) {
      o = widget.previewOffering;
    } else if (widget.discount) {
      o = await Money.discountOffering();
    } else {
      // Same lookup dgsprep uses: the named offering first, then whatever
      // RevenueCat marks current, so a missing current flag cannot blank the
      // price list.
      o = await Money.proOffering();
    }
    if (!mounted) return;
    final pk = _sorted(o);
    setState(() {
      _o = o;
      _loading = false;
      _sel = pk.isEmpty
          ? null
          : pk.firstWhere(
              (p) => p.packageType == PackageType.annual,
              orElse: () => pk.first,
            );
    });
  }

  List<Package> _sorted(Offering? o) => [...?o?.availablePackages]
    ..sort(
      (a, b) => _order
          .indexOf(a.packageType)
          .compareTo(_order.indexOf(b.packageType)),
    );

  String _label(Package p) => switch (p.packageType) {
    PackageType.weekly => s.t('weekly'),
    PackageType.monthly => s.t('monthly'),
    PackageType.annual => s.t('yearly'),
    PackageType.lifetime => s.t('lifetime'),
    _ => p.storeProduct.title,
  };

  /// The paywall used to show one line for every failure, so a build without a
  /// store key looked the same as a store that was simply unreachable.
  String _emptyReason() {
    if (Money.lastBillingError != null) return s.t('pro_none_offline');
    final st = Money.lastStore.value ?? '';
    if (st.contains('no RevenueCat key')) return s.t('pro_none_unset');
    return s.t('pro_none_yet');
  }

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
      Navigator.of(context).pop(true);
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
    if (ok) Navigator.of(context).pop(true);
  }

  /// Share of the weekly price saved by [p] over a year, or null.
  int? _savePct(Package p, List<Package> pk) {
    if (p.packageType != PackageType.annual) return null;
    final w = pk.where((x) => x.packageType == PackageType.weekly);
    if (w.isEmpty) return null;
    final full = w.first.storeProduct.price * 52;
    if (full <= 0) return null;
    final v = ((1 - p.storeProduct.price / full) * 100).round();
    return v > 0 ? v : null;
  }

  String? _perWeek(Package p) {
    if (p.packageType != PackageType.annual &&
        p.packageType != PackageType.monthly) {
      return null;
    }
    final weeks = p.packageType == PackageType.annual ? 52 : 4.345;
    final v = p.storeProduct.price / weeks;
    // The amount is separated the way the reader's language writes numbers
    // (Haftada TRY 1,52, not TRY 1.52), and the price keeps its reading order
    // inside an Arabic sentence.
    return s.f('pw_per_week', {
      'p': ltr(s, fmtPrice(p.storeProduct.currencyCode, v, s.code)),
    });
  }

  Widget _benefit(IconData i, String t) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        Icon(i, color: Pal.ok(context), size: 22),
        const SizedBox(width: 12),
        Expanded(child: Text(t, style: const TextStyle(fontSize: 15))),
      ],
    ),
  );

  Widget _plan(ThemeData theme, Package p, List<Package> pk) {
    final sel = _sel == p;
    final best = p.packageType == PackageType.annual;
    final save = _savePct(p, pk);
    final per = _perWeek(p);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: _busy ? null : () => setState(() => _sel = p),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: sel
                ? theme.colorScheme.primary.withValues(alpha: 0.08)
                : null,
            border: Border.all(
              color: sel
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
              width: sel ? 2.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                sel ? Icons.radio_button_checked : Icons.radio_button_off,
                color: sel
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          _label(p),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        if (best)
                          _chip(s.t('pw_best'), const Color(0xFFB45309)),
                        if (save != null)
                          _chip(
                            s.f('pw_save', {'n': '$save'}),
                            const Color(0xFF1B7340),
                          ),
                      ],
                    ),
                    if (per != null)
                      Text(per, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              Text(
                p.storeProduct.priceString,
                textDirection: TextDirection.ltr,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String t, Color c) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: c,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      t,
      style: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w800,
        fontSize: 11.5,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pk = _sorted(_o);
    final title = widget.discount ? s.t('disc_title') : s.t('pw_head');
    final sub = widget.discount ? s.t('disc_sub') : s.t('pro_sub');
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close_rounded),
            onPressed: () => Navigator.of(context).pop(false),
          ),
          actions: [
            TextButton(
              onPressed: _busy ? null : _restore,
              child: Text(s.t('pro_restore')),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF6B0F37),
                    Color(0xFFAD1457),
                    Color(0xFFD0457F),
                  ],
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.workspace_premium_rounded,
                    size: 56,
                    color: Color(0xFFFFC857),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sub,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _benefit(Icons.block_rounded, s.t('pw_b1')),
            _benefit(Icons.school_rounded, s.t('pw_b2')),
            _benefit(Icons.forum_rounded, s.t('pw_b3')),
            _benefit(Icons.fitness_center_rounded, s.t('pw_b4')),
            _benefit(Icons.table_chart_rounded, s.t('pw_b6')),
            _benefit(Icons.auto_awesome_rounded, s.t('pw_b5')),
            const SizedBox(height: 12),
            const SizedBox(height: 8),
            if (_loading)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (pk.isEmpty) ...[
              Text(_emptyReason(), textAlign: TextAlign.center),
              TextButton(onPressed: _load, child: Text(s.t('pw_retry'))),
            ] else ...[
              for (final p in pk) _plan(theme, p, pk),
              const SizedBox(height: 4),
              SizedBox(
                height: 56,
                child: FilledButton(
                  onPressed: (_busy || _sel == null) ? null : () => _buy(_sel!),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: _busy
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 3),
                        )
                      : Text(
                          s.t('pw_continue'),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                ),
              ),
            ],
            Text(
              s.t('pw_renew'),
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            LegalLinks(s: s),
          ],
        ),
      ),
    );
  }
}

/// Opens the paywall; when the user closes it without buying and a real
/// discounted offering exists, shows that offer once per install.
Future<void> showPaywallWithDiscount(
  BuildContext context,
  Store store,
  S s,
) =>
    showPaywallWithDiscountOn(Navigator.of(context), store, s);

/// Same as [showPaywallWithDiscount], for a caller that no longer has the
/// context it started with: onboarding leaves for the app before the paywall
/// opens, so no store call can strand its last button.
Future<void> showPaywallWithDiscountOn(
  NavigatorState nav,
  Store store,
  S s,
) async {
  final bought = await nav.push<bool>(
    MaterialPageRoute<bool>(
      fullscreenDialog: true,
      builder: (_) => PaywallPage(store: store, s: s),
    ),
  );
  if (bought == true || Money.pro.value || !nav.mounted) return;
  if (store.flag('disc_shown')) return;
  final d = await Money.discountOffering();
  if (d == null || !nav.mounted) return;
  await store.setFlag('disc_shown', true);
  if (!nav.mounted) return;
  await nav.push<bool>(
    MaterialPageRoute<bool>(
      fullscreenDialog: true,
      builder: (_) => PaywallPage(store: store, s: s, discount: true),
    ),
  );
}

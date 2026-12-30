// Purpose: Three-step sign-up screen (S02).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../api.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../widgets/auth_widgets.dart';

// TODO: load both lists from GET /reference. IDs must match the database seed.
const regions = [
  'Adamawa',
  'Centre',
  'East',
  'Far North',
  'Littoral',
  'North',
  'North West',
  'South',
  'South West',
  'West',
];
const categories = ['Vegetables', 'Roots and tubers', 'Fruits', 'Cereals'];

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _c = {
    for (final k in ['first', 'last', 'email', 'phone', 'password', 'confirm'])
      k: TextEditingController(),
  };
  int _step = 0;
  String _role = 'farmer', _category = categories.first;
  int _region = 1;
  bool _terms = false, _busy = false, _hide = true;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  AppLocalizations get t => AppLocalizations.of(context)!;

  String _text(String k) => _c[k]!.text.trim();

  Widget _field(
    String key,
    String label,
    String hint,
    String? Function(String) check, {
    bool secret = false,
    TextInputType? type,
    String? prefix,
    String? help,
  }) => Labeled(
    label,
    TextFormField(
      controller: _c[key],
      obscureText: secret && _hide,
      keyboardType: type,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: prefix == null
            ? null
            : Padding(
                padding: const EdgeInsets.all(14),
                child: Text(prefix, style: kSmall),
              ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: key == 'password'
            ? IconButton(
                icon: Icon(
                  _hide
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                ),
                onPressed: () => setState(() => _hide = !_hide),
              )
            : null,
      ),
      validator: (v) => check(v!.trim()),
    ),
    help: help,
  );

  Widget _roleCard(
    String role,
    IconData icon,
    Color color,
    Color tint,
    String title,
    String text,
  ) {
    final selected = _role == role;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => setState(() => _role = role),
        child: Panel(
          color: selected ? kPrimaryLight : Colors.white,
          border: selected ? kPrimary : kOutline,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: selected ? Colors.white : tint,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, color: color, size: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(title, style: kHeading.copyWith(fontSize: 17)),
                  ),
                  Icon(
                    selected
                        ? Icons.check_circle_outline
                        : Icons.circle_outlined,
                    color: selected ? kPrimary : kMuted,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(text, style: kSmall),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Text(label, style: kSmall),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 13),
          ),
        ),
      ],
    ),
  );

  String? _required(String v) => v.isEmpty ? t.required : null;

  Future<void> _create() async {
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await Api.post('/auth/register', {
        'role': _role,
        'first_name': _text('first'),
        'last_name': _text('last'),
        'email': _text('email'),
        'phone': '+237${_text('phone')}',
        'password': _c['password']!.text,
        if (_role == 'farmer') 'region_id': _region,
        if (_role == 'farmer') 'primary_crop_category': _category,
        'terms_accepted': _terms,
      });
      if (!mounted) return;
      context.pop();
      messenger.showSnackBar(SnackBar(content: Text(t.accountCreated)));
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(t.noConnection)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  List<Widget> get _roleStep => [
    _roleCard(
      'farmer',
      Icons.agriculture_outlined,
      kPrimary,
      kPrimaryLight,
      t.roleFarmer,
      t.farmerText,
    ),
    _roleCard(
      'buyer',
      Icons.storefront_outlined,
      kBlue,
      kBlueLight,
      t.roleBuyer,
      t.buyerText,
    ),
  ];

  List<Widget> get _detailsStep => [
    Panel(
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _field('first', t.firstName, 'e.g. Jean', _required),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _field('last', t.lastName, 'e.g. Mbarga', _required),
              ),
            ],
          ),
          _field(
            'email',
            t.email,
            'jean.mbarga@norfield.cm',
            (v) => v.contains('@') ? null : t.invalidEmail,
            type: TextInputType.emailAddress,
          ),
          _field(
            'phone',
            t.phone,
            '671234567',
            (v) => RegExp(r'^\d{9}$').hasMatch(v) ? null : t.phoneError,
            type: TextInputType.phone,
            prefix: '+237',
            help: t.phoneHelp,
          ),
          if (_role == 'farmer') ...[
            Labeled(
              t.region,
              DropdownButtonFormField<int>(
                initialValue: _region,
                isExpanded: true,
                items: [
                  for (var i = 0; i < regions.length; i++)
                    DropdownMenuItem(value: i + 1, child: Text(regions[i])),
                ],
                onChanged: (v) => _region = v!,
              ),
            ),
            Labeled(
              t.cropCategory,
              DropdownButtonFormField<String>(
                initialValue: _category,
                isExpanded: true,
                items: [
                  for (final c in categories)
                    DropdownMenuItem(value: c, child: Text(c)),
                ],
                onChanged: (v) => _category = v!,
              ),
            ),
          ],
          _field(
            'password',
            t.password,
            t.createPassword,
            (v) =>
                v.length >= 8 &&
                    v.contains(RegExp(r'\d')) &&
                    v.contains(RegExp(r'[^A-Za-z0-9]'))
                ? null
                : t.passwordRule,
            secret: true,
            help: t.passwordRule,
          ),
          _field(
            'confirm',
            t.confirmPassword,
            t.reenterPassword,
            (v) => v == _c['password']!.text.trim() ? null : t.passwordMismatch,
            secret: true,
          ),
        ],
      ),
    ),
  ];

  List<Widget> get _confirmStep => [
    Panel(
      child: Column(
        children: [
          _row(t.role, _role == 'farmer' ? t.farmer : t.buyer),
          _row(t.name, '${_text('first')} ${_text('last')}'),
          _row(t.emailShort, _text('email')),
          _row(t.phoneShort, '+237 ${_text('phone')}'),
          if (_role == 'farmer')
            _row(t.regionCrop, '${regions[_region - 1]} · $_category'),
        ],
      ),
    ),
    const SizedBox(height: 12),
    Panel(
      child: CheckboxListTile(
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        value: _terms,
        onChanged: (v) => setState(() => _terms = v!),
        title: Text(t.terms, style: kSmall),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final farmer = _role == 'farmer';
    final main = FilledButton(
      onPressed: _busy || (_step == 2 && !_terms)
          ? null
          : () {
              if (_step == 2) {
                _create();
              } else if (_form.currentState!.validate()) {
                setState(() => _step++);
              }
            },
      child: Text(
        [t.continueDetails, t.reviewDetails, t.createAccount][_step],
        textAlign: TextAlign.center,
      ),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: BackButton(
          onPressed: () => _step > 0 ? setState(() => _step--) : context.pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.brand, style: kSmall.copyWith(fontSize: 11)),
            Text(t.createAccountTitle, style: kHeading.copyWith(fontSize: 18)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text(t.logIn)),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        [t.stepRole, t.stepDetails, t.stepConfirm][_step],
                        style: kSmall.copyWith(color: kPrimary),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      color: kPrimaryLight,
                      child: Text(
                        t.registeringAs(farmer ? t.farmer : t.buyer),
                        style: kSmall.copyWith(fontSize: 11, color: kPrimary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    for (var i = 0; i < 3; i++)
                      Expanded(
                        child: Container(
                          height: 6,
                          margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
                          decoration: BoxDecoration(
                            color: i <= _step ? kPrimary : kOutline,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  [t.roleQuestion, t.yourDetails, t.confirmTitle][_step],
                  style: kHeading.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 4),
                Text(
                  [t.roleIntro, t.detailsIntro, t.confirmIntro][_step],
                  style: kSmall,
                ),
                const SizedBox(height: 14),
                ...[_roleStep, _detailsStep, _confirmStep][_step],
                const SizedBox(height: 14),
                if (_step == 0)
                  main
                else
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => setState(() => _step--),
                          child: Text(t.back),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: main),
                    ],
                  ),
                const Divider(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(t.haveAccount, style: kSmall),
                    TextButton(
                      onPressed: () => context.pop(),
                      child: Text(t.logIn),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

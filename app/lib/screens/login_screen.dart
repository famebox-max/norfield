// Purpose: Login screen (S03).
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../api.dart';
import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';
import '../widgets/auth_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true, _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _show(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _login() async {
    if (!_form.currentState!.validate()) return;
    final t = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      final data = await Api.post('/auth/login', {
        'email': _email.text.trim(),
        'password': _password.text,
      });
      Api.token = data['access_token'];
      // TODO: open the farmer, buyer or admin home based on data['user']['role']
      if (mounted) context.go('/');
    } on ApiException catch (e) {
      if (mounted) _show(e.message);
    } catch (_) {
      if (mounted) _show(t.noConnection);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: kPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.eco_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            Text(t.brand, style: kHeading.copyWith(fontSize: 19)),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(t.loginTitle, style: kHeading),
                const SizedBox(height: 4),
                Text(t.loginSubtitle, style: kSmall),
                const SizedBox(height: 16),
                Panel(
                  color: kTealLight,
                  border: kTeal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline, color: kTeal, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          t.portalsInfo,
                          style: kSmall.copyWith(color: kTeal),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Panel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Labeled(
                        t.email,
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'you@norfield.cm',
                            prefixIcon: Icon(Icons.mail_outline, size: 20),
                          ),
                          validator: (v) =>
                              v!.contains('@') ? null : t.invalidEmail,
                        ),
                      ),
                      Labeled(
                        t.password,
                        TextFormField(
                          controller: _password,
                          obscureText: _hide,
                          decoration: InputDecoration(
                            hintText: t.enterPassword,
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                              size: 20,
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _hide
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 20,
                              ),
                              onPressed: () => setState(() => _hide = !_hide),
                            ),
                          ),
                          validator: (v) => v!.isEmpty ? t.enterPassword : null,
                        ),
                        trailing: GestureDetector(
                          onTap: () => _show(t.comingSoon),
                          child: Text(
                            t.forgotPassword,
                            style: const TextStyle(
                              fontSize: 13,
                              color: kPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      FilledButton(
                        onPressed: _busy ? null : _login,
                        child: Text(_busy ? t.pleaseWait : t.loginButton),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(t.newHere, style: kSmall, textAlign: TextAlign.center),
                const SizedBox(height: 6),
                OutlinedButton(
                  onPressed: () => context.push('/register'),
                  child: Text(t.createAccountLink),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';
import '../parent_service.dart';

class ParentAuthScreen extends StatefulWidget {
  const ParentAuthScreen({super.key});

  @override
  State<ParentAuthScreen> createState() => _ParentAuthScreenState();
}

class _ParentAuthScreenState extends State<ParentAuthScreen> {
  final _service = ParentService();
  final _nameCtrl = TextEditingController();
  final _idCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _isLogin = true;
  bool _isLoading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _idCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final id = _idCtrl.text.trim();
    final pass = _passCtrl.text;
    if (id.isEmpty || pass.length < 4) {
      _showSnack('Renseignez votre identifiant et votre mot de passe.', error: true);
      return;
    }
    if (!_isLogin && pass.length < 8) {
      _showSnack('Choisissez un mot de passe d’au moins 8 caractères.', error: true);
      return;
    }
    setState(() => _isLoading = true);
    try {
      if (_isLogin) {
        await _service.signIn(identifier: id, password: pass);
      } else {
        final res = await _service.signUp(
          fullName: _nameCtrl.text,
          identifier: id,
          password: pass,
        );
        if (res.session == null && mounted) {
          _showSnack('Compte créé. Vérifiez votre e-mail pour confirmer puis connectez-vous.');
        }
      }
    } on AuthException catch (e) {
      _showSnack(e.message, error: true);
    } catch (_) {
      _showSnack('Connexion impossible. Vérifiez votre réseau et réessayez.', error: true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnack(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? Colors.red.shade700 : kEmerald,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAlabaster,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: kBorder),
                  boxShadow: [
                    BoxShadow(
                      color: kEmerald.withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: kEmerald,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: kGold, width: 1.5),
                        ),
                        child: const Icon(
                          Icons.family_restroom_rounded,
                          color: kGold,
                          size: 30,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'EduPocket Parents',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        color: kEmerald,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Votre carnet parallèle pour suivre l’activité, les révisions avec Aleckse et les centres d’intérêt de vos enfants.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, color: kMuted, height: 1.4),
                    ),
                    const SizedBox(height: 22),
                    if (!_isLogin) ...[
                      TextField(
                        controller: _nameCtrl,
                        decoration: InputDecoration(
                          labelText: 'Nom et prénom',
                          prefixIcon: const Icon(Icons.person_outline_rounded),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    TextField(
                      controller: _idCtrl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Téléphone (Gabon) ou e-mail',
                        hintText: 'Ex. 077 12 34 56 ou nom@...',
                        prefixIcon: const Icon(Icons.alternate_email_rounded),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _passCtrl,
                      obscureText: _obscure,
                      decoration: InputDecoration(
                        labelText: _isLogin
                            ? 'Mot de passe'
                            : 'Mot de passe (8 caractères min.)',
                        prefixIcon: const Icon(Icons.lock_outline_rounded),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _obscure = !_obscure),
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kEmerald,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              _isLogin
                                  ? 'Accéder au suivi'
                                  : 'Créer mon compte Parent',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                              ),
                            ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () => setState(() => _isLogin = !_isLogin),
                      child: Text(
                        _isLogin
                            ? 'Première visite ? Créer un compte Parent'
                            : 'Déjà inscrit ? Se connecter',
                        style: const TextStyle(
                          color: kEmerald,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Même compte EduPocket · Plateforme privée et indépendante alignée sur les programmes officiels de l’IPN.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: kMuted),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

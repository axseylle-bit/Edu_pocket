import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/class_year_lock.dart';
import '../../core/models/foyer_models.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  final String? initialStream; // 'general' | 'tech' | null

  const ProfileSetupScreen({super.key, this.initialStream});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  String? _selectedCycle;
  String? _selectedNiveau;
  String? _selectedSerie;
  String? _selectedProvince;
  bool _isLoading = false;

  final List<String> _allCycles = const [
    'Collège Général',
    'Collège Technique (CET / CAP)',
    'Lycée Général',
    'Lycée Technique & Professionnel'
  ];

  bool get _isTechStream => widget.initialStream == 'tech';
  bool get _isGeneralStream => widget.initialStream == 'general';

  List<String> get _cycles {
    if (_isGeneralStream) {
      return const ['Collège Général', 'Lycée Général'];
    }
    if (_isTechStream) {
      return const [
        'Collège Technique (CET / CAP)',
        'Lycée Technique & Professionnel',
      ];
    }
    return _allCycles;
  }

  Color get _streamAccentColor =>
      _isTechStream ? AppColors.techBlueprintDark : AppColors.primary;
  final List<String> _niveauxCollegeGeneral = ['6ème', '5ème', '4ème', '3ème'];
  final List<String> _niveauxCollegeTechnique = ['4ème Année CET', '3ème Année CET (CAP)'];
  final List<String> _niveauxLycee = ['2nde', '1ère', 'Tle'];

  List<String> get _currentNiveaux {
    if (_selectedCycle == 'Collège Général') return _niveauxCollegeGeneral;
    if (_selectedCycle == 'Collège Technique (CET / CAP)') return _niveauxCollegeTechnique;
    return _niveauxLycee;
  }

  List<String> get _availableSeries {
    if (_selectedCycle == 'Collège Technique (CET / CAP)') {
      return [
        'Électricité Bâtiment',
        'Mécanique Automobile',
        'Menuiserie & Bois',
        'Maçonnerie / Construction',
        'Carrelage Bâtiment (C-Bat)',
        'Peinture Bâtiment (P-Bat)',
        'Plâtrerie Bâtiment (PL-Bat)',
        'Installations Sanitaires / Plomberie (MIS)',
        'Construction Métallique',
        'Menuiserie Aluminium (Malu)',
        'Menuiserie Tapisserie (MT)',
        'Secrétariat / Bureautique',
        'Coupe & Couture'
      ];
    } else if (_selectedCycle == 'Lycée Général') {
      if (_selectedNiveau == '2nde') return ['LE', 'S'];
      if (_selectedNiveau == '1ère') return ['A1', 'A2', 'B', 'S'];
      if (_selectedNiveau == 'Tle') return ['A1', 'A2', 'B', 'C', 'D'];
    } else if (_selectedCycle == 'Lycée Technique & Professionnel') {
      if (_selectedNiveau == '2nde') {
        return [
          '2nde STMG',
          '2nde STT (ACA / CG / ACC)',
          '2nde Industrielle (STI)',
          '2nde Génie Civil & Bâtiment (CB-TP / C-Bat / P-Bat / PL-Bat)',
          '2nde STL (Laboratoire)',
          '2nde Sciences Agricoles (PV / PA)',
          '2nde Pro (TCG / TGA)',
        ];
      }
      if (_selectedNiveau == '1ère') {
        return [
          '1ère STMG',
          '1ère STT (ACA / CG / ACC)',
          '1ère SI (Sciences Ingénierie)',
          '1ère F1-F4 (Génie Industriel)',
          '1ère Génie Civil & Second Œuvre (CB-TP / C-Bat / P-Bat / PL-Bat / MIS)',
          '1ère Menuiserie Alu & Chaudronnerie (Malu / CROC)',
          '1ère MAEC / MEF (Engins & Froid)',
          '1ère MVA (Automobile)',
          '1ère STL (Laboratoire)',
          '1ère Sciences Agricoles (PV / PA)',
          '1ère Pro (TCG / TGA)',
        ];
      }
      if (_selectedNiveau == 'Tle') {
        return [
          'Tle Mercatique (STMG)',
          'Tle RHC (STMG)',
          'Tle GSI (STMG)',
          'Tle CFE (STMG)',
          'Tle STT ACA (ex-G1)',
          'Tle STT CG (ex-G2)',
          'Tle STT ACC (ex-G3)',
          'Tle SI (Sciences de l\'Ingénierie)',
          'Tle F1 (Mécanique)',
          'Tle F2 (Électronique)',
          'Tle F3 (Électrotech)',
          'Tle F4 (Génie Civil)',
          'Tle Carrelage Bâtiment (C-Bat)',
          'Tle Peinture Bâtiment (P-Bat)',
          'Tle Plâtrerie Bâtiment (PL-Bat)',
          'Tle Installations Sanitaires (MIS)',
          'Tle Conducteur de Travaux (CT-BTP)',
          'Tle Structure Bois & Tapisserie (SB / MT)',
          'Tle Menuiserie Aluminium (Malu)',
          'Tle Ouvrages Chaudronnés (CROC)',
          'Tle MAEC (Auto & Engins)',
          'Tle MEF (Équipements Frigorifiques)',
          'Tle MVA (Automobile)',
          'Tle MI (Maintenance)',
          'Tle Biomédical',
          'Tle STL (BGB / CLPI)',
          'Tle Production Végétale (PV)',
          'Tle Production Animale (PA)',
          'Tle Pro (TCG / TGA)',
          'BT Froid & Climatisation / Moteur Diesel',
          'BPB / DENC / BEP',
        ];
      }
    }
    return [];
  }

  bool get _isFormValid {
    if (_selectedCycle == null) return false;
    if (_selectedNiveau == null) return false;
    if (_selectedProvince == null) return false;
    if (_selectedCycle == 'Collège Général') return true;
    if (_selectedSerie == null) return false;
    return true;
  }

  Future<void> _submit() async {
    if (!_isFormValid) return;

    setState(() => _isLoading = true);

    try {
      final serieToSave = _selectedCycle == 'Collège Général' ? 'Générale' : _selectedSerie!;

      
      final isAdmin = ref.read(studentProvider).isAdmin;
      await SupabaseService().updateStudentProfile(
        _selectedNiveau!,
        serieToSave,
        province: _selectedProvince,
        isAdmin: isAdmin,
      );
      await ref.read(studentProvider.notifier).loadStudentData();

      final isTechSelection =
          _selectedCycle == 'Collège Technique (CET / CAP)' ||
              _selectedCycle == 'Lycée Technique & Professionnel';

      if (mounted) {
        context.go(Uri(
          path: '/subscription',
          queryParameters: {
            'discipline': isTechSelection ? 'technique' : 'philo',
            'fromOnboarding': '1',
          },
        ).toString());
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: _streamAccentColor,
            ),
      ),
    );
  }

  Widget _buildChips(List<String> options, String? selectedValue, Function(String) onSelected) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: options.map((option) {
        final isSelected = selectedValue == option;
        return ChoiceChip(
          label: Text(option),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) onSelected(option);
          },
          selectedColor: _streamAccentColor,
          backgroundColor: Colors.white,
          side: BorderSide(
            color: isSelected ? _streamAccentColor : AppColors.border,
          ),
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : AppColors.textDark,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    if (studentState.isClassLockedForYear) {
      final currentLabel = '${studentState.niveau} · ${studentState.serie}';
      return Scaffold(
        backgroundColor: AppColors.backgroundLight,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            tooltip: 'Retour',
            onPressed: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              } else {
                context.go('/hub?view=disciplines');
              }
            },
          ),
          title: Text(
            'Ta classe pour l’année',
            style: GoogleFonts.playfairDisplay(
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.lock_outline_rounded,
                            color: AppColors.primary,
                            size: 32,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          currentLabel,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          ClassYearLock.lockedExplanation(
                            currentClassLabel: currentLabel,
                          ),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.45,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              } else {
                                context.go('/hub?view=disciplines');
                              }
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: const Text('Retour à mon espace'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Les Deux Portes',
          onPressed: () => context.go('/hub?view=doors&onboarding=1'),
        ),
        title: Text(
          'Ta classe & ton parcours',
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Se déconnecter / Réinitialiser',
            onPressed: () async {
              await SupabaseService().signOut();
              if (context.mounted) context.go('/welcome');
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: _streamAccentColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _streamAccentColor.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isTechStream
                          ? Icons.precision_manufacturing_rounded
                          : Icons.account_balance_rounded,
                      color: _streamAccentColor,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _isTechStream
                            ? 'Voie Technique & Professionnelle sélectionnée'
                            : (_isGeneralStream
                                ? 'Voie de l’Enseignement Général sélectionnée'
                                : 'Précise ta classe pour adapter automatiquement tes disciplines'),
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: _streamAccentColor,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          context.go('/hub?view=doors&onboarding=1'),
                      child: const Text(
                        'Changer',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // BOUTON DE SORTIE VERS LE PROFIL ENSEIGNANT PARTENAIRE
                      InkWell(
                        onTap: () async {
                          await SupabaseService().signOut();
                          if (context.mounted) context.go('/teacher-partner');
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.amber.shade400, width: 1.5),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.workspace_premium_rounded, color: Colors.orange, size: 28),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Passer en Mode Enseignant Partenaire',
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                    Text(
                                      'Quitter la configuration élève et tester l\'espace enseignant',
                                      style: TextStyle(fontSize: 11, color: Colors.black54),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.orange),
                            ],
                          ),
                        ),
                      ),

                      // CYCLE
                      _buildSectionTitle('Cycle'),
                      _buildChips(_cycles, _selectedCycle, (val) {
                        setState(() {
                          _selectedCycle = val;
                          _selectedNiveau = null;
                          _selectedSerie = null;
                        });
                      }),
                      const SizedBox(height: 24),

                      // CLASSE
                      if (_selectedCycle != null) ...[
                        _buildSectionTitle('Classe'),
                        _buildChips(
                          _currentNiveaux,
                          _selectedNiveau,
                          (val) {
                            setState(() {
                              _selectedNiveau = val;
                              _selectedSerie = null;
                            });
                          },
                        ),
                        const SizedBox(height: 24),
                      ],

                      // SERIE / FILIERE / SPECIALITE
                      if (_selectedCycle != null && _selectedCycle != 'Collège Général' && _selectedNiveau != null) ...[
                        _buildSectionTitle(_selectedCycle == 'Lycée Général'
                            ? 'Série'
                            : 'Filière / Métier préparé'),
                        _buildChips(_availableSeries, _selectedSerie, (val) {
                          setState(() {
                            _selectedSerie = val;
                          });
                        }),
                        const SizedBox(height: 24),
                      ],

                      // PROVINCE (Gabon - pour le Foyer d'entraide)
                      _buildSectionTitle('Province (Gabon)'),
                      _buildChips(gabonProvinces, _selectedProvince, (val) {
                        setState(() {
                          _selectedProvince = val;
                        });
                      }),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: (_isFormValid && !_isLoading) ? _submit : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _streamAccentColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Text(
                        'Choisir ma formule →',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold),
                      ),
              ),
            ],
          ),
        ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_colors.dart';
import '../models/academic_progression.dart';
import '../providers/student_provider.dart';

/// Route de repli par défaut lorsque l'historique de navigation est vide
/// (ex. ouverture directe d'un lien profond sur le Web).
const String kEduDefaultBackRoute = '/hub?view=disciplines';

/// Revient à l'écran précédent s'il existe dans la pile, sinon redirige
/// proprement vers [fallbackRoute] en évitant toute boucle sur la route courante
/// ou toute redirection bloquée par le rôle utilisateur.
void eduNavigateBack(
  BuildContext context, {
  String fallbackRoute = kEduDefaultBackRoute,
}) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
    return;
  }
  final router = GoRouter.maybeOf(context);
  if (router == null) return;

  final currentUri = router.routerDelegate.currentConfiguration.uri.path;
  var target = fallbackRoute;

  // Empêche toute boucle si fallbackRoute pointe vers l'écran actuel
  if (Uri.tryParse(target)?.path == currentUri) {
    target = currentUri == '/welcome' ? '/hub?view=disciplines' : '/welcome';
  }

  // Évite d'envoyer un compte cloisonné (Contributeur, Parent, IP) vers /hub
  // qui le renverrait en boucle vers son écran actuel.
  try {
    final student =
        ProviderScope.containerOf(context, listen: false).read(studentProvider);
    if (!student.hasFullAccess && target.startsWith('/hub')) {
      final role = student.normalizedRole;
      if (role == 'contributor' || role == 'dpf_director' || role == 'dpf_deputy') {
        target = currentUri == '/contributeurs' ? '/equipe-pedagogique' : '/contributeurs';
      } else if (role == 'ip_inspector' || role == 'ip_learner') {
        target = currentUri == '/formation-ip' ? '/welcome' : '/formation-ip';
      } else if (role == 'parent') {
        target = currentUri == '/parent' ? '/welcome' : '/parent';
      }
    }
  } catch (_) {}

  router.go(target);
}

/// Résout discrètement la couleur d'accent du Pavillon actif de l'élève
/// (Standard / Bronze, Médium / Argent, Prestige / Or).
Color _resolvePavilionAccent(BuildContext context, {bool dark = false}) {
  try {
    final student =
        ProviderScope.containerOf(context, listen: false).read(studentProvider);
    switch (student.pavilion) {
      case CampusPavilion.standard:
        return dark ? const Color(0xFF6EE7B7) : const Color(0xFF0F3D2E);
      case CampusPavilion.medium:
        return dark ? const Color(0xFF7DD3FC) : const Color(0xFF1D4ED8);
      case CampusPavilion.prestige:
        return dark ? const Color(0xFFFCD34D) : const Color(0xFFB45309);
    }
  } catch (_) {
    return dark ? AppColors.goldSoft : AppColors.primary;
  }
}

/// Bouton « Retour » universel à zone tactile minimale 48×48 px, fort contraste
/// et repli intelligent lorsque `!Navigator.canPop(context)`.
class EduSmartBackButton extends StatelessWidget {
  final String fallbackRoute;
  final Color? color;
  final Color? backgroundColor;
  final Color? borderColor;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool usePill;

  const EduSmartBackButton({
    super.key,
    this.fallbackRoute = kEduDefaultBackRoute,
    this.color,
    this.backgroundColor,
    this.borderColor,
    this.tooltip = 'Retour',
    this.onPressed,
    this.usePill = false,
  });

  @override
  Widget build(BuildContext context) {
    final appBarTheme = AppBarTheme.of(context);
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ??
        appBarTheme.foregroundColor ??
        appBarTheme.iconTheme?.color ??
        (isDarkTheme ? AppColors.textLight : AppColors.textDark);

    final handleTap = onPressed ??
        () => eduNavigateBack(context, fallbackRoute: fallbackRoute);

    return Semantics(
      button: true,
      label: tooltip,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        child: Center(
          child: Tooltip(
            message: tooltip,
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: handleTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: usePill
                    ? BoxDecoration(
                        color: backgroundColor ??
                            (effectiveColor == Colors.white
                                ? Colors.black.withValues(alpha: 0.28)
                                : Colors.white.withValues(alpha: 0.88)),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: borderColor ??
                              effectiveColor.withValues(alpha: 0.22),
                        ),
                      )
                    : null,
                alignment: Alignment.center,
                child: Icon(
                  Icons.arrow_back_rounded,
                  size: 22,
                  color: effectiveColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Élément individuel du fil d'Ariane cliquable.
class EduBreadcrumbItem {
  final String label;
  final String? route;
  final VoidCallback? onTap;

  const EduBreadcrumbItem(
    this.label, {
    this.route,
    this.onTap,
  });
}

/// Fil d'Ariane compact et scrollable horizontalement pour situer l'élève
/// sur les écrans profonds (cours, segments, quiz, TP, récits).
class EduBreadcrumbBar extends StatelessWidget implements PreferredSizeWidget {
  final List<EduBreadcrumbItem> items;
  final bool dark;
  final Color? accentColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry padding;

  const EduBreadcrumbBar({
    super.key,
    required this.items,
    this.dark = false,
    this.accentColor,
    this.backgroundColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  });

  static const double height = 34;

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    final accent = accentColor ?? _resolvePavilionAccent(context, dark: dark);
    final mutedColor =
        dark ? Colors.white.withValues(alpha: 0.72) : AppColors.textMuted;
    final activeColor = dark ? Colors.white : AppColors.textDark;
    final dividerColor = dark
        ? Colors.white.withValues(alpha: 0.16)
        : Colors.black.withValues(alpha: 0.06);

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ??
            (dark
                ? Colors.black.withValues(alpha: 0.18)
                : Colors.black.withValues(alpha: 0.03)),
        border: Border(
          bottom: BorderSide(color: dividerColor, width: 0.8),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: padding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 14,
                    color: mutedColor,
                  ),
                ),
              _BreadcrumbNode(
                item: items[i],
                isLast: i == items.length - 1,
                accentColor: accent,
                mutedColor: mutedColor,
                activeColor: activeColor,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _BreadcrumbNode extends StatelessWidget {
  final EduBreadcrumbItem item;
  final bool isLast;
  final Color accentColor;
  final Color mutedColor;
  final Color activeColor;

  const _BreadcrumbNode({
    required this.item,
    required this.isLast,
    required this.accentColor,
    required this.mutedColor,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final canNavigate =
        !isLast && (item.onTap != null || (item.route?.isNotEmpty ?? false));
    final style = TextStyle(
      fontSize: 12,
      fontWeight: isLast ? FontWeight.w700 : FontWeight.w600,
      color: isLast ? activeColor : (canNavigate ? accentColor : mutedColor),
      decoration:
          canNavigate ? TextDecoration.none : TextDecoration.none,
    );

    final label = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 190),
      child: Text(
        item.label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      ),
    );

    if (!canNavigate) return label;

    return InkWell(
      borderRadius: BorderRadius.circular(6),
      onTap: () {
        if (item.onTap != null) {
          item.onTap!();
          return;
        }
        final route = item.route;
        if (route == null || route.isEmpty) return;
        final router = GoRouter.maybeOf(context);
        if (router != null) {
          router.go(route);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
        child: label,
      ),
    );
  }
}

/// Barre d'en-tête centralisée garantissant la présence et le contraste du
/// bouton « Retour » ainsi qu'un fil d'Ariane optionnel.
class EduAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final bool centerTitle;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final double? titleSpacing;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final List<EduBreadcrumbItem>? breadcrumbs;
  final bool breadcrumbDark;
  final String fallbackRoute;
  final VoidCallback? onBackPressed;
  final bool usePillBack;
  final bool showBackButton;

  const EduAppBar({
    super.key,
    this.title,
    this.centerTitle = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.titleSpacing,
    this.actions,
    this.bottom,
    this.breadcrumbs,
    this.breadcrumbDark = false,
    this.fallbackRoute = kEduDefaultBackRoute,
    this.onBackPressed,
    this.usePillBack = false,
    this.showBackButton = true,
  });

  PreferredSizeWidget? _buildBottom() {
    final hasCrumbs = breadcrumbs != null && breadcrumbs!.isNotEmpty;
    if (!hasCrumbs) return bottom;

    final crumbBar = EduBreadcrumbBar(
      items: breadcrumbs!,
      dark: breadcrumbDark,
    );

    if (bottom == null) return crumbBar;

    return _CombinedBottom(
      top: crumbBar,
      bottom: bottom!,
    );
  }

  @override
  Size get preferredSize {
    final extraBottom = _buildBottom()?.preferredSize.height ?? 0;
    return Size.fromHeight(kToolbarHeight + extraBottom);
  }

  @override
  Widget build(BuildContext context) {
    final effectiveForeground = foregroundColor ??
        (breadcrumbDark ? Colors.white : AppBarTheme.of(context).foregroundColor);

    return AppBar(
      title: title,
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      foregroundColor: effectiveForeground,
      iconTheme: effectiveForeground != null
          ? IconThemeData(color: effectiveForeground)
          : null,
      elevation: elevation,
      titleSpacing: titleSpacing,
      automaticallyImplyLeading: false,
      leadingWidth: showBackButton ? 56 : null,
      leading: showBackButton
          ? EduSmartBackButton(
              fallbackRoute: fallbackRoute,
              color: effectiveForeground,
              onPressed: onBackPressed,
              usePill: usePillBack,
            )
          : null,
      actions: actions,
      bottom: _buildBottom(),
    );
  }
}

class _CombinedBottom extends StatelessWidget implements PreferredSizeWidget {
  final PreferredSizeWidget top;
  final PreferredSizeWidget bottom;

  const _CombinedBottom({required this.top, required this.bottom});

  @override
  Size get preferredSize => Size.fromHeight(
        top.preferredSize.height + bottom.preferredSize.height,
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [top, bottom],
    );
  }
}

/// Boîte de dialogue de confirmation avant de quitter un quiz ou un QCM en cours.
Future<bool> showEduExitQuizDialog(
  BuildContext context, {
  String title = 'Quitter le quiz ?',
  String message =
      'Si tu quittes maintenant, ta progression sur cette tentative sera perdue.',
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Continuer'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Quitter'),
          ),
        ],
      );
    },
  );
  return result ?? false;
}

/// Protège un quiz ou QCM en cours contre un retour accidentel (bouton
/// système Android / geste arrière / flèche d'en-tête).
class EduQuizPopScope extends StatelessWidget {
  final bool isActive;
  final String title;
  final String message;
  final String fallbackRoute;
  final VoidCallback? onConfirmedExit;
  final Widget child;

  const EduQuizPopScope({
    super.key,
    required this.isActive,
    required this.child,
    this.title = 'Quitter le quiz ?',
    this.message =
        'Si tu quittes maintenant, ta progression sur cette tentative sera perdue.',
    this.fallbackRoute = kEduDefaultBackRoute,
    this.onConfirmedExit,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isActive,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop || !isActive) return;
        final shouldLeave = await showEduExitQuizDialog(
          context,
          title: title,
          message: message,
        );
        if (!shouldLeave || !context.mounted) return;
        if (onConfirmedExit != null) {
          onConfirmedExit!();
          return;
        }
        eduNavigateBack(context, fallbackRoute: fallbackRoute);
      },
      child: child,
    );
  }
}

/// Évite la fermeture brutale de l'application sur l'écran d'accueil principal
/// lors d'un appui accidentel sur le bouton Retour Android.
class EduHomePopScope extends StatefulWidget {
  final Widget child;
  final String exitHint;

  const EduHomePopScope({
    super.key,
    required this.child,
    this.exitHint = 'Appuie encore une fois pour quitter EduPocket',
  });

  @override
  State<EduHomePopScope> createState() => _EduHomePopScopeState();
}

class _EduHomePopScopeState extends State<EduHomePopScope> {
  DateTime? _lastBackPressed;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        final now = DateTime.now();
        final shouldExit = _lastBackPressed != null &&
            now.difference(_lastBackPressed!) < const Duration(seconds: 2);
        if (shouldExit) {
          SystemNavigator.pop();
          return;
        }
        _lastBackPressed = now;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(widget.exitHint),
              duration: const Duration(seconds: 2),
            ),
          );
      },
      child: widget.child,
    );
  }
}

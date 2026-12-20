import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

typedef DeferredLibraryLoader = Future<void> Function();

/// Charge à la demande un ou plusieurs modules Dart (`deferred as`) afin de
/// garder le bundle initial `main.dart.js` léger au démarrage sur mobile.
/// Une fois un module chargé, les navigations suivantes sont instantanées.
class DeferredRouteLoader extends StatefulWidget {
  final String libraryKey;
  final List<DeferredLibraryLoader> loaders;
  final WidgetBuilder builder;

  const DeferredRouteLoader({
    super.key,
    required this.libraryKey,
    required this.loaders,
    required this.builder,
  });

  factory DeferredRouteLoader.single({
    Key? key,
    required String libraryKey,
    required DeferredLibraryLoader loadLibrary,
    required WidgetBuilder builder,
  }) {
    return DeferredRouteLoader(
      key: key,
      libraryKey: libraryKey,
      loaders: [loadLibrary],
      builder: builder,
    );
  }

  static final Set<String> _loadedKeys = <String>{};

  @override
  State<DeferredRouteLoader> createState() => _DeferredRouteLoaderState();
}

class _DeferredRouteLoaderState extends State<DeferredRouteLoader> {
  late bool _isLoaded;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _isLoaded = DeferredRouteLoader._loadedKeys.contains(widget.libraryKey);
    if (!_isLoaded) {
      _load();
    }
  }

  @override
  void didUpdateWidget(covariant DeferredRouteLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.libraryKey != widget.libraryKey) {
      _error = null;
      _isLoaded = DeferredRouteLoader._loadedKeys.contains(widget.libraryKey);
      if (!_isLoaded) {
        _load();
      }
    }
  }

  Future<void> _load() async {
    try {
      await Future.wait(widget.loaders.map((loader) => loader()));
      DeferredRouteLoader._loadedKeys.add(widget.libraryKey);
      if (mounted) {
        setState(() {
          _isLoaded = true;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoaded) {
      return widget.builder(context);
    }

    if (_error != null) {
      return Scaffold(
        backgroundColor: AppColors.backgroundLight,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.wifi_off_rounded,
                  size: 44,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Impossible de charger ce module.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Vérifiez votre connexion internet puis réessayez.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() => _error = null);
                    _load();
                  },
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Réessayer'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return const Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}

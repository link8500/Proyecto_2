import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../shared/app_colors.dart';

class HomeLandingContent extends StatelessWidget {
  const HomeLandingContent({
    super.key,
    required this.selectedPoint,
    required this.onPointSelected,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.userLocation,
    required this.onRoutesChanged,
    required this.onLabsChanged,
    required this.onImpactChanged,
    required this.onUserLocationChanged,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final LatLng? userLocation;
  final ValueChanged<bool> onRoutesChanged;
  final ValueChanged<bool> onLabsChanged;
  final ValueChanged<bool> onImpactChanged;
  final ValueChanged<LatLng> onUserLocationChanged;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: AppColors.cream,
          surfaceTintColor: AppColors.cream,
          title: const _Brand(),
          actions: [
            _NavLink(label: 'Proceso', onTap: () {}),
            _NavLink(label: 'Mapa', onTap: () {}),
            _NavLink(label: 'Impacto', onTap: () {}),
            _NavLink(
              label: 'Marketplace',
              onTap: () => Navigator.of(context).pushNamed('/marketplace'),
            ),
            _NavLink(
              label: 'Login',
              onTap: () => Navigator.of(context).pushNamed('/login'),
            ),
            const SizedBox(width: 10),
          ],
        ),
        SliverToBoxAdapter(
          child: Column(
            children: [
              _HeroSection(
                selectedPoint: selectedPoint,
                onPointSelected: onPointSelected,
                showRoutes: showRoutes,
                showLabs: showLabs,
                showImpact: showImpact,
                userLocation: userLocation,
              ),
              _IntroSection(),
              _HowItWorksSection(),
              _MapSection(
                selectedPoint: selectedPoint,
                onPointSelected: onPointSelected,
                showRoutes: showRoutes,
                showLabs: showLabs,
                showImpact: showImpact,
                userLocation: userLocation,
                onRoutesChanged: onRoutesChanged,
                onLabsChanged: onLabsChanged,
                onImpactChanged: onImpactChanged,
                onUserLocationChanged: onUserLocationChanged,
              ),
              _VerificationSection(),
              _ImpactSection(),
              const _ContactSection(),
            ],
          ),
        ),
      ],
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: AppColors.sage,
          backgroundImage: AssetImage("images/Logo2.png"),
        ),
        SizedBox(width: 10),
        Text(
          'Sistema Biocentrico',
          style: TextStyle(color: AppColors.ink, fontWeight: FontWeight.w900),
        ),
      ],
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 720;
    if (compact) return const SizedBox.shrink();

    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.pine,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.selectedPoint,
    required this.onPointSelected,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.userLocation,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final LatLng? userLocation;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 860;

    return Container(
      width: double.infinity,
      color: AppColors.cream,
      padding: EdgeInsets.fromLTRB(
        compact ? 20 : 54,
        compact ? 36 : 68,
        compact ? 20 : 54,
        compact ? 38 : 80,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _HeroCopy(),
                  const SizedBox(height: 26),
                  _MapPreview(
                    selectedPoint: selectedPoint,
                    onPointSelected: onPointSelected,
                    showRoutes: showRoutes,
                    showLabs: showLabs,
                    showImpact: showImpact,
                    userLocation: userLocation,
                    compact: true,
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Expanded(child: _HeroCopy()),
                  const SizedBox(width: 40),
                  Expanded(
                    child: _MapPreview(
                      selectedPoint: selectedPoint,
                      onPointSelected: onPointSelected,
                      showRoutes: showRoutes,
                      showLabs: showLabs,
                      showImpact: showImpact,
                      userLocation: userLocation,
                      compact: false,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy();

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 640;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Eyebrow('Reingenieria tecnologica cafetalera'),
        const SizedBox(height: 16),
        Text(
          'Certificamos el camino de cada grano',
          style: TextStyle(
            fontSize: compact ? 42 : 68,
            height: .98,
            fontWeight: FontWeight.w900,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Una plataforma informativa para monitorear pulpa, cascara y aguas mieles desde el beneficio hasta su disposicion final, evitando que la biomasa se pierda como desecho invisible.',
          style: TextStyle(color: AppColors.muted, fontSize: 18, height: 1.45),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => Navigator.of(context).pushNamed('/login'),
              icon: const Icon(Icons.login),
              label: const Text('Iniciar sesion'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.forest,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pushNamed('/marketplace'),
              icon: const Icon(Icons.storefront_outlined),
              label: const Text('Marketplace'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.forest,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                side: const BorderSide(color: AppColors.forest),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pushNamed('/publicar'),
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('Publicar cosecha'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.pine,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                side: const BorderSide(color: AppColors.pine),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _IntroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Section(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('Diagnostico'),
          const SizedBox(height: 12),
          const _SectionTitle(
            'La falla no esta solo en el residuo: esta en perderle el rastro.',
          ),
          const SizedBox(height: 26),
          _ResponsiveColumns(
            children: const [
              _InfoBlock(
                icon: Icons.science_outlined,
                title: 'Ceguera de datos',
                text:
                    'El grano se registra para exportacion, pero miles de toneladas de biomasa quedan fuera del radar operativo.',
              ),
              _InfoBlock(
                icon: Icons.route_outlined,
                title: 'Guion unilineal',
                text:
                    'La tecnologia tradicional separa el grano valioso y asume que su responsabilidad termina al descartar el resto.',
              ),
              _InfoBlock(
                icon: Icons.eco_outlined,
                title: 'Limites planetarios',
                text:
                    'La pulpa y las aguas mieles concentran nitrogeno, fosforo y acidez que pueden saturar suelo y fuentes hidricas.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HowItWorksSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Section(
      color: AppColors.sage,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('Propuesta'),
          const SizedBox(height: 12),
          const _SectionTitle(
            'Una tecnologia limpia y apropiada para cerrar el ciclo.',
          ),
          const SizedBox(height: 28),
          _ResponsiveColumns(
            children: const [
              _StepBlock(
                number: '01',
                title: 'Registrar biomasa',
                text:
                    'Por cada quintal de cafe oro, el sistema estima pulpa, cascara y aguas mieles generadas.',
              ),
              _StepBlock(
                number: '02',
                title: 'Monitorear riesgo',
                text:
                    'Se vigilan puntos criticos como acidez, DBO, acumulacion y cercania a quebradas.',
              ),
              _StepBlock(
                number: '03',
                title: 'Conectar actores',
                text:
                    'Beneficios y productores locales se coordinan para transformar el residuo en abono organico.',
              ),
              _StepBlock(
                number: '04',
                title: 'Certificar impacto cero',
                text:
                    'Cuando el destino final se valida, el lote obtiene evidencia digital para auditoria y mercado.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapSection extends StatelessWidget {
  const _MapSection({
    required this.selectedPoint,
    required this.onPointSelected,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.userLocation,
    required this.onRoutesChanged,
    required this.onLabsChanged,
    required this.onImpactChanged,
    required this.onUserLocationChanged,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final LatLng? userLocation;
  final ValueChanged<bool> onRoutesChanged;
  final ValueChanged<bool> onLabsChanged;
  final ValueChanged<bool> onImpactChanged;
  final ValueChanged<LatLng> onUserLocationChanged;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 920;
    final point = mapPoints[selectedPoint];

    return _Section(
      color: AppColors.ink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('Espejo de la realidad fisica', light: true),
          const SizedBox(height: 12),
          const _SectionTitle(
            'Haz click en un punto y sigue el rastro de la materia.',
            light: true,
          ),
          const SizedBox(height: 18),
          _MapSearchBar(onPointSelected: onPointSelected),
          const SizedBox(height: 26),
          compact
              ? Column(
                  children: [
                    _MapPreview(
                      selectedPoint: selectedPoint,
                      onPointSelected: onPointSelected,
                      showRoutes: showRoutes,
                      showLabs: showLabs,
                      showImpact: showImpact,
                      userLocation: userLocation,
                      compact: true,
                    ),
                    const SizedBox(height: 18),
                    _MapDetails(
                      point: point,
                      showRoutes: showRoutes,
                      showLabs: showLabs,
                      showImpact: showImpact,
                      onRoutesChanged: onRoutesChanged,
                      onLabsChanged: onLabsChanged,
                      onImpactChanged: onImpactChanged,
                      onUserLocationChanged: onUserLocationChanged,
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 7,
                      child: _MapPreview(
                        selectedPoint: selectedPoint,
                        onPointSelected: onPointSelected,
                        showRoutes: showRoutes,
                        showLabs: showLabs,
                        showImpact: showImpact,
                        userLocation: userLocation,
                        compact: false,
                      ),
                    ),
                    const SizedBox(width: 22),
                    Expanded(
                      flex: 4,
                      child: _MapDetails(
                        point: point,
                        showRoutes: showRoutes,
                        showLabs: showLabs,
                        showImpact: showImpact,
                        onRoutesChanged: onRoutesChanged,
                        onLabsChanged: onLabsChanged,
                        onImpactChanged: onImpactChanged,
                        onUserLocationChanged: onUserLocationChanged,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _MapSearchBar extends StatelessWidget {
  const _MapSearchBar({required this.onPointSelected});

  final ValueChanged<int> onPointSelected;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: Autocomplete<MapPoint>(
        displayStringForOption: _displayOption,
        optionsBuilder: (textEditingValue) {
          final query = textEditingValue.text.trim().toLowerCase();
          if (query.isEmpty) return const Iterable<MapPoint>.empty();

          return mapPoints
              .where((point) {
                final searchable =
                    '${point.route} ${point.type} ${point.title} ${point.description} ${point.searchAliases}'
                        .toLowerCase();
                return searchable.contains(query);
              })
              .take(8);
        },
        onSelected: (point) {
          final index = mapPoints.indexOf(point);
          if (index != -1) onPointSelected(index);
        },
        fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
          return TextField(
            controller: controller,
            focusNode: focusNode,
            style: const TextStyle(color: AppColors.ink),
            decoration: InputDecoration(
              hintText: 'Buscar finca, usuario o empresa',
              prefixIcon: const Icon(Icons.search, color: AppColors.pine),
              suffixIcon: IconButton(
                tooltip: 'Limpiar busqueda',
                onPressed: controller.clear,
                icon: const Icon(Icons.close),
              ),
              filled: true,
              fillColor: AppColors.cream,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          );
        },
        optionsViewBuilder: (context, onSelected, options) {
          return Align(
            alignment: Alignment.topLeft,
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(8),
              clipBehavior: Clip.antiAlias,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: options.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, color: AppColors.line),
                  itemBuilder: (context, index) {
                    final point = options.elementAt(index);
                    return ListTile(
                      leading: Icon(
                        point.icon,
                        color: _routeColor(point.route),
                      ),
                      title: Text(_displayOption(point)),
                      subtitle: Text(point.description),
                      onTap: () => onSelected(point),
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  static String _displayOption(MapPoint point) {
    return '${_shortRouteName(point.route)} - ${point.title}';
  }
}

class _MapPreview extends StatefulWidget {
  const _MapPreview({
    required this.selectedPoint,
    required this.onPointSelected,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.userLocation,
    required this.compact,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final LatLng? userLocation;
  final bool compact;

  @override
  State<_MapPreview> createState() => _MapPreviewState();
}

class _MapPreviewState extends State<_MapPreview> {
  final MapController mapController = MapController();
  bool mapReady = false;

  @override
  void didUpdateWidget(covariant _MapPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (mapReady &&
        widget.userLocation != null &&
        widget.userLocation != oldWidget.userLocation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && mapReady) {
          try {
            mapController.move(widget.userLocation!, 13);
          } catch (_) {
            // Ignore map commands while flutter_map is rebuilding internally.
          }
        }
      });
    }

    if (mapReady && widget.selectedPoint != oldWidget.selectedPoint) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && mapReady) {
          try {
            final currentZoom = mapController.camera.zoom;
            mapController.move(
              mapPoints[widget.selectedPoint].position,
              currentZoom < 11 ? 11 : currentZoom,
            );
          } catch (_) {
            // Ignore map commands while flutter_map is rebuilding internally.
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final selected = mapPoints[widget.selectedPoint];
    final markerWidgets = [
      if (widget.userLocation != null)
        Marker(
          point: widget.userLocation!,
          width: 54,
          height: 54,
          child: const _UserLocationMarker(),
        ),
      for (var i = 0; i < mapPoints.length; i++)
        Marker(
          point: mapPoints[i].position,
          width: i == widget.selectedPoint ? 168 : 46,
          height: i == widget.selectedPoint ? 104 : 46,
          child: _OpenStreetMarker(
            point: mapPoints[i],
            selected: i == widget.selectedPoint,
            color: _routeColor(mapPoints[i].route),
            onTap: () => widget.onPointSelected(i),
          ),
        ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.sage,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: widget.compact ? 1.05 : 1.28,
        child: Stack(
          children: [
            FlutterMap(
              mapController: mapController,
              options: MapOptions(
                initialCenter: widget.userLocation ?? selected.position,
                initialZoom: widget.userLocation == null ? 10 : 13,
                onMapReady: () {
                  if (mounted) {
                    setState(() => mapReady = true);
                  }
                },
                interactionOptions: InteractionOptions(
                  flags:
                      InteractiveFlag.drag |
                      InteractiveFlag.flingAnimation |
                      InteractiveFlag.pinchZoom |
                      InteractiveFlag.doubleTapZoom,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.proyect_2',
                ),
                if (widget.showImpact)
                  CircleLayer(
                    circles: [
                      for (final route in biomassRoutes)
                        CircleMarker(
                          point: route.points.last.position,
                          radius: 1700,
                          useRadiusInMeter: true,
                          color: route.color.withValues(alpha: .18),
                          borderColor: route.color,
                          borderStrokeWidth: 2,
                        ),
                    ],
                  ),
                if (widget.showLabs)
                  CircleLayer(
                    circles: [
                      for (final route in biomassRoutes)
                        CircleMarker(
                          point: route.points.length > 1
                              ? route.points[1].position
                              : route.points.first.position,
                          radius: 950,
                          useRadiusInMeter: true,
                          color: AppColors.clay.withValues(alpha: .18),
                          borderColor: AppColors.clay,
                          borderStrokeWidth: 2,
                        ),
                    ],
                  ),
                if (widget.showRoutes)
                  PolylineLayer(
                    polylines: [
                      for (final route in biomassRoutes)
                        Polyline(
                          points: route.points
                              .map((point) => point.position)
                              .toList(),
                          color: route.color,
                          strokeWidth: 4,
                        ),
                    ],
                  ),
                MarkerLayer(markers: markerWidgets),
              ],
            ),
            const Positioned(
              left: 18,
              top: 16,
              child: _MapPill(label: 'Las Segovias / Matagalpa'),
            ),
            Positioned(
              right: 18,
              bottom: 18,
              child: _MapZoomControls(
                controller: mapController,
                enabled: mapReady,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapZoomControls extends StatefulWidget {
  const _MapZoomControls({required this.controller, required this.enabled});

  final MapController controller;
  final bool enabled;

  @override
  State<_MapZoomControls> createState() => _MapZoomControlsState();
}

class _MapZoomControlsState extends State<_MapZoomControls> {
  bool coolingDown = false;
  DateTime lastZoomAt = DateTime.fromMillisecondsSinceEpoch(0);

  void _zoomBy(double delta) {
    if (!widget.enabled || coolingDown) return;
    final now = DateTime.now();
    if (now.difference(lastZoomAt).inMilliseconds < 450) return;
    lastZoomAt = now;

    coolingDown = true;
    if (mounted) setState(() {});
    try {
      final camera = widget.controller.camera;
      final nextZoom = (camera.zoom + delta).clamp(7.0, 17.0);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          widget.controller.move(camera.center, nextZoom);
        } catch (_) {
          // Ignore taps that arrive while flutter_map is rebuilding internally.
        }
      });
    } catch (_) {
      // The map can briefly reject commands while rebuilding; ignore the tap.
    }

    Future.delayed(const Duration(milliseconds: 450), () {
      if (mounted) {
        setState(() => coolingDown = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final canTap = widget.enabled && !coolingDown;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(8, 5, 8, 3),
            child: Text(
              'Doble click',
              style: TextStyle(
                color: AppColors.ink,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Acercar',
            onPressed: canTap ? () => _zoomBy(1) : null,
            icon: const Icon(Icons.add),
            color: AppColors.forest,
          ),
          const SizedBox(height: 2),
          IconButton(
            tooltip: 'Alejar',
            onPressed: canTap ? () => _zoomBy(-1) : null,
            icon: const Icon(Icons.remove),
            color: AppColors.forest,
          ),
        ],
      ),
    );
  }
}

class _UserLocationMarker extends StatelessWidget {
  const _UserLocationMarker();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.water.withValues(alpha: .18),
      ),
      child: Center(
        child: Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.water,
            border: Border.all(color: Colors.white, width: 3),
          ),
        ),
      ),
    );
  }
}

class _OpenStreetMarker extends StatelessWidget {
  const _OpenStreetMarker({
    required this.point,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final MapPoint point;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final marker = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? color : Colors.white,
        border: Border.all(color: color, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .18),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(point.icon, color: selected ? Colors.white : color, size: 20),
    );

    return GestureDetector(
      onTap: onTap,
      child: selected
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                marker,
                const SizedBox(height: 6),
                Container(
                  constraints: const BoxConstraints(maxWidth: 150),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: color),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _shortRouteName(point.route),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: color,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        point.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : marker,
    );
  }
}

class _MapDetails extends StatelessWidget {
  const _MapDetails({
    required this.point,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.onRoutesChanged,
    required this.onLabsChanged,
    required this.onImpactChanged,
    required this.onUserLocationChanged,
  });

  final MapPoint point;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final ValueChanged<bool> onRoutesChanged;
  final ValueChanged<bool> onLabsChanged;
  final ValueChanged<bool> onImpactChanged;
  final ValueChanged<LatLng> onUserLocationChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${point.route} / ${point.type}',
            style: const TextStyle(
              color: AppColors.gold,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            point.title,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            point.description,
            style: const TextStyle(
              color: AppColors.muted,
              height: 1.4,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 18),
          _LayerToggle(
            label: 'Ruta del lote',
            value: showRoutes,
            onChanged: onRoutesChanged,
          ),
          _LayerToggle(
            label: 'Riesgo hidrico y DBO',
            value: showLabs,
            onChanged: onLabsChanged,
          ),
          _LayerToggle(
            label: 'Impacto ambiental',
            value: showImpact,
            onChanged: onImpactChanged,
          ),
          const SizedBox(height: 14),
          const _Legend(),
          const SizedBox(height: 18),
          _LocationTools(onLocationFound: onUserLocationChanged),
        ],
      ),
    );
  }
}

class _LocationTools extends StatefulWidget {
  const _LocationTools({required this.onLocationFound});

  final ValueChanged<LatLng> onLocationFound;

  @override
  State<_LocationTools> createState() => _LocationToolsState();
}

class _LocationToolsState extends State<_LocationTools> {
  String status = 'Geolocalizacion lista para validar rutas rurales.';
  bool loading = false;

  Future<void> _locateUser() async {
    setState(() {
      loading = true;
      status = 'Buscando ubicacion...';
    });

    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          status = 'Permiso de ubicacion denegado.';
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition();
      widget.onLocationFound(LatLng(position.latitude, position.longitude));

      setState(() {
        status =
            'Ubicacion detectada y marcada en el mapa: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}.';
      });
    } catch (_) {
      setState(() {
        status = 'No se pudo obtener la ubicacion en este navegador.';
      });
    } finally {
      if (mounted) {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.sage,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            status,
            style: const TextStyle(color: AppColors.muted, height: 1.35),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: loading ? null : _locateUser,
            icon: loading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.my_location_outlined),
            label: const Text('Usar mi ubicacion'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.forest,
              side: const BorderSide(color: AppColors.forest),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LayerToggle extends StatelessWidget {
  const _LayerToggle({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      value: value,
      activeThumbColor: AppColors.forest,
      onChanged: onChanged,
    );
  }
}

class _VerificationSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Section(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('Auditoria ambiental'),
          const SizedBox(height: 12),
          const _SectionTitle(
            'Lo que antes era invisible ahora se puede medir.',
          ),
          const SizedBox(height: 24),
          _ResponsiveColumns(
            children: const [
              _EvidenceCard(
                title: 'Biomasa por quintal',
                value: '200 kg',
                text:
                    'Estimacion del residuo solido que debe rastrearse despues del beneficio humedo.',
              ),
              _EvidenceCard(
                title: 'Agua impactada',
                value: '1k-1.5k L',
                text:
                    'Rango de aguas mieles que el sistema debe monitorear por cada quintal procesado.',
              ),
              _EvidenceCard(
                title: 'Valor recuperable',
                value: 'abono',
                text:
                    'La biomasa deja de ser basura y se convierte en fertilidad local trazable.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ImpactSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Section(
      color: const Color(0xfffff0c8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('Lente biocentrico'),
          const SizedBox(height: 12),
          const _SectionTitle(
            'La meta no es producir mas rapido, sino regenerar mejor.',
          ),
          const SizedBox(height: 22),
          _ResponsiveColumns(
            children: const [
              _InfoBlock(
                icon: Icons.water_drop_outlined,
                title: 'Daño vital evitado',
                text:
                    'El control del rastro evita vertidos en rios y reduce procesos de degradacion ignorados.',
              ),
              _InfoBlock(
                icon: Icons.compost_outlined,
                title: 'Interdependencia',
                text:
                    'La eficiencia del beneficio depende de suelos sanos, agua limpia y cooperacion local.',
              ),
              _InfoBlock(
                icon: Icons.qr_code_2_outlined,
                title: 'Regeneracion',
                text:
                    'La logistica inversa permite que la cascara regrese al suelo de forma distribuida y controlada.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactSection extends StatelessWidget {
  const _ContactSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.ink,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Wrap(
            spacing: 34,
            runSpacing: 22,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const SizedBox(
                width: 520,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Eyebrow('Contacto', light: true),
                    SizedBox(height: 12),
                    Text(
                      'Quieres pilotear el sistema biocentrico?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Hablemos para registrar beneficios, productores, rutas de biomasa y certificados de impacto cero.',
                      style: TextStyle(
                        color: Color(0xffc9d7cf),
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 360,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ContactLine(
                      icon: Icons.phone_outlined,
                      label: '+505 8888 0000',
                    ),
                    _ContactLine(
                      icon: Icons.mail_outline,
                      label: 'contacto@sistemabiocentrico.com',
                    ),
                    _ContactLine(
                      icon: Icons.location_on_outlined,
                      label: 'Matagalpa, Nicaragua',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: child,
        ),
      ),
    );
  }
}

class _ResponsiveColumns extends StatelessWidget {
  const _ResponsiveColumns({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 820;
    if (compact) {
      return Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1) const SizedBox(height: 14),
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          Expanded(child: children[i]),
          if (i != children.length - 1) const SizedBox(width: 16),
        ],
      ],
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.forest, size: 30),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(color: AppColors.muted, height: 1.38),
          ),
        ],
      ),
    );
  }
}

class _StepBlock extends StatelessWidget {
  const _StepBlock({
    required this.number,
    required this.title,
    required this.text,
  });

  final String number;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: const TextStyle(
              color: AppColors.gold,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(color: AppColors.muted, height: 1.38),
          ),
        ],
      ),
    );
  }
}

class _EvidenceCard extends StatelessWidget {
  const _EvidenceCard({
    required this.title,
    required this.value,
    required this.text,
  });

  final String title;
  final String value;
  final String text;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AppColors.forest,
              fontSize: 48,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(color: AppColors.muted, height: 1.38),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, {this.light = false});

  final String text;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: light ? Colors.white : AppColors.ink,
        fontSize: MediaQuery.sizeOf(context).width < 640 ? 32 : 46,
        height: 1.06,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text, {this.light = false});

  final String text;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        color: light ? AppColors.gold : AppColors.gold,
        fontSize: 12,
        letterSpacing: 0,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _MapPill extends StatelessWidget {
  const _MapPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .9),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900)),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        _LegendItem(color: AppColors.forest, label: 'Selva Negra'),
        _LegendItem(color: AppColors.water, label: 'Monteverde'),
        _LegendItem(color: AppColors.clay, label: 'San Ramon'),
        _LegendItem(color: AppColors.clay, label: 'Riesgo hidrico'),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.forest),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.ink,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MapPoint {
  const MapPoint({
    required this.route,
    required this.type,
    required this.title,
    required this.description,
    required this.position,
    required this.icon,
    this.searchAliases = '',
  });

  final String route;
  final String type;
  final String title;
  final String description;
  final LatLng position;
  final IconData icon;
  final String searchAliases;
}

class BiomassRoute {
  const BiomassRoute({
    required this.name,
    required this.color,
    required this.points,
  });

  final String name;
  final Color color;
  final List<MapPoint> points;
}

const biomassRoutes = [
  BiomassRoute(
    name: 'Ruta 1 - Selva Negra',
    color: AppColors.forest,
    points: [
      MapPoint(
        route: 'Ruta 1 - Selva Negra',
        type: 'Inicio',
        title: 'Beneficio humedo',
        description: 'Recepcion del cafe uva y despulpado.',
        position: LatLng(12.9960, -85.9185),
        icon: Icons.factory_outlined,
      ),
      MapPoint(
        route: 'Ruta 1 - Selva Negra',
        type: 'Paso 1',
        title: 'Lagunas de estabilizacion',
        description: 'Tratamiento de aguas mieles.',
        position: LatLng(12.9927, -85.9216),
        icon: Icons.water_drop_outlined,
      ),
      MapPoint(
        route: 'Ruta 1 - Selva Negra',
        type: 'Paso 2',
        title: 'Patios de compostaje',
        description: 'Transformacion de cascara.',
        position: LatLng(12.9898, -85.9142),
        icon: Icons.compost_outlined,
      ),
      MapPoint(
        route: 'Ruta 1 - Selva Negra',
        type: 'Paso 3',
        title: 'Almacen de abono',
        description: 'Inventario y certificacion de impacto cero.',
        position: LatLng(12.9988, -85.9105),
        icon: Icons.inventory_2_outlined,
      ),
      MapPoint(
        route: 'Ruta 1 - Selva Negra',
        type: 'Destino final',
        title: 'Fincas asociadas en San Ramon',
        description: 'Reintegracion del abono al suelo agricola.',
        position: LatLng(13.0600, -85.8650),
        icon: Icons.agriculture_outlined,
      ),
    ],
  ),
  BiomassRoute(
    name: 'Ruta 2 - Hacienda Monteverde',
    color: AppColors.water,
    points: [
      MapPoint(
        route: 'Ruta 2 - Hacienda Monteverde',
        type: 'Inicio',
        title: 'Beneficio humedo',
        description: 'Generacion de biomasa.',
        position: LatLng(13.1500, -85.9000),
        icon: Icons.factory_outlined,
      ),
      MapPoint(
        route: 'Ruta 2 - Hacienda Monteverde',
        type: 'Paso 1',
        title: 'Lagunas de estabilizacion internas',
        description: 'Control de efluentes.',
        position: LatLng(13.1555, -85.9065),
        icon: Icons.water_drop_outlined,
      ),
      MapPoint(
        route: 'Ruta 2 - Hacienda Monteverde',
        type: 'Paso 2',
        title: 'Patios de compostaje agroforestales',
        description: 'Produccion de abono.',
        position: LatLng(13.1635, -85.8950),
        icon: Icons.compost_outlined,
      ),
      MapPoint(
        route: 'Ruta 2 - Hacienda Monteverde',
        type: 'Paso 3',
        title: 'Almacen comunitario',
        description: 'Certificacion de impacto cero.',
        position: LatLng(13.1710, -85.8865),
        icon: Icons.inventory_2_outlined,
      ),
      MapPoint(
        route: 'Ruta 2 - Hacienda Monteverde',
        type: 'Destino final',
        title: 'Productores locales de Matagalpa y Jinotega',
        description:
            'Entrega de abono a productores locales de Matagalpa y Jinotega.',
        position: LatLng(13.2250, -85.8350),
        icon: Icons.agriculture_outlined,
      ),
    ],
  ),
  BiomassRoute(
    name: 'Ruta 3 - Cooperativa San Ramon',
    color: AppColors.clay,
    points: [
      MapPoint(
        route: 'Ruta 3 - Cooperativa San Ramon',
        type: 'Inicio',
        title: 'Beneficio humedo',
        description: 'Procesamiento de cafe.',
        position: LatLng(13.0790, -85.8460),
        icon: Icons.factory_outlined,
      ),
      MapPoint(
        route: 'Ruta 3 - Cooperativa San Ramon',
        type: 'Paso 1',
        title: 'Presa y viveros comunitarios',
        description: 'Manejo de aguas mieles y conservacion.',
        position: LatLng(13.0910, -85.8420),
        icon: Icons.water_drop_outlined,
      ),
      MapPoint(
        route: 'Ruta 3 - Cooperativa San Ramon',
        type: 'Paso 2',
        title: 'Patios de compostaje en Monte Grande',
        description: 'Transformacion de biomasa.',
        position: LatLng(13.1110, -85.8240),
        icon: Icons.compost_outlined,
      ),
      MapPoint(
        route: 'Ruta 3 - Cooperativa San Ramon',
        type: 'Paso 3',
        title: 'Almacen de abono organico',
        description: 'Distribucion interna.',
        position: LatLng(13.0980, -85.8100),
        icon: Icons.inventory_2_outlined,
      ),
      MapPoint(
        route: 'Ruta 3 - Cooperativa San Ramon',
        type: 'Destino final',
        title: 'Parcelas de socios en La Reyna y Monte Grande',
        description:
            'Reintegracion de abono en parcelas de socios de La Reyna y Monte Grande.',
        position: LatLng(13.1290, -85.7930),
        icon: Icons.agriculture_outlined,
      ),
    ],
  ),
];

final mapPoints = [for (final route in biomassRoutes) ...route.points];

Color _routeColor(String route) {
  for (final biomassRoute in biomassRoutes) {
    if (biomassRoute.name == route) return biomassRoute.color;
  }
  return AppColors.forest;
}

String _shortRouteName(String route) {
  if (route.contains('Selva')) return 'SELVA NEGRA';
  if (route.contains('Monteverde')) return 'MONTEVERDE';
  if (route.contains('San Ramon')) return 'SAN RAMON';
  return route.toUpperCase();
}

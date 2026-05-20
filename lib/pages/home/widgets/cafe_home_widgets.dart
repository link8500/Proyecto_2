import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

class HomeLandingContent extends StatelessWidget {
  const HomeLandingContent({
    super.key,
    required this.selectedPoint,
    required this.onPointSelected,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.onRoutesChanged,
    required this.onLabsChanged,
    required this.onImpactChanged,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final ValueChanged<bool> onRoutesChanged;
  final ValueChanged<bool> onLabsChanged;
  final ValueChanged<bool> onImpactChanged;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: const Color(0xfffffbf2),
          surfaceTintColor: const Color(0xfffffbf2),
          title: const _Brand(),
          actions: [
            _NavLink(label: 'Proceso', onTap: () {}),
            _NavLink(label: 'Mapa', onTap: () {}),
            _NavLink(label: 'Impacto', onTap: () {}),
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
              ),
              _IntroSection(),
              _HowItWorksSection(),
              _MapSection(
                selectedPoint: selectedPoint,
                onPointSelected: onPointSelected,
                showRoutes: showRoutes,
                showLabs: showLabs,
                showImpact: showImpact,
                onRoutesChanged: onRoutesChanged,
                onLabsChanged: onLabsChanged,
                onImpactChanged: onImpactChanged,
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
          backgroundColor: Color(0xff163d2c),
          child: Icon(Icons.eco, color: Color(0xffffc857), size: 18),
        ),
        SizedBox(width: 10),
        Text(
          'Sistema Biocentrico',
          style: TextStyle(
            color: Color(0xff1f2a24),
            fontWeight: FontWeight.w900,
          ),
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
          color: Color(0xff38463e),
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
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 860;

    return Container(
      width: double.infinity,
      color: const Color(0xfffffbf2),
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
          'Trazabilidad circular para que el cafe le rinda cuentas a la vida.',
          style: TextStyle(
            fontSize: compact ? 42 : 68,
            height: .98,
            fontWeight: FontWeight.w900,
            color: const Color(0xff17251d),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Una plataforma informativa para monitorear pulpa, cascara y aguas mieles desde el beneficio hasta su disposicion final, evitando que la biomasa se pierda como desecho invisible.',
          style: TextStyle(
            color: Color(0xff4e5d53),
            fontSize: 18,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.verified_outlined),
              label: const Text('Ver flujo circular'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xff163d2c),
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
              onPressed: () {},
              icon: const Icon(Icons.map_outlined),
              label: const Text('Explorar trazabilidad'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xff163d2c),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                side: const BorderSide(color: Color(0xff163d2c)),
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
      color: const Color(0xfff1f5ea),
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
    required this.onRoutesChanged,
    required this.onLabsChanged,
    required this.onImpactChanged,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final ValueChanged<bool> onRoutesChanged;
  final ValueChanged<bool> onLabsChanged;
  final ValueChanged<bool> onImpactChanged;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 920;
    final point = mapPoints[selectedPoint];

    return _Section(
      color: const Color(0xff17251d),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Eyebrow('Espejo de la realidad fisica', light: true),
          const SizedBox(height: 12),
          const _SectionTitle(
            'Haz click en un punto y sigue el rastro de la materia.',
            light: true,
          ),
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
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class _MapPreview extends StatelessWidget {
  const _MapPreview({
    required this.selectedPoint,
    required this.onPointSelected,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
    required this.compact,
  });

  final int selectedPoint;
  final ValueChanged<int> onPointSelected;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final selected = mapPoints[selectedPoint];
    final markerWidgets = [
      for (var i = 0; i < mapPoints.length; i++)
        Marker(
          point: mapPoints[i].position,
          width: i == selectedPoint ? 168 : 46,
          height: i == selectedPoint ? 88 : 46,
          child: _OpenStreetMarker(
            point: mapPoints[i],
            selected: i == selectedPoint,
            onTap: () => onPointSelected(i),
          ),
        ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffdfe9d5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xffc5d1bd)),
      ),
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: compact ? 1.05 : 1.28,
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: selected.position,
                initialZoom: 11.5,
                interactionOptions: const InteractionOptions(
                  flags:
                      InteractiveFlag.drag |
                      InteractiveFlag.flingAnimation |
                      InteractiveFlag.pinchZoom |
                      InteractiveFlag.doubleTapZoom |
                      InteractiveFlag.scrollWheelZoom,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.proyect_2',
                ),
                if (showImpact)
                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: mapPoints[3].position,
                        radius: 1700,
                        useRadiusInMeter: true,
                        color: const Color(0xffffc857).withValues(alpha: .24),
                        borderColor: const Color(0xffffc857),
                        borderStrokeWidth: 2,
                      ),
                    ],
                  ),
                if (showLabs)
                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: mapPoints[2].position,
                        radius: 1400,
                        useRadiusInMeter: true,
                        color: const Color(0xfff26b4f).withValues(alpha: .22),
                        borderColor: const Color(0xfff26b4f),
                        borderStrokeWidth: 2,
                      ),
                    ],
                  ),
                if (showRoutes)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: mapPoints
                            .map((point) => point.position)
                            .toList(),
                        color: const Color(0xff163d2c),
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
          ],
        ),
      ),
    );
  }
}

class _OpenStreetMarker extends StatelessWidget {
  const _OpenStreetMarker({
    required this.point,
    required this.selected,
    required this.onTap,
  });

  final MapPoint point;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final marker = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? const Color(0xffffc857) : Colors.white,
        border: Border.all(color: const Color(0xff163d2c), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .18),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Icon(point.icon, color: const Color(0xff163d2c), size: 20),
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
                    color: const Color(0xfffffbf2),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0xffd6cab2)),
                  ),
                  child: Text(
                    point.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xff17251d),
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                    ),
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
  });

  final MapPoint point;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;
  final ValueChanged<bool> onRoutesChanged;
  final ValueChanged<bool> onLabsChanged;
  final ValueChanged<bool> onImpactChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xfffffbf2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            point.type,
            style: const TextStyle(
              color: Color(0xff7c5b11),
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            point.title,
            style: const TextStyle(
              color: Color(0xff17251d),
              fontSize: 26,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            point.description,
            style: const TextStyle(
              color: Color(0xff4e5d53),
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
          const _LocationTools(),
        ],
      ),
    );
  }
}

class _LocationTools extends StatefulWidget {
  const _LocationTools();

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

      setState(() {
        status =
            'Ubicacion detectada: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}.';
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
        color: const Color(0xfff1f5ea),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            status,
            style: const TextStyle(color: Color(0xff4e5d53), height: 1.35),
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
              foregroundColor: const Color(0xff163d2c),
              side: const BorderSide(color: Color(0xff163d2c)),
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
      activeThumbColor: const Color(0xff163d2c),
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
      color: const Color(0xfffff2cc),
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
      color: const Color(0xff17251d),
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
                        color: Color(0xffcbd8ce),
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
                  color: const Color(0xfffffbf2),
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
          Icon(icon, color: const Color(0xff163d2c), size: 30),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(color: Color(0xff4e5d53), height: 1.38),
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
              color: Color(0xffc18b19),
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
            style: const TextStyle(color: Color(0xff4e5d53), height: 1.38),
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
              color: Color(0xff163d2c),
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
            style: const TextStyle(color: Color(0xff4e5d53), height: 1.38),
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
        border: Border.all(color: const Color(0xffe1dccf)),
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
        color: light ? Colors.white : const Color(0xff17251d),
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
        color: light ? const Color(0xffffc857) : const Color(0xff7c5b11),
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
        _LegendItem(color: Color(0xff163d2c), label: 'Ruta'),
        _LegendItem(color: Color(0xfff26b4f), label: 'Laboratorio'),
        _LegendItem(color: Color(0xffffc857), label: 'Impacto'),
        _LegendItem(color: Color(0xff6da7b8), label: 'Agua'),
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
          Icon(icon, color: const Color(0xff163d2c)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xff17251d),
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
    required this.type,
    required this.title,
    required this.description,
    required this.position,
    required this.icon,
  });

  final String type;
  final String title;
  final String description;
  final LatLng position;
  final IconData icon;
}

const mapPoints = [
  MapPoint(
    type: 'Origen',
    title: 'Zona cafetalera norte',
    description:
        'El ciclo inicia en comunidades productoras donde suelo, agua y cosecha dependen entre si.',
    position: LatLng(13.0914, -86.0008),
    icon: Icons.agriculture_outlined,
  ),
  MapPoint(
    type: 'Falla de origen',
    title: 'Beneficio humedo',
    description:
        'Aqui el sistema convencional registra el grano, pero suele perder de vista pulpa, cascara y aguas mieles.',
    position: LatLng(13.0362, -85.9187),
    icon: Icons.factory_outlined,
  ),
  MapPoint(
    type: 'Monitoreo',
    title: 'Punto de riesgo hidrico',
    description:
        'La plataforma alerta cuando la carga organica y la acidez pueden amenazar quebradas o suelos.',
    position: LatLng(13.0011, -85.8744),
    icon: Icons.science_outlined,
  ),
  MapPoint(
    type: 'Cierre ambiental',
    title: 'Parcela regenerativa',
    description:
        'La biomasa se confirma como abono organico, cerrando el ciclo y generando evidencia de impacto cero.',
    position: LatLng(12.9517, -85.8389),
    icon: Icons.eco_outlined,
  ),
];

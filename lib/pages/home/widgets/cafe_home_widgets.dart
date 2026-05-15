import 'package:flutter/material.dart';

class CafeHomePage extends StatefulWidget {
  const CafeHomePage({super.key});

  @override
  State<CafeHomePage> createState() => _CafeHomePageState();
}

class _CafeHomePageState extends State<CafeHomePage> {
  int selectedPoint = 0;
  bool showRoutes = true;
  bool showLabs = true;
  bool showImpact = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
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
                  onPointSelected: (index) =>
                      setState(() => selectedPoint = index),
                  showRoutes: showRoutes,
                  showLabs: showLabs,
                  showImpact: showImpact,
                ),
                _IntroSection(),
                _HowItWorksSection(),
                _MapSection(
                  selectedPoint: selectedPoint,
                  onPointSelected: (index) =>
                      setState(() => selectedPoint = index),
                  showRoutes: showRoutes,
                  showLabs: showLabs,
                  showImpact: showImpact,
                  onRoutesChanged: (value) =>
                      setState(() => showRoutes = value),
                  onLabsChanged: (value) => setState(() => showLabs = value),
                  onImpactChanged: (value) =>
                      setState(() => showImpact = value),
                ),
                _VerificationSection(),
                _ImpactSection(),
                const _ContactSection(),
              ],
            ),
          ),
        ],
      ),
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
          'Cafe Puro',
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
        const _Eyebrow('Trazabilidad para cafe limpio'),
        const SizedBox(height: 16),
        Text(
          'Demuestra que tu cafe es puro desde la finca hasta el comprador.',
          style: TextStyle(
            fontSize: compact ? 42 : 68,
            height: .98,
            fontWeight: FontWeight.w900,
            color: const Color(0xff17251d),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Una pagina de verificacion para productores, beneficios y compradores: origen, lote, analisis de residuos, ruta de transporte, biomasa reintegrada y certificado digital en un solo recorrido.',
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
              label: const Text('Ver ejemplo de lote'),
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
              label: const Text('Explorar mapa'),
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
          const _Eyebrow('La idea'),
          const SizedBox(height: 12),
          const _SectionTitle(
            'No basta decir que el cafe es puro. Hay que poder mostrarlo.',
          ),
          const SizedBox(height: 26),
          _ResponsiveColumns(
            children: const [
              _InfoBlock(
                icon: Icons.science_outlined,
                title: 'Pruebas claras',
                text:
                    'Cada lote puede incluir analisis de laboratorio, humedad, calidad y ausencia de residuos criticos.',
              ),
              _InfoBlock(
                icon: Icons.route_outlined,
                title: 'Ruta visible',
                text:
                    'El comprador ve donde nacio el cafe, que beneficio lo proceso y como se cerro el ciclo de residuos.',
              ),
              _InfoBlock(
                icon: Icons.eco_outlined,
                title: 'Impacto real',
                text:
                    'La pulpa y aguas mieles no desaparecen del sistema: se verifican como abono, compostaje o tratamiento.',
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
          const _Eyebrow('Como funciona'),
          const SizedBox(height: 12),
          const _SectionTitle('Un recorrido simple, verificable y entendible.'),
          const SizedBox(height: 28),
          _ResponsiveColumns(
            children: const [
              _StepBlock(
                number: '01',
                title: 'Registrar',
                text:
                    'El beneficio registra el lote procesado y el sistema calcula la biomasa generada.',
              ),
              _StepBlock(
                number: '02',
                title: 'Analizar',
                text:
                    'Se adjuntan resultados de pureza, residuos, humedad y parametros ambientales.',
              ),
              _StepBlock(
                number: '03',
                title: 'Rastrear',
                text:
                    'El mapa conecta finca, beneficio, ruta, receptor de biomasa y estado del lote.',
              ),
              _StepBlock(
                number: '04',
                title: 'Certificar',
                text:
                    'Cuando el ciclo se cierra, se genera un sello compartible para exportacion o venta local.',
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
          const _Eyebrow('Mapa de transparencia', light: true),
          const SizedBox(height: 12),
          const _SectionTitle(
            'Haz click en un punto y entiende que esta pasando con el lote.',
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
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffdfe9d5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xffc5d1bd)),
      ),
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: compact ? 1.05 : 1.28,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;
            return Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _OriginMapPainter(
                      selectedPoint: selectedPoint,
                      showRoutes: showRoutes,
                      showLabs: showLabs,
                      showImpact: showImpact,
                    ),
                  ),
                ),
                const Positioned(
                  left: 18,
                  top: 16,
                  child: _MapPill(label: 'Matagalpa, Nicaragua'),
                ),
                for (var i = 0; i < mapPoints.length; i++)
                  _PointButton(
                    point: mapPoints[i],
                    size: size,
                    selected: i == selectedPoint,
                    onTap: () => onPointSelected(i),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _OriginMapPainter extends CustomPainter {
  const _OriginMapPainter({
    required this.selectedPoint,
    required this.showRoutes,
    required this.showLabs,
    required this.showImpact,
  });

  final int selectedPoint;
  final bool showRoutes;
  final bool showLabs;
  final bool showImpact;

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xffe7efdb);
    canvas.drawRect(Offset.zero & size, bg);

    final mountain = Paint()..color = const Color(0xffb8cda8);
    final path = Path()
      ..moveTo(0, size.height * .64)
      ..cubicTo(
        size.width * .16,
        size.height * .26,
        size.width * .34,
        size.height * .62,
        size.width * .5,
        size.height * .38,
      )
      ..cubicTo(
        size.width * .68,
        size.height * .1,
        size.width * .78,
        size.height * .55,
        size.width,
        size.height * .26,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, mountain);

    final farmRows = Paint()
      ..color = const Color(0xff839f72).withValues(alpha: .28)
      ..strokeWidth = 2;
    for (var i = 0; i < 9; i++) {
      final y = size.height * (.56 + i * .045);
      canvas.drawLine(
        Offset(size.width * .08, y),
        Offset(size.width * .92, y - size.height * .08),
        farmRows,
      );
    }

    final river = Paint()
      ..color = const Color(0xff6da7b8)
      ..strokeWidth = 9
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final riverPath = Path()
      ..moveTo(size.width * .04, size.height * .2)
      ..cubicTo(
        size.width * .22,
        size.height * .42,
        size.width * .34,
        size.height * .2,
        size.width * .5,
        size.height * .5,
      )
      ..cubicTo(
        size.width * .64,
        size.height * .78,
        size.width * .8,
        size.height * .55,
        size.width * .96,
        size.height * .78,
      );
    canvas.drawPath(riverPath, river);

    if (showImpact) {
      final impact = Paint()
        ..color = const Color(0xffffc857).withValues(alpha: .22);
      canvas.drawCircle(
        Offset(size.width * .7, size.height * .67),
        size.shortestSide * .18,
        impact,
      );
    }

    if (showLabs) {
      final lab = Paint()
        ..color = const Color(0xfff26b4f).withValues(alpha: .18);
      canvas.drawCircle(
        Offset(size.width * .43, size.height * .35),
        size.shortestSide * .13,
        lab,
      );
    }

    if (showRoutes) {
      final route = Paint()
        ..color = const Color(0xff163d2c)
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      final faded = Paint()
        ..color = const Color(0xff596d5f).withValues(alpha: .58)
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;

      for (var i = 0; i < mapPoints.length - 1; i++) {
        final from = _scale(mapPoints[i].position, size);
        final to = _scale(mapPoints[i + 1].position, size);
        final control = Offset((from.dx + to.dx) / 2, from.dy - 80);
        final routePath = Path()
          ..moveTo(from.dx, from.dy)
          ..quadraticBezierTo(control.dx, control.dy, to.dx, to.dy);
        canvas.drawPath(
          routePath,
          i == selectedPoint || i + 1 == selectedPoint ? route : faded,
        );
      }
    }
  }

  Offset _scale(Offset point, Size size) {
    return Offset(point.dx * size.width, point.dy * size.height);
  }

  @override
  bool shouldRepaint(covariant _OriginMapPainter oldDelegate) {
    return selectedPoint != oldDelegate.selectedPoint ||
        showRoutes != oldDelegate.showRoutes ||
        showLabs != oldDelegate.showLabs ||
        showImpact != oldDelegate.showImpact;
  }
}

class _PointButton extends StatelessWidget {
  const _PointButton({
    required this.point,
    required this.size,
    required this.selected,
    required this.onTap,
  });

  final MapPoint point;
  final Size size;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final position = Offset(
      point.position.dx * size.width,
      point.position.dy * size.height,
    );

    return Positioned(
      left: position.dx - 19,
      top: position.dy - 19,
      child: Tooltip(
        message: point.title,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: selected ? 44 : 36,
            height: selected ? 44 : 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? const Color(0xffffc857) : Colors.white,
              border: Border.all(color: const Color(0xff163d2c), width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .16),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(point.icon, color: const Color(0xff163d2c), size: 20),
          ),
        ),
      ),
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
            label: 'Analisis y laboratorio',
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
          const _Eyebrow('Verificacion'),
          const SizedBox(height: 12),
          const _SectionTitle('El sello no es decoracion: muestra evidencia.'),
          const SizedBox(height: 24),
          _ResponsiveColumns(
            children: const [
              _EvidenceCard(
                title: 'Cafe 100% puro',
                value: '99.4%',
                text: 'Indicador visible para compradores y exportadores.',
              ),
              _EvidenceCard(
                title: 'Residuos criticos',
                value: '0',
                text: 'Resultado de analisis asociado al lote.',
              ),
              _EvidenceCard(
                title: 'Ciclo cerrado',
                value: '86%',
                text: 'Biomasa confirmada como compostaje o abono.',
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
          const _Eyebrow('Impacto'),
          const SizedBox(height: 12),
          const _SectionTitle(
            'Una historia de cafe que tambien protege suelo y agua.',
          ),
          const SizedBox(height: 22),
          _ResponsiveColumns(
            children: const [
              _InfoBlock(
                icon: Icons.water_drop_outlined,
                title: 'Agua protegida',
                text:
                    'Alertas tempranas para evitar que aguas mieles y pulpa terminen en quebradas.',
              ),
              _InfoBlock(
                icon: Icons.compost_outlined,
                title: 'Biomasa util',
                text:
                    'La plataforma conecta excedentes con productores que necesitan fertilidad.',
              ),
              _InfoBlock(
                icon: Icons.qr_code_2_outlined,
                title: 'QR para compradores',
                text:
                    'Cada empaque puede llevar una pagina publica con origen, prueba y certificado.',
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
                      'Quieres verificar tus lotes de cafe?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Hablemos para registrar beneficios, productores y certificados piloto.',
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
                      label: 'contacto@cafepuro.com',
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
  final Offset position;
  final IconData icon;
}

const mapPoints = [
  MapPoint(
    type: 'Origen',
    title: 'Finca El Cipres',
    description:
        'Punto de cosecha registrado con productor, altitud, variedad y fecha de corte.',
    position: Offset(.2, .62),
    icon: Icons.agriculture_outlined,
  ),
  MapPoint(
    type: 'Proceso',
    title: 'Beneficio La Dalia',
    description:
        'Aqui se procesa el cafe, se declara el lote y se calcula la biomasa generada.',
    position: Offset(.43, .36),
    icon: Icons.factory_outlined,
  ),
  MapPoint(
    type: 'Analisis',
    title: 'Laboratorio de pureza',
    description:
        'Resultados de residuos, humedad y calidad se enlazan al certificado publico.',
    position: Offset(.62, .48),
    icon: Icons.science_outlined,
  ),
  MapPoint(
    type: 'Cierre ambiental',
    title: 'Parcela regenerativa',
    description:
        'El productor confirma que la pulpa se recibio y se uso como abono organico.',
    position: Offset(.78, .7),
    icon: Icons.eco_outlined,
  ),
];

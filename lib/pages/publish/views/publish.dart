import 'package:flutter/material.dart';

import '../../../shared/app_colors.dart';

class PublishPage extends StatefulWidget {
  const PublishPage({super.key});

  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage> {
  String publishType = 'Cosecha';

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 780;
    final titleExample = publishType == 'Trayecto'
        ? 'Ruta de compostaje 2026'
        : publishType == 'Producto'
        ? 'Abono organico certificado'
        : 'Cosecha certificada 2026';

    return Scaffold(
      backgroundColor: AppColors.linen,
      appBar: AppBar(
        title: const Text('Publicar información'),
        backgroundColor: AppColors.cream,
        actions: [
          TextButton.icon(
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed('/marketplace'),
            icon: const Icon(Icons.storefront_outlined),
            label: const Text('Marketplace'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.line),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Publica cosechas, productos y trayectos realizados',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'La publicación queda lista para mostrarse en marketplace y enlazarse al mapa de trazabilidad.',
                    style: TextStyle(color: AppColors.muted),
                  ),
                  const SizedBox(height: 20),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'Cosecha', label: Text('Cosecha')),
                      ButtonSegment(value: 'Producto', label: Text('Producto')),
                      ButtonSegment(value: 'Trayecto', label: Text('Trayecto')),
                    ],
                    selected: {publishType},
                    onSelectionChanged: (selection) =>
                        setState(() => publishType = selection.first),
                  ),
                  const SizedBox(height: 20),
                  _PublishGrid(
                    compact: compact,
                    children: [
                      const _PublishField(
                        label: 'Nombre de finca, usuario o empresa',
                        helper: 'Ej. Selva Negra, Cooperativa San Ramón',
                      ),
                      _PublishField(
                        label: 'Título de la publicación',
                        helper: 'Ej. $titleExample',
                      ),
                      const _PublishField(
                        label: 'Ubicación principal',
                        helper:
                            'Departamento, municipio, comunidad o coordenadas',
                      ),
                      const _PublishField(
                        label: 'Precio o disponibilidad',
                        helper: 'Opcional para venta o intercambio',
                      ),
                      const _PublishField(
                        label: 'Detalle técnico',
                        helper:
                            'Humedad, pH, volumen, quintales, certificación o evidencia',
                        maxLines: 4,
                      ),
                      const _PublishField(
                        label: 'Trayecto realizado',
                        helper:
                            'Origen, pasos, destino final y fechas de traslado',
                        maxLines: 4,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Publicación preparada para revisión.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.publish_outlined),
                      label: const Text('Publicar'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.forest,
                        foregroundColor: Colors.white,
                      ),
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

class _PublishGrid extends StatelessWidget {
  const _PublishGrid({required this.compact, required this.children});

  final bool compact;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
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

    return Wrap(
      spacing: 14,
      runSpacing: 14,
      children: [
        for (final child in children) SizedBox(width: 450, child: child),
      ],
    );
  }
}

class _PublishField extends StatelessWidget {
  const _PublishField({
    required this.label,
    required this.helper,
    this.maxLines = 1,
  });

  final String label;
  final String helper;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        filled: true,
        fillColor: AppColors.cream,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

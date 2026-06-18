import 'package:flutter/material.dart';

import '../../../shared/app_colors.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 820;

    return Scaffold(
      backgroundColor: AppColors.linen,
      appBar: AppBar(
        title: const Text('Panel administrativo'),
        backgroundColor: AppColors.cream,
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
            icon: const Icon(Icons.home_outlined),
            label: const Text('Inicio'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dashboards gerenciales y control de impacto',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Vista para administradores del beneficio: indicadores, alertas, inventario y cumplimiento de impacto ecosistemico cero.',
                  style: TextStyle(color: AppColors.muted, fontSize: 16),
                ),
                const SizedBox(height: 24),
                _AdminGrid(compact: compact),
                const SizedBox(height: 18),
                _AdminPanel(
                  title: 'Alertas tempranas',
                  icon: Icons.warning_amber_outlined,
                  children: const [
                    _AdminRow('pH aguas mieles', '4.1', 'Riesgo medio'),
                    _AdminRow('Temperatura compost', '62 C', 'Atender hoy'),
                    _AdminRow(
                      'Punto ciego WLAN',
                      'Patio norte',
                      'Modo offline',
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _AdminPanel(
                  title: 'Arquitectura del SI',
                  icon: Icons.account_tree_outlined,
                  children: const [
                    _AdminRow(
                      'Presentacion',
                      'Web responsive',
                      'Operarios y gerencia',
                    ),
                    _AdminRow(
                      'Logica',
                      'Calculo biomasa',
                      'Reglas ambientales',
                    ),
                    _AdminRow(
                      'Datos',
                      'SGBD relacional',
                      'Registros auditables',
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _AdminPanel(
                  title: 'Viabilidad y factibilidad',
                  icon: Icons.fact_check_outlined,
                  children: const [
                    _AdminRow(
                      'Tecnica',
                      'Flutter web + REST',
                      'Escalable por capas',
                    ),
                    _AdminRow(
                      'Operativa',
                      'Roles productor/empresa',
                      'Registro simple',
                    ),
                    _AdminRow(
                      'Legal',
                      'Datos personales',
                      'Consentimiento y auditoria',
                    ),
                    _AdminRow('Economica', 'Marketplace', 'Sostenibilidad'),
                  ],
                ),
                const SizedBox(height: 18),
                _AdminPanel(
                  title: 'Seguridad, datos y monitoreo',
                  icon: Icons.security_outlined,
                  children: const [
                    _AdminRow('Identidad', 'Login unico', 'Usuario/empresa'),
                    _AdminRow('Autorizacion', 'Roles', 'Admin y cliente'),
                    _AdminRow('Comunicacion', 'HTTPS / API REST', 'Cifrado'),
                    _AdminRow('Backups', 'Diario', 'Retencion 30 dias'),
                    _AdminRow('Uptime', '99.5%', 'KPI tecnico'),
                    _AdminRow('Errores app', '< 1%', 'Alertas en tiempo real'),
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

class _AdminGrid extends StatelessWidget {
  const _AdminGrid({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final cards = const [
      _MetricCard('Biomasa registrada', '2,000 t', Icons.compost_outlined),
      _MetricCard('Agua monitoreada', '1.5M L', Icons.water_drop_outlined),
      _MetricCard('Abono disponible', '320 t', Icons.inventory_2_outlined),
      _MetricCard('Cumplimiento', '86%', Icons.verified_outlined),
    ];

    if (compact) {
      return Column(
        children: [
          for (final card in cards) ...[card, const SizedBox(height: 12)],
        ],
      );
    }

    return Row(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          Expanded(child: cards[i]),
          if (i != cards.length - 1) const SizedBox(width: 12),
        ],
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard(this.title, this.value, this.icon);

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return _AdminSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.forest),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _AdminPanel extends StatelessWidget {
  const _AdminPanel({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return _AdminSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.forest),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const Divider(height: 28),
          ...children,
        ],
      ),
    );
  }
}

class _AdminRow extends StatelessWidget {
  const _AdminRow(this.label, this.value, this.status);

  final String label;
  final String value;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(width: 18),
          Chip(label: Text(status)),
        ],
      ),
    );
  }
}

class _AdminSurface extends StatelessWidget {
  const _AdminSurface({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}

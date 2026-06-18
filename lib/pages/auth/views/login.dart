import 'package:flutter/material.dart';

import '../../../shared/app_colors.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String accountType = 'Usuario/Productor';

  @override
  Widget build(BuildContext context) {
    final isCompany = accountType == 'Compañía/Beneficio';
    final compact = MediaQuery.sizeOf(context).width < 760;
    final content = [
      _LoginIntro(isCompany: isCompany),
      _LoginForm(
        accountType: accountType,
        onTypeChanged: (value) => setState(() => accountType = value),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.linen,
      appBar: AppBar(
        title: const Text('Inicio de sesión'),
        backgroundColor: AppColors.cream,
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
            icon: const Icon(Icons.home_outlined),
            label: const Text('Inicio'),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 940),
            child: compact
                ? Column(
                    children: [
                      content[0],
                      const SizedBox(height: 16),
                      content[1],
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: content[0]),
                      const SizedBox(width: 22),
                      Expanded(child: content[1]),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _LoginIntro extends StatelessWidget {
  const _LoginIntro({required this.isCompany});

  final bool isCompany;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.forest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCompany ? Icons.factory_outlined : Icons.person_pin_circle,
            color: AppColors.gold,
            size: 42,
          ),
          const SizedBox(height: 18),
          Text(
            isCompany ? 'Acceso para compañías' : 'Acceso para usuarios',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            isCompany
                ? 'Beneficios, cooperativas y empresas pueden registrar lotes, publicar trayectos, vender abono o café y consultar indicadores de trazabilidad.'
                : 'Productores y compradores pueden revisar trayectorias, publicar cosechas, comprar productos y validar certificaciones.',
            style: const TextStyle(
              color: Color(0xffc9d7cf),
              height: 1.42,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({required this.accountType, required this.onTypeChanged});

  final String accountType;
  final ValueChanged<String> onTypeChanged;

  @override
  Widget build(BuildContext context) {
    final isCompany = accountType == 'Compañía/Beneficio';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(
                value: 'Usuario/Productor',
                label: Text('Usuario'),
                icon: Icon(Icons.person_outline),
              ),
              ButtonSegment(
                value: 'Compañía/Beneficio',
                label: Text('Compañía'),
                icon: Icon(Icons.business_outlined),
              ),
            ],
            selected: {accountType},
            onSelectionChanged: (selection) => onTypeChanged(selection.first),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              labelText: isCompany
                  ? 'RUC o código de empresa'
                  : 'Cédula o correo',
              helperText: isCompany
                  ? 'Credencial asignada al beneficio o cooperativa'
                  : 'Identificación del productor, comprador o técnico',
            ),
          ),
          const SizedBox(height: 14),
          const TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Contraseña',
              helperText: 'Acceso protegido al sistema de trazabilidad',
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () =>
                Navigator.of(context).pushReplacementNamed('/marketplace'),
            icon: const Icon(Icons.login),
            label: Text(
              isCompany ? 'Entrar como compañía' : 'Entrar como usuario',
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.forest,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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

import 'package:flutter/material.dart';

import '../../../shared/app_colors.dart';

class ClientePage extends StatefulWidget {
  const ClientePage({super.key});

  @override
  State<ClientePage> createState() => _ClientePageState();
}

class _ClientePageState extends State<ClientePage> {
  final formKey = GlobalKey<FormState>();
  final nombreController = TextEditingController();
  final cedulaController = TextEditingController();
  final nacimientoController = TextEditingController();
  final direccionController = TextEditingController();
  final telefonoController = TextEditingController();
  final correoController = TextEditingController();
  final ocupacionController = TextEditingController();
  final registroController = TextEditingController();
  final quintalesController = TextEditingController(text: '120');
  final phController = TextEditingController(text: '4.2');
  final temperaturaController = TextEditingController(text: '58');
  String destinoBiomasa = 'Compostaje interno';
  bool copiaCedulaAdjunta = false;
  bool aceptaDeclaracion = false;

  @override
  void dispose() {
    nombreController.dispose();
    cedulaController.dispose();
    nacimientoController.dispose();
    direccionController.dispose();
    telefonoController.dispose();
    correoController.dispose();
    ocupacionController.dispose();
    registroController.dispose();
    quintalesController.dispose();
    phController.dispose();
    temperaturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 780;

    return Scaffold(
      backgroundColor: AppColors.linen,
      appBar: AppBar(
        title: const Text('Registro de cliente'),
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
            constraints: const BoxConstraints(maxWidth: 980),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ficha de registro para productores y clientes',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Captura formal de identidad, contacto y registro productivo para habilitar trazabilidad, notificaciones y certificaciones.',
                    style: TextStyle(color: AppColors.muted, fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  _ClientSection(
                    title: 'Identificacion personal',
                    icon: Icons.badge_outlined,
                    child: _ResponsiveFormGrid(
                      compact: compact,
                      children: [
                        _InputField(
                          label: 'Nombre completo',
                          helper: 'Tal como aparece en documentos oficiales',
                          controller: nombreController,
                          requiredField: true,
                        ),
                        _InputField(
                          label: 'Numero de cedula',
                          helper: 'Formato nacional o documento equivalente',
                          controller: cedulaController,
                          requiredField: true,
                        ),
                        _InputField(
                          label: 'Fecha de nacimiento',
                          helper: 'Para confirmar identidad y edad legal',
                          controller: nacimientoController,
                          icon: Icons.calendar_today_outlined,
                        ),
                        _InputField(
                          label: 'Direccion de residencia',
                          helper: 'Departamento, municipio, barrio o comunidad',
                          controller: direccionController,
                          requiredField: true,
                          maxLines: 2,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ClientSection(
                    title: 'Contacto y actividad',
                    icon: Icons.contact_phone_outlined,
                    child: _ResponsiveFormGrid(
                      compact: compact,
                      children: [
                        _InputField(
                          label: 'Telefono de contacto',
                          helper: 'Movil y/o fijo',
                          controller: telefonoController,
                          requiredField: true,
                          keyboardType: TextInputType.phone,
                        ),
                        _InputField(
                          label: 'Correo electronico',
                          helper: 'Para notificaciones y acceso digital',
                          controller: correoController,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        _InputField(
                          label: 'Ocupacion o actividad economica',
                          helper: 'Opcional, util para segmentar clientes',
                          controller: ocupacionController,
                        ),
                        _InputField(
                          label: 'Numero de productor o registro empresarial',
                          helper:
                              'Si aplica en el sector cafetalero o agroindustrial',
                          controller: registroController,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ClientSection(
                    title: 'Registro operativo de biomasa',
                    icon: Icons.compost_outlined,
                    child: _ResponsiveFormGrid(
                      compact: compact,
                      children: [
                        _InputField(
                          label: 'Quintales de cafe uva',
                          helper: 'Cantidad recibida para calcular biomasa',
                          controller: quintalesController,
                          keyboardType: TextInputType.number,
                        ),
                        _InputField(
                          label: 'pH aguas mieles',
                          helper: 'Indicador de acidez para alerta ambiental',
                          controller: phController,
                          keyboardType: TextInputType.number,
                        ),
                        _InputField(
                          label: 'Temperatura compostaje (C)',
                          helper: 'Control de estabilizacion biologica',
                          controller: temperaturaController,
                          keyboardType: TextInputType.number,
                        ),
                        DropdownButtonFormField<String>(
                          initialValue: destinoBiomasa,
                          decoration: InputDecoration(
                            labelText: 'Destino de biomasa',
                            helperText: 'Uso o disposicion final prevista',
                            filled: true,
                            fillColor: AppColors.cream,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'Compostaje interno',
                              child: Text('Compostaje interno'),
                            ),
                            DropdownMenuItem(
                              value: 'Productor local',
                              child: Text('Productor local'),
                            ),
                            DropdownMenuItem(
                              value: 'Laguna de estabilizacion',
                              child: Text('Laguna de estabilizacion'),
                            ),
                          ],
                          onChanged: (value) => setState(
                            () => destinoBiomasa = value ?? destinoBiomasa,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ClientSection(
                    title: 'Documentos y confirmacion',
                    icon: Icons.fact_check_outlined,
                    child: Column(
                      children: [
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Copia de cedula adjunta'),
                          subtitle: const Text(
                            'Puede ser digital o fisica, segun disponibilidad del productor.',
                          ),
                          value: copiaCedulaAdjunta,
                          onChanged: (value) => setState(
                            () => copiaCedulaAdjunta = value ?? false,
                          ),
                        ),
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text(
                            'Declaro que la informacion registrada es veridica',
                          ),
                          value: aceptaDeclaracion,
                          onChanged: (value) => setState(
                            () => aceptaDeclaracion = value ?? false,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.icon(
                            onPressed: _submit,
                            icon: const Icon(Icons.send_outlined),
                            label: const Text('Enviar solicitud'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.forest,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ],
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

  void _submit() {
    final valid = formKey.currentState?.validate() ?? false;
    if (!valid || !aceptaDeclaracion) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Completa los campos obligatorios y acepta la declaracion.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Solicitud registrada correctamente.')),
    );
  }
}

class _ClientSection extends StatelessWidget {
  const _ClientSection({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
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
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }
}

class _ResponsiveFormGrid extends StatelessWidget {
  const _ResponsiveFormGrid({required this.compact, required this.children});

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
        for (final child in children) SizedBox(width: 452, child: child),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.label,
    required this.helper,
    required this.controller,
    this.requiredField = false,
    this.keyboardType,
    this.icon,
    this.maxLines = 1,
  });

  final String label;
  final String helper;
  final TextEditingController controller;
  final bool requiredField;
  final TextInputType? keyboardType;
  final IconData? icon;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: requiredField
          ? (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Campo obligatorio';
              }
              return null;
            }
          : null,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        suffixIcon: icon == null ? null : Icon(icon),
        filled: true,
        fillColor: AppColors.cream,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}
